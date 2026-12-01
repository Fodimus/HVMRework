"""Exercise empty, active, late-join and earned-reward guild event views in Unity."""
import argparse
from functools import partial
import os
from pathlib import Path
import shutil
import socket
import tempfile
import time
from unittest.mock import patch

from verify_campaign_hire import ROOT, create_profile, request, run_isolated, running
from verify_hydra_ranking import stage_round


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--player",type=Path,default=ROOT.parent/"Builds/InterfaceReleaseProof/BattleArena.exe")
    parser.add_argument("--service",type=Path,default=ROOT.parent/"Builds/LocalGuildService/GuildService.exe")
    parser.add_argument("--out",type=Path,required=True)
    parser.add_argument("--width",type=int,default=1280)
    parser.add_argument("--height",type=int,default=720)
    args=parser.parse_args()
    out=args.out.resolve()
    out.mkdir(parents=True,exist_ok=True)
    player=args.player.resolve(strict=True)
    service=args.service.resolve(strict=True)
    profiles={}
    with socket.socket() as address:
        address.bind(("127.0.0.1",0))
        port=address.getsockname()[1]
    def visit(token,phase):
        if token not in profiles:
            profiles[token]=create_profile(token)
        profile=profiles[token]
        mode="hydra-ranking-events-"+phase
        log=out/(phase+".log")
        arguments=["-arena-player-check",mode,"-arena-verification-profile",profile.name,"-arena-service-port",str(port),
            "-screen-fullscreen","0","-screen-width",str(args.width),"-screen-height",str(args.height),
            "-force-d3d11","-logFile",str(log)]
        rc=run_isolated(player,arguments,"GuildEvent_"+profile.name[:18])
        result=log.read_text("utf-8-sig",errors="replace")
        if rc or "ARENA_CHECK_OK "+mode+" " not in result:
            raise RuntimeError(next((line for line in result.splitlines() if "ARENA_CHECK_FAIL" in line),"Missing receipt")+" / "+str(log))
        for image in profile.glob("guild-events-*.png"):
            shutil.copy2(image,out/image.name)
        print(phase,"OK",flush=True)

    with tempfile.TemporaryDirectory() as directory:
        clock=Path(directory)/"clock"
        clock.write_text(str(int(time.time())))
        with (out/"guild-service.log").open("w",encoding="utf-8") as log, patch.dict(os.environ,{"HYDRA_TEST_CLOCK_FILE":str(clock)}), running(port,Path(directory)/"data.json",service,log):
            # On busy build hosts, storage writes immediately following Player shutdown can take several seconds.
            service_request=partial(request,timeout=30)
            leader,end=stage_round(port,before_start=lambda token:visit(token,"idle"),reserve_chest=True,request_fn=service_request)
            standings=service_request(port,"GET","/hydra",token=leader)["rankings"]
            guild=next(row["guildId"] for row in standings if row["souls"]==0)
            late=service_request(port,"POST","/guests",{"displayName":"Вера"},status=201)["token"]
            service_request(port,"POST","/guilds/"+guild+"/join",{},late)
            visit(late,"late")
            visit(leader,"active")
            clock.write_text(str(end+1))
            visit(leader,"finished")


if __name__=="__main__":
    main()
