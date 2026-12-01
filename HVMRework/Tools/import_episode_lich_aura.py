"""Render the four original additive slots of MonsLeech#animation_Leech_aura."""
import argparse
import shutil
import tempfile
import uuid
from pathlib import Path

import numpy as np
from PIL import Image

from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, Rig, draw_triangles
from projectile_blend_layers import original_slots, pixels


def forest_additive(rgb):
    # Web footage adds the four layers in display space. The Unity forest renders
    # in linear light. Match the emission on the measured yellow-green floor.
    grass = np.array([.46, .48, .10])
    def linear(value):
        return np.where(value <= .04045, value / 12.92, ((value + .055) / 1.055) ** 2.4)
    light = linear(np.minimum(1, grass + rgb)) - linear(grass)
    alpha = light.max(axis=2, keepdims=True)
    straight = light / np.maximum(alpha, 1e-9)
    srgb = np.where(straight <= .0031308, 12.92 * straight, 1.055 * straight ** (1/2.4) - .055)
    return pixels(np.concatenate((srgb, alpha), axis=2))


def bake(archive, output):
    source=archive/"port-assets/main/gamedata/anim/MonsLeech"
    body=source/"animation_Leech_aura.bin"
    assert original_slots(body)==[(s,"additive") for s in ("Flare2","Flare3","catalyst2","catalyst")]
    with tempfile.TemporaryDirectory() as temp:
        folder=Path(temp)
        for suffix in (".bin",".atlas"):
            shutil.copyfile(body.with_suffix(suffix),folder/("skeleton"+suffix))
        shutil.copyfile(source/"skeleton.png",folder/"skeleton.png")
        rig=Rig(archive,"MonsLeech",{"start","loop","end"},folder=folder)
        assert not rig.unsupported
        poses=[]
        for name,count,seconds in (("start",8,1/3),("loop",64,16/3),("end",10,.5)):
            assert abs(rig.clips[name][0]-seconds)<.001
            for i in range(count):
                poses.append(rig.pose(name,rig.clips[name][0]*i/(count if name=="loop" else count-1),allow_empty=True))
        width,height=192,120
        sheet=Image.new("RGBA",(8*width,11*height))
        positions=np.concatenate([d.vertices for p in poses for d in p])
        scale=min((width-4)/(2*max(abs(positions[:,0]))),(height-4)/(2*max(abs(positions[:,1]))))
        for i,pose in enumerate(poses):
            rgb=np.zeros((height,width,3),dtype=np.float32)
            for draw in pose:
                points=draw.vertices*scale+[width/2,height/2]
                lo=np.maximum(np.floor(points.min(0)).astype(int),0)
                hi=np.minimum(np.ceil(points.max(0)).astype(int),[width,height])
                if np.any(hi<=lo): continue
                layer=draw_triangles(draw,points,lo,hi)
                rgb[lo[1]:hi[1],lo[0]:hi[0]]+=layer[:,:,:3]*layer[:,:,3:]
            rgb=np.clip(rgb,0,1)
            rgba=forest_additive(rgb)
            sheet.paste(Image.fromarray(rgba),(i%8*width,i//8*height))
    assert len(set(sheet.crop((i%8*width,i//8*height,(i%8+1)*width,(i//8+1)*height)).tobytes() for i in range(82)))>70
    output.parent.mkdir(parents=True,exist_ok=True)
    sheet.save(output)
    if not Path(str(output)+".meta").exists():
        template=PROJECT/"Assets/BattleArena/Resources/BattleArena/Presentation/SkillActors/10.png.meta"
        asset="Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/LichAura.png"
        guid=uuid.uuid5(uuid.NAMESPACE_URL,asset).hex
        Path(str(output)+".meta").write_text("\n".join("guid: "+guid if s.startswith("guid: ") else
            s.replace("enableMipMap: 1","enableMipMap: 0").replace("nPOTScale: 1","nPOTScale: 0")
            for s in template.read_text(encoding="utf-8").splitlines())+"\n",encoding="utf-8")
    print(f"82 frames / 4 additive slots, scale {scale:g}, cell source width={width/scale:g}")


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive",type=Path,default=DEFAULT_ARCHIVE)
    parser.add_argument("--output",type=Path,default=PROJECT/"Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/LichAura.png")
    args=parser.parse_args()
    bake(args.archive,args.output)
