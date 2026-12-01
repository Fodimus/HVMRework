"""Build or verify the Unity hero collection from the published balance tables."""
import argparse
import json
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
ARENA = PROJECT / "Assets/BattleArena"
RESOURCES = ARENA / "Resources/BattleArena"
BALANCE = PROJECT.parent / "BattleArenaRPG-184531/game-tables/live-balance"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build(balance, prices, items):
    names = read(balance / "localization-ru.json")
    item_categories = {row["Id"]: row["Category"] for row in read(items)["Items"]}
    tiers = []
    for row in sorted(read(prices)["evolve_levels"], key=lambda value: value["id"]):
        stars = row["id"]
        if stars != len(tiers) + 1:
            raise ValueError(f"Missing or duplicate star tier around {stars}")
        cost = {
            "Stars": stars,
            "SuggestedTeamLevel": row["supposed_level"],
            "SummonStones": row["summon_fragments"],
            "SummonGold": row.get("summon_price", -1),
            "EvolutionStones": row["upgrade_fragments"],
            "EvolutionGold": row["upgrade_price"],
        }
        if cost["SummonStones"] < 1 or stars > 1 and min(cost["EvolutionStones"], cost["EvolutionGold"]) <= 0:
            raise ValueError(f"Invalid published price for tier {stars}")
        tiers.append(cost)
    heroes = []
    unit_ids = set()
    stone_ids = set()
    for row in sorted(read(balance / "units.json"), key=lambda value: value["id"]):
        if row["unit_type"] != 1:
            continue
        unit_id, stone_id, stars = row["id"], row["soul_stone_id"], row["initial_stars"]
        if unit_id in unit_ids or stone_id in stone_ids or item_categories.get(stone_id) != 4:
            raise ValueError(f"Invalid or repeated hero or soul stone at unit {unit_id}, item {stone_id}")
        if not 1 <= stars <= len(tiers) or tiers[stars - 1]["SummonGold"] < 0:
            raise ValueError(f"No summon price for initial stars of hero {unit_id}")
        unit_ids.add(unit_id)
        stone_ids.add(stone_id)
        heroes.append({
            "UnitId": unit_id, "Name": names[f"hero.{unit_id}.name"], "SoulStoneId": stone_id,
            "InitialStars": stars, "InitialRank": row["initial_rank"], "ClassType": row["class_type"],
            "GetLevel": row["get_level"], "Status": row["status"], "NoDrop": row["no_drop"],
            "UnlockedAt": row["unlocked_at"], "LockDropTo": row["lock_drop_to"],
        })
    if not tiers or not heroes:
        raise ValueError("Empty hero collection")
    return {"Heroes": heroes, "StarTiers": tiers}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--balance", type=Path, default=BALANCE)
    parser.add_argument("--prices", type=Path, default=ARENA / "Collection/Source~/evolve_levels.json")
    parser.add_argument("--items", type=Path, default=RESOURCES / "ItemsCatalog.json")
    parser.add_argument("--output", type=Path, default=RESOURCES / "HeroCollection.json")
    parser.add_argument("--check", action="store_true", help="verify reproducibility without writing")
    args = parser.parse_args()
    data = build(args.balance, args.prices, args.items)
    content = (json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n").encode("utf-8")
    if args.check:
        if not args.output.is_file() or args.output.read_bytes() != content:
            parser.exit(1, "HeroCollection.json differs from the published inputs\n")
    elif not args.output.is_file() or args.output.read_bytes() != content:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_bytes(content)
    print(f"{len(data['Heroes'])} heroes and unique soul stones; {len(data['StarTiers'])} star tiers.")


if __name__ == "__main__":
    main()
