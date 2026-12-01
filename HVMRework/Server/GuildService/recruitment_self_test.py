"""Check recruitment on loopback with disposable guest identities and a legacy database."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import socket
import tempfile
import uuid
from unittest.mock import patch
from self_test import running, request


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--service", type=Path)
    service = parser.parse_args().service
    if service:
        service = service.resolve(strict=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="guild-recruitment-") as temp:
        data = Path(temp)/"state.json"
        clock = Path(temp)/"clock"
        clock.write_text("10000")
        with patch.dict(os.environ, {"GUILD_TEST_CLOCK_FILE": str(clock)}):
            with running(port, data, service):
                owner, peer = [request(port, "POST", "/guests", {"displayName": name}, status=201)
                               for name in ("Глава", "Боец")]
                a, b = owner["token"], peer["token"]
                guild = request(port, "POST", "/guilds", {"name":"Волна","description":"Набор","badgeBackground":18,
                                                          "badgeEmblem":2}, a, 201)
            legacy = json.loads(data.read_bytes())
            legacy.pop("Recruitment", None)
            for old in legacy["Guilds"]:
                old.pop("Chat", None)
            data.write_text(json.dumps(legacy), encoding="utf8")
            detail = "/guilds/" + guild["id"]
            publish = detail + "/recruitment"
            ad = {"requestId": uuid.uuid4().hex, "tags": ["rating","active","newbies"]}
            with running(port, data, service):
                assert request(port, "GET", "/recruitment", status=401)["code"] == "unauthorized"
                assert request(port, "GET", "/recruitment", token=b)["entries"] == []
                assert request(port, "POST", publish, ad, b, 403)["code"] == "recruitment_leader_required"
                for bad in (["rating","rating","active"], ["newbies"], ["active","rating","other"], None):
                    assert request(port, "POST", publish, dict(ad,tags=bad), a, 400)["code"] == "recruitment_invalid_tags"
                with ThreadPoolExecutor(max_workers=4) as pool:
                    replies = list(pool.map(lambda _:request(port, "POST", publish, ad, a), range(4)))
                assert replies == [replies[0]]*4
                assert replies[0]["sentAt"] == 10000 and replies[0]["publisherId"] == owner["profile"]["id"]
                # Reordering the same three activities does not change the request.
                assert request(port,"POST",publish,dict(ad,tags=list(reversed(ad["tags"]))),a)==replies[0]
                assert request(port,"POST",publish,dict(ad,tags=["active","newbies","international"]),a,409)["code"]=="recruitment_conflict"
                assert request(port,"POST",publish,dict(ad,requestId=uuid.uuid4().hex),a,409)["code"]=="recruitment_cooldown"
                feed = request(port, "GET", "/recruitment", token=b)
                assert feed["availableAt"] == 0 and len(feed["entries"]) == 1
                listing = feed["entries"][0]
                assert listing["guild"]["id"]==guild["id"] and listing["guild"]["badgeBackground"]==18
                assert listing["tags"]==ad["tags"]
                assert request(port,"POST","/guilds/"+listing["guild"]["id"]+"/join",{},b)["memberCount"]==2
                assert request(port,"POST",publish,ad,b,403)["code"]=="recruitment_leader_required"
            with running(port, data, service):
                mine = request(port,"GET","/recruitment",token=a)
                assert mine["availableAt"]==10300 and mine["entries"][0]["guild"]["memberCount"]==2
                clock.write_text("10299")
                second=dict(ad,requestId=uuid.uuid4().hex)
                assert request(port,"POST",publish,second,a,409)["code"]=="recruitment_cooldown"
                clock.write_text("10300")
                assert request(port,"POST",publish,second,a)["sentAt"]==10300
                assert [r["sentAt"] for r in request(port,"GET","/recruitment",token=b)["entries"]]==[10300,10000]
                request(port,"POST",detail+"/leave",{},a)
                assert request(port,"POST",publish,ad,a)==replies[0]
                assert request(port,"POST",publish,dict(ad,requestId=uuid.uuid4().hex),a,403)["code"]=="recruitment_leader_required"
                assert request(port,"POST",publish,ad,b)["publisherId"]==peer["profile"]["id"]
                request(port,"POST",detail+"/leave",{},b)
                assert request(port,"GET","/recruitment",token=a)["entries"]==[]
                assert request(port,"POST",publish,ad,a)==replies[0]
                assert len(json.loads(data.read_bytes())["Recruitment"])==3
    print("PASS: legacy migration, two profiles, commander, tags, concurrent retry, conflicting retry, cooldown boundary,"
          " cross-profile join, cold restart, leader succession, disband and durable receipts")


if __name__ == "__main__":
    main()
