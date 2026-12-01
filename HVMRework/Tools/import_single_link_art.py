"""Bake the published one-link spell rigs into RGBA atlases and a presentation manifest.

Run from the Unity project with python Tools/import_single_link_art.py. Each frame is
sampled in the center of one original 30 Hz interval. Atlas rows start at the top.
The manifest retains the source aspect ratio and normalized, bottom-left UV anchors.
"""
import argparse
import json
import math
from pathlib import Path
import shutil
import tempfile

import numpy as np
from PIL import Image

from battle_figure_rig import Rig
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, render

RESOURCE = "BattleArena/Presentation/Effects/SingleLink/"
CELL_WIDTH, CELL_HEIGHT = 512, 128
# Rigs supplied with the owning unit. BossHeroLightning uses HeroLightning's same effect.
SETS = (
    ("HeroOwl", "loop", (212,)),
    ("HeroLightning", "loop", (333, 50333)),
    ("HeroKerrigan", "loop", (5373,)),
    ("HeroFamily", "start", (6193,)),
    ("HeroGaige", "start", (6913,)),
    ("HeroHighlander", "start", (1000012,)),
    ("HeroMoonWitch", "start", (1000052,)),
)


def bake_rig(archive, source, effect, clip):
    # The isolated working folder preserves the complete atlas and its original texture.
    with tempfile.TemporaryDirectory() as folder:
        work = Path(folder)
        for ext in (".bin", ".atlas"):
            shutil.copyfile(source / (effect + ext), work / ("skeleton" + ext))
        shutil.copyfile(source / "skeleton.png", work / "skeleton.png")
        rig = Rig(archive, effect, {clip}, folder=work)
        duration = rig.clips[clip][0]
        count = max(1, round(duration * 30))
        poses = [rig.pose(clip, (i + .5) * duration / count, allow_empty=True) for i in range(count)]
        if rig.unsupported:
            raise ValueError(f"{effect}: unsupported tracks or attachments {rig.unsupported}")
    points = np.concatenate([draw.vertices for pose in poses for draw in pose])
    low = np.floor(np.minimum(points.min(axis=0), np.zeros(2))) - 2
    high = np.ceil(np.maximum(points.max(axis=0), np.zeros(2))) + 2
    # Locate the visible artwork once, rather than recentering individual frames.
    scale = min(1024 / (high[0] - low[0]), 256 / (high[1] - low[1]))
    rendered = [render(pose, scale, low, high) for pose in poses]
    boxes = [bounds for frame in rendered if
             (bounds := frame.getchannel("A").point(lambda a: 255 if a > 2 else 0).getbbox())]
    if not boxes:
        raise ValueError(f"{effect}: empty clip")
    root = -low * scale
    x0 = min(math.floor(root[0]), min(b[0] for b in boxes)) - 2
    x1 = max(math.ceil(root[0]), max(b[2] for b in boxes)) + 2
    y0 = min(math.floor(root[1]), min(b[1] for b in boxes)) - 2
    y1 = max(math.ceil(root[1]), max(b[3] for b in boxes)) + 2
    width, height = x1 - x0, y1 - y0
    # No explicit named target bone is present across all seven rigs. The presentation
    # keeps authored origin (0,0), stretches forward to the rightmost visible art, and
    # leaves all overshoot on the caster's side intact. Bounds are fixed for the clip.
    tip = max(b[2] for b in boxes)
    if tip <= root[0]:
        raise ValueError(f"{effect}: cannot derive forward extent")
    columns = 2
    rows = 1 << ((count + columns - 1) // columns - 1).bit_length()
    sheet = Image.new("RGBA", (columns * CELL_WIDTH, rows * CELL_HEIGHT))
    for i, frame in enumerate(rendered):
        cell = frame.crop((x0, y0, x1, y1)).resize((CELL_WIDTH, CELL_HEIGHT), Image.Resampling.LANCZOS)
        sheet.paste(cell, ((i % columns) * CELL_WIDTH, (i // columns) * CELL_HEIGHT))
    return sheet, dict(Effect=effect, Sheet=RESOURCE + effect, Clip=clip,
                       Duration=round(duration, 7), Frames=count, Columns=columns, Rows=rows,
                       Width=round(width / scale, 5), Height=round(height / scale, 5),
                       OriginX=round((root[0] - x0) / width, 7), OriginY=round((y1 - root[1]) / height, 7),
                       EndX=round((tip - x0) / width, 7), EndY=round((y1 - root[1]) / height, 7))


def bake(archive, output):
    archive = archive.resolve()
    skills = json.loads((archive / "game-tables/live-balance/skills.json").read_text(encoding="utf-8-sig"))
    by_id = {skill["id"]: skill for skill in skills}
    if by_id[52].get("chain_effect"):
        raise ValueError("Siren now has a distinct source effect; review the manifest")
    output.mkdir(parents=True, exist_ok=True)
    entries = []
    for source_folder, clip, ids in SETS:
        effect = by_id[ids[0]]["chain_effect"]
        if any(by_id[id_]["chain_effect"] != effect or by_id[id_]["track_type"] != 2 for id_ in ids):
            raise ValueError(f"Source effect changed for {ids}")
        source = archive / "port-assets/additional/gamedata/anim" / source_folder
        sheet, entry = bake_rig(archive, source, effect, clip)
        sheet.save(output / (effect + ".png"), optimize=True)
        entries.extend(dict(SkillId=id_, **entry) for id_ in ids)
    manifest = {"Entries": sorted(entries, key=lambda row: row["SkillId"])}
    (output / "Clips.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=PROJECT / "Assets/BattleArena/Resources" / RESOURCE)
    args = parser.parse_args()
    bake(args.archive, args.output)
