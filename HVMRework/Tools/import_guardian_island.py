"""Verify the five Guardian Island map nodes and their ten archived boss placements."""
import argparse
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "Assets/BattleArena"
ARCHIVE = ROOT.parent / "BattleArenaRPG-184531"
SNAPSHOT = ASSETS / "Guardians/Source~/island.json"


def load(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def capture(folder):
    embedded = ARCHIVE / "game-tables/embedded"
    building, = (r for r in load(embedded / "building_types.json") if r["name"] == "bosses_portal")
    gate, = (r for r in load(folder / "campaign-team_levels.json") if building["unlock"][0] in r.get("unlocks", []))
    objectives = load(folder / "quests-raw.json")["quests_daily"]
    names = load(folder / "quests-translations.json")
    samples = load(folder / "pdf-enemy-appearances.json")["special_battles"]["units"]
    nodes = load(embedded / "portal_map_bosses.json")
    islands = []
    for node in nodes:
        quest, = (q for q in objectives if q.get("progress_data") == [node["id"]] and q["unlock"] == building["unlock"][0])
        (unit_id, record), = ((int(u), r) for u, r in samples.items() if r["first"]["id"] == node["id"] and r["first"]["boss"])
        title_key = f"quest.daily.{quest['id']}.name"
        image = ARCHIVE / "port-assets/main/images/scenes/portals/map/bosses" / (node["image"] + ".png")
        islands.append(dict(map=node, unit=unit_id, record=record, quest=quest, title_key=title_key,
                            title=names[title_key], image_sha256=hashlib.sha256(image.read_bytes()).hexdigest()))
    return dict(building={k: building[k] for k in ("id", "name", "unlock")}, team_level=gate["level"], islands=islands)


def produce(source):
    fighters = {r["unitId"]: r for r in load(ASSETS / "Resources/BattleArena/Fighters.battlefighters")["fighters"]}
    islands = []
    for row in source["islands"]:
        node, record, quest = row["map"], row["record"], row["quest"]
        assert record["first"] == record["firstBoss"] and record["appearances"] == record["boss"] == record["registryFights"]
        assert quest["progress_type"] == "event_exercise_complete" and quest["progress_target"] == 1
        assert quest["progress_data"] == [node["id"]] and quest["triggers"] == [{"type": 11, "value": node["id"]}]
        unit = row["unit"]
        assert fighters[unit]["unitType"] != 1
        battles = []
        for encounter in (record["first"], record["highestLevel"]):
            assert encounter["wave"] == 1 and encounter["slot"] == 1 and encounter["boss"]
            assert encounter["hp_mod"] > 0 and encounter["pd_mod"] > 0 and encounter["mp"] >= 0
            enemy = dict(UnitId=unit, Level=encounter["level"], Stars=encounter["stars"], Slot=encounter["slot"],
                         IsBoss=True, ShowAsBoss=True, StartingEnergy=encounter["mp"],
                         HealthMultiplier=encounter["hp_mod"] / 100, DamageMultiplier=encounter["pd_mod"] / 100)
            # Battle background and the rest of the formation are absent from the archived sample.
            # The port fights the verified occupant of slot 1 on the existing neutral arena field.
            wave = dict(Id=encounter["wave"], Background="bg_arena_0", Enemies=[enemy])
            battles.append(dict(Id=encounter["id"], Name=row["title"], EnergyGainMultiplier=1, Waves=[wave],
                                Rewards=[], FirstRewards=[], ChapterDrops=[]))
        islands.append(dict(NodeId=node["id"], Name=row["title"], BossName=fighters[unit]["russianName"],
                            Icon=node["image"], QuestId=quest["id"], BossId=unit, Battles=battles))
    assert len(islands) == 5 and len({b["Id"] for r in islands for b in r["Battles"]}) == 10
    return dict(TeamLevel=source["team_level"], Islands=islands)


def output(path, data, check):
    if path.exists() and path.read_bytes() == data:
        return
    if check:
        raise ValueError(f"Guardian content differs at {path}")
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(data)


if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--capture", type=Path)
    ap.add_argument("--check", action="store_true")
    args = ap.parse_args()
    if args.capture:
        source = capture(args.capture)
        output(SNAPSHOT, (json.dumps(source, ensure_ascii=False, indent=2) + "\n").encode(), args.check)
    else:
        source = load(SNAPSHOT)
    resource = ASSETS / "Resources/BattleArena"
    catalog = produce(source)
    output(resource / "GuardianIsland.json", (json.dumps(catalog, ensure_ascii=False, separators=(",", ":")) + "\n").encode(), args.check)
    for row in source["islands"]:
        filename = row["map"]["image"] + ".png"
        destination = resource / "Presentation/Guardians" / filename
        origin = ARCHIVE / "port-assets/main/images/scenes/portals/map/bosses" / filename
        data = (origin if origin.is_file() else destination).read_bytes()
        if hashlib.sha256(data).hexdigest() != row["image_sha256"]:
            raise ValueError(f"Original artwork differs at {filename}")
        output(destination, data, args.check)
    print("Guardian Island: 5 map nodes, 10 boss encounters, 5 original illustrations.")
