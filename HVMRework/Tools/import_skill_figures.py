"""Bake casting animations for the manual and automatic assignments in the SkillCoverage TSV.

Refresh the checked-in assignment list with --routes <report.tsv> --write-selection
Tools/skill_figure_assignments.tsv. Use --work-dir <directory> to resume an interrupted bake.
"""
import argparse
from concurrent.futures import ProcessPoolExecutor, as_completed
from collections import defaultdict
import csv
import json
from pathlib import Path
import shutil
import tempfile
import uuid

import numpy as np
from PIL import Image

from import_battle_figures import CELL, DEFAULT_ARCHIVE, FRAME_PIXELS, PROJECT, Rig, file_digest, render, visible_bounds


SELECTION = Path(__file__).with_name("skill_figure_assignments.tsv")
# The fourth Venom slot is a death trigger. The base rig has
# nine clips and no "pasv" animation. Avoid associating a different clip with it.
NO_CAST_CLIP = {(580, 5804): ("HeroVenom", "pasv")}
COLUMNS, ROWS = 8, 4
FRAMES = ROWS * COLUMNS
# HeroSpider/atk2 carries the travelling swarm, stains and their shadows in the actor rig.
# Projectile5612 draws those attachments separately at the simulation's projectile position.
SPIDER_PROJECTILE_SLOTS = frozenset(range(1, 13)) | {19, 22, 23, 26, 27, 63, 144, 146, 147, 148}
OUTPUT = PROJECT / 'Assets/BattleArena/Resources/BattleArena/Presentation/SkillActors'


