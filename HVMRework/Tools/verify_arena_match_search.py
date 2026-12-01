"""Check the ordinary arena search, cancel/reconnect and matched players in a private service."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import shutil
import socket
import struct
import tempfile

from verify_campaign_hire import ROOT,create_profile,request,run_isolated,running
from arena_self_test import squad


def check_snapshots(port,db,service):
    with running(port,db,service):
        tokens=[]
        for unit,level in ((1,15),(2,30)):
            token=request(port,"POST","/guests",{"displayName":"Проверка "+str(unit)},status=201)["token"]
            if unit==1:
                guild=request(port,"POST","/guilds",{"name":"Союз проверки"},token,201)
                assert request(port,"GET","/me",token=token)["guildName"]==guild["name"]
            request(port,"PUT","/arena/squad",dict(squad(unit),rulesVersion=8,teamLevel=level),token)
            tokens.append(token)
        for token in tokens:
            queue=request(port,"POST","/arena/unrated-queue",token=token)
        path="/arena/matches/"+queue["matchId"]
        match=request(port,"GET",path,token=tokens[0])
        assert [p["badge"] for p in match["players"]]==[
            {"teamLevel":15,"rating":0,"guildName":"Союз проверки"},{"teamLevel":30,"rating":0}]
        request(port,"POST","/guilds/"+guild["id"]+"/leave",token=tokens[0])
        request(port,"PUT","/arena/squad",dict(squad(1),rulesVersion=8,teamLevel=32),tokens[0])
        assert request(port,"GET",path,token=tokens[0])["players"]==match["players"]
    with running(port,db,service):
        assert request(port,"GET",path,token=tokens[1])["players"]==match["players"]
    legacy=Path(str(db)+".arena.json")
    disk=json.loads(legacy.read_text(encoding="utf-8-sig"))
    for entry in disk["Entries"]:
        entry.pop("PublishedTeamLevel",None)
    for m in disk["Matches"]:
        for p in m["Players"]:
            p.pop("Badge",None)
    legacy.write_text(json.dumps(disk),encoding="utf-8")
    with running(port,db,service):
        old=request(port,"GET",path,token=tokens[0])
        assert all("badge" not in p for p in old["players"])
        assert old["id"]==match["id"] and old["seed"]==match["seed"] and old["events"]==match["events"]
    print("HTTP snapshots: publication, later republication, restart, legacy match OK",flush=True)


def main():
    cli=argparse.ArgumentParser()
    cli.add_argument("--player",type=Path,default=ROOT.parent/"Builds/InterfaceReleaseProof/BattleArena.exe")
    cli.add_argument("--service",type=Path,default=ROOT.parent/"Builds/LocalGuildService/GuildService.dll")
    cli.add_argument("--output",type=Path,required=True)
    cli.add_argument("--width",type=int,choices=[1024,1280],default=1280)
    cli.add_argument("--fixture",type=Path)
    cli.add_argument("--http-only",action="store_true")
    args=cli.parse_args()
    width=args.width
    height=768 if width==1024 else 720
    out=args.output.resolve()/str(width)
    out.mkdir(parents=True,exist_ok=True)
    service=args.service.resolve(strict=True)
    with socket.socket() as sample:
        sample.bind(("127.0.0.1",0))
        port=sample.getsockname()[1]

    def profile(token=None):
        p=create_profile(token)
        if args.fixture:shutil.copyfile(args.fixture,p/"campaign-v1.json")
        return p

    def verify(mode,p,peer_guild=None):
        log=out/(mode+".log")
        flags=["-arena-player-check",mode,"-arena-verification-profile",p.name,"-arena-service-port",str(port),
               "-screen-fullscreen","0","-screen-width",str(width),"-screen-height",str(height),"-force-d3d11","-logFile",str(log)]
        if peer_guild: flags+=["-arena-check-opponent-guild",peer_guild]
        result=run_isolated(args.player.resolve(),flags,"ArenaSearch_"+p.name[:20])
        report=log.read_text("utf-8-sig",errors="replace")
        if result or "ARENA_CHECK_OK "+mode+" " not in report:
            raise RuntimeError(mode+" "+str(result)+" "+next((l for l in report.splitlines() if "ARENA_CHECK_FAIL" in l),str(log)))
        for png in p.glob("arena-*.png"):
            assert struct.unpack(">II",png.read_bytes()[16:24])==(width,height)
            shutil.copyfile(png,out/(mode+"-"+png.name))
        if mode=="arena-unrated-queue":
            from PIL import Image, ImageChops
            one=Image.open(p/"arena-unrated-queued.png").convert("RGB")
            two=Image.open(p/"arena-search-next-frame.png").convert("RGB")
            # Both centers use the original 320-unit game height, even in the letterboxed 4:3 Player.
            scale=min(width/1280,height/720)*720/320
            for offset in (0,170):
                x=round(width/2+offset*scale)
                y=round(height/2-20*scale)
                crop=(x-25,y-25,x+25,y+25)
                assert ImageChops.difference(one.crop(crop),two.crop(crop)).getbbox(),("No visible motion",offset)
        print(mode,p.name,"OK",flush=True)

    with tempfile.TemporaryDirectory() as temp:
        check_snapshots(port,Path(temp)/"compat.json",service)
        if args.http_only:return
        with running(port,Path(temp)/"native.json",service):
            waiting=profile()
            verify("arena-unrated-queue",waiting)
            verify("arena-unrated-cancel",waiting)
            alliance="Крылья Арены"
            left=request(port,"POST","/guests",{"displayName":"Левый отряд"},status=201)["token"]
            request(port,"POST","/guilds",{"name":alliance},left,201)
            with ThreadPoolExecutor(max_workers=2) as pool:
                checks=[pool.submit(verify,"arena-unrated-left",profile(left),"Без альянса"),
                        pool.submit(verify,"arena-unrated-right",profile(),alliance)]
                for check in checks:check.result()


if __name__=="__main__":
    main()
