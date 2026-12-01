"""Play and reopen a two-guest Windows arena match for the selected combat family on an isolated service."""
import argparse
import json
import os
from pathlib import Path
import socket
import subprocess
import time
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen
from uuid import uuid4


PROJECT = Path(__file__).resolve().parents[2]
RESOURCES = PROJECT / "Assets/BattleArena/Resources/BattleArena"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def write(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2), encoding="utf-8")


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def fixture(destination, side, version, family="spells-v22"):
    # The campaign setup supplies the five training prerequisites. The live guests,
    # squad registration, queue, commands, settlements and histories start empty.
    templates = {h["UnitId"]: h for h in read(RESOURCES / "ItemsCatalog.json")["Heroes"]}
    definitions = {h["unitId"]: h for h in read(RESOURCES / "Fighters.battlefighters")["fighters"]}
    if family=="early-homing-v27":
        team = [10,2,45,12,3] if side==0 else [10,45,2,3,12]
        pet = 0
    elif family=="enchantress-volley-v26":
        team = [697,12,45,29,56] if side==0 else [697,12,45,2,1]
        pet = 0
    elif family=="ultimate-bypass-v26":
        team = [649,12,45,29,56] if side==0 else [653,12,45,2,35]
        pet = 0
    elif family=="ultimate-injuries-v25":
        team = [9,12,45,29,56] if side==0 else [642,1,45,29,56]
        pet = 0
    elif family=="area-control-v24":
        team = [50,561,38,539,56] if side==0 else [56,539,38,561,50]
        pet = 0
    elif family=="utility-v23":
        team = [9,16,11,4,1] if side == 0 else [19,4,9,16,1]
        pet = (5160 if side==0 else 5152) if version>=23 else 5103
    else:
        team = [3, 5, 21, 4 if side == 0 else 33, 1]
        pet = (5103 if side == 0 else 5120) if version>=22 else 0
    heroes = []
    for unit in team:
        advanced = family in ("ultimate-injuries-v25","ultimate-bypass-v26","enchantress-volley-v26")
        rank = 12 if advanced else 7
        if family=="enchantress-volley-v26" and unit==697:
            rank=7
        gear = next(r["ItemIds"] for r in templates[unit]["Ranks"] if r["Rank"] == rank)
        slots = definitions[unit]["assignedSkills"][:5 if rank>=12 else 4]
        level = 250 if family in ("ultimate-bypass-v26","enchantress-volley-v26","early-homing-v27") else 70 if family=="area-control-v24" else 130+side
        if family=="area-control-v24" or advanced:
            focus_by_family={"area-control-v24":{384:41,502:70,563:21,5393:21,5612:21},
                             "ultimate-injuries-v25":{95:61,6425:62,90:61,6420:61,124:100},
                             "ultimate-bypass-v26":{6490:61,6495:61,6530:61,6535:62,124:100},
                             "enchantress-volley-v26":{6970:61,124:100}}
            focus=focus_by_family[family]
            learned=[]
            for slot in slots:
                initial=next(n["value"] for n in slot["fields"]["numbers"] if n["key"]=="init_level")
                learned.append(dict(skillId=slot["skillId"],level=focus.get(slot["skillId"],initial)))
        else:
            learned=[dict(skillId=s["skillId"],level=41+side) for s in slots]
        # The two front-line fighters survive long enough for each caster to reach
        # its automatic skill in the unaltered 90-second ranked match.
        stars=15 if (family in ("ultimate-bypass-v26","enchantress-volley-v26","early-homing-v27") or family=="area-control-v24" and unit in (50,56) or
                     family=="ultimate-injuries-v25" and unit in (1,9,12,29,45,56,642)) else 7
        heroes.append(dict(unitId=unit, level=level, experience=0, stars=stars, rank=rank,
                           equipment=gear, trainedSkills=learned))
    roster = [] if not pet else [dict(id=pet,rank=7,level=110,stars=3,equippedMask=0,
                                      ownerHeroId=0,connectionLevel=1,experience=0,skillLevels=[1,1,21,41])]
    timestamp = int(time.time())
    team_level=250 if family in ("ultimate-bypass-v26","enchantress-volley-v26","early-homing-v27") else 150
    profile = dict(version=3, teamLevel=team_level, teamRewardEarnedThrough=team_level, teamRewardClaimedThrough=team_level,
                   energy=150,energyUpdatedAt=timestamp,team=team,heroes=heroes,items=[],
                   completedStages=list(range(1,17)),threeStarStages=list(range(1,17)),introductoryBattleWon=True,
                   claimedCampaignQuests=[40001],
                   arenaTrainingWins=[dict(opponentId=i,victory=True,token=uuid4().hex) for i in range(1,6)],
                   pets=dict(initialized=True,revision=1,activePetId=pet,roster=roster,rollSeed=uuid4().hex),
                   landingMap=0,mapChapter=1,mapDifficulty=1,workshopCreatedAt=timestamp)
    destination.mkdir(parents=True, exist_ok=False)
    write(destination/"campaign-v1.json",profile)
    return team,pet


