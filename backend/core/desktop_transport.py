import os

def persistence_auth():
    token = os.environ.get("NETFUSION_DESKTOP_TOKEN")
    return {"headers": {"x-netfusion-internal": token}} if token else {}
