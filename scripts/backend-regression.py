"""Controlled original backend unit tests; no network capture, scan or provider IO."""
import os
import pathlib
import socket
import sys
import pytest

backend=pathlib.Path(__file__).resolve().parents[1]/"backend"
os.chdir(backend)
sys.path.insert(0,str(backend))
def blocked(*args,**kwargs):
    raise OSError("Socket connections disabled for offline backend regression")
socket.socket.connect=blocked
tests=[
"tests/ai/test_analysis_engine.py","tests/ai/test_confidence_engine.py","tests/ai/test_context_builder.py",
"tests/ai/test_events.py","tests/ai/test_explanation_engine.py","tests/ai/test_hypothesis_engine.py",
"tests/ai/test_memory_manager.py","tests/ai/test_mitre_reasoner.py","tests/ai/test_prompt_builder.py",
"tests/ai/test_recommendation_engine.py","tests/ai/test_report_engine.py","tests/ai/test_risk_engine.py",
"tests/ai/test_safety.py","tests/nmap/test_xml_parsing.py","tests/nmap/test_nse_parsing.py",
"tests/nmap/test_os_detection.py","tests/nmap/test_service_detection.py","tests/tshark/test_unit_tshark.py",
"tests/sysmon/test_event_mapping.py","tests/sysmon/test_parsers.py","tests/test_desktop_scope.py"
]
raise SystemExit(pytest.main(["-q",*tests]))
