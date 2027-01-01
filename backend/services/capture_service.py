"""
Capture Service — live capture lifecycle and PCAP analysis orchestration.

Responsibilities:
  - Manage live tshark capture process (start / stop / state)
  - Track active capture file paths and last analyzed file
  - Orchestrate PCAP analysis: parse → traffic intelligence → assets
  - Expose capture state accessors to route handlers

This module has no knowledge of FastAPI, routes, or HTTP responses.
It coordinates: packet_service → traffic_intelligence_service → build_assets_from_packets
"""

import json
import os
import subprocess
import time
from pathlib import Path

from core.config import TSHARK_PATH, DATA_DIR
from services import packet_service
from services.asset_service import build_assets_from_packets


# ---------------------------------------------------------------------------
# Module-level capture state  (replaces main.py globals)
# ---------------------------------------------------------------------------

_capture_process: subprocess.Popen = None
_capture_file: str = None
_last_capture_file: str = None
_last_analyzed_file: str = None
_latest_traffic_intelligence: dict = None



# Original unscoped web callers preserve original module-level state. Desktop
# requests receive distinct project state and cannot read another capture.
from types import SimpleNamespace
from core.desktop_scope import project_scope
from threading import RLock
from uuid import uuid4

_scoped_states = {}
_state_lock = RLock()
class _CaptureStateProxy:
    def _target(self):
        project = project_scope.get()
        if project is None:
            return None
        with _state_lock:
            return _scoped_states.setdefault(project, SimpleNamespace(
                _capture_process=None, _capture_file=None, _last_capture_file=None,
                _last_analyzed_file=None, _latest_traffic_intelligence=None))
    def __getattr__(self, name):
        obj = self._target()
        return getattr(obj, name) if obj is not None else globals()[name]
    def __setattr__(self, name, value):
        obj = self._target()
        if obj is not None:
            setattr(obj, name, value)
        else:
            globals()[name] = value

state = _CaptureStateProxy()

def stop_all_owned_captures():
    with _state_lock:
        projects = list(_scoped_states)
    for project in [None] + projects:
        token = project_scope.set(project)
        try:
            if state._capture_process is not None:
                stop_capture()
        finally:
            project_scope.reset(token)

# ---------------------------------------------------------------------------
# State accessors (read)
# ---------------------------------------------------------------------------

def get_capture_file() -> str:
    """Return the filename of the currently active (or most recently started) capture."""
    return state._capture_file


def get_last_capture_file() -> str:
    """Return the filename of the last completed capture."""
    return state._last_capture_file


def owned_evidence_dir():
    project = project_scope.get()
    if not project or not DATA_DIR:
        raise ValueError("Project evidence scope is unavailable")
    if len(project) != 36 or any(c not in "0123456789abcdefABCDEF-" for c in project):
        raise ValueError("Malformed project scope")
    target = Path(DATA_DIR) / "project-evidence" / project
    target.mkdir(parents=True, exist_ok=True)
    return target

def remember_analyzed_source(path: str):
    state._last_analyzed_file = path
    if project_scope.get() and DATA_DIR:
        directory = owned_evidence_dir()
        actual = Path(path).resolve()
        if actual.parent == directory.resolve() and actual.is_file():
            receipt = directory / "latest.json"
            temp = directory / ("receipt-" + uuid4().hex + ".tmp")
            temp.write_text(json.dumps({"file":actual.name}),encoding="utf-8")
            os.replace(temp,receipt)

def get_last_analyzed_file() -> str:
    """Return the path of the last PCAP file that was analyzed."""
    if not state._last_analyzed_file and project_scope.get() and DATA_DIR:
        try:
            directory=owned_evidence_dir()
            name=json.loads((directory/"latest.json").read_text(encoding="utf-8"))["file"]
            actual=(directory/name).resolve()
            if actual.parent == directory.resolve() and actual.is_file():
                state._last_analyzed_file=str(actual)
        except (OSError,ValueError,KeyError,TypeError):
            pass
    return state._last_analyzed_file

def delete_project_evidence():
    if project_scope.get() and DATA_DIR:
        directory=owned_evidence_dir()
        for file in directory.iterdir():
            if file.is_file() and not file.is_symlink() and (file.suffix in (".pcap",".pcapng",".tmp") or file.name=="latest.json"):
                file.unlink()



def get_latest_traffic_intelligence() -> dict:
    """Return the traffic intelligence dict from the most recent analysis."""
    return state._latest_traffic_intelligence


def get_capture_process():
    """Return the active subprocess.Popen capture process, or None."""
    return state._capture_process


def is_capture_running() -> bool:
    """Return True if a tshark capture process is currently active."""
    return state._capture_process is not None


# ---------------------------------------------------------------------------
# State mutators
# ---------------------------------------------------------------------------

def set_capture_process(proc) -> None:
    state._capture_process = proc


def set_capture_file(path: str) -> None:
    state._capture_file = path


def set_last_capture_file(path: str) -> None:
    state._last_capture_file = path


def clear_capture_state() -> None:
    """
    Clear all capture file references without terminating any process.
    Alias for reset_capture_state with no process termination side-effect.
    For a hard reset (including process kill) use reset_capture_state().
    """
    state._capture_file = None
    state._last_capture_file = None


# ---------------------------------------------------------------------------
# Live capture lifecycle
# ---------------------------------------------------------------------------

