"""Import published tournament access, opening quest and ticket-window data."""

import argparse
import json
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
AREA = PROJECT / "Assets/BattleArena"
SOURCE = AREA / "Tournaments/Source~/tournament-access.json"
RESOURCE = AREA / "Resources/BattleArena/TournamentCatalog.json"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def extract(archive, capture):
    tables = archive / "game-tables"
    building = next(row for row in read(tables / "embedded/building_types.json") if row["name"] == "tournament")
    levels = [row for row in read(capture / "campaign-team_levels.json") if building["name"] in row["unlocks"]]
    quests = [row for row in read(capture / "quests-full-lines.json")["quests_lines"]
              if row["unlock"] == building["name"]]
    daily = [row for row in read(capture / "quests-raw.json")["quests_daily"]
             if row["icon"] == "coins_heaps/tournament_tickets.jpg"]
    texts = read(capture / "quests-translations.json")
    keys = [f"quest.{row['id']}.{field}" for row in quests for field in ("name", "descr")]
    keys += [f"quest.daily.{row['id']}.{field}" for row in daily for field in ("name", "descr")]
    enums = {row["declaration"]["name"]: row["declaration"]["values"]
             for row in read(tables / "schemas.json")["constants"] if row["kind"] == "enum"}
    return {
        "building_types": [{k: building[k] for k in ("id", "name", "unlock")}],
        "team_levels": [{k: row[k] for k in ("level", "unlocks")} for row in levels],
        "quests_lines": quests, "quests_daily": daily,
        "reward_type": {k: v for k, v in enums["reward_type"].items()
                        if v in ("tournament_tickets", "tournament_coins")},
        "quest_trigger_type": enums["quest_trigger_type"],
        "tournament_battle_state": enums["tournament_battle_state"],
        "localization": {key: texts[key] for key in keys},
    }


def build(source):
    building, = source["building_types"]
    unlock, = building["unlock"]
    level, = (r["level"] for r in source["team_levels"] if unlock in r["unlocks"])
    opening, = source["quests_lines"]
    states = source["tournament_battle_state"]
    if states != {"1": "started", "2": "finished", "none": 0}:
        raise ValueError("TournamentBattleState differs from the published values")
    reward, = opening["rewards"]
    reward_key = source["reward_type"][str(reward["type"])]
    if (opening["unlock"], opening["progress_type"], opening["progress_target"], reward_key) != (
            unlock, "team_level", 1, "tournament_tickets"):
        raise ValueError("Unexpected tournament opening quest")
    translation = source["localization"]
    windows = []
    for row in source["quests_daily"]:
        triggers = {source["quest_trigger_type"][t["type"] - 1]: t["value"] for t in row["triggers"]}
        keys = {"daily_time_after", "daily_time_before", "team_level", "tournament_available"}
        if (set(triggers) != keys or len(row["triggers"]) != len(keys) or row["progress_type"] != "login"
                or row["progress_target"] != 1 or row["window"] != "inbox"):
            raise ValueError(f"Unrecognised conditions for daily quest {row['id']}")
        start, end = triggers["daily_time_after"], triggers["daily_time_before"]
        if not 0 <= start < end <= 86400:
            raise ValueError("Invalid daily ticket window")
        daily_reward, = row["rewards"]
        known_amount = "amount" in daily_reward and daily_reward.get("type") == reward["type"]
        windows.append({
            "Id": row["id"], "Title": translation[f"quest.daily.{row['id']}.name"],
            "Description": translation[f"quest.daily.{row['id']}.descr"],
            "RequiredTeamLevel": triggers["team_level"], "StartSecond": start, "EndSecond": end,
            "RequiresAvailableTournament": bool(triggers["tournament_available"]),
            "HasConfirmedRewardAmount": known_amount, "RewardAmount": daily_reward["amount"] if known_amount else 0,
        })
    return {
        "BuildingId": building["id"], "UnlockKey": unlock, "RequiredTeamLevel": level,
        "OpeningQuest": {
            "Id": opening["id"], "LineId": opening["line_id"], "Title": translation[f"quest.{opening['id']}.name"],
            "Description": translation[f"quest.{opening['id']}.descr"],
            "RewardType": reward["type"], "RewardKey": reward_key, "RewardAmount": reward["amount"],
        },
        "TicketWindows": windows,
    }


def encoded(data):
    return (json.dumps(data, indent=2, ensure_ascii=False) + "\n").encode("utf-8")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=PROJECT.parent / "BattleArenaRPG-184531")
    parser.add_argument("--capture", type=Path, help="Re-extract the source snapshot from published table exports")
    parser.add_argument("--check", action="store_true", help="Compare the supplied inputs with the tracked resource")
    args = parser.parse_args()
    data = extract(args.archive, args.capture) if args.capture else read(SOURCE)
    outputs = {RESOURCE: encoded(build(data))}
    if args.capture:
        outputs[SOURCE] = encoded(data)
    for path, content in outputs.items():
        if args.check:
            if path.read_bytes() != content:
                raise SystemExit(f"Outdated tournament data: {path}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(content)
    print(f"Verified tournament building {data['building_types'][0]['id']}, quest {data['quests_lines'][0]['id']}, "
          f"{len(data['quests_daily'])} published ticket window(s).")


if __name__ == "__main__":
    main()
