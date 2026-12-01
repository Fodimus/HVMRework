"""Bake original movement, reactions and basic attack variants for the opening battle.

python Tools/import_first_stage_motion.py --output ../FigureStaging/FirstStageMotion --jobs 5
python Tools/import_first_stage_motion.py --verify --output ../FigureStaging/FirstStageMotion
Existing SkillActors provide the special attacks. No battle fields are written.
"""
import argparse
from concurrent.futures import ProcessPoolExecutor
import json
import math
from pathlib import Path
import uuid

import numpy as np
from PIL import Image

from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, Rig, file_digest, render, visible_bounds


PRESENTATION = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation"
DESTINATION = PRESENTATION / "ActorMotion"
CELL = 192
FPS = 20


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def tasks(archive):
    table = archive / "game-tables"
    units = {r["id"]:r for r in read(table/"live-balance/units.json")}
    skills = {r["id"]:r for r in read(table/"live-balance/skills.json")}
    names = {r["name"]:r["anim"] for r in read(table/"updates/animations.json")}
    first = next(s for s in read(PRESENTATION.parent/"CampaignStages.json")["Stages"] if s["Id"] == 1)
    ids = {1,2,45} | {e["UnitId"] for w in first["Waves"] for e in w["Enemies"]}
    special = {(r["unitId"],r["action"].lower()) for r in read(PRESENTATION/"SkillActors/Clips.json")["clips"]}
    for unit in sorted(ids):
        data = units[unit]
        base = data["skelet"]
        basic = [a.lower() for a in skills[data["basic_skill_id"]]["actions"]]
        # The first-battle and replay screenshots show these three specific costumes.
        # The enemies in those same photographs wear their usual outfits.
        for costume in (("", "_rare_1") if unit in (1,2,45) else ("",)):
            name=base+costume
            declarations=names.get(name,{})
            for name_in_table, declaration in names[base].items():
                action = name_in_table.lower()
                if not costume and (unit,action) in special: continue
                if action not in {"idle","move","damaged","death","birth","cheer","ult"} and not action.startswith("atk"):
                    continue
                # With no separate costume timing table use that particular binary clip's length.
                timing=declarations.get(name_in_table,{}).get("duration",0)
                yield unit,name,action,timing,data["basic_skill_id"] if action in basic else 0,bool(costume)


def bake(task):
    archive, output, row = task
    unit, name, action, timing, basic, costume = row
    rig = Rig(archive,name,{"idle",action})
    duration = rig.clips[action][0]
    timing = timing or duration
    idle_min, idle_max = visible_bounds(rig.pose("idle",0))
    foot = np.array([(idle_min[0]+idle_max[0])/2,idle_max[1]])
    frames = max(8, min(48, math.ceil(max(duration,timing)*FPS)))
    columns = 4 if frames <= 16 else 8
    rows = math.ceil(frames/columns)
    loop = action in ("idle","move")
    poses = [rig.pose(action,duration*i/(frames if loop else frames-1),allow_empty=True) for i in range(frames)]
    boxes = [visible_bounds(p,allow_faint=True) if p else None for p in poses]
    assert any(box is not None for box in boxes), (name,action)
    bounds = [(idle_min,idle_max)] + [b for b in boxes if b is not None]
    low = np.min([b[0] for b in bounds],axis=0)
    high = np.max([b[1] for b in bounds],axis=0)
    side = max(high-low)+18
    minimum = (low+high-side)/2
    scale = (CELL-2)/side
    pivot = ((foot-minimum)*scale+1)/CELL
    sheet = Image.new("RGBA",(columns*CELL,rows*CELL))
    detail=None
    if side/(idle_max[1]-idle_min[1])>5.5:
        detail_size=max(4,round(2.6*(CELL-2)*(idle_max[1]-idle_min[1])/side))
        corner=np.rint(((idle_min+idle_max)/2-minimum)*scale+1-detail_size/2)
        left,top=np.clip(corner.astype(int),0,CELL-detail_size)
        detail_min=minimum+(np.array([left,top])-1)/scale
        detail_world=detail_size/scale
        detail=Image.new("RGBA",sheet.size)
    for i,pose in enumerate(poses):
        if boxes[i] is None: continue
        tile = render(pose,scale,minimum,minimum+side).crop((0,0,CELL-2,CELL-2))
        x,y=i%columns*CELL,i//columns*CELL
        sheet.paste(tile,(x+1,y+1))
        if detail is not None:
            inset=render(pose,CELL/detail_world,detail_min,detail_min+detail_world)
            detail.paste(inset.crop((0,0,CELL,CELL)),(x,y))
            sheet.paste((0,0,0,0),(x+left,y+top,x+left+detail_size,y+top+detail_size))
    stem = f"{unit}_rare_1_{action}" if costume else f"{unit}_{action}"
    path = output/(stem+".png")
    sheet.save(path)
    info=dict(unitId=unit,action=action,firstEpisodeLook=costume,basicSkill=basic,duration=timing,rigDuration=duration,
                frames=frames,columns=columns,rows=rows,rig=name,texture=stem,sha256=file_digest(path),
                sideToHeight=float(side/(idle_max[1]-idle_min[1])),footX=float(pivot[0]),footY=float(pivot[1]))
    if detail is not None:
        detail_file=output/(stem+"_detail.png")
        detail.save(detail_file)
        info.update(detailLeft=left/CELL,detailTop=top/CELL,detailSize=detail_size/CELL,
                    detailSha256=file_digest(detail_file))
    return info


