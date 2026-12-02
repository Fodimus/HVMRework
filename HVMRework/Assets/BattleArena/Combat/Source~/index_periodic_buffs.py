"""Rebuild the published buff/assignment index using the v8 simulation route report."""
import argparse
import csv
import gzip
import json
from pathlib import Path


PERIODIC_LABELS = {"periodically_deals_damage", "increase_periodically_damage"}
BUFF_FIELDS = ("id", "name", "time", "HEALTH_SUPPLY", "HEALTH_SUPPLY.a", "control_effects", "level_check_probe")


def load_json(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def relevant(growth):
    label = growth.get("descr_type")
    return (label in PERIODIC_LABELS or label == "periodically_deals_damage_sec"
            or (growth.get("field") == "HEALTH_SUPPLY" and growth.get("value", 0) < 0))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("balance", type=Path, help="unpacked game-tables/live-balance directory")
    parser.add_argument("routes", type=Path, help="v8 skill routes TSV")
    args = parser.parse_args()
    directory = Path(__file__).resolve().parent
    with gzip.open(directory / "periodic-buff-rows.json.gz", "rt", encoding="utf-8") as source:
        buffs = {r["id"]: r for r in json.load(source)}
    with args.routes.open(encoding="utf-8-sig", newline="") as source:
        routes = {(int(r["unit_id"]), int(r["slot_1based"]), int(r["skill_id"])): r
                  for r in csv.DictReader(source, delimiter="\t")}
    skills = {r["id"]: r for r in load_json(args.balance / "skills.json")}
    assignments, used = [], set()
    for unit in load_json(args.balance / "skill_slots.json"):
        for index, slot in enumerate(unit["groups"], 1):
            growths = [growth for growth in slot.get("growths", []) if relevant(growth)]
            if not growths:
                continue
            skill = skills[slot["skill_id"]]
            route = routes[unit["id"], index, skill["id"]]
            buff_id = skill.get("buff_id", 0)
            assert int(route["buff_id"]) == buff_id
            if buff_id:
                assert skill["buff"] == {"id": buff_id, "name": buffs[buff_id]["name"]}
                used.add(buff_id)
            inactive = route["route"].startswith("inactive")
            standard = any(g.get("descr_type") in PERIODIC_LABELS for g in growths)
            assignments.append({"unit_id": unit["id"], "slot_1based": index, "skill_id": skill["id"],
                                "skill_name": skill["name"], "buff_id": buff_id, "v8_route": route["route"],
                                "in_v8_inactive_114": inactive and standard, "growths": growths})
    assert used == set(buffs)
    assert len(assignments) == 170 and sum(r["in_v8_inactive_114"] for r in assignments) == 114
    compressed = []
    for buff_id in sorted(used):
        row = buffs[buff_id]
        out = {key: row[key] for key in BUFF_FIELDS}
        extras = {key: val for key, val in row.items()
                  if key not in BUFF_FIELDS and key != "effect" and val}
        if extras:
            out["other_nonzero_fields"] = extras
        compressed.append(out)
    result = {"rules_version": 8, "assignments": assignments, "buffs": compressed}
    with (directory / "periodic-buffs-by-assignment.json").open("w", encoding="utf-8", newline="\n") as output:
        json.dump(result, output, ensure_ascii=False, indent=2)
        output.write("\n")


if __name__ == "__main__":
    main()
