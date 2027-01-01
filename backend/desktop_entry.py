"""Start the unchanged NetFusion FastAPI route application as a desktop child."""
import os
import sys
import uvicorn
from fastapi import Response
import main
from services import capture_service

if not os.environ.get("NETFUSION_DESKTOP_TOKEN"):
    raise SystemExit("Desktop service requires runtime supervisor token")
server = uvicorn.Server(uvicorn.Config(main.app, host="127.0.0.1", port=int(os.environ["PORT"]), access_log=False))

@main.app.get("/__desktop/health")
def ready():
    return {"status": "online"}

@main.app.post("/__desktop/shutdown")
async def quit_gracefully():
    server.should_exit = True
    return {"stopping": True}

@main.app.on_event("shutdown")
def stop_owned_capture():
    capture_service.stop_all_owned_captures()

if __name__ == "__main__":
    server.run()
