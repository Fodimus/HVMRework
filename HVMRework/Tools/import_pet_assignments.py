"""Build the pet assignment rules from the saved public tables and verify the three reward lines."""
import argparse
import gzip
import json
from pathlib import Path

root = Path(__file__).resolve().parents[1]
evidence = root / "Docs" / "Наблюдения" / "Питомцы"
out = root / "Assets/BattleArena/Pets/Resources/BattleArena/PetAssignments.json"


def compile_rules():
    with gzip.open(evidence / "published-pet-tables.json.gz", "rt", encoding="utf8") as stream:
        data = json.load(stream)
    words = json.loads((evidence / "pet-texts-ru.json").read_text(encoding="utf8"))
    settings = data["pets_settings"]
    gate = next(r["level"] for r in data["team_levels_21_to_25"] if "assignments" in r.get("unlocks", []))
    lines = {r["line_id"]: r["drop"] for r in data["assignments_task_drop"]}
    tiers = []
    for row in sorted(data["assignments_task_complexity"], key=lambda r: r["id"]):
        n = row["id"]
        variant, = row["reward_variants"]
        drop, = lines[variant["drop_line"]]
        if drop["drop_type"] != 48 or drop["probe"] != 100 or variant["drop_def"]["drop"] != [drop]:
            raise ValueError(f"New assignment reward structure at difficulty {n}")
        probability = row["pet_coins_probe"]
        generated = row.get("drop_list", [])
        if probability not in (0, 100) or any(x != {"probe": 100, "value": True} for x in generated):
            raise ValueError(f"New summon stone probability at difficulty {n}")
        tiers.append(dict(Id=n, Name=words[f"assignments.task_{n}.name"], Count=settings[
            ("assignments_task_easy_count", "assignments_task_normal_count", "assignments_task_hard_count")[n-1]],
            Duration=row["time"], Lifetime=row["life_time"], PowerPercent=settings[f"power_complexity_{n}"],
            Scrolls=drop["count"], StoneChance=probability))
    places = sorted(r["place_id"] for r in data["assignments_map"] if r.get("name") == "assignment")
    if len(places) != settings["assignments_max_place"] or sum(t["Count"] for t in tiers) != settings["assignments_task_count"]:
        raise ValueError("Assignment counts do not match map and daily split")
    return dict(RequiredLevel=gate, FirstPlace=settings["assignments_task_first_place"],
                Limit=settings["assignments_task_count"], Heroes=settings["task_heroes_count"],
                Cost=settings["assignments_start_cost"], MaxKeys=settings["max_assignments_keys"],
                Regeneration=settings["assignments_keys_add_cd"], ResetSeconds=settings["day_reset"],
                PowerVariation=settings["assignments_power_rnd"], Places=places, Difficulties=tiers)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    result = compile_rules()
    if args.check:
        if json.loads(out.read_text(encoding="utf8")) != result:
            raise SystemExit(f"Stale resource {out}")
    else:
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf8")
    print(f"{len(result['Places'])} places, {result['Limit']} tasks, {len(result['Difficulties'])} difficulties")
