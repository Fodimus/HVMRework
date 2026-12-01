"""Exercise soul accumulation, two independent reservations, retries and the local 09:00 refill via HTTP."""
import copy
import json
import os
import socket
import sys
import tempfile
import uuid
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from unittest.mock import patch

from self_test import request, running


def squads():
    def hero(unit, level, stars, rank, equipment, skills):
        return dict(unitId=unit, level=level, stars=stars, rank=rank, equipment=equipment,
                    skills=[dict(skillId=unit*10+i, level=41) for i in skills])
    left = [hero(i, 8, 1, 1, [], []) for i in (3, 5, 21, 33, 1)]
    gear = [[310,319,246,182,197,247], [305,312,243,259,180,203], [309,295,246,208,118,247],
            [319,313,261,221,197,247], [309,260,254,223,209,247]]
    right = [hero(i,130,7,7,g, [0,3,2,4] if i==1 else [0,2,3,4]) for i,g in zip((3,5,21,4,1),gear)]
    companion = dict(unitId=5103, level=110, rank=7, stars=3, equippedMask=0,
                     primaryLevel=1,supportLevel=1,thirdLevel=21,auraLevel=41)
    return [dict(heroes=left,rulesVersion=27),dict(heroes=right,rulesVersion=27,companion=companion)]


def run(dll=None):
    # Both original Windows Players confirmed this deterministic eight-turn transcript.
    report = dict(turn=8,winnerSeat=1,stateHash="b4410646cfbc0b8c18193649e50221ec84ce053c28346575161a3cc98ce311ae")
    with socket.socket() as sock:
        sock.bind(("127.0.0.1",0))
        port=sock.getsockname()[1]
    with tempfile.TemporaryDirectory() as out:
        db=Path(out)/"state.json"
        clock=Path(out)/"clock.txt"
        now=1800000000
        clock.write_text(str(now),"ascii")
        with patch.dict(os.environ,ARENA_TEST_CLOCK_FILE=str(clock)):
            with running(port,db,dll):
                guests=[request(port,"POST","/guests",{"displayName":name},status=201) for name in ("Левый","Правый")]
                def call(i,method,path,body=None,status=200):
                    return request(port,method,path,body,guests[i]["token"],status)
                for i,squad in enumerate(squads()):
                    call(i,"PUT","/arena/squad",squad)
                    call(i,"POST","/arena/ranked-queue")
            snapshot=Path(str(db)+".arena.json")
            data=json.loads(snapshot.read_text("utf8"))
            template=data["Matches"][0]
            template["Seed"]=228523968
            template["Events"]=[dict(Seq=2*t+s-1,Turn=t,Seat=s,Action="advance",UnitId=0)
                                for t in range(1,9) for s in range(2)]
            def make_match():
                match=copy.deepcopy(template)
                match["Id"]=uuid.uuid4().hex
                return match
            # One completed pre-migration match and independent in-flight matches with the recorded seed.
            legacy=make_match()
            legacy.update(Status="finished",WinnerSeat=1,Reason="consensus",FinishedAtUnixSeconds=now-5,
                          Reports=[dict(Turn=8,WinnerSeat=1,StateHash=report["stateHash"])]*2)
            active=[make_match() for _ in range(18)]
            data["Matches"]=[legacy,*active]
            data.pop("SoulHistoryRestored",None)
            snapshot.write_text(json.dumps(data),"utf8")
            def soul(i=1):
                return call(i,"GET","/arena/chests")["souls"]
            def finish(n, outcome=report):
                path="/arena/matches/"+active[n]["Id"]+"/result"
                call(0,"POST",path,outcome)
                confirmed=call(1,"POST",path,outcome)
                assert confirmed["status"]=="finished"
                assert call(1,"POST",path,outcome)==confirmed
            def reserve(sequence,status=200):
                return call(1,"POST",f"/arena/soul-chests/{sequence}/reserve",dict(utcOffsetMinutes=300),status)
            with running(port,db,dll):
                assert soul()["progress"]==5 and soul(0)["progress"]==0
                reserve(1,409)
                finish(0,dict(report,stateHash="0"*64))
                assert soul()["progress"]==5
                for n in range(1,7):
                    finish(n)
                assert soul()["progress"]==35
                finish(7)
                assert soul()["progress"]==40
                for n in range(8,15):
                    finish(n)
                assert soul()["progress"]==70 and soul()["available"]==2
                with ThreadPoolExecutor(2) as executor:
                    twins=list(executor.map(reserve,[1,1]))
                assert twins[0]==twins[1] and twins[0]["souls"]["progress"]==35
                second=reserve(2)
                assert reserve(1)==second and reserve(2)==second
                assert not second["claims"] and [r["chestType"] for r in second["souls"]["reserved"]]==[18,18]
                assert [r["level"] for r in second["souls"]["reserved"]]==[1,1]
                reset=second["souls"]["nextAtUnixSeconds"]
                assert (reset+5*3600)%86400==9*3600 and now<reset<=now+86400
                assert second["souls"]["available"]==0 and second["souls"]["progress"]==0
                finish(15)
                assert soul()==second["souls"]
                reserve(3,409)
            with running(port,db,dll):
                assert soul()==second["souls"]
                clock.write_text(str(reset-1),"ascii")
                assert soul()["available"]==0
                clock.write_text(str(reset),"ascii")
                assert soul()["available"]==1
                finish(16)
                assert soul()["progress"]==5 and soul()["available"]==1
                clock.write_text(str(reset+86400),"ascii")
                assert soul()["available"]==2
                finish(17)
                assert soul()["progress"]==10 and soul()["available"]==2 and len(soul()["reserved"])==2
                assert soul(0)["progress"]==0 and not soul(0)["reserved"]
    print("SOUL_CHEST_OK real replay, legacy history, post-threshold progress, cap, concurrent reservations, restart, local 09:00 and next battle")


if __name__=="__main__":
    run(Path(sys.argv[1]).resolve() if len(sys.argv)>1 else None)