def read(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def bake(task):
    archive, output, unit, skill = task
    action = skill['actions'][0]
    rig = Rig(archive, unit['skelet'], {'idle', action.lower()})
    key = action.lower()
    duration = rig.clips[key][0]
    if duration <= 0:
        raise ValueError(f'Invalid duration for {unit["name"]}/{action}')
    idle_min, idle_max = visible_bounds(rig.pose('idle', 0))
    foot = np.array([(idle_min[0] + idle_max[0])/2, idle_max[1]])
    # Teleports and transformations can hide the caster for part of the animation.
    excluded = SPIDER_PROJECTILE_SLOTS if skill['id'] == 5612 else frozenset()
    poses = [rig.pose(key, duration * i / FRAMES, allow_empty=True, excluded_slots=excluded)
             for i in range(FRAMES)]
    if not any(poses):
        raise ValueError(f'No visible pose in {unit["name"]}/{action}')
    phase_bounds = [visible_bounds(pose, allow_faint=True) if pose else None for pose in poses]
    if not any(box is not None for box in phase_bounds):
        raise ValueError(f'All frames transparent in {unit["name"]}/{action}')
    bounds = [(idle_min, idle_max)] + [box for box in phase_bounds if box is not None]
    low = np.min([b[0] for b in bounds], axis=0)
    high = np.max([b[1] for b in bounds], axis=0)
    center = (high + low)/2
    side = max(high-low) + 18
    minimum, maximum = center - side/2, center + side/2
    scale = FRAME_PIXELS / side
    pivot = ((foot-minimum)*scale+1)/CELL
    sheet = Image.new('RGBA', (COLUMNS*CELL, ROWS*CELL))
    side_to_height = float(side / (idle_max[1] - idle_min[1]))
    detail = None
    if side_to_height > 5.5:
        # Preserve the resolution of the caster when a distant effect shares its animation.
        # Align the detail rectangle to exact texels of the outer sheet.
        size = max(4, round(2.6 * FRAME_PIXELS / side_to_height))
        origin = np.rint((((idle_min + idle_max) / 2) - minimum) * scale + 1 - size / 2)
        left, top = np.clip(origin.astype(int), 0, CELL - size)
        detail_min = minimum + (np.array([left, top]) - 1) / scale
        detail_side = size / scale
        detail = Image.new('RGBA', sheet.size)
    for frame, pose in enumerate(poses):
        if phase_bounds[frame] is None:
            continue
        drawing = render(pose, scale, minimum, maximum).crop((0,0,FRAME_PIXELS,FRAME_PIXELS))
        x, y = frame % COLUMNS*CELL, frame // COLUMNS*CELL
        sheet.paste(drawing, (x+1, y+1))
        if detail is not None:
            center_tile = render(pose, CELL / detail_side, detail_min, detail_min + detail_side)
            detail.paste(center_tile.crop((0, 0, CELL, CELL)), (x, y))
            sheet.paste((0, 0, 0, 0), (x+left, y+top, x+left+size, y+top+size))
    filename = output / f'{skill["id"]}.png'
    sheet.save(filename, optimize=True)
    info = {'unitId': unit['id'], 'skillId': skill['id'], 'rig': unit['skelet'], 'action': action,
            'duration': duration, 'frames': FRAMES, 'columns': COLUMNS, 'rows': ROWS,
            'sideToHeight': side_to_height, 'footX': float(pivot[0]),
            'footY': float(pivot[1]), 'textureSha256': file_digest(filename)}
    if detail is not None:
        detail_file = output / f'{skill["id"]}_detail.png'
        detail.save(detail_file, optimize=True)
        info.update(detailLeft=left/CELL, detailTop=top/CELL, detailSize=size/CELL,
                    detailSha256=file_digest(detail_file))
    return info


def read_assignments(path, coverage=False):
    selected = defaultdict(lambda: {"manual": set(), "automatic": set()})
    with path.open(encoding="utf-8-sig", newline="") as stream:
        for row in csv.DictReader(stream, delimiter="\t"):
            unit = int(row["unit_id"])
            if coverage:
                route = row["route"]
                if route in ("manual", "automatic"):
                    selected[unit][route].add(int(row["skill_id"]))
            else:
                for route in ("manual", "automatic"):
                    selected[unit][route].update(int(key) for key in row[route].split(",") if key)
    return selected


def write_selection(path, selected):
    with path.open("w", encoding="utf-8", newline="") as stream:
        writer = csv.writer(stream, delimiter="\t", lineterminator="\n")
        writer.writerow(("unit_id", "manual", "automatic"))
        for unit, actions in sorted(selected.items()):
            writer.writerow((unit, *(",".join(map(str, sorted(actions[key]))) for key in ("manual","automatic"))))


def sprite_files(record):
    skill = record["skillId"]
    yield f"{skill}.png", record["textureSha256"]
    if "detailSha256" in record:
        yield f"{skill}_detail.png", record["detailSha256"]


def valid_record(record, root, unit, skill):
    return (record and record.get("skillId") == skill["id"] and record.get("rig") == unit["skelet"]
            and record.get("action") == skill["actions"][0] and record.get("duration", 0) > 0
            and all((root/name).is_file() and file_digest(root/name) == sha for name, sha in sprite_files(record)))


def texture_import_settings(destination):
    meta = destination.with_suffix(".png.meta")
    template = OUTPUT / "10.png.meta"
    if destination.parent.resolve() != OUTPUT.resolve() or meta.exists() or not template.is_file():
        return
    relative = destination.resolve().relative_to(PROJECT.resolve()).as_posix()
    guid = uuid.uuid5(uuid.NAMESPACE_URL, relative).hex
    lines = template.read_text(encoding="utf-8").splitlines()
    if sum(line.startswith("guid: ") for line in lines) != 1:
        raise ValueError(f"Missing texture GUID in {template}")
    staged = meta.with_suffix(".partial")
    staged.write_text("\n".join("guid: " + guid if line.startswith("guid: ") else line for line in lines) + "\n",
                      encoding="utf-8")
    staged.replace(meta)


def verify_installed(root, expected, units, skills):
    entries = read(root/"Clips.json")["clips"]
    pairs = {(row["unitId"], row["skillId"]) for row in entries}
    if len(pairs) != len(entries) or pairs != expected:
        raise ValueError(f"Manifest differs from assigned actions. Missing {expected-pairs}, extra {pairs-expected}")
    files = {}
    shared = {}
    for row in entries:
        unit, skill = row["unitId"], row["skillId"]
        if row["rig"] != units[unit]["skelet"] or row["action"] != skills[skill]["actions"][0]:
            raise ValueError(f"Incorrect owner rig or action for {unit}/{skill}")
        shared_row = {key:value for key,value in row.items() if key != "unitId"}
        if shared.setdefault(skill, shared_row) != shared_row:
            raise ValueError(f"Two owners have different clips for {skill}")
        if row["frames"] != row["columns"]*row["rows"] or row["duration"] <= 0:
            raise ValueError(f"Invalid frame count or time for {skill}")
        for name, expected_hash in sprite_files(row):
            if name in files:
                continue
            path = root/name
            if file_digest(path) != expected_hash:
                raise ValueError(f"Sheet checksum differs: {path}")
            with Image.open(path) as img:
                if img.mode != "RGBA" or img.size != (row["columns"]*CELL, row["rows"]*CELL):
                    raise ValueError(f"Unexpected PNG mode or dimensions: {path}")
                img.verify()
            files[name] = path.stat().st_size
    print(f"Verified {len(entries)} assignments, {len(shared)} unique skills, {len(files)} RGBA sheets, "
          f"{sum(files.values())} bytes")


def bake_cached(task):
    archive, working, unit, skill = task
    record = bake(task)
    receipt = working/"receipts"/f"{skill['id']}.json"
    pending = receipt.with_suffix(".partial")
    pending.write_text(json.dumps(record,ensure_ascii=False), encoding="utf-8")
    pending.replace(receipt)
    return record


def build(args, work):
    selected = read_assignments(args.routes or SELECTION, bool(args.routes))
    if args.write_selection:
        if not args.routes:
            raise ValueError("--write-selection requires the original --routes report")
        write_selection(args.write_selection, selected)
        return
    tables = args.archive/"game-tables/live-balance"
    units = {r["id"]: r for r in read(tables/"units.json")}
    skills = {r["id"]: r for r in read(tables/"skills.json")}
    assigned = {r["id"]: {slot["skill_id"] for slot in r["groups"]} for r in read(tables/"skill_slots.json")}
    base = args.output
    base.mkdir(parents=True, exist_ok=True)
    target = base/"Clips.json"
    old = {(r["unitId"], r["skillId"]): r for r in read(target)["clips"]} if target.exists() else {}
    owners = defaultdict(list)
    source_pairs = {(unit,skill) for unit,kinds in selected.items() for ids in kinds.values() for skill in ids}
    if args.skill:
        missing = set(args.skill) - {s for _,s in source_pairs}
        if missing:
            raise ValueError(f"No assigned action for skills {sorted(missing)}")
    for unit, skill in sorted(source_pairs):
        if args.skill and skill not in args.skill:
            continue
        if skill not in assigned[unit] or not skills[skill].get("actions"):
            raise ValueError(f"Missing declared action for unit {unit}, skill {skill}")
        rig, action = units[unit]["skelet"], skills[skill]["actions"][0]
        if (unit,skill) in NO_CAST_CLIP:
            absent = NO_CAST_CLIP[unit,skill]
            if absent != (rig,action) or action.lower() in Rig(args.archive, rig, {action.lower()}).clips:
                raise ValueError(f"Recheck the source animation for {unit}/{skill}")
            print(f"No source cast clip for {unit}/{skill}: {rig}/{action}")
            continue
        owners[skill].append(unit)

    if args.verify_only:
        if args.skill:
            raise ValueError("--verify-only checks the whole roster; omit --skill")
        verify_installed(base, {(unit,skill) for skill,group in owners.items() for unit in group}, units, skills)
        return

    work.mkdir(parents=True, exist_ok=True)
    (work/"receipts").mkdir(exist_ok=True)
    complete = {}
    pending = []
    for skill, group in sorted(owners.items()):
        unit = units[group[0]]
        if len({units[u]["skelet"] for u in group}) != 1:
            raise ValueError(f"Different owner rigs for shared skill {skill}: {group}")
        spec = skills[skill]
        receipt = work/"receipts"/f"{skill}.json"
        cached = read(receipt) if receipt.exists() else None
        original = next((old[u,skill] for u in group if (u,skill) in old),None)
        if not args.force and not args.skill and valid_record(original,base,unit,spec):
            complete[skill] = (original,base)
        elif not args.force and valid_record(cached,work,unit,spec):
            complete[skill] = (cached,work)
        else:
            pending.append((args.archive.resolve(),work.resolve(),unit,spec))

    if pending:
        with ProcessPoolExecutor(max_workers=args.jobs) as pool:
            futures = [pool.submit(bake_cached, task) for task in pending]
            for number, future in enumerate(as_completed(futures), 1):
                record = future.result()
                complete[record["skillId"]] = (record,work)
                if number % 10 == 0 or number == len(pending):
                    print(f"Baked {number}/{len(pending)}",flush=True)

    # Complete and validate every selected record before installing any of the sheets.
    manifest = old.copy() if args.skill else {}
    installs = []
    timings = {row["name"]:row["anim"] for row in read(args.archive/"game-tables/updates/animations.json")}
    for skill, group in sorted(owners.items()):
        record, directory = complete[skill]
        if not valid_record(record,directory,units[group[0]],skills[skill]):
            raise ValueError(f"Invalid completed skill {skill}")
        for unit in group:
            manifest[unit,skill] = {**record, "unitId":unit}
            if skill == 5452:
                action = timings[record["rig"]][record["action"]]
                manifest[unit,skill]["presentationDuration"] = action["duration"]
        if directory != base:
            installs.extend((directory/name,base/name) for name,_ in sprite_files(record))
    for source, destination in installs:
        texture_import_settings(destination)
        pending_file = destination.with_suffix(".png.partial")
        shutil.copyfile(source,pending_file)
        pending_file.replace(destination)
    pending_manifest = target.with_suffix(".json.partial")
    pending_manifest.write_text(json.dumps({"clips":[manifest[k] for k in sorted(manifest)]},
                                          ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    pending_manifest.replace(target)
    print(f"{len(manifest)} unit/skill clips, {len({s for _,s in manifest})} distinct sheets")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=DEFAULT_ARCHIVE)
    parser.add_argument("--output", type=Path, default=OUTPUT)
    parser.add_argument("--work-dir", type=Path, help="Retain and verify per-skill receipts for a resumed run")
    parser.add_argument("--jobs", type=int, default=4)
    parser.add_argument("--routes", type=Path, help="Use a fresh TSV from Tools/SkillCoverage")
    parser.add_argument("--write-selection", type=Path, help="Write the compact selection from --routes and exit")
    parser.add_argument("--skill", nargs="+", type=int, help="Rebuild the selected skills and preserve the rest of the manifest")
    parser.add_argument("--force", action="store_true", help="Rebake even sheets with a valid saved checksum")
    parser.add_argument("--verify-only", action="store_true", help="Check every manifest row, PNG checksum and grid")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    if args.work_dir:
        build(args,args.work_dir.resolve())
    else:
        with tempfile.TemporaryDirectory() as directory:
            build(args,Path(directory))


if __name__ == "__main__":
    main()
