"""Stage animated wardrobe sheets from the recovered costume rigs.

  python Tools/bake_appearance_wardrobe.py --jobs 4
  python Tools/bake_appearance_wardrobe.py --sample 6 --compare
  python Tools/bake_appearance_wardrobe.py --publish

All baking and compiler outputs stay outside Assets until explicitly published.
"""
import argparse
from concurrent.futures import ProcessPoolExecutor, as_completed
import ctypes
import hashlib
import json
import itertools
import math
import os
from pathlib import Path
from io import BytesIO
import subprocess
import time
import traceback
import re
import shutil
import uuid

os.environ["OPENBLAS_NUM_THREADS"] = "1"
os.environ["OMP_NUM_THREADS"] = "1"
import numpy as np
from PIL import Image
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, Rig, file_digest, render
from import_first_stage_motion import PRESENTATION, read
from import_appearance_previews import meta


STAGING = PROJECT.parent / "FigureStaging/Wardrobe-160x12"
OUT = PRESENTATION / "WardrobeMotion"
CELL, FRAMES, COLS = 160, 12, 4
SCHEMA = 1
LIB = None
P = ctypes.c_void_p
I = ctypes.c_int


def prepare_library():
    source=Path(__file__).with_name("appearance_rasterizer.cpp")
    folder=STAGING/"compiler"/file_digest(source)[:12]
    folder.mkdir(parents=True,exist_ok=True)
    name="appearance_rasterizer"
    lib=folder/(name+(".dll" if os.name=="nt" else ".so"))
    if lib.is_file():
        return lib
    if os.name=="nt":
        where=Path(os.environ["ProgramFiles(x86)"])/"Microsoft Visual Studio/Installer/vswhere.exe"
        installation=subprocess.check_output([str(where),"-latest","-products","*","-requires",
            "Microsoft.VisualStudio.Component.VC.Tools.x86.x64","-property","installationPath"],text=True).strip()
        env=Path(installation)/"VC/Auxiliary/Build/vcvars64.bat"
        command=folder/"build.cmd"
        command.write_text(f'@echo off\ncall "{env}" >nul\nif errorlevel 1 exit /b 1\n'
                           f'cl /nologo /EHsc /std:c++17 /O2 /LD "{source.resolve()}" /link /OUT:"{lib}"\n')
        subprocess.run([os.environ.get("COMSPEC","cmd.exe"),"/d","/c",str(command)],cwd=folder,check=True)
    else:
        subprocess.run(["c++","-O2","-std=c++17","-shared","-fPIC",str(source),"-o",str(lib)],check=True)
    return lib


def init(lib):
    global LIB
    if lib:
        LIB=ctypes.CDLL(str(lib)).draw_appearance_attachment
        LIB.restype=None
        LIB.argtypes=[P,I,I,P,P,I,P,I,P,I,I,P]


def raster(draws,scale,minimum,maximum):
    if LIB is None:
        return render(draws,scale,minimum,maximum)
    width,height=np.ceil((maximum-minimum)*scale).astype(int)
    if width<=0 or height<=0 or width>=4096 or height>=4096:
        raise ValueError(f"Invalid dimensions {width}x{height}")
    canvas=np.zeros((height,width,4),np.float32)
    for draw in draws:
        xy=np.ascontiguousarray((draw.vertices-minimum)*scale,np.float64)
        uv=np.ascontiguousarray(draw.uvs,np.float64)
        triangles=np.ascontiguousarray(draw.triangles,np.int32)
        texture=np.ascontiguousarray(draw.pixels,np.uint8)
        color=np.ascontiguousarray(draw.color,np.float64)
        if len(xy)==0 or len(triangles)==0:
            continue
        LIB(canvas.ctypes.data,width,height,xy.ctypes.data,uv.ctypes.data,len(xy),
            triangles.ctypes.data,len(triangles),texture.ctypes.data,texture.shape[1],texture.shape[0],color.ctypes.data)
    canvas[:,:,:3]/=np.maximum(1e-8,canvas[:,:,3,None])
    return Image.fromarray(np.uint8(np.clip(canvas*255+.5,0,255)))


