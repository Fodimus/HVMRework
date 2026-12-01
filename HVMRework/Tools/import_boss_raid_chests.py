"""Compile PvE, journal and workshop loot tables and the daily activity board."""
import argparse
import gzip
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "Assets/BattleArena"
RESOURCE = ASSETS / "Resources/BattleArena/BossRaidChestLoot.json"
DAILY_BOARD = ASSETS / "Resources/BattleArena/DailyChestMilestones.json"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build():
    raids = read(ASSETS / "BossRaids/Source~/boss-battles.json")["boss_battles"]
    daily = read(ASSETS / "Quests/Daily/Source~/daily-level-rewards.json")
    workshop = read(ASSETS / "Quests/Daily/Source~/basic-chest-types.json")
    chests = dict(daily["chest_types"])
    workshop_names = {"wood", "bronze", "legend"}
    chests.update({row["type"]: row for row in workshop["chest_types"] if row["type"] in workshop_names})
    slots = {s["id"]: s for s in read(ROOT / "Server/GuildService/ArenaChestLoot.json")["slots"]}
    for slot in daily["bronze_slots"]:
        assert slot["id"] not in slots or slot == slots[slot["id"]]
        slots[slot["id"]] = slot
    slots.update({row["id"]: row for row in workshop["chest_slots"]})
    items = read(ASSETS / "Resources/BattleArena/ItemsCatalog.json")["Items"]
    keys = {r[field] for r in raids for field in ("first_chest_type_name", "chest_type_name")}
    assert keys == {"gold", "royal"}
    daily_rows = daily["chests_daily"]
    keys.update(chest["chest_type_name"] for row in daily_rows for chest in row["chests"])
    keys.update(workshop_names)
    categories = {7: 2, 8: 8, 3: 7, 13: 1, 14: 3, 15: 6}
    definitions, ordinary_slots, pools = [], {}, {}
    for name in sorted(keys):
        chest = chests[name]
        assert all(slot_id in slots for band in chest["levels"] for slot_id in band["slots"])
        bands = [b for b in chest["levels"] if name in workshop_names or b["level_from"] <= 1]
        bands.sort(key=lambda b: b["level_from"])
        slot_bands = [dict(From=b["level_from"], Slots=[i for i in b["slots"] if not slots[i].get("action")])
                      for b in bands]
        fixed = [r for r in chest["rewards"] if r["level_from"] <= 1 <= (r.get("level_to") or 1)]
        assert all(r["type"] in (10, 29) for r in fixed)
        assert all(r["amount"] % 3 == 0 for r in fixed if r["type"] == 29)
        definitions.append(dict(Id=chest["id"], Gems=sum(r["amount"] for r in fixed if r["type"] == 10),
                                SignCoins=sum(r["amount"] for r in fixed if r["type"] == 29),
                                Bands=slot_bands))
        for slot_id in sorted({i for b in slot_bands for i in b["Slots"]}):
            slot = slots[slot_id]
            assert 0 <= slot["min_variants"] <= slot["max_variants"] and not slot["uniformly"] and not slot["play_along"]
            weight = sum(d["probe"] for d in slot["drop"])
            assert weight > 0 and all(d["probe"] >= 0 for d in slot["drop"])
            choices = []
            for row in slot["drop"]:
                if row["probe"] == 0:
                    continue
                assert row["count"] > 0 and not row["filters"] and row["probe"] > 0
                kind, quality = row["drop_type"], row.get("quality", 0)
                choices.append(dict(Kind=kind, Quality=quality, Weight=row["probe"], Count=row["count"]))
                if kind in (4, 16, 24):  # Hero quanta and empty selections have no fixed item pool.
                    continue
                category = categories[kind]
                ids = sorted(i["Id"] for i in items if i["Category"] == category and i["Quality"] == quality)
                assert ids
                pools[(kind, quality)] = dict(Kind=kind, Quality=quality, ItemIds=ids)
            ordinary_slots[slot["id"]] = dict(Id=slot["id"], Variants=slot["min_variants"],
                                              ExtraVariants=slot["max_variants"] - slot["min_variants"],
                                              Copies=slot["level_count"], Weight=weight, Choices=choices)
    loot = dict(Chests=definitions, Slots=[ordinary_slots[i] for i in sorted(ordinary_slots)],
                Pools=[pools[k] for k in sorted(pools)])
    published = ASSETS / "Quests/Source~/daily-objectives-snapshot.json.gz"
    with gzip.open(published, "rt", encoding="utf-8") as stream:
        quests = json.load(stream)["quests_daily"]
    boards = [dict(Id=row["id"], MinLevel=row["min_level"], Entries=[
        dict(Slot=c["chest_id"], Target=c["progress_target"], ChestId=chests[c["chest_type_name"]]["id"])
        for c in row["chests"]]) for row in daily_rows]
    return loot, dict(Sets=boards, MarkedQuestIds=sorted(q["id"] for q in quests if q["chest_point"]))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    loot, board = build()
    for path, value in ((RESOURCE, loot), (DAILY_BOARD, board)):
        if args.check:
            if read(path) != value:
                raise SystemExit(f"{path.name} differs from published sources.")
        else:
            path.write_text(json.dumps(value, separators=(",", ":")) + "\n", encoding="utf-8")
    print(f"{len(loot['Chests'])} chests, {len(loot['Slots'])} ordinary slots, {len(loot['Pools'])} item pools, "
          f"{len(board['Sets'])} daily boards, {len(board['MarkedQuestIds'])} marked quests.")
