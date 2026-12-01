"""Verify each Arena chest slot against a private service and, optionally, the Windows Player."""
import argparse
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from http.client import HTTPConnection
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import json
import math
import os
from pathlib import Path
import shutil
import socket
import struct
import tempfile
from threading import Thread
import time
import uuid
from unittest.mock import patch

from verify_campaign_hire import ROOT, create_profile, request, run_isolated, running
from arena_self_test import squad


def guest(port, name, unit):
    token=request(port,"POST","/guests",{"displayName":name},status=201)["token"]
    request(port,"PUT","/arena/squad",dict(squad(unit),rulesVersion=8),token)
    return token


def award(port, winner, peer):
    queue="/arena/chest-queue"
    request(port,"POST",queue,token=winner)
    match=request(port,"POST",queue,token=peer)["matchId"]
    path="/arena/matches/"+match
    for token in (winner,peer):
        request(port,"POST",path+"/commands",{"turn":1,"action":"advance","unitId":0},token)
    for token in (winner,peer):
        result=request(port,"POST",path+"/result",{"turn":1,"winnerSeat":0,"stateHash":"f"*64},token)
    assert result["prizeChestAwarded"]
    return match


def http_checks(port,clock,now):
    first=guest(port,"Север",1)
    second=guest(port,"Юг",2)
    a,b=(award(port,first,second) for _ in range(2))
    base="/arena/chests/"
    order={"order":uuid.uuid4().hex,"maxGems":28}
    assert request(port,"POST",base+a+"/rush",order,first,409)["code"]=="chest_start_available"
    request(port,"POST",base+a+"/start",token=first)
    assert request(port,"POST",base+b+"/rush",order,second,404)["code"]=="chest_missing"
    assert request(port,"POST",base+a+"/rush",dict(order,maxGems=1),first,409)["code"]=="chest_quote_expired"
    clock.write_text(str(now+1800))
    with ThreadPoolExecutor(max_workers=2) as pool:
        responses=list(pool.map(lambda _:request(port,"POST",base+a+"/rush",order,first),range(2)))
    assert responses[0]==responses[1]
    claim=responses[0]["claims"][0]
    assert claim["gemsSpent"]==math.ceil(.07*1800**.73) and claim["rushOrder"]==order["order"]
    assert request(port,"POST",base+b+"/rush",order,first,409)["code"]=="chest_quote_invalid"
    request(port,"POST",base+b+"/start",token=first)
    clock.write_text(str(now+5402))
    finished=request(port,"POST",base+b+"/rush",dict(order,order=uuid.uuid4().hex),first)
    assert len(finished["claims"])==2 and finished["claims"][1]["gemsSpent"]==0
    replay=request(port,"POST",base+b+"/claim",token=first)
    assert finished==replay
    print("HTTP: repeated concurrent rush, shorter wait, expired quote, wrong owner, ready chest and order reuse passed.",flush=True)
    return first,finished


