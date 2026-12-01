"""Exercise every published clone band against real locally registered squads.

Only the offline fixtures below set late expedition progress. All searches,
snapshots, command submissions, receipts and squad powers go through HTTP.
"""
import bisect
import json
import socket
import sys
import tempfile
import uuid
from pathlib import Path

from self_test import request, running
from spaceport_self_test import roster


CATALOG = Path(__file__).resolve().parents[2] / "Assets/BattleArena/Resources/BattleArena/CityEvents.json"


def free_port():
    with socket.socket() as sock:
        sock.bind(("127.0.0.1", 0))
        return sock.getsockname()[1]


def create_guest(port, name):
    return request(port, "POST", "/guests", {"displayName": name}, status=201)


def port_call(port, guest, verb, path, body=None, status=200):
    return request(port, verb, "/spaceport"+path, body, guest["token"], status)


def checkpoint(database, flight, passed):
    # The fixture service has stopped and released its file lease.
    path = Path(str(database) + ".arena.json")
    snapshot = json.loads(path.read_text(encoding="utf-8"))
    run, = snapshot["PortRuns"]
    run.update(Flight=flight, Offset=0, Cleared=passed, Sectors=[])
    path.write_text(json.dumps(snapshot, ensure_ascii=False), encoding="utf-8")


def prepare_player(directory, profile, dll, port):
    """Create an isolated late-game checkpoint for the Development Player check."""
    database = directory / "guilds.json"
    with running(port, database, dll):
        a, b = (create_guest(port, name) for name in ("Полярис", "Вега"))
        party = roster([1],26)
        port_call(port,a,"PUT","/defense",party)
        port_call(port,b,"PUT","/defense",party)
        port_call(port,a,"POST","/flights/1")
    checkpoint(database,15,list(range(1,12)))
    profile.mkdir(parents=True, exist_ok=True)
    with (profile/"guild-guest.key").open("x", encoding="utf-8") as file:
        file.write(a["token"])
    return database,a,b


