"""Bake the campaign dialogue speakers' idle loops from their original rigs."""
import argparse
from concurrent.futures import ProcessPoolExecutor
import math
from pathlib import Path
import uuid

import numpy as np
from PIL import Image

from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, Rig, render, visible_bounds


DESTINATION = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle"
# Match the resting portrait's framing. Leave room for the sword and helmet at the
# extremes of the loop. All frames share one origin, including the listener's poses.
SIDE_PADDING = .08
TOP_PADDING = .04
COLUMNS = 5
FPS = 25


def bake(task):
    archive, output, unit, rig_name, display_width = task
    rig = Rig(archive, rig_name, {"idle"})
    duration = rig.clips["idle"][0]
    assert duration > 0 and not rig.unsupported
    first = rig.pose("idle", 0)
    low, high = visible_bounds(first)
    # The public battle close-ups extend to different points below the fighters' weapons.
    crop_height = {4: .77, 10: .75}.get(unit, .70)
    high[1] = low[1] + crop_height * (high[1] - low[1])
    low -= 3
    high += 3
    resting_scale = 560 / (high[1] - low[1])
    resting = render(first, resting_scale, low, high)
    box = np.array(resting.getchannel("A").getbbox())
    resting_origin = low + box[:2] / resting_scale
    resting_size = (box[2:] - box[:2]) / resting_scale
    origin = resting_origin - resting_size * [SIDE_PADDING, TOP_PADDING]
    extent = resting_size * [1 + 2 * SIDE_PADDING, 1 + TOP_PADDING]
    scale = display_width / resting_size[0]
    cell = np.ceil(extent * scale).astype(int)
    frames = round(duration * FPS)
    rows = math.ceil(frames / COLUMNS)
    sheet = Image.new("RGBA", (int(COLUMNS * cell[0]), int(rows * cell[1])))
    assert max(sheet.size) <= 4096
    for i in range(frames):
        pose = rig.pose("idle", i * duration / frames)
        frame = render(pose, scale, origin, origin + extent)
        sheet.paste(frame, (int(i % COLUMNS * cell[0]), int(i // COLUMNS * cell[1])))
    dest = output / f"Speaker{unit}Loop.png"
    output.mkdir(parents=True, exist_ok=True)
    sheet.save(dest)
    logical_path = (DESTINATION / dest.name).relative_to(PROJECT).as_posix()
    guid = uuid.uuid5(uuid.NAMESPACE_URL, logical_path).hex
    template = (DESTINATION / "Speaker1.png.meta").read_text(encoding="utf-8")
    lines = [("guid: " + guid if line.startswith("guid: ") else
              line.replace("maxTextureSize: 2048", "maxTextureSize: 4096"))
             for line in template.splitlines()]
    Path(str(dest) + ".meta").write_text("\n".join(lines) + "\n", encoding="utf-8")
    return f"{rig_name}: {frames} frames in {COLUMNS}x{rows} cells, {duration:g} s; {sheet.size}"


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=DESTINATION)
    parser.add_argument("--units", type=int, nargs="+", choices=(1, 4, 10, 19, 31, 37, 524))
    args = parser.parse_args()
    tasks = [(args.archive, args.output, 1, "HeroThunder_rare_1", 416),
             (args.archive, args.output, 4, "HeroRaven_rare_1", 390),
             (args.archive, args.output, 19, "HeroDarkLord", 371),
             (args.archive, args.output, 10, "HeroAccFang", 200),
             (args.archive, args.output, 31, "HeroWerewolf", 290),
             (args.archive, args.output, 37, "HeroHarpy", 250),
             (args.archive, args.output, 524, "HeroDemon", 310)]
    if args.units:
        tasks = [task for task in tasks if task[2] in args.units]
    with ProcessPoolExecutor(2) as pool:
        print("\n".join(pool.map(bake, tasks)))
