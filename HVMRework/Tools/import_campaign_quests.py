"""Import published quests_lines complete_stage rows and their Russian translations."""

import argparse
import gzip
import json
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[1]
RESOURCES = ROOT / "Assets/BattleArena/Resources/BattleArena"
ARCHIVE = ROOT / "Assets/BattleArena/Quests/Source~/campaign-lines.json.gz"
STAGE_NAME = re.compile(r"#\{stage\.(\d+)\.name\}")


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def convert(rows, strings, stages, items):
    result = []
    for row in rows:
        if row["progress_type"] != "complete_stage":
            continue
        if row["unlock"] or row["progress_target"] != 1 or len(row["progress_data"]) != 1:
            raise ValueError(f"Unhandled stage condition in quest {row['id']}")
        stage_id, = row["progress_data"]
        quest_id = row["id"]
        stage_name = stages[stage_id]["Name"]
        title = strings[f"quest.{quest_id}.name"]
        source_description = strings.get(f"quest.{quest_id}.descr", "")
        # Six published late-game strings point at a neighbouring stage. The numeric objective
        # determines which stage the player must clear; keep the displayed objective consistent.
        description = STAGE_NAME.sub(lambda _: stage_name, source_description) or f"Пройдите эпизод «{stage_name}»."
        entry = dict(Id=quest_id, LineId=row["line_id"], StageId=stage_id, StageName=stage_name,
                     Title=title, Description=description, RequiredTeamLevel=0, RequiredStageId=0,
                     RequiredStageName="", Rewards=[])
        for trigger in row["triggers"]:
            if trigger["type"] == 4:
                entry["RequiredTeamLevel"] = trigger["value"]
            elif trigger["type"] == 8:
                prerequisite = trigger["value"]
                entry["RequiredStageId"] = prerequisite
                entry["RequiredStageName"] = stages[prerequisite]["Name"]
            else:
                raise ValueError(f"Unhandled trigger {trigger} in quest {quest_id}")
        for reward in row["rewards"]:
            if reward["type"] != 1 or reward["amount"] < 1:
                raise ValueError(f"Unhandled reward {reward} in quest {quest_id}")
            item = items[reward["id"]]
            name = f"Камни души «{item['Name']}»" if item["Category"] == 4 else item["Name"]
            entry["Rewards"].append(dict(ItemId=item["Id"], Amount=reward["amount"], Name=name))
        if not entry["Rewards"]:
            raise ValueError(f"No item reward for {quest_id}")
        result.append(entry)
    if not result or len({row["Id"] for row in result}) != len(result):
        raise ValueError("Campaign quest table is empty or contains duplicate IDs")
    return sorted(result, key=lambda q: (q["LineId"], q["Id"]))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--quest-rows", type=Path, help="Published quests_lines array or an object with a quests_lines array")
    parser.add_argument("--localization", type=Path, help="Russian public message catalog, key to text")
    parser.add_argument("--resources", type=Path, default=RESOURCES)
    args = parser.parse_args()
    if bool(args.quest_rows) != bool(args.localization):
        parser.error("Pass both --quest-rows and --localization, or omit both to use the bundled capture")
    source = None if args.quest_rows else json.loads(gzip.decompress(ARCHIVE.read_bytes()))
    raw = read(args.quest_rows) if args.quest_rows else source["quests_lines"]
    localization = read(args.localization) if args.localization else source["localization"]
    rows = raw["quests_lines"] if isinstance(raw, dict) else raw
    stages = {s["Id"]: s for s in read(args.resources / "CampaignStages.json")["Stages"]}
    items = {i["Id"]: i for i in read(args.resources / "ItemsCatalog.json")["Items"]}
    quests = convert(rows, localization, stages, items)
    out = args.resources / "CampaignQuests.json"
    out.write_text(json.dumps({"Quests": quests}, ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf-8")
    line_count = len({q["LineId"] for q in quests})
    print(f"{len(quests)} stage quests in {line_count} lines: {out}")


if __name__ == "__main__":
    main()
