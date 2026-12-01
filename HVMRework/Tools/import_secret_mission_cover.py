"""Bake the observed Secret Mission covers from their published animations."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import csv
import hashlib
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
import uuid

import numpy as np
from PIL import Image

from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, Rig, render


DESTINATION = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/SecretMission"
CELL = (180, 330)
COLUMNS = 16
# The first chapter uses the sixth illustration in the original cover order.
COVERS = {1: (6, 16, (-4., 0.), "CoverLoop"), 2: (2, 8, (0., -3.), "Cover2Loop")}


def draw_row(task):
    archive, folder, chapter, row = task
    number, seconds, origin, _ = COVERS[chapter]
    rig = Rig(archive, f"story_event_ch_{number}", {"loop"}, folder=folder)
    duration = rig.clips["loop"][0]
    assert duration == seconds and not rig.unsupported
    strip = Image.new("RGBA", (CELL[0] * COLUMNS, CELL[1]))
    # The original cover has a fixed full-bleed frame around its animation.
    origin = np.array(origin)
    scale = CELL[0] / 250.
    extent = np.array(CELL) / scale
    for column in range(COLUMNS):
        index = row * COLUMNS + column
        pose = rig.pose("loop", index / 12)
        picture = render(pose, scale, origin, origin + extent)
        strip.paste(picture, (CELL[0] * column, 0))
    return strip


def bake(archive, chapter, output):
    sys.path.insert(0, str(archive / "recovery-tools"))
    from export_art import entries, texture

    number, seconds, _, stem = COVERS[chapter]
    destination = DESTINATION / f"{stem}.png"
    rows = seconds * 12 // COLUMNS
    with (archive / "active-catalog.csv").open(encoding="utf-8-sig") as stream:
        key = hashlib.md5(f"images/animations/story_event_ch_{number}.nxa".encode()).hexdigest()
        source = next(row["local_file"] for row in csv.DictReader(stream) if row["path_hash"] == key)
    with TemporaryDirectory() as scratch:
        folder = Path(scratch)
        for name, data in entries((archive / source).read_bytes()):
            if name.suffix == ".nxi":
                suffix, data = texture(data)
                name = name.with_suffix(suffix)
            (folder / name).write_bytes(data)
        sheet = Image.new("RGBA", (CELL[0] * COLUMNS, CELL[1] * rows))
        with ProcessPoolExecutor(4) as pool:
            for i, strip in enumerate(pool.map(draw_row, ((archive, folder, chapter, i) for i in range(rows)))):
                sheet.paste(strip, (0, i * CELL[1]))
        output = output or destination
        output.parent.mkdir(exist_ok=True, parents=True)
        sheet.save(output)
    meta = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/Speaker1Loop.png.meta"
    guid = uuid.uuid5(uuid.NAMESPACE_URL, destination.relative_to(PROJECT).as_posix()).hex
    lines = ["guid: " + guid if value.startswith("guid: ") else value for value in meta.read_text().splitlines()]
    Path(str(output) + ".meta").write_text("\n".join(lines) + "\n", encoding="utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--chapter", type=int, choices=COVERS, default=1)
    parser.add_argument("--output", type=Path)
    options = parser.parse_args()
    bake(options.archive, options.chapter, options.output)
