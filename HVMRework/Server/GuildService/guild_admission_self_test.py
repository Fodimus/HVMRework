"""Check alliance admission policies, request handling and legacy persistence via the loopback API."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import socket
from tempfile import TemporaryDirectory
from self_test import request, running

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--service", type=Path, required=True)
    binary = parser.parse_args().service.resolve(strict=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1", 0))
        port = probe.getsockname()[1]

    def api(user, method, path, payload=None, status=200):
        return request(port, method, path, payload, user["token"], status)

    with TemporaryDirectory(prefix="alliance-admissions-") as folder:
        db = Path(folder) / "state.json"
        with running(port, db, binary):
            a, b, c, d = [request(port, "POST", "/guests", {"displayName": name}, status=201)
                          for name in ("Глава", "Первая", "Второй", "Свидетель")]
            settings = {"name": "По заявке", "description": "Набор", "region": "ru", "entryType": 1,
                        "minFame": 0, "badgeBackground": 12, "badgeEmblem": 0}
            gid = api(a, "POST", "/guilds", settings, 201)["id"]
            target = "/guilds/" + gid
            high = api(d, "POST", "/guilds", {**settings, "name": "Порог", "entryType": 0, "minFame": 100}, 201)
            assert api(b, "POST", "/guilds/"+high["id"]+"/join", status=409)["code"]=="guild_rating"
            assert api(c, "PUT", target, settings, 403)["code"]=="commander_required"
            assert api(a, "PUT", target, {**settings,"name":"Другое"}, 400)["code"]=="rename_unavailable"
            assert api(a, "PUT", target, {**settings,"badgeBackground":0}, 400)["code"]=="invalid_badge"
            assert api(a, "PUT", target, {**settings,"entryType":2})["entryType"]==2
            assert api(b, "POST", target+"/join", status=409)["code"]=="guild_closed"
            assert api(a, "PUT", target, settings)["region"]=="ru"
            with ThreadPoolExecutor(max_workers=4) as pool:
                replies = list(pool.map(lambda _: api(b,"POST",target+"/join"),range(4)))
            assert all(r["applied"] and r["memberCount"]==1 for r in replies)
            messages = api(a, "GET", target+"/chat")["messages"]
            assert len(messages)==1 and messages[0]["applicantId"]==b["profile"]["id"]
            req = target+"/applications/"+messages[0]["id"]
            assert api(c,"POST",req,{"accept":True},403)["code"]=="commander_required"
            assert api(b,"GET","/me")["guildId"] is None
            assert api(b,"GET",target)["applied"]
            assert not api(c,"GET",target)["applied"]
        with running(port, db, binary):
            assert api(b,"GET",target)["applied"]
            api(a,"POST",req,{"accept":False})
            assert not api(b,"GET",target)["applied"]
            api(b,"POST",target+"/join")
            api(c,"POST",target+"/join")
            messages=api(a,"GET",target+"/chat")["messages"]
            assert len(messages)==2
            by_applicant={entry["applicantId"]:entry["id"] for entry in messages}
            accept=target+"/applications/"+by_applicant[b["profile"]["id"]]
            with ThreadPoolExecutor(max_workers=3) as pool:
                assert all(r["memberCount"]==2 for r in pool.map(lambda _:api(a,"POST",accept,{"accept":True}),range(3)))
            assert api(b,"GET","/me")["guildId"]==gid
            api(c,"POST","/guilds",{"name":"Другой"},201)
            assert api(a,"GET",target+"/chat")["messages"]==[]
            assert len(api(b,"GET",target)["members"])==2
        state=json.loads(db.read_bytes())
        for guild in state["Guilds"]:
            for key in ("Region","EntryType","MinFame","Applications"):
                guild.pop(key,None)
        db.write_text(json.dumps(state),encoding="utf-8")
        with running(port, db, binary):
            migrated=api(a,"GET",target)
            assert (migrated["region"],migrated["entryType"],migrated["minFame"])==("any",0,0)
            assert all("teamLevel" in member and "fame" in member for member in migrated["members"])
    print("PASS guild admissions, rating, closed policy, badge layers, leader edit, concurrent applications/acceptance, reload and legacy fields")

if __name__=="__main__":
    main()
