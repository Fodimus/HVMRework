"""Check real local defenders, persistent snapshots and idempotent port settlement over HTTP."""
import concurrent.futures
import json
import socket
import sys
import tempfile
import uuid
from pathlib import Path
from self_test import request, running


def roster(units, levels, stars=1, team=30):
    return {"teamLevel": team, "power": 1, "squad": {"rulesVersion": 27,
            "heroes": [{"unitId": unit, "level": levels, "stars": stars, "rank": 1, "equipment": [], "skills": []} for unit in units]}}


def run(dll):
    with tempfile.TemporaryDirectory() as tmp, socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        port = listener.getsockname()[1]
        listener.close()
        db = Path(tmp) / "guild.json"
        with running(port, db, dll):
            a, b = [request(port, "POST", "/guests", {"displayName": name}, status=201) for name in ("Полярис", "Вега")]
            local = lambda method, path, data=None, status=200: request(port, method, "/spaceport"+path, data, a["token"], status)
            defend = lambda data: request(port, "PUT", "/spaceport/defense", data, b["token"])
            local("PUT", "/defense", roster([1,2,45],30,3,29))
            local("POST", "/flights/1", status=409)
            power=local("PUT", "/defense", roster([1,2,45],30,3))["power"]
            assert power>1
            original = local("POST", "/flights/1")
            assert original == local("POST", "/flights/1")
            assert local("POST", "/sectors/1/opponent")["status"] == "unavailable"
            ordinary=lambda party: request(port,"PUT","/arena/squad",party["squad"],b["token"])
            ordinary(roster([1,2,45],30,3))
            assert local("POST", "/sectors/1/opponent")["status"] == "unavailable"
            candidate=None
            for level in range(1,31):
                for unit in (1,2,45):
                    squad=roster([unit],level)
                    score=local("PUT","/defense",squad)["power"]
                    if power*18<=score*100<=power*20:
                        candidate=squad
                        break
                if candidate:break
            assert candidate, f"No peer matched {power}"
            ordinary(candidate)
            chosen = local("POST", "/sectors/1/opponent")["defender"]
            assert chosen["player"]["guestId"] == b["profile"]["id"] and chosen["power"] == score
            defend(roster([1,2,45],30,3))
            assert local("POST", "/sectors/1/opponent")["defender"] == chosen
            local("PUT", "/defense",roster([candidate["squad"]["heroes"][0]["unitId"]],1))
            weak=uuid.uuid4().hex
            local("POST","/sectors/1/attempts",{"id":weak})
            local("PUT","/attempts/"+weak+"/result",{"victory":True},409)
            assert local("GET","")["receipts"]==[]
            lost=local("PUT","/attempts/"+weak+"/result",{"victory":False})
            assert not lost["experience"] and not lost["chestType"]
            local("PUT", "/defense",roster([1,2,45],30,3))
            key = uuid.uuid4().hex
            start = lambda _: local("POST", "/sectors/1/attempts", {"id": key})
            with concurrent.futures.ThreadPoolExecutor(2) as pool:
                t1, t2 = pool.map(start, range(2))
            assert t1 == t2 and t1["defender"] == chosen
        with running(port, db, dll):
            assert local("GET", "")["pending"] == t1
            request(port, "PUT", "/spaceport/attempts/"+key+"/result", {"victory": True}, b["token"], 409)
            local("PUT", "/attempts/"+key+"/result", {"victory":True,"moves":[{"tick":90000,"unit":1}]},409)
            assert local("GET","")["receipts"]==[lost]
            claim = lambda _: local("PUT", "/attempts/"+key+"/result", {"victory": True})
            with concurrent.futures.ThreadPoolExecutor(2) as pool:
                first, retry = pool.map(claim, range(2))
            assert first == retry and first["experience"] == 10 and first["chestType"] == "money_bronze"
            assert 1 <= first["stars"] <= 3 and first["chestLevel"] == 1 and not first["finalChestType"]
            local("PUT", "/attempts/"+key+"/result", {"victory": False}, 409)
            state = local("GET", "")
            assert state["pending"] is None and state["run"]["cleared"] == [1] and state["receipts"] == [lost,first]
        with running(port, db, dll):
            assert local("GET", "") == state
            rules=json.loads((Path(__file__).resolve().parents[2]/"Assets/BattleArena/Resources/BattleArena/CityEvents.json").read_text(encoding="utf-8"))
            flight=rules["flights"][0]
            bands={(s["opponent_team_power_from"],s["opponent_team_power_to"]) for s in flight["opponents"]}
            suitable={}
            for stars in range(1,6):
                for unit in (1,2,45):
                    for level in range(1,61):
                        if len(suitable)==len(bands):break
                        party=roster([unit],level,stars)
                        score=defend(party)["power"]
                        for low,high in bands:
                            if power*low<=score*100<=power*high:suitable[(low,high)]=party
            assert suitable.keys()==bands, f"Missing test defenders for {bands-suitable.keys()}"
            for sector in flight["opponents"][1:]:
                low,high=sector["opponent_team_power_from"],sector["opponent_team_power_to"]
                defend(suitable[(low,high)])
                number=sector["opponent_id"]
                assert local("POST",f"/sectors/{number}/opponent")["status"]=="found"
                request_id=uuid.uuid4().hex
                local("POST",f"/sectors/{number}/attempts",{"id":request_id})
                receipt=local("PUT",f"/attempts/{request_id}/result",{"victory":True})
                assert receipt["chestType"]==sector["chest_type_name"] and receipt["experience"]==10
                if number<len(flight["opponents"]):
                    assert not receipt["gold"] and not receipt["finalChestType"]
            assert receipt["gold"]==flight["bonus_gold"]==90000 and receipt["finalChestType"]=="spaceport_silver"
            assert local("PUT",f"/attempts/{request_id}/result",{"victory":True})==receipt
            assert local("POST","/flights/2")["cleared"]==[]
    print("SPACEPORT_HTTP_OK two profiles, legacy defense, pinned squad, verified replay, restart, concurrent requests, 11 wins, final chest and 90000 gold once.")


if __name__ == "__main__":
    run(Path(sys.argv[1]).resolve() if len(sys.argv)>1 else None)