def verify(root, rows):
    clips=read(root/"Clips.json")["clips"]
    assert {(r["unitId"],r["action"],r["firstEpisodeLook"]) for r in clips}=={(u,k,c) for u,_,k,_,_,c in rows}
    for c in clips:
        file=root/(c["texture"]+".png")
        if "detailSha256" in c: assert file_digest(root/(c["texture"]+"_detail.png"))==c["detailSha256"]
        assert file_digest(file)==c["sha256"]
        with Image.open(file) as im:
            assert im.size==(c["columns"]*CELL,c["rows"]*CELL) and im.mode=="RGBA"
            frames=[]
            for i in range(c["frames"]):
                x,y=i%c["columns"]*CELL,i//c["columns"]*CELL
                frames.append(im.crop((x,y,x+CELL,y+CELL)).tobytes())
            assert len(set(frames))>=2, (file,"static clip")
    print(f"{len(clips)} action sheets, {sum(c['frames'] for c in clips)} poses verified",flush=True)


def write_meta(root):
    templates = {".png":PRESENTATION/"SkillActors/10.png.meta",".json":PRESENTATION/"SkillActors/Clips.json.meta"}
    assets=[(root,PRESENTATION/"SkillActors.meta")]+[(f,templates[f.suffix]) for f in root.iterdir() if f.suffix in templates]
    for file,template in assets:
        dest=Path(str(file)+".meta")
        if dest.exists(): continue
        logical=(DESTINATION if file==root else DESTINATION/file.name).relative_to(PROJECT).as_posix()
        guid=uuid.uuid5(uuid.NAMESPACE_URL,logical).hex
        lines=template.read_text(encoding="utf-8").splitlines()
        lines=["guid: "+guid if s.startswith("guid: ") else s for s in lines]
        if file.suffix==".png":
            lines=[s.replace("enableMipMap: 1","enableMipMap: 0").replace("nPOTScale: 1","nPOTScale: 0") for s in lines]
        dest.write_text("\n".join(lines)+"\n",encoding="utf-8")


def speakers(archive, output):
    """Two waist-up panels in the opening conversation. The UI mirrors speaker 19."""
    output.mkdir(parents=True,exist_ok=True)
    for unit,key,visible_height in ((1,"HeroThunder_rare_1",.70),(19,"HeroDarkLord",.70)):
        pose=Rig(archive,key,{"idle"}).pose("idle",0)
        low,high=visible_bounds(pose)
        # Crop in source pose space before rendering for a full-resolution bust.
        high[1]=low[1]+(high[1]-low[1])*visible_height
        low-=3
        high+=3
        bust=render(pose,560/(high[1]-low[1]),low,high)
        box=bust.getchannel("A").getbbox()
        assert box
        file=output/f"Speaker{unit}.png"
        bust.crop(box).save(file)
        meta=Path(str(file)+".meta")
        if not meta.exists():
            asset=f"Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/{file.name}"
            guid=uuid.uuid5(uuid.NAMESPACE_URL,asset).hex
            template=(PRESENTATION/"SkillActors/10.png.meta").read_text(encoding="utf-8").splitlines()
            meta.write_text("\n".join("guid: "+guid if line.startswith("guid: ") else
                            line.replace("nPOTScale: 1","nPOTScale: 0").replace("enableMipMap: 1","enableMipMap: 0")
                            for line in template)+"\n",encoding="utf-8")


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive",type=Path,default=DEFAULT_ARCHIVE)
    parser.add_argument("--output",type=Path,required=True)
    parser.add_argument("--jobs",type=int,default=4)
    parser.add_argument("--verify",action="store_true")
    parser.add_argument("--speakers-only",action="store_true",help="Render the two original dialogue busts to --output")
    args=parser.parse_args()
    if args.speakers_only:
        speakers(args.archive,args.output)
        return
    rows=list(tasks(args.archive))
    if not args.verify:
        args.output.mkdir(parents=True,exist_ok=True)
        with ProcessPoolExecutor(max_workers=args.jobs) as pool:
            clips=list(pool.map(bake,[(args.archive,args.output,row) for row in rows]))
        (args.output/"Clips.json").write_text(json.dumps({"clips":clips},indent=2)+"\n",encoding="utf-8")
        write_meta(args.output)
    verify(args.output,rows)


if __name__=="__main__": main()