def run(dll):
    port = free_port()
    flights = json.loads(CATALOG.read_text(encoding="utf-8"))["flights"]
    checked = 0
    with tempfile.TemporaryDirectory(prefix="ba-port-clones-") as temp:
        root = Path(temp)
        with running(port,root/"samples.json",dll):
            probe = create_guest(port,"Наблюдатель")
            squads = {}
            for unit in (1,2,45):
                for level in range(1,110):
                    party = roster([unit],level,team=110)
                    power = port_call(port,probe,"PUT","/defense",party)["power"]
                    squads[power] = party
        scores = sorted(squads)
        for flight in flights:
            clones = [s for s in flight["opponents"] if s["is_clon"]]
            if not clones:
                continue
            bands = [(s["opponent_team_power_from"],s["opponent_team_power_to"]) for s in clones]
            def limits(anchor,band):
                low,high = band
                return (anchor*low//100 if low==high else (anchor*low+99)//100,anchor*high//100)
            def match(anchor, band):
                minimum,maximum=limits(anchor,band)
                index=bisect.bisect_left(scores,minimum)
                return scores[index] if index<len(scores) and scores[index]<=maximum else None
            # Flight 13 has an exact 92% clone. Exercise a fractional target explicitly.
            anchor = next(p for p in scores if (flight["id"]!=13 or p*92%100!=0) and
                          all(match(p,b) is not None for b in bands))
            db = root / ("flight-"+str(flight["id"])+".json")
            with running(port,db,dll):
                a,b = (create_guest(port,name) for name in ("Полярис","Вега"))
                def query(verb,path,body=None,status=200):
                    return port_call(port,a,verb,path,body,status)
                assert query("PUT","/defense",squads[anchor])["power"]==anchor
                assert query("POST","/flights/1")["power"]==anchor
            checkpoint(db,flight["id"],[s["opponent_id"] for s in flight["opponents"] if not s["is_clon"]])
            with running(port,db,dll):
                # The player is free to improve their actual attacking team after launching.
                query("PUT","/defense",roster([1,2,45],120,10,team=120))
                assert query("GET","")["run"]["power"]==anchor
                for sector,band in zip(clones,bands):
                    number=sector["opponent_id"]
                    route=f"/sectors/{number}"
                    absent=query("POST",route+"/opponent") if checked==0 or number==clones[0]["opponent_id"] else None
                    if absent:
                        assert absent["status"]=="clone_source_unavailable" and absent["defender"] is None
                    donor_power=match(anchor,band)
                    requested=squads[donor_power]
                    minimum,maximum=limits(anchor,band)
                    if sector==clones[0]:
                        below=bisect.bisect_left(scores,minimum)-1
                        above=bisect.bisect_right(scores,maximum)
                        for wrong in (scores[i] for i in (below,above) if 0<=i<len(scores)):
                            port_call(port,b,"PUT","/defense",dict(squads[wrong],power=donor_power))
                            assert query("POST",route+"/opponent")["status"]=="clone_source_unavailable"
                    # Claimed client power and provenance are not inputs to matchmaking.
                    published=port_call(port,b,"PUT","/defense",dict(requested,power=9000000,cloneSource={"sourceGuestId":"invented"}))
                    result=query("POST",route+"/opponent")
                    assert result["status"]=="found"
                    assert (result["minimumPower"],result["maximumPower"])==(minimum,maximum)
                    defender=result["defender"]
                    copy=defender["cloneSource"]
                    assert defender["power"]==published["power"]==donor_power
                    assert copy=={"sourceGuestId":b["profile"]["id"],"sourceDisplayName":"Вега","hpMod":sector["hp_mod"],"pdMod":sector["pd_mod"]}
                    assert defender["player"]["guestId"] not in (a["profile"]["id"],copy["sourceGuestId"])
                    assert defender["player"]["heroes"]==published["player"]["heroes"] and defender["player"]["displayName"]=="Клон отряда «Вега»"
                    # Republishing a different squad cannot alter the pinned copy.
                    port_call(port,b,"PUT","/defense",roster([45],1))
                    assert query("POST",route+"/opponent")==result
                    key=uuid.uuid4().hex
                    ticket=query("POST",route+"/attempts",{"id":key})
                    assert ticket["defender"]==defender
                    win=query("PUT",f"/attempts/{key}/result",{"victory":True})
                    assert win["victory"] and win["experience"]==40 and win["chestType"]==sector["chest_type_name"]
                    assert query("PUT",f"/attempts/{key}/result",{"victory":True})==win
                    checked+=1
            with running(port,db,dll):
                state=query("GET","")
                assert len(state["receipts"])==len(clones) and len(state["run"]["cleared"])==len(flight["opponents"])
                assert state["receipts"][-1]["gold"]==flight["bonus_gold"] and state["pending"] is None
                assert {s["defender"]["player"]["guestId"] for s in state["run"]["sectors"]}=={
                    f"port-clone/{a['profile']['id']}/{flight['id']}/{s['opponent_id']}/{state['run']['seed']}" for s in clones}
        # Lose the service connection after an attempt has started against a pinned clone.
        folder=root/"restart";folder.mkdir()
        db,a,b=prepare_player(folder,folder/"profile",dll,port)
        with running(port,db,dll):
            port_call(port,a,"PUT","/defense",roster([1,2,45],30,3))
            saved=port_call(port,a,"POST","/sectors/12/opponent")["defender"]
            key=uuid.uuid4().hex
            pending=port_call(port,a,"POST","/sectors/12/attempts",{"id":key})
            port_call(port,b,"PUT","/defense",roster([45],30,5))
        with running(port,db,dll):
            assert port_call(port,a,"GET","")["pending"]==pending
            assert port_call(port,a,"POST","/sectors/12/opponent")["defender"]==saved
            assert port_call(port,a,"POST","/sectors/12/attempts",{"id":key})==pending
            receipt=port_call(port,a,"PUT",f"/attempts/{key}/result",{"victory":True})
        with running(port,db,dll):
            assert port_call(port,a,"PUT",f"/attempts/{key}/result",{"victory":True})==receipt
            assert port_call(port,a,"GET","")["receipts"]==[receipt]
    assert checked==56
    print("SPACEPORT_CLONES_OK 56 sectors, 7 late-flight checkpoints, 2 profiles per flight, verified victories, frozen snapshots, modifier tags and restart.")


if __name__=="__main__":
    run(Path(sys.argv[1]).resolve())
