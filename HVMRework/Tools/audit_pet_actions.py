"""Cross-check all four combat slots and export the three ordinary-sphere pets."""
import argparse
from collections import Counter
import gzip
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
OBS = ROOT / "Docs/Наблюдения/Питомцы"
ARCHIVE = ROOT.parent / "BattleArenaRPG-184531/game-tables/live-balance"


def read(path):
    return json.loads(gzip.decompress(path.read_bytes()) if path.suffix == ".gz" else path.read_bytes())


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    pets = read(OBS / "pets-and-skill-slots.json.gz")
    skills = {r["id"]: r for r in read(ARCHIVE / "skills.json")}
    units = {r["id"]: r for r in read(ARCHIVE / "units.json")}
    buff_file = ROOT / "Assets/BattleArena/Combat/Source~/periodic-buff-rows.json.gz"
    buffs = {r["id"]: r for r in read(buff_file)}
    domain = read(ROOT / "Assets/BattleArena/Pets/Resources/BattleArena/Pets.json")
    tables = read(OBS / "published-pet-tables.json.gz")
    sphere = next(s for s in domain["Spheres"] if s["Id"] == 1)
    report = {"sources": ["pets-and-skill-slots.json.gz", "published-pet-tables.json.gz", "live-balance/skills.json", "live-balance/units.json",
                          "Combat/Source~/periodic-buff-rows.json.gz", "Pets/Resources/BattleArena/Pets.json"],
              "sphere_id": sphere["Id"], "pool_arena_ceiling_in_port": sphere["PoolArena"], "slot_census": [],
              "selected_pets": []}
    census = [Counter() for _ in range(4)]
    assert len(pets) == len(domain["Pets"]) == 68
    for pet in pets:
        unit = units[pet["id"]]
        assert unit["basic_skill_id"] == pet["skills"][0]["id"]
        selected = pet["get_level"] <= sphere["PoolArena"]
        record = {"id": pet["id"], "name": pet["name"], "get_level": pet["get_level"],
                  "template_attributes": {key: unit[key] for key in ("MP", "ENERGY_SUPPLY", "SPIRIT", "INGENUITY", "QUICKNESS")},
                  "skills": []}
        for i, assigned in enumerate(pet["skills"][:4]):
            definition = skills[assigned["id"]]
            assert assigned["active_type"] == definition["active_type"] and assigned["slot_1based"] == i+1
            # The first pet snapshot retains only a subset of skill_def. Compare every retained
            # parameter (including nested arrays), then add the tags/coefficient from skill_def.
            for key, value in assigned["parameters"].items():
                assert definition[key] == value, (pet["id"], assigned["id"], key, value, definition[key])
            census[i][assigned["active_type"],assigned["unlock"],assigned["init_level"]] += 1
            if not selected:continue
            row = dict(assigned)
            row["parameters"] = dict(assigned["parameters"])
            for key in ("aura_tag", "aura_coeff", "min_range", "max_range"):
                row["parameters"][key] = definition[key]
            buff_id = definition.get("buff_id")
            if buff_id:
                buff = buffs.get(buff_id)
                row["periodic_buff_row"] = ({k: buff[k] for k in ("id", "name", "time", "HEALTH_SUPPLY", "HEALTH_SUPPLY.a")}
                                            if buff else None)
            record["skills"].append(row)
        if selected:report["selected_pets"].append(record)
    for i, counts in enumerate(census):
        assert sum(counts.values()) == 68
        report["slot_census"].append({"slot": i + 1, "groups": [
            {"active_type": k[0], "unlock_rank": k[1], "init_level": k[2], "count": count}
            for k, count in sorted(counts.items())]})
    assert [p["id"] for p in report["selected_pets"]] == [5104, 5105, 5110]
    # Compute the examples directly from original unit/equipment rows. No values
    # from the compiled Unity item catalogue or CampaignPetLoadout are used here.
    unit = units[5110]
    attrs = ("SPIRIT", "INGENUITY", "QUICKNESS")
    first_rank = next(r for r in tables["pet_equipment_slots"] if r["id"] == unit["id"])["ranks"][0]
    item_ids = [first_rank[f"equip{i}_id"] for i in range(1,7)]
    equipment = {r["id"]:r for r in tables["pets_slots"]}
    result = {"template": {k:unit[k] for k in attrs}, "growth_2_stars": {k:unit["INC_"+k+"2"] for k in attrs},
              "promoted_rank_1_slot_ids": item_ids, "promoted_rank_1_bonuses": {k:sum(equipment[i][k] for i in item_ids) for k in attrs},
              "initial_skill_levels": [1,1], "profiles":[]}
    for level,rank in ((1,1),(10,2)):
        stats = {k:unit[k]+unit["INC_"+k+"2"]*level+
                 (result["promoted_rank_1_bonuses"][k] if rank==2 else 0) for k in attrs}
        base = skills[51101]["base_value"] + stats["INGENUITY"]*skills[51101]["plus_mul"]
        bonus = skills[51102]["base_value"] + stats["SPIRIT"]*skills[51102]["plus_mul"] if rank==2 else 0
        result["profiles"].append({"level":level, "rank":rank, "stars":2, "current_gear_mask":0,
                                   "attributes":stats,"mine":round(base,4),"tank_bonus":round(bonus,4),
                                   "total_before_mitigation":round(base+bonus,4)})
    report["bombardier_port_examples"] = result
    text = json.dumps(report, ensure_ascii=False, indent=2) + "\n"
    dst = OBS / "common-sphere-actions.json"
    if args.check:
        if dst.read_text(encoding="utf-8") != text:raise SystemExit("The pet action export differs from its sources.")
    else:
        dst.write_text(text, encoding="utf-8")
    print("Checked 272 assignments, three ordinary-sphere pets and twelve selected slots.")


if __name__ == "__main__":
    main()
