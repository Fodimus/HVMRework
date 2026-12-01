"""Build the daily journal from captured public objectives and complete level reward rows."""
import argparse
import gzip
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
QUESTS = HERE.parents[1]
SOURCE = QUESTS / "Source~/daily-objectives-snapshot.json.gz"
TARGET = QUESTS.parent / "Resources/BattleArena/DailyQuests.json"
# The original journal was captured at team levels 1 and 8.
OBSERVED = {10: ("event_stage_win", "", 2000, 3), 11: ("event_pvp_arena_battle_end", "pvp", 2000, 3),
            13: ("event_improve_skill", "", 1000, 2)}
ISLANDS = {23: 20001, 24: 20002, 25: 20005, 26: 20003, 27: 20004}
GUARDIANS = {28: 20007, 29: 20009, 30: 20006, 31: 20008, 32: 20010}
EXTRA = {15: ("event_enchant_equipment", 1, 21, "enhance"),
         17: ("event_arsenal_chest_open", 5, 1, "chests"),
         18: ("event_pvp_arena_chest_open", 2, 1, "pvp"),
         21: ("event_hard_stage_win", 5, 14, ""), 22: ("event_expert_stage_win", 3, 20, ""),
         35: ("event_dungeon_battle", 1, 11, "")}

def level_rewards(row):
    bands = {}
    for reward in row["rewards"]:
        start = reward["level_from"]
        end = reward.get("level_to", 0)
        field = {3: "Gold", 4: "TeamExperience"}[reward["type"]]
        band = bands.setdefault(start, {"LevelFrom": start, "LevelTo": end})
        if reward["id"] != 0 or band["LevelTo"] != end or field in band or reward["amount"] <= 0:
            raise ValueError(f"Unrecognized reward in quest {row['id']}")
        band[field] = reward["amount"]
    result = [bands[k] for k in sorted(bands)]
    start = 1
    for band in result:
        if band["LevelFrom"] != start or len(band) != 4:
            raise ValueError(f"Incomplete range for quest {row['id']}")
        start = band["LevelTo"] + 1
    if result[-1]["LevelTo"] != 0:
        raise ValueError(f"Missing final range for quest {row['id']}")
    return result


def build():
    snapshot = json.loads(gzip.decompress(SOURCE.read_bytes()))
    rows = {row["id"]: row for row in snapshot["quests_daily"]}
    complete = {row["id"]: row for row in json.loads((HERE/"daily-level-rewards.json").read_text("utf-8"))["quests_daily"]}
    additional = json.loads((HERE / "daily-additional-rewards.json").read_text("utf-8"))
    complete.update({r["id"]: r for r in additional["quests_daily"]})
    calendars = {r["id"]: r["days"] for r in additional["guardian_exercises"] if r["group"] == 3}
    quests = []
    for quest_id, (event, unlock, gold, xp) in OBSERVED.items():
        row = rows[quest_id]
        if row["progress_type"] != event or row["unlock"] != unlock or row["triggers"] != [{"type": 4, "value": 1}]:
            raise ValueError(f"Unexpected published condition for quest {quest_id}")
        prefix = f"quest.daily.{quest_id}."
        awards = level_rewards(complete[quest_id])
        if (awards[0]["Gold"], awards[0]["TeamExperience"]) != (gold, xp):
            raise ValueError(f"Published reward differs from web observation for quest {quest_id}")
        quests.append({"Id": quest_id, "Target": row["progress_target"], "Unlock": unlock, "Awards": awards,
                       "Title": snapshot["ru"][prefix + "name"], "Description": snapshot["ru"][prefix + "descr"]})
    for quest_id, island in ISLANDS.items():
        row = rows[quest_id]
        time_portal = island in (20001, 20002)
        if (row["progress_type"] != "event_exercise_complete"
                or row["unlock"] != ("island_items" if time_portal else "island_resources")
                or row["progress_target"] != 1 or row["progress_data"] != [island]
                or row["triggers"] != [{"type": 11, "value": island}] or row["show_locked"] != time_portal or not row["chest_point"]):
            raise ValueError(f"Unexpected island condition for quest {quest_id}")
        prefix = f"quest.daily.{quest_id}."
        quests.append({"Id": quest_id, "Target": 1, "Unlock": row["unlock"], "IslandId": island,
                       "ShowLocked": row["show_locked"], "Awards": level_rewards(complete[quest_id]),
                       "Title": snapshot["ru"][prefix + "name"], "Description": snapshot["ru"][prefix + "descr"]})
    for quest_id in (*EXTRA, *GUARDIANS):
        row = complete[quest_id]
        if quest_id in EXTRA:
            event, target, level, unlock = EXTRA[quest_id]
            extra = {"MinimumTeamLevel": level}
            trigger = {"type": 4, "value": level}
        else:
            guardian = GUARDIANS[quest_id]
            event, target, unlock = "event_exercise_complete", 1, "island_guardian"
            trigger = {"type": 11, "value": guardian}
            days = calendars[guardian]
            if len(days) != 7 or not any(days) or row["progress_data"] != [guardian]:
                raise ValueError(f"Missing guardian calendar or node {guardian}")
            extra = {"GuardianId": guardian, "DaysMask": sum(1 << i for i, active in enumerate(days) if active)}
        if (row["progress_type"], row["progress_target"], row["unlock"], row["triggers"]) != (event, target, unlock, [trigger]):
            raise ValueError(f"Unexpected condition for quest {quest_id}")
        prefix = f"quest.daily.{quest_id}."
        quests.append({"Id": quest_id, "Target": target, "Unlock": unlock, **extra, "Awards": level_rewards(row),
                       "Title": snapshot["ru"][prefix + "name"], "Description": snapshot["ru"][prefix + "descr"]})
    for quest in quests:
        quest["ChestPoint"] = complete[quest["Id"]]["chest_point"]
        if not quest["ChestPoint"] or not rows[quest["Id"]]["chest_point"]:
            raise ValueError(f"Unexpected chest contribution for {quest['Id']}")
    return (json.dumps({"Quests": sorted(quests, key=lambda q: q["Id"])}, ensure_ascii=False, separators=(",", ":")) + "\n").encode("utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    data = build()
    if args.check:
        if TARGET.read_bytes() != data:
            parser.exit(1, "DailyQuests.json differs from the source.\n")
    else:
        TARGET.write_bytes(data)
    print(f"Verified complete reward brackets for {len(json.loads(data)['Quests'])} daily quests.")
