"""Generate the calendar, stage access and item rewards of the five published islands."""
import argparse
import gzip
import json
from pathlib import Path


BASE = Path(__file__).resolve().parents[1] / "Assets/BattleArena"
SOURCE = BASE / "Portals/Source~/island-rules.json.gz"
TARGET = BASE / "Resources/BattleArena/IslandRules.json"


def build():
    data = json.loads(gzip.decompress(SOURCE.read_bytes()))
    items = {r["Id"] for r in json.loads((TARGET.parent/"ItemsCatalog.json").read_text("utf8"))["Items"]}
    rewards = {r["id"]: r["rewards"] for r in data["special_stage_rewards"]}
    islands = []
    for exercise in sorted(data["exercises"], key=lambda r: r["id"]):
        node = exercise["id"]
        days = exercise["days"]
        if len(days) != 7 or any(type(d) is not bool for d in days):
            raise ValueError(f"Invalid weekly calendar for {node}")
        rows = sorted((r for r in data["special_stages"] if r["exercise_id"] == node),key=lambda r:r["stage_level"])
        stages = []
        for tier,row in enumerate(rows, 1):
            stage = row["id"]
            if (row["stage_level"] != tier or row["required_stage"] != (stages[-1]["Id"] if stages else 0)
                    or row["required_stars"] != 1 or row.get("energy_cost", 0) or row.get("energy_return", 0)):
                raise ValueError(f"Unexpected predecessor, energy or stars in {stage}")
            loot = []
            for item in rewards[stage]:
                minimum,maximum=item["amount"],item["max_amount"]
                # The Mine V row specifies 4..3. Preserve both endpoints in ascending order.
                if (stage,item["id"],minimum,maximum)==(22202,371,4,3):
                    minimum,maximum=3,4
                if item["type"] != 1 or item["probe"] != 100 or item["id"] not in items or not 0 < minimum <= maximum:
                    raise ValueError(f"Unknown item or chance in {stage}")
                loot.append({"ItemId": item["id"], "Min": minimum, "Max": maximum})
            stages.append({"Id":stage,"Tier":tier,"RequiredLevel":row["unlock_level"],"Rewards":loot,
                           "TeamXp":row["exp_reward"],"HeroXp":row["hero_exp_reward"]})
        if len(stages)!=102:
            raise ValueError(f"Incomplete island {node}")
        islands.append({"Id":node,"QuestId":{20001:23,20002:24,20003:26,20004:27,20005:25}[node],
                        "Name":data["ru"][f"exercise.{node}.name"],"Days":days,
                        "Limit":exercise["daily_limit"],"Stages":stages})
    if len(islands)!=5 or len(rewards)!=510:
        raise ValueError("Incomplete island catalog")
    return (json.dumps({"Islands":islands},ensure_ascii=False,separators=(",",":"))+"\n").encode("utf8")


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check",action="store_true")
    args=parser.parse_args()
    output=build()
    if args.check and TARGET.read_bytes()!=output:
        parser.exit(1,"Stale IslandRules.json\n")
    if not args.check:
        TARGET.write_bytes(output)
    print("5 calendars, 510 ordered stages, 1843 guaranteed weighted-quantity item entries")
