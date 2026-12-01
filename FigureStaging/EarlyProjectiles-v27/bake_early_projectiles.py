"""Generate only the staged v27 flight textures, manifest, and review images."""
import csv
import hashlib
import json
import math
from pathlib import Path
import shutil
import sys
import tempfile

sys.dont_write_bytecode = True
OUT = Path(__file__).resolve().parent
ROOT = OUT.parents[1]
PROJECT = ROOT / "HVMRework"
ARCHIVE = ROOT / "BattleArenaRPG-184531"
sys.path.insert(0, str(PROJECT / "Tools"))

import numpy as np
from PIL import Image, ImageDraw
from import_combat_projectiles import Rig, bake
from flight_blends import BACKGROUNDS, bake_layers

DATA = ARCHIVE / "game-tables"
SKILLS = {r["id"]: r for r in json.loads((DATA / "live-balance/skills.json").read_text(encoding="utf-8-sig"))}
ANIM_MAP = json.loads((DATA / "updates/anim_map.json").read_text(encoding="utf-8-sig"))
INPUT = PROJECT / "Docs/Наблюдения/Навыки/прямые-снаряды-ранней-игры-v26.tsv"
SKILL_IDS = (21, 22, 31, 100, 103, 121, 451, 452)
# Values are presentation scale relative to the caster's on-screen height.
SIZES = {21:.65, 22:.85, 31:.75, 100:1.0, 103:.9, 121:.65, 451:.65, 452:.8}


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def original_loop(src):
    # Rig takes a skeleton basename; expose the original projectile under that
    # name in isolation, leaving the genuine atlas pages exactly as authored.
    with tempfile.TemporaryDirectory() as temp:
        folder = Path(temp)
        for ext in ("bin","atlas"):
            shutil.copyfile(src.with_suffix("."+ext),folder/("skeleton."+ext))
        shutil.copyfile(src.parent / "skeleton.png",folder / "skeleton.png")
        rig = Rig(ARCHIVE,"effect",{"loop"},folder=folder)
        assert not rig.unsupported and set(rig.clips)=={"loop"}
        return rig


def atlas_pages(atlas):
    pages = []
    for line in atlas.read_text(encoding="utf-8-sig").splitlines():
        line = line.strip()
        if line=="skeleton.png":
            pages.append(atlas.parent/line)
        elif line.startswith("@"):
            ref = Path(line[1:]).with_suffix(".png")
            pages.append(next(p for area in ("additional","main") if (p:=ARCHIVE/"port-assets"/area/ref).is_file()))
    return pages


def largest_alpha_frame(frames):
    return max(range(len(frames)),key=lambda i:np.asarray(frames[i])[:,:,3].sum())