def bounds(draws):
    v=np.concatenate([d.vertices for d in draws])
    low=np.floor(v.min(axis=0))-2
    high=np.ceil(v.max(axis=0))+2
    scale=min(.25,900/max(high-low))
    visible=raster(draws,scale,low,high).getchannel("A").point(lambda x:255 if x>12 else 0).getbbox()
    if not visible:
        raise ValueError("Idle pose contains no visible pixels")
    return low+np.asarray(visible[:2])/scale,low+np.asarray(visible[2:])/scale


def inputs(key):
    roots=[DEFAULT_ARCHIVE/"port-assets"/section for section in ("additional","main")]
    folder=next(r/"gamedata/anim"/key for r in roots if (r/"gamedata/anim"/key/"skeleton.bin").is_file())
    atlas=folder/"skeleton.atlas"
    lines=atlas.read_text(encoding="utf-8-sig").splitlines()
    pages=[]
    for index,line in enumerate(lines[:-1]):
        if not lines[index+1].strip().startswith("size:"):
            continue
        page=line.strip()
        if not page.startswith("@") and not page.lower().endswith(".png"):
            continue
        if page.startswith("@"):
            rel=Path(page[1:]).with_suffix(".png")
            pages.append(next(r/rel for r in roots if (r/rel).exists()))
        else:
            pages.append(folder/page)
    if not pages:
        raise ValueError(f"No atlas pages for {key}")
    stamp=hashlib.sha256()
    for file in [folder/"skeleton.bin",atlas,*pages]:
        stamp.update(bytes.fromhex(file_digest(file)))
    return folder,stamp.hexdigest()


def paths(key):
    return STAGING/(key+".json"),STAGING/(key+".png")


