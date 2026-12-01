"""Compare Win64 projectile-art-v27 screenshots with the archived flight sprite layers.

Run after the native scenario:
    python Tools/check_projectile_capture.py <verification-profile-directory>
"""
import argparse
import json
from pathlib import Path
import numpy as np
from PIL import Image
from import_battle_figures import PROJECT
from projectile_blend_layers import over

EFFECTS=PROJECT/"Assets/BattleArena/Resources/BattleArena/Presentation/Effects"
IDS=(21,22,31,100,103,121,451,452)


def to_linear(v):
    return np.where(v<=.04045,v/12.92,((v+.055)/1.055)**2.4)


def to_gamma(v):
    return np.where(v<=.0031308,12.92*v,1.055*np.maximum(v,0)**(1/2.4)-.055)


def check(profile):
    clips={c["skillId"]:c for c in json.loads((EFFECTS/"ProjectileClips.json").read_bytes())["clips"]}
    results=[]
    for bg in ("dark","light"):
        for pose,frame,mirrored in (("right",4,False),("left",4,True),("phase",13,False)):
            shot=np.asarray(Image.open(profile/f"projectile-art-{bg}-{pose}.png").convert("RGB"),dtype=float)/255
            assert shot.shape==(720,1280,3)
            for i,skill in enumerate(IDS):
                cx,cy=160+320*(i%4),218+285*(i//4)
                w,h=(236,24) if skill==21 else (160,160)
                observed=shot[cy-h//2:cy+h//2,cx-w//2:cx+w//2]
                if mirrored:observed=observed[:,::-1]
                ground=shot[cy-83,cx-135]
                refs=[np.broadcast_to(ground,(h,w,3)).copy(),np.broadcast_to(to_linear(ground),(h,w,3)).copy()]
                layers=clips[skill].get("blendLayers") or [{"texture":f"Projectile{skill}","mode":"normal"}]
                for layer in layers:
                    with Image.open(EFFECTS/(layer["texture"]+".png")) as im:
                        tile=im if skill==21 else im.crop((frame%4*w,frame//4*h,(frame%4+1)*w,(frame//4+1)*h))
                        rgba=np.asarray(tile.convert("RGBA"),dtype=float)/255
                    refs[0]=over(refs[0],rgba,layer["mode"])
                    converted=rgba.copy()
                    converted[:,:,:3]=to_linear(converted[:,:,:3])
                    refs[1]=over(refs[1],converted,layer["mode"])
                refs[1]=to_gamma(refs[1])
                masks=[abs(ref-ground).max(2)>5/255 for ref in refs]
                mask=masks[0]|masks[1]|(abs(observed-ground).max(2)>5/255)
                errors=[(abs(ref-observed)[mask]*255) for ref in refs]
                # Overlay/URP may blend in gamma or linear space. One entire report
                # must match one colour space. Never pick the space per pixel or skill.
                results.append((bg,pose,skill,*[(float(e.mean()),float(np.quantile(e,.95))) for e in errors]))
    mode=min((0,1),key=lambda m:sum(r[3+m][0] for r in results))
    print("framebuffer",("sRGB","linear")[mode],"/ native image -> 48 complete sprite regions")
    for bg,pose,id,*pair in results:
        mean,p95=pair[mode]
        print(f"{bg}\t{pose}\t{id}\t{mean:.2f}\t{p95:.2f}")
    return [(r[:3],r[3+mode]) for r in results]


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("profile",type=Path)
    args=parser.parse_args()
    checks=check(args.profile)
    failures=[(key,metrics) for key,metrics in checks if metrics[0]>5 or metrics[1]>16]
    if failures:
        raise SystemExit(f"Native pixels differ from ordered original layers: {failures}")
