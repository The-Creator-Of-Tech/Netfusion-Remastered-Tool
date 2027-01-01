from core.desktop_scope import project_scope
from services import capture_service

def test_project_capture_pointers_do_not_cross():
    a=project_scope.set("00000000-0000-0000-0000-000000000001")
    try:
        capture_service.set_last_capture_file("inert-fixture-A.pcap")
        b=project_scope.set("00000000-0000-0000-0000-000000000002")
        try:
            assert capture_service.get_last_capture_file() is None
            capture_service.set_last_capture_file("inert-fixture-B.pcap")
            assert capture_service.get_last_capture_file()=="inert-fixture-B.pcap"
        finally:project_scope.reset(b)
        assert capture_service.get_last_capture_file()=="inert-fixture-A.pcap"
    finally:project_scope.reset(a)

def test_capture_counts_each_frame_once():
    from services.traffic_intelligence_service import build_traffic_intelligence
    frames=[{"src":"192.0.2.1","dst":"192.0.2.2","length":"74","protocol":"UDP"},{"src":"192.0.2.2","dst":"192.0.2.1","length":"60","protocol":"UDP"}]
    result=build_traffic_intelligence(frames)["trafficSummary"]
    assert result["totalPackets"]==2 and result["totalBytes"]==134

def test_queried_destination_is_not_source_host_name():
    from identity.identity_engine import resolve_device_identity
    result=resolve_device_identity({"dns_query":"destination.example.test","http_host":"destination.example.test"})
    assert result["deviceName"] is None and result["hostname"] is None
    result=resolve_device_identity({"dhcp_hostname":"test-device"})
    assert result["deviceName"]=="test-device"

def test_source_identity_is_not_inherited_by_destination():
    from services.asset_service import build_assets_from_packets
    source={"mac_src":"02:00:00:00:00:01","src":"0.0.0.0","hostname":"qa-device","deviceName":"qa-device","identityEvidence":[{"source":"dhcp_hostname","name":"qa-device","confidence":95}],"protocol":"DHCP"}
    result=build_assets_from_packets([{**source,"mac_dst":"FF:FF:FF:FF:FF:FF","dst":"255.255.255.255"},{**source,"mac_dst":"02:00:00:00:00:02","dst":"192.0.2.2"}])
    assert all(a.get("macAddress")!="FF:FF:FF:FF:FF:FF" for a in result)
    source_asset=next(a for a in result if a.get("macAddress")=="02:00:00:00:00:01")
    destination=next(a for a in result if a.get("macAddress")=="02:00:00:00:00:02")
    assert source_asset["deviceName"]=="qa-device" and destination["deviceName"] is None