def main():
    evidence={int(row["skill_id"]):row for row in csv.DictReader(INPUT.open(encoding="utf-8"),delimiter="\t")}
    assert set(evidence)==set(SKILL_IDS)
    manifest=[]; audit=[]; previews=[]; backgrounds=[]; phases_for_proof=[]
    for id in SKILL_IDS:
        row=evidence[id]; s=SKILLS[id]; ident=s["tile_art"]
        src=(PROJECT/row["art_from_project_root"].split(" | ")[0]).resolve()
        output=OUT/f"Projectile{id}.png"
        assert s["track_type"]==1 and s["aim_target"] and not s["tile_piercing"] and s["tile_speed_xy"]==int(row["speed_xy"])
        clip={"skillId":id,"size":SIZES[id],"directional":True,"pivotX":.5}
        quality={}; references=None
        if src.suffix==".png":
            assert id==21 and src.stem==ident
            shutil.copyfile(src,output)
            assert sha(src)==sha(output)
            clip.update(seconds=0,columns=1,rows=1,frames=1,holdLastFrame=True,primaryRendering="staticStraightAlpha")
            source_files=[src]; action="static PNG"
        else:
            assert ANIM_MAP[ident]==src.parent.name+"#"+ident
            rig=original_loop(src)
            seconds=rig.clips["loop"][0]
            clip.update(rig=src.parent.name,seconds=round(seconds,7),columns=4,rows=4,frames=16,fitVisible=False)
            bake(ARCHIVE,OUT,clip["rig"],ident.removeprefix("animation_"),id,seconds,clip="loop",prefix="Projectile")
            clip["blendLayers"],references,quality=bake_layers(rig,src,OUT,id)
            clip.update(primaryRendering="orderedBlendLayers",fallbackTexture=output.stem)
            source_files=[src,src.with_suffix(".atlas"),*atlas_pages(src.with_suffix(".atlas"))]
            action="loop"
        texture=Image.open(output).convert("RGBA");w,h=texture.size
        columns,rows=clip["columns"],clip["rows"]; fw,fh=w//columns,h//rows
        assert w%columns==0 and h%rows==0
        frames=[];boxes=[];peaks=[];edges=[];phases=set();sampled=set()
        for i in range(clip["frames"]):
            x=i%columns*fw;y=i//columns*fh
            frame=texture.crop((x,y,x+fw,y+fh));alpha=frame.getchannel("A");box=alpha.getbbox()
            assert box and alpha.getextrema()[0]==0 and alpha.getextrema()[1]>=32,(id,i)
            frames.append(frame);boxes.append(box);peaks.append(alpha.getextrema()[1]);phases.add(frame.tobytes())
            edge=np.asarray(alpha);edges.append(int(max(edge[0].max(),edge[-1].max(),edge[:,0].max(),edge[:,-1].max())))
        ticks=max(1,int(clip["seconds"]*30+.5))
        for age in range(ticks):sampled.add((age*clip["frames"])//ticks)
        assert max(sampled)<len(frames)
        selected=largest_alpha_frame(frames)
        previews.append((id,frames[selected],selected))
        if references:phases_for_proof.append((id,[references[i][0] for i in (0,4,8,12)]))
        if references:backgrounds.append((id,selected,references[selected],frames[selected]))
        audit.append({"skillId":id,"tile_art":ident,"speedXY":s["tile_speed_xy"],"minimumTravel":s.get("tile_min_gap",0),
          "sourceAction":action,"sourceFiles":[{"path":p.relative_to(ARCHIVE).as_posix(),"sha256":sha(p)} for p in source_files],
          "texture":output.name,"sha256":sha(output),"imagePixels":[w,h],"framePixels":[fw,fh],
          "nonemptyFrames":len(frames),"differentRasters":len(phases),"native30HzDisplayedFrames":sorted(sampled),
          "alphaMaxPerFrame":peaks,"maxEdgeAlpha":max(edges),"rgbaBoundsPerFrame":boxes,
          "previewFrame":selected,**quality})
        manifest.append(clip)
    materials={
      "normal":{"src":"SrcAlpha","dst":"OneMinusSrcAlpha","fragmentRGB":"rgb"},
      "additive":{"src":"SrcAlpha","dst":"One","fragmentRGB":"rgb"},
      "screen":{"src":"One","dst":"OneMinusSrcColor","fragmentRGB":"rgb * alpha"},
      "multiply":{"src":"DstColor","dst":"Zero","fragmentRGB":"lerp(white, rgb, alpha)"}
    }
    (OUT/"ProjectileClips.json").write_text(json.dumps({"clips":manifest,"blendMaterials":materials},ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    (OUT/"sources-and-checks.json").write_text(json.dumps({
        "status":"Staging for v27. Tested offline; no Unity import.", "sourceArchive":str(ARCHIVE),"sourceEvidence":INPUT.name,
        "flightTransform":"Identical rig axes and pivot in every frame, no data-dependent rotation, flipping, or per-frame trimming. Unity mirrors the whole sprite once for right-to-left flights.",
        "scale":"size is a presentation choice, as a fraction of the caster's displayed height. It is not a published gameplay stat.",
        "blend":"Base texture is a single straight-alpha fallback. For faithful colours on different backgrounds, draw only blendLayers, in listed order, with GPU blend modes in BlendMaterials.md. Source enum values correspond to the published Spine binary format (https://esotericsoftware.com/spine-binary-format). RGB references use an LDR surface in the same numeric colour space as the original RGBA atlas. A native Unity image comparison remains pending.",
        "uvOrigin":"Top-left index in the PNG. Unity UV y=(rows-1-index/columns)/rows. All animated cells have the authored rig origin at their centre.",
        "clips":audit},ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    board=Image.new("RGB",(4*300,2*166),(29,33,44));draw=ImageDraw.Draw(board)
    for index,(id,frame,frame_number) in enumerate(previews):
        x=index%4*300;y=index//4*166
        visible=frame.crop(frame.getchannel("A").getbbox());ratio=min(250/visible.width,108/visible.height);visible=visible.resize((max(1,round(visible.width*ratio)),max(1,round(visible.height*ratio))),Image.Resampling.LANCZOS)
        board.paste(visible,(x+(300-visible.width)//2,y+24+(112-visible.height)//2),visible)
        draw.text((x+12,y+10),f"Skill {id} / frame {frame_number}",fill="white")
    board.save(OUT/"preview-all.png")
    board.crop((0,0,300,166)).save(OUT/"preview-21.png")
    # Draw the original slot-by-slot blend on independent backdrops, beside
    # the straight-alpha compatibility version on the same backdrop.
    proof=Image.new("RGB",(136+6*190,38+7*110),(37,40,47));d=ImageDraw.Draw(proof)
    for column,text in enumerate(("Source / dark","Fallback / dark","Source / gray","Fallback / gray","Source / light","Fallback / light")):
        d.text((140+190*column,10),text,fill="white")
    for r,(id,frame,refs,ordinary) in enumerate(backgrounds):
        y=38+110*r;d.text((4,y+44),f"Skill {id} frame {frame}",fill="white")
        for col,bg in enumerate(BACKGROUNDS[:3]):
            flat=Image.new("RGB",ordinary.size,bg);flat.paste(ordinary,(0,0),ordinary)
            for j,picture in enumerate((refs[col],flat)):
                x=136+(2*col+j)*190
                # Same crop and scale in every comparison.
                box=ordinary.getchannel("A").getbbox()
                left,top,right,bottom=box;box=(max(0,left-6),max(0,top-6),min(160,right+6),min(160,bottom+6))
                vis=picture.crop(box);ratio=min(180/vis.width,100/vis.height)
                vis=vis.resize((round(vis.width*ratio),round(vis.height*ratio)),Image.Resampling.LANCZOS)
                proof.paste(bg,(x,y,x+190,y+109));proof.paste(vis,(x+(190-vis.width)//2,y+(109-vis.height)//2))
    proof.save(OUT/"preview-blends.png")
    index=next(i for i,row in enumerate(backgrounds) if row[0]==121)
    y=38+110*index
    kitty=Image.new("RGB",(3*190,136),(37,40,47));labels=ImageDraw.Draw(kitty)
    for col,title in enumerate(("Source / dark","Source / gray","Source / light")):
        labels.text((col*190+8,7),title,fill="white");x=136+col*380
        kitty.paste(proof.crop((x,y,x+190,y+109)),(col*190,27))
    kitty.save(OUT/"preview-121.png")
    phase_sheet=Image.new("RGB",(80+4*160,7*112),(24,29,39));labels=ImageDraw.Draw(phase_sheet)
    for i,(id,images) in enumerate(phases_for_proof):
        labels.text((8,i*112+50),f"Skill {id}",fill="white")
        for j,im in enumerate(images):phase_sheet.paste(im.crop((0,24,160,136)),(80+160*j,i*112))
    phase_sheet.save(OUT/"preview-phases.png")


if __name__=="__main__":
    main()
