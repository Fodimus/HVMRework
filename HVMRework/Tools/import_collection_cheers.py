"""Bake the archived Cheer motion for collection heroes missing from ActorMotion."""
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
import argparse
import json
import shutil

import import_first_stage_motion as motion
from web_ui_skins import ROOT, meta


PRESENTATION = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation"
ARCHIVE = ROOT.parent / "BattleArenaRPG-184531"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def bake(job):
    row, output = job
    motion.CELL = 144
    motion.FPS = 12
    receipt = output / (str(row[0]) + ".json")
    if receipt.exists():
        record = read(receipt)
        image = output / (record["texture"] + ".png")
        if image.is_file() and motion.file_digest(image) == record["sha256"]:
            return record
    record = motion.bake((ARCHIVE, output, row))
    receipt.write_text(json.dumps(record), encoding="utf-8")
    return record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--jobs", type=int, default=4)
    args = parser.parse_args()
    tables = ARCHIVE / "game-tables"
    units = read(tables / "live-balance/units.json")
    animations = {a["name"]: a["anim"] for a in read(tables / "updates/animations.json")}
    existing = {c["unitId"] for c in read(PRESENTATION / "ActorMotion/Clips.json")["clips"]
                if c["action"] == "cheer" and not c["firstEpisodeLook"]}
    rigs = {r["unit"]: r["skeleton"] for r in read(ROOT / "Tools/roster_figure_sources.json")["figures"]}
    staging = ROOT.parent / "FigureStaging/CollectionCheers-144-12"
    staging.mkdir(parents=True, exist_ok=True)
    jobs = []
    for unit in sorted(units, key=lambda u: u["id"]):
        if unit["unit_type"] == 1 and unit["id"] not in existing:
            rig = rigs[unit["id"]]
            timing = animations[rig]["Cheer"].get("duration", 0)
            jobs.append(((unit["id"], rig, "cheer", timing, 0, False), staging))
    with ProcessPoolExecutor(max_workers=args.jobs) as pool:
        clips = list(pool.map(bake, jobs))
    destination = PRESENTATION / "HeroCheers"
    destination.mkdir(exist_ok=True)
    meta(destination, PRESENTATION / "ActorMotion.meta")
    for c in clips:
        for suffix in (["", "_detail"] if c.get("detailSha256") else [""]):
            image = destination / (c["texture"] + suffix + ".png")
            staged = staging / image.name
            if not image.is_file() or motion.file_digest(image) != motion.file_digest(staged):
                shutil.copyfile(staged, image)
            meta(image, PRESENTATION / "ActorMotion/1_cheer.png.meta")
    manifest = destination / "Clips.json"
    manifest.write_text(json.dumps({"clips": clips}, separators=(",", ":")), encoding="utf-8")
    meta(manifest, PRESENTATION / "ActorMotion/Clips.json.meta")
    print(f"Exported {len(clips)} cheers, {len(existing)} existing motions.", flush=True)


if __name__ == "__main__":
    main()
