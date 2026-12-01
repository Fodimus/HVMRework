"""Bake the web arena's search badge, masked avatar reel and measured card entrance."""
import json
import numpy as np
from PIL import Image

from import_arena_chest_dock import EffectRig
from import_battle_figures import DEFAULT_ARCHIVE
from ui_illustration_motion import atlas, write_clip
from web_ui_skins import ROOT, UI, meta, skin


OUT = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/ArenaSearch"
RIGS = UI.parent / "images/animations"
FPS = 30


def export_clip(name, source, names, origin, extent):
    rig = EffectRig(DEFAULT_ARCHIVE,name,set(names),folder=RIGS/source)
    images = {key:Image.fromarray(pixels) for key,pixels in rig.regions.items()}
    width = max(128, 2 ** int(np.ceil(np.log2(max(im.width+2 for im in images.values())))))
    coords = atlas(images,OUT/(name+"Atlas.png"),width)
    for clip in names:
        duration,timeline=rig.clips[clip]
        if not duration:
            rig.clips[clip]=(1/FPS,timeline)
        write_clip(rig,clip,OUT/(name+clip.title()+".bytes"),coords,list(images),
                   np.array(origin),np.array(extent),FPS,True)


def main():
    OUT.mkdir(exist_ok=True)
    meta(OUT,OUT.parent/"ArenaMap.meta")
    export_clip("Swords","tournament_request",["idle","stop"],(-210,-210),(1020,1020))
    # The web draws the reel in a circular 44-point avatar mask. Its geometry extends beyond that mask.
    export_clip("Reel","arena_opponent/slot",["loop","choice"],(-44,-44),(88,88))
    export_clip("Glow","arena_opponent/effect",["choice"],(-244,-244),(488,488))
    arrival=EffectRig(DEFAULT_ARCHIVE,"Appear",{"appear"},folder=RIGS/"arena_opponent/appear")
    duration=arrival.clips["appear"][0]
    offsets=[]
    for time in np.arange(0,duration-1e-4,1/FPS):
        marker=arrival.pose("appear",time)
        offsets.append(round(float(np.mean(marker[0].vertices[:,0]))*.5,3) if marker else 0)
    path=OUT/"Entry.json"
    path.write_text(json.dumps({"fps":FPS,"offsets":offsets+[0]})+"\n")
    meta(path,OUT.parent/"SecretBook/Chapter1.json.meta")
    flag=OUT/"RatingFlag.png"
    skin("nx_main_vip_frame",35,33).save(flag)
    meta(flag,OUT.parent/"FirstEpisode/MapHeroes.png.meta")


if __name__=="__main__":
    main()
