"""Regenerate or verify the training arena resource from published Battle Arena data."""
import argparse
import json
import re
from pathlib import Path


ARENA = Path(__file__).resolve().parents[1] / "Assets/BattleArena"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build(source, heroes, observation):
    unit_ids = {h["UnitId"] for h in heroes["Heroes"]}
    opponents = []
    for row in sorted(source["pvp_arena_bots"], key=lambda r: r["id"]):
        units = []
        for hero in row["heroes"]:
            if hero["id"] not in unit_ids or hero["id"] != hero["def"]["id"]:
                raise ValueError(f"Unresolved fighter {hero['id']} in bot {row['id']}")
            if set(hero) - {"id", "def", "level", "rank", "stars", "skin_id"}:
                raise ValueError(f"Unknown training fighter fields in bot {row['id']}")
            units.append({
                "UnitId": hero["id"], "Level": hero["level"], "Stars": hero["stars"], "Rank": hero["rank"],
                "HasSkin": "skin_id" in hero, "SkinId": hero.get("skin_id", 0),
            })
        if len(units) != 5 or len({unit["UnitId"] for unit in units}) != len(units):
            raise ValueError(f"Invalid training team {row['id']}")
        opponents.append({"Id": row["id"], "NameKey": row["name"], "Name": observation["opponents"].get(row["name"], ""),
                          "TeamLevel": row["level"],
                          "AvatarKey": row["avatar"], "Heroes": units})
    building, = source["building_types"]
    level, = (row["level"] for row in source["team_levels"] if "pvp" in row["unlocks"])
    if building["name"] != "arena" or "pvp" not in building["unlock"]:
        raise ValueError("Unrecognized arena building unlock")
    wins = int(re.search(r"(\d+)\s+побед", source["locale"]["pvp_arena.training_info"])[1])
    if len({bot["Id"] for bot in opponents}) != len(opponents) or wins != len(opponents):
        raise ValueError("The five-win training model requires one distinct opponent per victory")
    league = source["pvp_arena_league_0"]
    if observation["teamLevel"] != level or observation["timerSecondsFirstObserved"] > observation["trainingTimeoutSeconds"]:
        raise ValueError("Training observations do not match the team-level record or original clock")
    return {"RequiredStageId": source["settings"]["unlock_pvp_stage_id"], "RequiredTeamLevel": level,
            "RequiredWins": wins, "TimeoutSeconds": observation["trainingTimeoutSeconds"],
            "LeagueHpMultiplier": league["pvp_arena_hp_mod"], "LeagueEnergyMultiplier": league["mp_bonus"],
            "LeagueTeamExperience": league["team_exp"], "LeagueArenaCoins": league["arena_coins"],
            "LeagueRewardedWins": league["win_rewards_count"], "Opponents": opponents}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    resource = ARENA / "Resources/BattleArena"
    source = ARENA / "Arena/Training/Source~"
    data = build(read(source / "arena-training.json"), read(resource / "HeroCollection.json"),
                 read(source / "guest-early-access.json"))
    payload = (json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n").encode("utf-8")
    output = resource / "ArenaTraining.json"
    if args.check:
        if not output.is_file() or output.read_bytes() != payload:
            parser.exit(1, "Training catalog differs from published inputs\n")
    elif not output.is_file() or output.read_bytes() != payload:
        output.write_bytes(payload)
    print(f"{len(data['Opponents'])} training opponents, {sum(len(o['Heroes']) for o in data['Opponents'])} fighter assignments.")
