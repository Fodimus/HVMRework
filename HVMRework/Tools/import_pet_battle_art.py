"""Bake original battle companion sheets and clip metadata. Requires Pillow and NumPy.

Run with --auras-only to refresh all standing figures without rebuilding the three
common-sphere attack sheets. --defense-only, --critical-only and --utility-only
limit the selection to pets that give the corresponding fourth-slot bonus.
--output can point outside the Unity project.
"""
import argparse
import json
from pathlib import Path
import numpy as np
from PIL import Image

from battle_figure_rig import Rig, load_regions
from import_battle_figures import DEFAULT_ARCHIVE, render, visible_bounds
from import_navigation_maps import RESOURCES


OUTPUT = RESOURCES / "Presentation/Pets"
FRAMES = 16
COMMON = (5104, 5105, 5110)
AURAS = (5109, 5111, 5112, 5119, 5121, 5124, 5126, 5132, 5134, 5135,
         5136, 5138, 5142, 5143, 5146, 5148, 5156, 5157, 5161, 5163)
DEFENSIVE = (5113, 5115, 5116, 5123, 5125, 5128, 5133, 5145, 5158, 5166)
CRITICAL = (5103, 5114, 5117, 5120, 5130, 5131, 5144, 5149, 5151, 5153, 5155, 5167)
UTILITY = (5102, 5106, 5122, 5147, 5152, 5154, 5159, 5160, 5164)


def bake_actor(archive, output, unit_id, rig_name):
    keys = ("idle", "atk") if unit_id in COMMON else ("idle",)
    rig = Rig(archive, rig_name, set(keys))
    clips = {}
    for key in keys:
        if key not in rig.clips or rig.clips[key][0] <= 0:
            raise ValueError(f"Missing {key} animation for {unit_id} ({rig_name})")
        clips[key] = [rig.pose(key, rig.clips[key][0] * i / FRAMES) for i in range(FRAMES)]
    bounds = [visible_bounds(pose) for poses in clips.values() for pose in poses]
    low = np.min([b[0] for b in bounds], axis=0)
    high = np.max([b[1] for b in bounds], axis=0)
    center = (low + high) / 2
    side = max(high-low) + 12
    low, high = center-side/2, center+side/2
    # The octopus's tentacles sweep far beyond its idle silhouette. Keep a common origin
    # for both clips while giving that silhouette enough pixels to stay readable.
    idle_sizes = [size[1]-size[0] for size in bounds[:FRAMES]]
    idle_fraction = float(np.max(idle_sizes)/side)
    display_size = max(164, round(85/idle_fraction))
    cell = 128 if display_size<=200 else 256
    scale = (cell-2)/side
    for key, poses in clips.items():
        sheet = Image.new("RGBA", (cell*4, cell*4))
        for i, pose in enumerate(poses):
            frame = render(pose, scale, low, high).crop((0, 0, cell-2, cell-2))
            if not frame.getchannel("A").getbbox():
                raise ValueError(f"Empty companion pose {unit_id}/{key}/{i}")
            sheet.paste(frame, ((i%4)*cell+1, (i//4)*cell+1))
        sheet.save(output/f"{unit_id}-{key}.png")
    print(f"{unit_id} {rig_name}: {', '.join(keys)}" +
          (f" ({', '.join(sorted(rig.unsupported))})" if rig.unsupported else ""), flush=True)
    return dict(Id=unit_id, Idle=rig.clips["idle"][0],
                Attack=rig.clips["atk"][0] if "atk" in clips else 0, DisplaySize=display_size)


def bake_common_effects(archive, output):
    roots = [archive/"port-assets"/group for group in ("additional", "main")]
    sprites = [load_regions(roots[0]/"gamedata/anim"/name, roots) for name in ("PetGoblin", "PetOctopus")]
    Image.fromarray(sprites[0]["Bomb_1"]).save(output/"ScreamerBomb.png")
    blast = [Image.fromarray(sprites[0][f"Fire_Splash_{i:02}"]) for i in (6,7,9,10,12,13,15,16,18)]
    width, height = max(frame.width for frame in blast), max(frame.height for frame in blast)
    strip = Image.new("RGBA", (3*width, 3*height))
    for i, frame in enumerate(blast):
        strip.paste(frame, ((i%3)*width+(width-frame.width)//2, (i//3)*height+(height-frame.height)//2))
    strip.save(output/"ScreamerImpact.png")
    Image.fromarray(sprites[1]["Blast"]).save(output/"OctopusPulse.png")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    subset = parser.add_mutually_exclusive_group()
    subset.add_argument("--auras-only", action="store_true")
    subset.add_argument("--defense-only", action="store_true")
    subset.add_argument("--critical-only", action="store_true")
    subset.add_argument("--utility-only", action="store_true", help="Bake accuracy, evasion, lifesteal and penetration pets.")
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    rows = json.loads((args.archive/"game-tables/live-balance/units.json").read_text(encoding="utf-8-sig"))
    aura_ids = AURAS + DEFENSIVE + CRITICAL + UTILITY
    rigs = {row["id"]: row["skelet"] for row in rows if row["id"] in COMMON + aura_ids}
    clips = []
    additions = aura_ids
    if args.utility_only:
        additions = UTILITY
    elif args.critical_only:
        additions = CRITICAL
    elif args.defense_only:
        additions = DEFENSIVE
    if args.auras_only or args.defense_only or args.critical_only or args.utility_only:
        existing = json.loads((OUTPUT/"BattleClips.json").read_text(encoding="utf-8-sig"))
        clips = [clip for clip in existing["Clips"] if clip["Id"] not in additions]
        if not set(COMMON).issubset(clip["Id"] for clip in clips):
            raise ValueError("Missing earlier companion metadata; run without a subset to rebuild it.")
    else:
        clips = [bake_actor(args.archive, args.output, uid, rigs[uid]) for uid in COMMON]
        bake_common_effects(args.archive, args.output)
    clips.extend(bake_actor(args.archive, args.output, uid, rigs[uid]) for uid in additions)
    manifest = {"Clips": sorted(clips, key=lambda clip: clip["Id"])}
    (args.output/"BattleClips.json").write_text(json.dumps(manifest, indent=2)+"\n", encoding="utf-8")


if __name__ == "__main__":
    main()