def start_capture(interface_id: str) -> dict:
    """
    Start a tshark live capture on *interface_id*.

    Returns:
        {"status": "started", "interface": interface_id}  on success
        {"error": "Capture already running"}              if already active
    """

    if state._capture_process:
        return {"error": "Capture already running"}

    target_dir = os.path.join(DATA_DIR or os.path.dirname(os.path.dirname(__file__)), "Captured_packets")
    if project_scope.get():
        target_dir = os.path.join(target_dir, project_scope.get())
    os.makedirs(target_dir, exist_ok=True)
    state._capture_file = os.path.join(target_dir, f"capture_{int(time.time())}_{uuid4().hex}.pcapng")

    state._capture_process = subprocess.Popen(
        [TSHARK_PATH, "-i", interface_id, "-w", state._capture_file]
    )

    print(f"=== [STAGE 1: LIVE CAPTURE START] ===")
    print(f"  Interface: {interface_id}")
    print(f"  File Path: {state._capture_file}")
    print(f"  Timestamp: {time.strftime('%Y-%m-%d %H:%M:%S', time.localtime())}")

    return {
        "status": "started",
        "interface": interface_id,
        "file": state._capture_file,
    }


def stop_capture() -> dict:
    """
    Terminate the running tshark capture process and promote the capture file
    to *last_capture_file*.

    Returns:
        {"stopped": True, "file": filename}   on success
        {"error": "No capture running"}       if nothing is running
    """

    if not state._capture_process:
        return {"error": "No capture running"}

    try:
        state._capture_process.terminate()
        state._capture_process.wait(timeout=5)
    except Exception:
        try:
            state._capture_process.kill()
            state._capture_process.wait()
        except Exception:
            pass
    state._capture_process = None

    state._last_capture_file = state._capture_file
    file_size = os.path.getsize(state._capture_file) if state._capture_file and os.path.exists(state._capture_file) else 0

    print(f"=== [STAGE 1: LIVE CAPTURE STOP] ===")
    print(f"  File Path: {state._capture_file}")
    print(f"  File Size: {file_size} bytes")
    print(f"  Timestamp: {time.strftime('%Y-%m-%d %H:%M:%S', time.localtime())}")

    return {
        "stopped": True,
        "file": state._capture_file,
        "fileSize": file_size,
    }


def reset_capture_state() -> None:
    """
    Hard-reset all capture state (used by session delete).
    Terminates any running capture process and clears all file references.
    """

    if state._capture_process:
        try:
            state._capture_process.terminate()
            state._capture_process.wait(timeout=2)
        except Exception:
            pass
        state._capture_process = None

    state._capture_file = None
    state._last_capture_file = None
    state._last_analyzed_file = None
    state._latest_traffic_intelligence = None


# ---------------------------------------------------------------------------
# PCAP analysis orchestration
# ---------------------------------------------------------------------------

def _build_traffic_intelligence(packets: list) -> dict:
    """Delegate to traffic_intelligence_service."""
    from services.traffic_intelligence_service import build_traffic_intelligence  # noqa: PLC0415
    return build_traffic_intelligence(packets)


def analyze_pcap(path: str) -> dict:
    """
    Full PCAP analysis pipeline:
      1. Parse packets via packet_service
      2. Generate traffic intelligence
      3. Build asset list
      4. Attach both to the result dict

    Updates the module-level *state._last_analyzed_file* and
    *state._latest_traffic_intelligence* state.

    Returns the enriched analysis dict, or a dict with an "error" key.
    """

    result = packet_service.analyze_pcap_file(path)

    if not isinstance(result, dict) or result.get("error"):
        print(f"=== [STAGE 2: PCAP ANALYSIS FAILED] Path: {path}, Error: {result.get('error') if isinstance(result, dict) else result} ===")
        return result

    remember_analyzed_source(path)
    packets_full = result.get("packets", [])
    traffic_intel = _build_traffic_intelligence(packets_full)
    state._latest_traffic_intelligence = traffic_intel

    total_packets = result.get("total_packets", len(packets_full))
    file_size = os.path.getsize(path) if os.path.exists(path) else 0
    protocols_list = list(result.get("protocols", {}).keys()) if isinstance(result.get("protocols"), dict) else []
    top_talkers = traffic_intel.get("topTalkers", [])
    flow_count = result.get("conversation_count", len(result.get("conversations", [])))

    print(f"=== [STAGE 2: PCAP ANALYSIS COMPLETE] ===")
    print(f"  Input Path: {path}")
    print(f"  File Size: {file_size} bytes")
    print(f"  Packet Count: {total_packets}")
    print(f"  Protocol Count: {len(protocols_list)} ({protocols_list[:5]})")
    print(f"  Top Talkers Count: {len(top_talkers)}")
    print(f"  Flow Count: {flow_count}")
    print(f"  Traffic Summary: {json.dumps(traffic_intel.get('trafficSummary', {}))}")

    result["assets"] = build_assets_from_packets(packets_full)
    result["trafficIntelligence"] = traffic_intel
    return result


def analyze_latest_capture() -> dict:
    """
    Analyze the most recently completed capture file.

    Returns the analysis dict, or a dict with an "error" key when no file
    is available or the file cannot be found on disk.
    """
    if not state._last_capture_file:
        return {"error": "No capture file available"}
    if not os.path.exists(state._last_capture_file):
        return {"error": "Capture file not found"}
    return analyze_pcap(state._last_capture_file)


def analyze_active_capture() -> dict:
    """
    Analyze the currently active (in-progress) capture file.

    Returns the analysis dict, or a dict with an "error" key.
    """
    if not state._capture_file:
        return {"error": "No active capture file"}
    if not os.path.exists(state._capture_file):
        return {"error": "Active capture file not found"}
    return analyze_pcap(state._capture_file)
