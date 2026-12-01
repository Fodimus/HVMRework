"""Regenerate the three Trial Portal map entries and their original illustrations."""
import argparse
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "Assets/BattleArena"
RESOURCE = ASSETS / "Resources/BattleArena"
ARCHIVE = ROOT.parent / "BattleArenaRPG-184531"
SOURCE = ASSETS / "Trials/Source~/trials.json"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def capture(folder):
    tables = ARCHIVE / "game-tables/embedded"
    nodes = read(tables / "portal_map_trial.json")
    buffs = read(tables / "stages_buffs.json")
    ids = {r["id"] for r in buffs}
    by_unit = read(folder / "pdf-enemy-appearances.json")["special_battles"]["units"]
    slots = {}
    for unit, summary in by_unit.items():
        for field in ("first", "highestLevel", "firstBoss"):
            row = summary[field]
            if row and row["id"] in ids:
                key = row["id"], row["wave"], row["slot"]
                placement = dict(unit=int(unit), **row)
                if key in slots and slots[key] != placement:
                    raise ValueError("Conflicting preserved occupant")
                slots[key] = placement
    building, = (b for b in read(tables / "building_types.json") if b["name"] == "trial_portal")
    level, = (r["level"] for r in read(folder / "campaign-team_levels.json") if building["unlock"][0] in r.get("unlocks", []))
    loc = read(folder / "quests-translations.json")
    daily = read(folder / "quests-raw.json")["quests_daily"]
    objectives = []
    for n in nodes:
        q, = (q for q in daily if q.get("progress_data") == [n["id"]] and q["unlock"] == building["unlock"][0])
        key = f"quest.daily.{q['id']}.name"
        image = ARCHIVE / "port-assets/main/images/scenes/portals/map/trial" / (n["image"] + ".png")
        objectives.append(dict(map=n, quest=q, key=key, name=loc[key], sha256=hashlib.sha256(image.read_bytes()).hexdigest()))
    return dict(building={k: building[k] for k in ("id", "name", "unlock")}, team_level=level,
                islands=objectives, stages_buffs=buffs, placements=[slots[k] for k in sorted(slots)])


def build(source):
    items = {r["Id"]: r["Name"] for r in read(RESOURCE / "ItemsCatalog.json")["Items"]}
    first_drop = {20003: 273, 20004: 274, 20005: 272}
    islands = []
    for entry in source["islands"]:
        node, quest = entry["map"], entry["quest"]
        item = first_drop[node["id"]]
        assert quest["progress_type"] == "event_exercise_complete" and quest["progress_target"] == 1
        assert quest["triggers"] == [{"type": 11, "value": node["id"]}]
        islands.append(dict(NodeId=node["id"], QuestId=quest["id"], Name=entry["name"], Icon=node["image"],
                            ItemId=item, ItemName=items[item]))
    return dict(TeamLevel=source["team_level"], Islands=islands)


def write(path, data, check):
    if path.exists() and path.read_bytes() == data:
        return
    if check:
        raise ValueError(f"Trial data differs at {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--capture", type=Path)
    cli.add_argument("--check",action="store_true")
    args = cli.parse_args()
    if args.capture:
        source = capture(args.capture)
        write(SOURCE,(json.dumps(source,ensure_ascii=False,indent=2)+"\n").encode(),args.check)
    else:
        source = read(SOURCE)
    data = build(source)
    write(RESOURCE / "TrialPortal.json",(json.dumps(data,ensure_ascii=False,separators=(",",":"))+"\n").encode(),args.check)
    for n in source["islands"]:
        name = n["map"]["image"]+".png"
        target = RESOURCE / "Presentation/Trials" / name
        origin = ARCHIVE / "port-assets/main/images/scenes/portals/map/trial" / name
        raw = (origin if origin.exists() else target).read_bytes()
        if hashlib.sha256(raw).hexdigest() != n["sha256"]:
            raise ValueError("Original texture mismatch: "+name)
        write(target,raw,args.check)
    print("3 island map entries and 3 original illustrations. Battle data: import_island_battles.py.")
