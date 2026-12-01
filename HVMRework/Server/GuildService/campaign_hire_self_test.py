"""Real HTTP checks for two-player campaign hire, mail, game-day reset and recovery."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import socket
import tempfile
from unittest.mock import patch
import uuid
from self_test import request, running


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--service", type=Path)
    path=parser.parse_args().service
    service=path.resolve(strict=True) if path else None
    with socket.socket() as listener:
        listener.bind(("127.0.0.1", 0))
        port=listener.getsockname()[1]
    with tempfile.TemporaryDirectory(prefix="campaign-hire-") as temp:
        db=Path(temp)/"state.json"
        clock=Path(temp)/"clock"
        # One second before the configured game day at 03:00 UTC.
        boundary=11*86400+3*3600
        def tick(value): clock.write_text(str(value))
        def call(method,route,token=None,payload=None,status=200):
            return request(port,method,route,payload,token,status)
        def new_id(): return uuid.uuid4().hex
        def posting(unit,slot,level=12,rank=1):
            return {"requestId":new_id(),"slot":slot,"hero":{"unitId":unit,"level":level,"stars":2,"rank":rank,
                "equipment":[102],"skills":[{"skillId":10,"level":2}]}}
        env={"GUILD_TEST_CLOCK_FILE":str(clock),"CampaignMercenary__PriceBase":"25","CampaignMercenary__PriceMultiplier":"0.25",
             "CampaignMercenary__OwnerShare":"0.25","CampaignMercenary__DayResetHourUtc":"3"}
        tick(boundary-1)
        with patch.dict(os.environ,env):
            with running(port,db,service):
                users=[call("POST","/guests",payload={"displayName":name},status=201) for name in ["Владелец","Наниматель","Вне альянса"]]
                owner,renter,other=[u["token"] for u in users]
                guild=call("POST","/guilds",owner,{"name":"Хранители"},201)["id"]
                route="/guilds/"+guild
                camp=route+"/mercenaries"
                offers=camp+"/campaign?teamLevel=10"
                call("POST",route+"/join",renter,{})
                first=call("POST",camp,owner,posting(1,1))["id"]
                second=call("POST",camp,owner,posting(2,2,80,6))["id"]
            old=json.loads(db.read_bytes())
            old.pop("CampaignHires",None)
            db.write_text(json.dumps(old),encoding="utf8")
            with patch.dict(os.environ,{"CampaignMercenary__HireLevelDifference":"2"}), running(port,db,service):
                choices=call("GET",offers,renter)["offers"]
                low=next(x for x in choices if x["postingId"]==first)
                high=next(x for x in choices if x["postingId"]==second)
                assert low["available"] and not high["available"]
                rejected={"requestId":new_id(),"teamLevel":10,"expectedPrice":high["price"]}
                assert call("POST",camp+"/"+second+"/campaign",renter,rejected,409)["code"]=="hire_team_level"
            with running(port,db,service):
                assert call("GET",offers,other,status=403)["code"]=="hire_members_only"
                assert call("GET",offers,owner)["offers"]==[]
                menu=call("GET",offers,renter)
                assert menu["nextResetAt"]==boundary and len(menu["offers"])==2
                one,two=[next(x for x in menu["offers"] if x["postingId"]==id) for id in (first,second)]
                assert one["available"] and one["hero"]["level"]==12 and one["power"]>0
                assert two["available"] and two["hero"]["level"]==15 and two["hero"]["rank"]<6 and two["power"]<two["originalPower"]
                assert one["price"]==int(25+one["originalPower"]*.25+.5) and one["ownerGold"]==one["price"]//4
                def hire_url(id): return camp+"/"+id+"/campaign"
                order={"requestId":new_id(),"teamLevel":10,"expectedPrice":one["price"]}
                assert call("POST",hire_url(first),renter,{**order,"expectedPrice":0},409)["code"]=="hire_price_changed"
                assert call("POST",hire_url(first),owner,order,409)["code"]=="hire_own_posting"
                assert call("POST",hire_url(first),renter,{**order,"teamLevel":9},409)["code"]=="hire_team_level"
                with ThreadPoolExecutor(max_workers=4) as jobs:
                    receipts=list(jobs.map(lambda _:call("POST",hire_url(first),renter,order),range(4)))
                receipt=receipts[0]
                assert receipts==[receipt]*4 and receipt["renterId"]==users[1]["profile"]["id"] and receipt["guildId"]==guild
                assert receipt["hero"]==one["hero"] and receipt["price"]==one["price"] and receipt["ownerGold"]==one["ownerGold"]
                assert call("POST",hire_url(second),renter,order,409)["code"]=="hire_request_conflict"
                order2={"requestId":new_id(),"teamLevel":10,"expectedPrice":two["price"]}
                assert call("POST",hire_url(second),renter,order2,409)["code"]=="hire_owner_daily"
                assert all(not o["available"] for o in call("GET",offers,renter)["offers"])
                inbox="/me/mercenary-rewards"
                claim=inbox+"/"+order["requestId"]+"/claim"
                assert call("GET",inbox,renter)["rewards"]==[]
                assert call("POST",claim,other,{},404)["code"]=="hire_mail_missing"
                reward=call("GET",inbox,owner)["rewards"][0]
                assert reward["gold"]==receipt["ownerGold"] and reward["unitId"]==1 and reward["claimedAt"]==0
                tick(boundary)
                assert all(o["available"] for o in call("GET",offers,renter)["offers"])
                receipt2=call("POST",hire_url(second),renter,order2)
                assert receipt2["hero"]==two["hero"] and receipt2["power"]==two["power"]
                with ThreadPoolExecutor(max_workers=3) as jobs:
                    claims=list(jobs.map(lambda _:call("POST",claim,owner,{}),range(3)))
                assert claims==[claims[0]]*3 and claims[0]["claimedAt"]==boundary
                tick(boundary+1800)
                call("POST",camp+"/"+first+"/recall",owner,{})
                assert call("POST",hire_url(first),renter,{**order,"requestId":new_id()},409)["code"]=="hire_post_unavailable"
                tick(boundary+86400)
                assert call("POST",hire_url(second),renter,{**order2,"requestId":new_id()},409)["code"]=="hire_post_unavailable"
                call("POST",route+"/leave",renter,{})
                call("POST",route+"/leave",owner,{})
            with running(port,db,service):
                # Retry succeeds after both accounts left, the listing expired and the server restarted.
                assert call("POST",hire_url(first),renter,order)==receipt
                assert call("POST",hire_url(second),renter,order2)==receipt2
                assert call("POST",hire_url(first),other,order,409)["code"]=="hire_request_conflict"
                tick(boundary+3*86400)
                assert call("POST",inbox+"/"+order2["requestId"]+"/claim",owner,{},410)["code"]=="hire_mail_expired"
                assert call("POST",claim,owner,{})==claims[0]
                assert call("GET",inbox,owner)["rewards"]==[claims[0]]
    print("PASS campaign hire: foreign active postings, downscale, configured quote, price protection, owner limit and UTC reset,"
          " concurrent hire/claim, durable snapshots, membership, recall, expiry, mailbox and lost-reply recovery")


if __name__=="__main__":
    main()