def bake(job):
    unit,key,compare=job
    receipt,image=paths(key)
    start=time.perf_counter()
    try:
        folder,source=inputs(key)
        if receipt.exists() and not compare:
            record=read(receipt)
            if (record.get("schema")==SCHEMA and record.get("source")==source and image.is_file()
                    and not any(w.startswith("missing region") for w in record["unsupported"])
                    and file_digest(image)==record.get("sha256")):
                return True,key,record
        rig=Rig(DEFAULT_ARCHIVE,key,{"idle","idle_1","idle1","stand"},folder=folder)
        for attachment in rig.attachments.values():
            name=attachment.texture
            if not name or name in rig.regions:
                continue
            # A few skeleton strings retain a trailing blank or source .png extension,
            # while their corresponding atlas entries have the normalized region name.
            normalized=name.strip()
            if normalized.lower().endswith(".png"):
                normalized=normalized[:-4]
            if normalized in rig.regions:
                rig.regions[name]=rig.regions[normalized]
        action=next((name for name in ("idle","idle_1","idle1","stand") if name in rig.clips),None)
        if not action:
            raise ValueError("Costume skeleton has no recovered idle or stand clip")
        duration=rig.clips[action][0]
        if not math.isfinite(duration) or duration<=0:
            raise ValueError("Costume idle has zero or invalid duration")
        poses=[rig.pose(action,duration*i/FRAMES) for i in range(FRAMES)]
        visible=[bounds(pose) for pose in poses]
        idle_low,idle_high=visible[0]
        foot=np.array([(idle_low[0]+idle_high[0])/2,idle_high[1]])
        low=np.min([pair[0] for pair in visible],axis=0)
        high=np.max([pair[1] for pair in visible],axis=0)
        side=float(max(high-low)+14)
        minimum=(high+low-side)/2
        scale=(CELL-2)/side
        pivot=((foot-minimum)*scale+1)/CELL
        sheet=Image.new("RGBA",(COLS*CELL,(FRAMES//COLS)*CELL))
        phases=set()
        max_diff=0
        for i,pose in enumerate(poses):
            frame=raster(pose,scale,minimum,minimum+side).crop((0,0,CELL-2,CELL-2))
            if not frame.getchannel("A").getbbox():
                raise ValueError(f"Empty idle phase {i}")
            if compare and i==0:
                reference=render(pose,scale,minimum,minimum+side).crop((0,0,CELL-2,CELL-2))
                diff=np.abs(np.asarray(reference,dtype=np.int16)-np.asarray(frame,dtype=np.int16))
                max_diff=int(diff.max())
                if float(diff.mean())>.025 or np.count_nonzero(diff>4)>8:
                    raise ValueError(f"Native raster differs from reference, mean {diff.mean()}, max {max_diff}")
            phases.add(hashlib.sha256(frame.tobytes()).digest())
            sheet.paste(frame,(i%COLS*CELL+1,i//COLS*CELL+1))
        if len(phases)<2:
            raise ValueError("Published idle produced one distinct pose in 12 phases")
        tmp=image.with_suffix(".tmp")
        sheet.save(tmp,format="PNG",compress_level=3)
        os.replace(tmp,image)
        record=dict(key=key,unitId=unit,source=source,schema=SCHEMA,action=action,sha256=file_digest(image),
                    frames=FRAMES,columns=COLS,rows=FRAMES//COLS,duration=duration,
                    sideToHeight=side/(idle_high[1]-idle_low[1]),footX=pivot[0],footY=pivot[1],
                    distinctPhases=len(phases),bytes=image.stat().st_size,unsupported=sorted(rig.unsupported),
                    seconds=round(time.perf_counter()-start,2))
        if compare:
            record["referenceMaxChannelDifference"]=max_diff
        temp=receipt.with_suffix(".tmp")
        temp.write_text(json.dumps(record),encoding="utf-8")
        os.replace(temp,receipt)
        return True,key,record
    except Exception as exc:
        return False,key,{"key":key,"unitId":unit,"error":str(exc),"detail":traceback.format_exc()[-1300:]}


def candidates():
    existing={row["key"] for row in read(PRESENTATION/"AppearanceMotion/Clips.json")["clips"]}
    heroes=read(PRESENTATION.parent/"HeroAppearances/Catalog.json")["heroes"]
    return [(h["unitId"],v["key"]) for h in heroes for v in h["variants"] if v["hasRig"] and v["key"] not in existing]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs",type=int,default=4)
    parser.add_argument("--sample",type=int,default=0)
    parser.add_argument("--keys",nargs="+",help="stage selected costume resource names")
    parser.add_argument("--compare",action="store_true")
    parser.add_argument("--python",action="store_true")
    parser.add_argument("--publish",action="store_true")
    parser.add_argument("--verify",action="store_true",help="check each published sheet and its individual phases")
    parser.add_argument("--audit-limits",action="store_true",help="write the list of partially supported source channels")
    args=parser.parse_args()
    STAGING.mkdir(exist_ok=True,parents=True)
    tasks=candidates()
    if args.audit_limits:
        write_limit_index(tasks)
        return
    if args.verify:
        verify(tasks)
        return
    if args.publish:
        publish(tasks)
        return
    if args.sample:
        tasks=[tasks[i*(len(tasks)-1)//max(1,args.sample-1)] for i in range(min(args.sample,len(tasks)))]
    if args.keys:
        tasks=[row for row in tasks if row[1] in args.keys]
        if len(tasks)!=len(set(args.keys)):
            raise ValueError("Unknown costume key")
    lib=None if args.python else prepare_library()
    start=time.perf_counter()
    errors=[]
    with ProcessPoolExecutor(max_workers=args.jobs,initializer=init,initargs=(lib,)) as pool:
        active=[pool.submit(bake,(*task,args.compare)) for task in tasks]
        for count,future in enumerate(as_completed(active),1):
            success,key,result=future.result()
            if not success:
                errors.append(result)
                print(key,result["error"],flush=True)
            if (args.sample or args.keys) and success:
                print(key,result["seconds"],result["bytes"],result["distinctPhases"],flush=True)
            if count%50==0:
                print(f"{count}/{len(tasks)}, {len(errors)} failures, {time.perf_counter()-start:.0f}s",flush=True)
    if not args.sample and not args.keys:
        (STAGING/"failed.json").write_text(json.dumps(errors,ensure_ascii=False,indent=2),encoding="utf-8")
    print(f"{len(tasks)-len(errors)}/{len(tasks)} staged in {time.perf_counter()-start:.1f}s",flush=True)


def publish(tasks):
    failures=read(STAGING/"failed.json")
    failed={row["key"] for row in failures}
    clips=[]
    owners={}
    player=STAGING/"Player"/"WardrobeMotion"
    player.mkdir(exist_ok=True,parents=True)
    total=0
    for unit,group in itertools.groupby(tasks,key=lambda pair:pair[0]):
        packet=bytearray()
        for _,key in group:
            if key in failed:
                continue
            receipt,image=paths(key)
            source=read(receipt)
            data=image.read_bytes()
            checksum=hashlib.sha256(data).hexdigest()
            assert source["key"]==key and source["schema"]==SCHEMA and source["sha256"]==checksum
            clip={f:source[f] for f in ("key","frames","columns","rows","duration","sideToHeight","footX","footY")}
            if checksum not in owners:
                owners[checksum]={"packet":unit,"offset":len(packet),"length":len(data)}
                packet.extend(data)
            clip.update(owners[checksum])
            clips.append(clip)
        if packet:
            (player/(str(unit)+".bytes")).write_bytes(packet)
            total+=len(packet)
    data={"clips":clips,"unavailable":[{"key":e["key"],"reason":e["error"]} for e in failures]}
    catalog=player/"Clips.json"
    catalog.write_text(json.dumps(data,separators=(",",":"))+"\n",encoding="utf-8")
    template=(PRESENTATION/"ActorMotion/Clips.json.meta").read_text()
    for file in [catalog,*player.glob("*.bytes")]:
        logical=(OUT/file.name).relative_to(PROJECT).as_posix()
        guid=uuid.uuid5(uuid.NAMESPACE_URL,logical).hex
        Path(str(file)+".meta").write_text(re.sub(r"(?m)^guid: .*$","guid: "+guid,template),encoding="utf-8")
    verify(tasks,player)
    if player.resolve().parent!=(STAGING.resolve()/"Player") or OUT.resolve().parent!=PRESENTATION.resolve():
        raise ValueError("Unexpected output directory")
    if not OUT.exists():
        os.replace(player,OUT)
    else:
        for source in player.iterdir():
            dest=OUT/source.name
            if not dest.exists() or file_digest(dest)!=file_digest(source):
                refresh=source.with_suffix(source.suffix+".publish")
                shutil.copyfile(source,refresh)
                os.replace(refresh,dest)
    meta(OUT,PRESENTATION/"ActorMotion.meta")
    print(f"{len(clips)} motions, {len(owners)} distinct sheets, {total} bytes, {len(failures)} unavailable")


def verify(tasks,out=OUT):
    catalog=read(out/"Clips.json")
    failed={f["key"] for f in catalog["unavailable"]}
    clips=catalog["clips"]
    assert {key for _,key in tasks}=={c["key"] for c in clips}|failed
    assert len(clips)==len({c["key"] for c in clips})
    packet_id=None
    phases_checked=0
    for clip in sorted(clips,key=lambda c:(c["packet"],c["offset"])):
        if packet_id!=clip["packet"]:
            packet_id=clip["packet"]
            data=(out/(str(packet_id)+".bytes")).read_bytes()
        begin,length=clip["offset"],clip["length"]
        assert begin>=0 and length>0 and begin+length<=len(data)
        image=data[begin:begin+length]
        receipt=read(paths(clip["key"])[0])
        assert hashlib.sha256(image).hexdigest()==receipt["sha256"] and clip["duration"]>0,clip["key"]
        with Image.open(BytesIO(image)) as sheet:
            assert sheet.size==(clip["columns"]*CELL,clip["rows"]*CELL) and sheet.mode=="RGBA"
            phases=set()
            for i in range(clip["frames"]):
                x,y=(i%clip["columns"])*CELL,(i//clip["columns"])*CELL
                frame=sheet.crop((x,y,x+CELL,y+CELL))
                assert frame.getchannel("A").getbbox(),(clip["key"],i)
                phases.add(hashlib.sha256(frame.tobytes()).digest())
            assert len(phases)==receipt["distinctPhases"] and len(phases)>=2,clip["key"]
            phases_checked+=clip["frames"]
    print(f"{len(clips)} published costume sheets and {phases_checked} phases verified; {len(failed)} unavailable.")


def write_limit_index(tasks):
    records=[]
    for unit,key in tasks:
        receipt=read(paths(key)[0])
        if receipt["unsupported"]:
            records.append({"unitId":unit,"rig":key,"action":receipt["action"],
                            "partialChannels":receipt["unsupported"]})
    output={"source":"Recovered costume skeletons; idle pose sampling in battle_figure_rig.py",
            "evaluatedSheets":len(tasks),"partiallySupportedSheets":len(records),"costumes":records}
    dest=PROJECT/"Tools/appearance_motion_limits.json"
    dest.write_text(json.dumps(output,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    print(f"{len(records)} costumes with partially supported channels in {dest.name}")


if __name__=="__main__":
    main()
