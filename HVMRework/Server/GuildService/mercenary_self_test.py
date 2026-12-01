"""Exercise two authenticated camp rosters, posting retries, withdrawal and service time on loopback."""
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
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--service",type=Path)
    service=parser.parse_args().service
    if service: service=service.resolve(strict=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1",0))
        port=probe.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="guild-mercenary-") as temp:
        data=Path(temp)/"state.json"
        clock=Path(temp)/"clock"
        zero=1000000
        def tick(seconds): clock.write_text(str(zero+seconds))
        def call(method,path,body=None,token=None,status=200):
            return request(port,method,path,body,token,status)
        tick(0)
        with patch.dict(os.environ,{"GUILD_TEST_CLOCK_FILE":str(clock)}):
            with running(port,data,service):
                a,b,out=[call("POST","/guests",{"displayName":n},status=201)["token"] for n in ["Глава","Соратник","Другой"]]
                guild=call("POST","/guilds",{"name":"Смотрители"},a,201)["id"]
                base="/guilds/"+guild
                camp=base+"/mercenaries"
                call("POST",base+"/join",{},b)
            old=json.loads(data.read_bytes())
            old.pop("Mercenaries",None)
            data.write_text(json.dumps(old),encoding="utf8")
            def unit(id,slot=1):
                return {"requestId":uuid.uuid4().hex,"slot":slot,"hero":{"unitId":id,"level":4,"rank":2,"stars":3,
                    "equipment":[102],"skills":[{"skillId":1,"level":2}]}}
            with running(port,data,service):
                assert call("GET",camp,token=out,status=403)["code"]=="camp_members_only"
                assert call("GET",camp,token=a)["posts"]==[]
                first=unit(1)
                with ThreadPoolExecutor(max_workers=3) as pool:
                    replies=list(pool.map(lambda _:call("POST",camp,first,a),range(3)))
                assert replies==[replies[0]]*3
                mine=replies[0]["id"]
                assert call("POST",camp,{**first,"hero":unit(2)["hero"]},a,409)["code"]=="camp_conflict"
                assert call("POST",camp,unit(1,2),a,409)["code"]=="camp_occupied"
                assert call("POST",camp,unit(2,1),a,409)["code"]=="camp_occupied"
                assert call("POST",camp,unit(2,3),a,400)["code"]=="camp_bad_post"
                assert call("POST",camp,unit(9999999,2),a,400)["code"]=="camp_unknown_hero"
                high=unit(45)
                high["hero"]["level"]=23
                peer=call("POST",camp,high,b)
                posts=call("GET",camp,token=b)["posts"]
                assert {p["ownerName"] for p in posts}=={"Глава","Соратник"} and len(posts)==2
                snapshot=next(p for p in posts if p["id"]==mine)["hero"]
                assert snapshot["unitId"]==1 and snapshot["equipment"]==[102] and snapshot["skills"][0]["level"]==2
                catalog=call("GET",camp+"?teamLevel=10",token=a)["offers"]
                assert [o["postingId"] for o in catalog]==[peer["id"],mine]
                assert [o["hero"]["level"] for o in catalog]==[15,4] and not catalog[1]["available"]
                hire=call("GET",camp+"/campaign?teamLevel=10",token=a)["offers"]
                assert catalog[0]==hire[0] and catalog[0]["originalPower"]>catalog[0]["power"]>0
                assert catalog[0]["price"]>0 and call("GET",camp+"?teamLevel=0",token=a,status=400)["code"]=="hire_bad_level"
                recall=camp+"/"+mine+"/recall"
                assert call("POST",recall,{},b,404)["code"]=="camp_post_missing"
                tick(1799)
                assert call("POST",recall,{},a,409)["code"]=="camp_protected"
            with running(port,data,service):
                tick(1800)
                leave=call("POST",recall,{},a)
                assert leave["earnedHours"]==0 and call("POST",recall,{},a)==leave
                assert call("POST",camp,first,a)["endedAt"]==leave["endedAt"]
                assert [p["id"] for p in call("GET",camp,token=a)["posts"]]==[peer["id"]]
                tick(86400)
                assert call("GET",camp,token=a)["posts"]==[]
                assert len(call("GET",camp,token=b)["posts"])==1
                assert call("GET",camp+"?teamLevel=10",token=b)["offers"]==[]
                tick(90000)
                receipt=call("POST",camp+"/"+peer["id"]+"/recall",{},b)
                assert receipt["earnedHours"]==24
                assert call("GET",camp,token=b)["ownHistory"][0]["id"]==peer["id"]
                assert call("GET",camp,token=a)["ownHistory"]==[]
                later=call("POST",camp,unit(45),b)
                tick(93600)
                call("POST",base+"/leave",{},b)
                assert call("GET",camp,token=a)["posts"]==[]
                call("POST",base+"/join",{},b)
                assert call("GET",camp,token=b)["ownHistory"][0]["id"]==later["id"]
    print("PASS: legacy save, authentic two-player camp, slots, level/equipment/skill snapshot, guest isolation,"
          " concurrent retry, early recall, restart, expiry, capped duty hours, owner history and leaving alliance")


if __name__=="__main__":
    main()
