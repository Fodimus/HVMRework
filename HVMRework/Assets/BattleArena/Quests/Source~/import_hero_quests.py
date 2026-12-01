"""Regenerate the hero progression quest resource using the retained published rows."""
import argparse
import json
from pathlib import Path


HERE = Path(__file__).resolve().parent
RESOURCES = HERE.parents[1] / "Resources/BattleArena"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build():
    source = read(HERE / "hero-progression-lines.json")
    team_source = read(HERE / "team-spirit-lines.json")
    source["quests_lines"].extend(team_source["quests_lines"])
    source["ru"].update(team_source["ru"])
    items = {row["Id"]: row["Name"] for row in read(RESOURCES / "ItemsCatalog.json")["Items"]}
    currency = {3: "Золото", 10: "Кристаллы"}
    quests = []
    for row in source["quests_lines"]:
        quest_id = row["id"]
        kind = row["progress_type"]
        if kind not in ("event_improve_skill", "multi_hero_rank", "team_level") or row["unlock"]:
            raise ValueError(f"Unsupported quest condition at {quest_id}")
        if len(row["triggers"]) != 1 or row["triggers"][0]["type"] != 4:
            raise ValueError(f"Unsupported trigger at {quest_id}")
        rank = 0
        if kind == "multi_hero_rank":
            rank, = row["progress_data"]
            if rank < 1:
                raise ValueError(f"Invalid rank at {quest_id}")
        rewards = []
        for reward in row["rewards"]:
            item_id, reward_type = reward["id"], reward["type"]
            name = items[item_id] if reward_type == 1 else currency[reward_type]
            if reward["amount"] <= 0 or (reward_type != 1 and item_id != 0):
                raise ValueError(f"Invalid reward at {quest_id}")
            rewards.append({"Type": reward_type, "ItemId": item_id, "Amount": reward["amount"], "Name": name})
        quests.append({
            "Id": quest_id, "LineId": row["line_id"], "RequiredTeamLevel": row["triggers"][0]["value"],
            "Objective": kind, "Target": row["progress_target"], "HeroRank": rank,
            "Title": source["ru"][f"quest.{quest_id}.name"],
            "Description": source["ru"][f"quest.{quest_id}.descr"], "Rewards": rewards,
        })
    if len({q["Id"] for q in quests}) != len(quests):
        raise ValueError("Duplicate quest ID")
    return {"Quests": quests}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    output = RESOURCES / "HeroProgressionQuests.json"
    data = build()
    content = (json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n").encode("utf-8")
    if args.check:
        if not output.is_file() or output.read_bytes() != content:
            parser.exit(1, "HeroProgressionQuests.json differs from its sources\n")
    elif not output.is_file() or output.read_bytes() != content:
        output.write_bytes(content)
    print(f"{len(data['Quests'])} hero progression quests verified.")
