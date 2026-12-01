"""Rasterize a reference reader clip for comparison with the runtime animation mesh."""
import argparse
import json
import math
from pathlib import Path
import struct
import uuid

import numpy as np
from PIL import Image, ImageDraw, ImageFont

from battle_figure_rig import Attachment, Rig, RigReader
from import_battle_figures import render


project = Path(__file__).resolve().parents[1]
archive = project.parent / "BattleArenaRPG-184531"
source = archive / "port-assets/main/images/animations/story_book"
output = project / "Assets/BattleArena/Resources/BattleArena/Presentation/SecretBook"


def print_page(image, bubbles):
    ink = ImageDraw.Draw(image)
    font_file = archive / "extracted/loader/data/fonts/Play-Bold.ttf"
    for bubble in bubbles:
        width, height = bubble["w"]*image.width, bubble["h"]*image.height
        for size in range(19, 10, -1):
            font = ImageFont.truetype(str(font_file), size)
            lines = [""]
            for word in bubble["text"].split():
                joined = (lines[-1]+" "+word).strip()
                if lines[-1] and ink.textlength(joined, font=font) > width:
                    lines.append(word)
                else:
                    lines[-1] = joined
            if len(lines)*(size+1) <= height:
                break
        cx = bubble["x"]*image.width + width/2
        cy = bubble["y"]*image.height + height/2
        for i, line in enumerate(lines):
            ink.text((cx, cy+(i-(len(lines)-1)/2)*(size+1)), line,
                     fill=(91,47,23,255), font=font, anchor="mm")
    return image


def attach_pages(rig, clip, chapter):
    reader = RigReader(source / "skeleton.bin")
    header = struct.unpack_from("<HHff8H", reader.data)
    offset = header[0]
    for _ in range(sum(header[4:7])):
        offset = reader.next(offset)
    slots = {}
    for i in range(header[7]):
        slots[reader.text(offset, reader.shorts(offset,2)[1])] = i
        offset = reader.next(offset)
    printed = [(chapter, "ch_left_start2", 1), (chapter, "ch_right_start", 2)]
    if clip != "open":
        printed = [(1,"ch_left_start2",1),(1,"ch_right_start",2),
                   (2,"ch_left_new",1),(2,"ch_right_next",2)]
    for number, slot_name, page in printed:
        side, left, top = ("left",-421,279) if page == 1 else ("right",8,281)
        bubbles = json.loads((output / f"Chapter{number}.json").read_text(encoding="utf-8"))
        image = Image.open(output / f"Chapter{number}Page{page}.png").convert("RGBA")
        rig.regions[slot_name] = np.asarray(print_page(image, bubbles[side]))
        slot = slots[slot_name]
        _, bone, color = rig.slots[slot]
        rig.slots[slot] = (slot_name, bone, color)
        vertices = np.array([[left,top,1],[left+397,top,1],
                             [left+397,top-554,1],[left,top-554,1]])
        rig.attachments[slot,slot_name] = Attachment(0,slot_name,vertices,
            np.array([[0,0],[1,0],[1,1],[0,1]]),np.array([[0,1,2],[0,2,3]]),np.ones(4))


def bake(chapter,clip):
    rig = Rig(archive,"story_book",{clip},folder=source)
    attach_pages(rig,clip,chapter)
    duration = rig.clips[clip][0]
    frames = round(duration*24)
    # Origin and size are in the original rig's local coordinates. Keep every
    # frame registered to the stationary open binding, including the rising lid.
    minimum, extent = np.array([100.,0.]), np.array([1040.,720.])
    scale, columns = .48, 8
    w,h = np.ceil(extent*scale).astype(int)
    sheet = Image.new("RGBA",(w*columns,h*math.ceil(frames/columns)))
    for i in range(frames):
        frame = render(rig.pose(clip,i*duration/(frames-1)), scale, minimum, minimum+extent)
        sheet.paste(frame,(i%columns*w,i//columns*h))
    assert not rig.unsupported, rig.unsupported
    references = output / "Source~"
    references.mkdir(exist_ok=True)
    dest = references / (f"Opening{chapter}.png" if clip == "open" else clip.title()+".png")
    sheet.save(dest)
    guid = uuid.uuid5(uuid.NAMESPACE_URL,dest.relative_to(project).as_posix()).hex
    template = (output / "Chapter1Page1.png.meta").read_text(encoding="utf-8")
    Path(str(dest)+".meta").write_text("\n".join("guid: "+guid if line.startswith("guid: ") else
        line.replace("maxTextureSize: 2048","maxTextureSize: 4096") for line in template.splitlines())+"\n",encoding="utf-8")
    print(dest.name,frames,sheet.size,duration)


if __name__ == "__main__":
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("chapter",type=int,default=1,nargs="?")
    args.add_argument("--clip",choices=["open","forward","backward"],default="open")
    options = args.parse_args()
    bake(options.chapter,options.clip)
