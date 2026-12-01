"""Export shared uGUI meshes for page turning and the illustrated mission covers."""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

import numpy as np
from PIL import Image

from ui_illustration_motion import atlas,write_clip
from battle_figure_rig import Rig
from import_secret_book_opening import archive, source, output, project, attach_pages, print_page


pages = ("ch_left_start2", "ch_right_start", "ch_left_new", "ch_right_next")


def export_reader():
    actions=("open","forward","backward")
    rig=Rig(archive,"story_book",set(actions),folder=source)
    images={}
    for number in range(1,11):
        texts=json.loads((output / f"Chapter{number}.json").read_text(encoding="utf-8"))
        for side,label in enumerate(("left","right"),1):
            image=Image.open(output / f"Chapter{number}Page{side}.png").convert("RGBA")
            images[f"printed{number}_{side}"]=print_page(image,texts[label])
    for key,pixels in rig.regions.items():
        images[key]=Image.fromarray(pixels)
    names=list(images)  # First twenty rectangles are the ordered printed pages.
    coords=atlas(images,output/"MotionAtlas.png",4096)
    for clip in actions:
        rig=Rig(archive,"story_book",{clip},folder=source)
        attach_pages(rig,clip,1)
        write_clip(rig,clip,output/(clip.title()+"Motion.bytes"),coords,names,
                   np.array([100.,0.]),np.array([1040.,720.]),24,False,pages)


def export_cover(chapter):
    sys.path.insert(0,str(archive/"recovery-tools"))
    from export_art import entries,texture
    with (archive/"active-catalog.csv").open(encoding="utf-8-sig") as stream:
        number=(6,2,3,4,5,1,7,8,9,10)[chapter-1]
        key=hashlib.md5(f"images/animations/story_event_ch_{number}.nxa".encode()).hexdigest()
        record=next(row for row in csv.DictReader(stream) if row["path_hash"]==key)
    destination=output.parent/"SecretMission"
    with TemporaryDirectory() as tmp:
        folder=Path(tmp)
        for name,data in entries((archive/record["local_file"]).read_bytes()):
            if name.suffix==".nxi":
                ext,data=texture(data); name=name.with_suffix(ext)
            (folder/name).write_bytes(data)
        rig=Rig(archive,str(number),{"loop"},folder=folder)
        images={key:Image.fromarray(pixels) for key,pixels in rig.regions.items()}
        coords=atlas(images,destination/f"Cover{chapter}Atlas.png",2048)
        write_clip(rig,"loop",destination/f"Cover{chapter}Motion.bytes",coords,list(images),
                   np.array([0.,0.]),np.array([250.,458.3]),12,True)


if __name__=="__main__":
    args=argparse.ArgumentParser(description=__doc__)
    args.add_argument("--cover",type=int,choices=range(1,11),nargs="+")
    options=args.parse_args()
    if options.cover:
        for chapter in options.cover:
            export_cover(chapter)
    else:
        export_reader()