def get(port, endpoint, token=""):
    headers = {"Authorization": "Bearer "+token} if token else {}
    with urlopen(Request(f"http://127.0.0.1:{port}/api/{endpoint}", headers=headers),timeout=10) as response:
        return json.load(response)


def start_pair(players, profiles, modes, out, port, extra_args=()):
    live = []
    try:
        for side,(app,profile,mode) in enumerate(zip(players,profiles,modes)):
            log = out/f"{side}-{mode}.log"
            startup=subprocess.STARTUPINFO()
            startup.dwFlags|=subprocess.STARTF_USESHOWWINDOW
            startup.wShowWindow=0
            process=subprocess.Popen([str(app),"-screen-fullscreen","0","-screen-width","1024",
                                      "-screen-height","576","-arena-service-port",str(port),
                                      "-arena-player-check",mode,"-arena-verification-profile",profile.name,
                                      "-logFile",str(log),*extra_args],cwd=app.parent,startupinfo=startup)
            live.append((process,log,mode))
        deadline=time.monotonic()+360
        for process,log,mode in live:
            code=process.wait(max(1, deadline-time.monotonic()))
            lines=log.read_text(encoding="utf-8-sig",errors="replace").splitlines()
            require(code==0 and any("ARENA_CHECK_OK "+mode in s for s in lines),f"{mode} failed: {log}")
    finally:
        for process,_,_ in live:
            if process.poll() is None:
                process.terminate()
                process.wait(10)


