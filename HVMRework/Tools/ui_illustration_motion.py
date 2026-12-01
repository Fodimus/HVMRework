"""Export a textured uGUI illustration with shared geometry and an optional dynamic atlas range."""
from io import BytesIO
from pathlib import Path
import struct
import uuid

import numpy as np
from PIL import Image

project = Path(__file__).resolve().parents[1]


def meta(path):
    if Path(str(path)+".meta").exists():
        return
    sample = project / ("Assets/BattleArena/Resources/BattleArena/Presentation/SecretBook/Chapter1.json.meta" if path.suffix==".bytes" else "Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/Speaker1Loop.png.meta")
    guid = uuid.uuid5(uuid.NAMESPACE_URL, path.relative_to(project).as_posix()).hex
    text = sample.read_text().splitlines()
    Path(str(path)+".meta").write_text("\n".join("guid: "+guid if line.startswith("guid: ") else line for line in text)+"\n")


def atlas(images, path, width):
    # Descending-height shelves, with a gutter and half-texel insets for bilinear sampling.
    from math import ceil
    entries = sorted(images.items(), key=lambda pair: -pair[1].height)
    x=y=row=0
    positions = {}
    for key, image in entries:
        if image.width+2 > width:
            raise ValueError("Texture is wider than the motion atlas: "+key)
        if x+image.width+2>width:
            x=0; y+=row; row=0
        positions[key]=(x+1,y+1,image.width,image.height)
        row=max(row,image.height+2)
        x+=image.width+2
    height=ceil((y+row)/4)*4
    if height>4096:
        raise ValueError(f"Oversize motion atlas {width}×{height}")
    sheet=Image.new("RGBA",(width,height))
    for name, (x,y,w,h) in positions.items():
        sheet.paste(images[name],(x,y))
    sheet.save(path); meta(path)
    return {name:((x+.5)/width,(y+.5)/height,(w-1)/width,(h-1)/height)
            for name,(x,y,w,h) in positions.items()}


def write_clip(rig, clip, path, coords, names, origin, extent, fps, continuous, pages=()):
    region_names={id(pixels):key for key,pixels in rig.regions.items()}
    shapes=[]; indices={}; frames=BytesIO(); count=round(rig.clips[clip][0]*fps)
    for i in range(count):
        time=i/fps if continuous else i*rig.clips[clip][0]/(count-1)
        draws=rig.pose(clip,time)
        frames.write(struct.pack("<H",len(draws)))
        for draw in draws:
            region=region_names[id(draw.pixels)]
            texture=-(1+pages.index(region)) if region in pages else names.index(region)
            key=(texture,draw.uvs.tobytes(),draw.triangles.tobytes())
            if key not in indices:
                indices[key]=len(shapes)
                shapes.append((texture,draw.uvs,draw.triangles))
            color=np.round(np.clip(draw.color,0,1)*255).astype('B').tobytes()
            frames.write(struct.pack("<H",indices[key])+color)
            points=(draw.vertices-origin)/extent
            frames.write(np.asarray(points,dtype="<f4").tobytes())
    if rig.unsupported:
        raise ValueError(str(rig.unsupported))
    with path.open("wb") as data:
        data.write(b"SBM1"+struct.pack("<4H",fps,count,len(names),len(shapes)))
        for name in names:
            data.write(struct.pack("<4f",*coords[name]))
        for texture,uv,tri in shapes:
            data.write(struct.pack("<h2H",texture,len(uv),tri.size))
            data.write(np.asarray(uv,dtype="<f4").tobytes())
            data.write(np.asarray(tri,dtype="<u2").tobytes())
        data.write(frames.getvalue())
    meta(path)
    print(path.name, count, path.stat().st_size, flush=True)