@contextmanager
def capture_pending_save(service_port,profile,checkpoint):
    """Capture the private client's real reservation after the service commits but before the reply arrives."""
    class Forward(BaseHTTPRequestHandler):
        def forward(self):
            body=self.rfile.read(int(self.headers.get("Content-Length",0)))
            upstream=HTTPConnection("127.0.0.1",service_port,timeout=10)
            try:
                headers={k:self.headers[k] for k in ("Content-Type","Authorization") if self.headers.get(k)}
                upstream.request(self.command,self.path,body=body,headers=headers)
                response=upstream.getresponse()
                data=response.read()
                if self.command=="POST" and self.path.endswith("/rush") and response.status==200:
                    saved=(profile/"campaign-v1.json").read_bytes()
                    payment=json.loads(saved.decode("utf-8-sig"))["arenaChestPayment"]
                    assert payment["order"]==json.loads(body)["order"] and payment["reserved"]>0
                    checkpoint.write_bytes(saved)
                self.send_response(response.status)
                self.send_header("Content-Type","application/json")
                self.send_header("Content-Length",str(len(data)))
                self.end_headers()
                self.wfile.write(data)
            finally:upstream.close()
        do_GET=do_POST=do_PUT=do_DELETE=forward
        def log_message(self,*args):pass

    with ThreadingHTTPServer(("127.0.0.1",0),Forward) as bridge:
        thread=Thread(target=bridge.serve_forever,daemon=True)
        thread.start()
        try:yield bridge.server_port
        finally:
            bridge.shutdown()
            thread.join()


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--http-only",action="store_true")
    parser.add_argument("--recover",action="store_true",help="Restart at a real interrupted payment save and verify reconciliation")
    parser.add_argument("--rush-only",action="store_true",help="Run only the paid-activation Player sequence")
    parser.add_argument("--player",type=Path,default=ROOT.parent/"Builds/InterfaceReleaseProof/BattleArena.exe")
    parser.add_argument("--service",type=Path,default=ROOT.parent/"Builds/LocalGuildService/GuildService.exe")
    parser.add_argument("--out",type=Path)
    parser.add_argument("--width",type=int,default=1280)
    parser.add_argument("--height",type=int,default=720)
    args=parser.parse_args()
    out=(args.out or Path(tempfile.mkdtemp(prefix="arena-dock-"))).resolve()
    out.mkdir(parents=True,exist_ok=True)
    service=args.service.resolve(strict=True)
    player=None if args.http_only else args.player.resolve(strict=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1",0))
        port=probe.getsockname()[1]

    def verify(mode,profile,endpoint=None,suffix=""):
        log=out/(mode+suffix+".log")
        flags=["-arena-player-check",mode,"-arena-verification-profile",profile.name,"-arena-service-port",str(endpoint or port),
               "-screen-fullscreen","0","-screen-width",str(args.width),"-screen-height",str(args.height),
               "-force-d3d11","-logFile",str(log)]
        rc=run_isolated(player,flags,"ArenaDock_"+profile.name[:20])
        report=log.read_text("utf-8-sig",errors="replace")
        if rc or "ARENA_CHECK_OK "+mode+" " not in report:
            raise RuntimeError(f"{mode} {rc}: "+next((x for x in report.splitlines() if "ARENA_CHECK_FAIL" in x),str(log)))
        for image in profile.glob("league-chest-*.png"):
            with image.open("rb") as frame:
                header=frame.read(24)
            assert header.startswith(b"\x89PNG\r\n\x1a\n") and header[12:16]==b"IHDR", image
            size=struct.unpack(">II",header[16:24])
            assert size==(args.width,args.height), f"{image.name}: expected {args.width}x{args.height}, captured {size}"
            shutil.copy2(image,out/image.name)
        print(profile.name,mode,"OK",flush=True)

    print("Evidence",out,flush=True)
    with tempfile.TemporaryDirectory() as state:
        db=Path(state)/"service.json"
        clock=Path(state)/"now.txt"
        now=int(time.time());clock.write_text(str(now))
        with patch.dict(os.environ,{"ARENA_TEST_CLOCK_FILE":str(clock)}):
            with running(port,db,service):
                owner,prior=http_checks(port,clock,now)
            with running(port,db,service):
                assert request(port,"GET","/arena/chests",token=owner)["claims"]==prior["claims"]
                if args.http_only:return
                if not args.rush_only:
                    a,b=guest(port,"Гроза",1),guest(port,"Стрела",2)
                    award(port,a,b)
                    winner,peer=create_profile(a),create_profile(b)
                    verify("arena-chest-peer",peer)
                    verify("arena-chest-start",winner)
            clock.write_text(str(now+5402+3601))
            with running(port,db,service):
                if not args.rush_only:
                    verify("arena-chest-claim",winner)
                    verify("arena-chest-restore",winner)
                c,d=guest(port,"Рассвет",1),guest(port,"Закат",2)
                award(port,c,d);award(port,c,d)
                rushed=create_profile(c)
                snap=Path(state)/"pending-payment.json"
                if args.recover:
                    with capture_pending_save(port,rushed,snap) as endpoint:
                        verify("arena-chest-rush",rushed,endpoint)
                else:verify("arena-chest-rush",rushed)
                verify("arena-chest-rush-restore",rushed)
                if args.recover:
                    (rushed/"campaign-v1.json").write_bytes(snap.read_bytes())
                    verify("arena-chest-rush-restore",rushed,suffix="-interrupted")


if __name__=="__main__":
    main()
