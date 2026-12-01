"""Exercise the Hydra scoreboard, contribution list and exactly-once chest in real Players."""
import argparse
import os
from pathlib import Path
import shutil
import socket
import tempfile
import time
import uuid
from unittest.mock import patch

from verify_campaign_hire import ROOT, create_profile, request, run_isolated, running


def stage_round(port, *, before_start=None, reserve_chest=False, request_fn=request):
    def guest(name):
        return request_fn(port,"POST","/guests",{"displayName":name},status=201)["token"]

    def post(token, path, body=None, status=200):
        return request_fn(port,"POST",path,body,token,status)

    leader, member, rival = (guest(n) for n in ("Ирина","Никита","Лада"))
    guild = post(leader,"/guilds",{"name":"Северный ветер","badgeBackground":23,"badgeEmblem":9},201)
    post(member,"/guilds/"+guild["id"]+"/join",{})
    post(rival,"/guilds",{"name":"Вечерний свет","badgeBackground":8,"badgeEmblem":4},201)
    if before_start:
        before_start(leader)
    heroes=[dict(unitId=1,level=40,stars=3,rank=4,equipment=[],skills=[])]
    if reserve_chest:
        heroes.append(dict(heroes[0],unitId=2))
    for token in (leader, member, rival):
        request_fn(port,"PUT","/hydra/roster",{"teamLevel":50,"heroes":heroes},token)
    event = post(leader,"/hydra/start",{})["eventId"]
    for token in (leader,rival):
        request_fn(port,"PUT","/arena/squad",{"heroes":heroes},token)
    def earn_arena_chest():
        post(leader,"/arena/queue")
        match=post(rival,"/arena/queue")["matchId"]
        base="/arena/matches/"+match
        for token in (leader,rival):
            post(token,base+"/commands",{"turn":1,"action":"advance","unitId":0})
        for token in (leader,rival):
            post(token,base+"/result",{"turn":1,"winnerSeat":0,"stateHash":"a"*64})
        return match
    match=earn_arena_chest()
    post(leader,"/hydra/arena-chests/open",{"eventId":event,"matchId":match})
    attempt=post(leader,"/hydra/attempts",{"eventId":event,"requestId":uuid.uuid4().hex,"heroIds":[1]})
    final=post(leader,"/hydra/attempts/result",{"eventId":event,"attemptId":attempt["active"]["id"],"damage":60000})
    assert final["souls"]==1 and final["rankings"][0]["badgeEmblem"]==9
    if reserve_chest:
        earn_arena_chest()
    return leader, final["closesAtUnixSeconds"]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--player",type=Path,default=ROOT.parent/"Builds/InterfaceReleaseProof/BattleArena.exe")
    parser.add_argument("--service",type=Path,default=ROOT.parent/"Builds/LocalGuildService/GuildService.exe")
    parser.add_argument("--out",type=Path)
    parser.add_argument("--width",type=int,default=1280)
    parser.add_argument("--height",type=int,default=720)
    args=parser.parse_args()
    out=args.out.resolve() if args.out else Path(tempfile.mkdtemp(prefix="hydra-ranking-"))
    out.mkdir(parents=True,exist_ok=True)
    player,service=args.player.resolve(strict=True),args.service.resolve(strict=True)
    with socket.socket() as probe:
        probe.bind(("127.0.0.1",0))
        port=probe.getsockname()[1]
    with tempfile.TemporaryDirectory() as directory:
        state=Path(directory)/"state.json"
        clock=Path(directory)/"clock"
        clock.write_text(str(int(time.time())))
        with patch.dict(os.environ,{"HYDRA_TEST_CLOCK_FILE":str(clock)}), running(port,state,service):
            leader,close_time=stage_round(port)
            clock.write_text(str(close_time-240))
            profile=create_profile(leader)
            print("Hydra verification profile",profile.name,"evidence",out,flush=True)
            for i, mode in enumerate(("hydra-ranking","hydra-ranking-reopen","hydra-ranking-reopen")):
                if i==1: clock.write_text(str(close_time+1))
                log=out/f"{i+1}-{mode}.log"
                cli=["-arena-player-check",mode,"-arena-verification-profile",profile.name,"-arena-service-port",str(port),
                     "-screen-fullscreen","0","-screen-width",str(args.width),"-screen-height",str(args.height),
                     "-force-d3d11","-logFile",str(log)]
                rc=run_isolated(player,cli,"Hydra_"+profile.name[:18])
                text=log.read_text("utf-8-sig",errors="replace")
                if rc or "ARENA_CHECK_OK "+mode+" " not in text:
                    error=next((line for line in text.splitlines() if "ARENA_CHECK_FAIL" in line),"Missing completion")
                    raise RuntimeError(f"{mode}: {error}. See {log}")
                for shot in profile.glob("hydra-ranking-*.png"):
                    shutil.copy2(shot,out/shot.name)
                print(i+1,mode,"OK",flush=True)


if __name__=="__main__":
    main()