def collect(port, profiles, versions, expected, family="spells-v22"):
    receipts=[read(p/"arena-result.json") for p in profiles]
    views=[]
    for index,(folder,proof) in enumerate(zip(profiles,receipts)):
        token=(folder/"guild-guest.key").read_text().strip()
        game=get(port,"arena/matches/"+proof["matchId"],token)
        roster=get(port,"arena/squad",token)
        side=game["players"][proof["seat"]]
        team,pet=expected[index]
        require([h["unitId"] for h in side["heroes"]]==team and roster["rulesVersion"]==versions[index]
                and side["rulesVersion"]==versions[index],"Published team and replay do not match fixture")
        require((roster.get("companion") or {}).get("unitId",0)==pet,"Publication lost companion")
        minimum = 23 if pet in (5152,5160) else 22
        require((side.get("companion") or {}).get("unitId",0)==(pet if min(versions)>=minimum else 0),
                "Battle projection does not match negotiated version")
        require(game["status"]=="finished" and game["reason"]=="consensus" and game["mode"]=="ranked"
                and game["winnerSeat"]==proof["winnerSeat"] and game["completedTurn"]==proof["turn"],
                "Client result did not agree with ranked consensus")
        views.append(game)
    a,b=receipts
    require(views[0]==views[1] and a["seat"]!=b["seat"] and a["stateHash"]==b["stateHash"]
            and a["matchId"]==b["matchId"],"Participant receipts or authenticated histories differ")
    game=views[0]
    events=game["events"]
    require(len(events)==2*game["completedTurn"],"Incomplete input tape")
    turns=[]
    for n in range(game["completedTurn"]):
        pair=events[2*n:2*n+2]
        require([e["seat"] for e in pair]==[0,1] and all(e["turn"]==n+1 and e["action"] in ("advance","ultimate") for e in pair),"Invalid input pair")
        turns.append([e["unitId"] if e["action"]=="ultimate" else 0 for e in pair])
    record=dict(id=game["id"],seed=game["seed"],turns=turns,stateHash=a["stateHash"],
                winnerSeat=game["winnerSeat"],queueMode=game["mode"],timeoutSeconds=90,
                players=[{k:p[k] for k in ("heroes","rulesVersion","companion") if k in p} for p in game["players"]])
    record[{"spells-v22":"checkV22Skills","utility-v23":"checkUtilityPetAuras",
            "area-control-v24":"checkAreaControlSkills","ultimate-injuries-v25":"checkUltimateInjuries",
            "ultimate-bypass-v26":"checkUltimateBypass","enchantress-volley-v26":"checkEnchantressVolley",
            "early-homing-v27":"checkEarlyHoming"}[family]] = True
    return record,receipts


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--family",choices=["spells-v22","utility-v23","area-control-v24","ultimate-injuries-v25","ultimate-bypass-v26","enchantress-volley-v26","early-homing-v27"],default="spells-v22",
                        help="Registered combat family to exercise, paired with the immediately previous version when requested")
    parser.add_argument("--player",type=Path,required=True,help="Current Windows Player for this family")
    parser.add_argument("--legacy-player",type=Path,help="Previous-version Windows Player with isolated service-port support")
    parser.add_argument("--service",type=Path,required=True,help="Local GuildService executable supporting both versions")
    parser.add_argument("--out",type=Path,required=True,help="A new evidence directory")
    parser.add_argument("--port",type=int,required=True,help="Unused loopback port, separate from the default service")
    args=parser.parse_args()
    require(1024<=args.port<=65535 and args.port!=5184,"Choose a private non-default test port")
    players=[(args.legacy_player or args.player).resolve(),args.player.resolve()]
    current = {"spells-v22":22,"utility-v23":23,"area-control-v24":24,"ultimate-injuries-v25":25,"ultimate-bypass-v26":26,"enchantress-volley-v26":26,"early-homing-v27":27}[args.family]
    require(args.family!="enchantress-volley-v26" or not args.legacy_player, "This paired volley fixture requires two v26 clients")
    versions=[current-1 if args.legacy_player else current,current]
    app=args.service.resolve()
    require(all(p.is_file() for p in [*players,app]),"Missing service or Player executable")
    with socket.socket() as probe:
        probe.bind(("127.0.0.1",args.port))
    out=args.out.resolve()
    out.mkdir(parents=True,exist_ok=False)
    cache=Path(os.environ["TEMP"])/"DefaultCompany/HVMRework/BattleArenaVerification"
    profiles=[cache/uuid4().hex for _ in versions]
    expected=[fixture(p,i,v,args.family) for i,(p,v) in enumerate(zip(profiles,versions))]
    write(out/"fixtures.json",[dict(profile=p.name,version=v,team=t,companion=pet)
                              for p,v,(t,pet) in zip(profiles,versions,expected)])
    env=dict(os.environ,GUILD_SERVICE_PORT=str(args.port),GUILD_SERVICE_DATA=str(out/"state.json"))
    with (out/"service.log").open("wb") as log:
        service=subprocess.Popen([str(app)],cwd=app.parent,env=env,stdout=log,stderr=log,
                                 creationflags=subprocess.CREATE_NO_WINDOW)
        try:
            for i in range(80):
                require(service.poll() is None,"Service exited before opening its isolated port")
                try:get(args.port,"me")
                except HTTPError as e:
                    if e.code==401:break
                    raise
                except URLError:time.sleep(.15)
            else:raise TimeoutError("Service did not become ready")
            if args.family=="early-homing-v27" and min(versions)==27:
                start_pair(players,profiles,["arena-pvp-left","arena-pvp-right"],out,args.port,["-arena-interrupt-turn","3"])
                checkpoints=[read(p/"arena-interrupt.json") for p in profiles]
                first,second=checkpoints
                require(first["seat"]!=second["seat"] and first["turn"]==second["turn"]==3 and
                        first["matchId"]==second["matchId"] and first["prefixHash"]==second["prefixHash"],
                        "Players interrupted different matches, turns or command prefixes")
                for p in profiles:
                    token=(p/"guild-guest.key").read_text().strip()
                    frozen=get(args.port,"arena/matches/"+first["matchId"],token)
                    require(frozen["status"]=="active" and frozen["completedTurn"]==3 and len(frozen["events"])==6,
                            "Match progressed after the two interrupted Windows processes exited")
                write(out/"checkpoint.json",dict(id=first["matchId"],turn=3,seats=[0,1],prefixHash=first["prefixHash"].lower()))
                start_pair(players,profiles,["arena-pvp-resume"]*2,out,args.port)
            else:
                start_pair(players,profiles,["arena-pvp-left","arena-pvp-right"],out,args.port)
            first,first_receipts=collect(args.port,profiles,versions,expected,args.family)
            write(out/"match.json",[first])
            write(out/"receipts.json",first_receipts)
            start_pair(players,profiles,["arena-previous","arena-previous"],out,args.port)
            restored,restored_receipts=collect(args.port,profiles,versions,expected,args.family)
            require(restored==first and first_receipts==restored_receipts,"History changed after restart")
            write(out/"restored.json",restored_receipts)
            print("VERIFIED",first["id"],versions,len(first["turns"]),first["stateHash"],flush=True)
        finally:
            if service.poll() is None:
                service.terminate()
                service.wait(10)


if __name__=="__main__":
    main()
