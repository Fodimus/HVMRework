"""Generate the C# periodic-effect catalogue and audit its 170 source assignments."""
import argparse
import csv
import io
import json
import re
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
COMBAT = ROOT / "Assets/BattleArena/Domain/Combat"
SOURCE = ROOT / "Assets/BattleArena/Combat/Source~"
FIGHTERS = ROOT / "Assets/BattleArena/Content/BattleArena/Fighters.battlefighters"


def load(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def cs_float(value):
    return f"{value:g}f"


def fields(record):
    return {entry["key"]: entry["value"] for part in record["fields"].values() for entry in part}


def classify(skill_id, clean_text, unit_type, approved, reviews, buff_id):
    if skill_id in approved:
        return "impact_then_periodic" if approved[skill_id][0] else "periodic_only"
    if skill_id in reviews:
        return reviews[skill_id]
    if "улучшение основной способности" in clean_text:
        return "pet_modifier"
    if clean_text.startswith("тип: пассивная") or "пассивная способность" in clean_text:
        return "basic_attack_modifier" if "обычн" in clean_text else "passive_modifier"
    if unit_type == 4:
        return "pet_ability"
    if not clean_text:
        return "no_description"
    if not buff_id:
        return "unlinked_effect"
    raise ValueError(f"Assignment needs its own source review: {skill_id}")


def run(check):
    index = load(SOURCE / "periodic-buffs-by-assignment.json")
    decisions = load(SOURCE / "periodic-decisions.json")
    approved = {int(k): v for k, v in decisions["runtime"].items()}
    described_hits = set(decisions["described_hit_and_periodic"])
    described_periodic = set(decisions["described_periodic_without_separate_hit"])
    assert described_hits.isdisjoint(described_periodic)
    reviewed = {}
    for label, ids in decisions["source_review"].items():
        for skill_id in ids:
            assert skill_id not in approved and skill_id not in reviewed
            reviewed[skill_id] = label
    catalog = load(FIGHTERS)
    skills = {s["id"]: s for s in catalog["skills"]}
    fighters = {f["unitId"]: f for f in catalog["fighters"]}
    buffs = {b["id"]: b for b in index["buffs"]}
    lines = []
    for b in sorted(buffs.values(), key=lambda r: r["id"]):
        lines.append(f'AddBuff({b["id"]}, {json.dumps(b["name"])}, {cs_float(b["time"])}, '
                     f'{cs_float(b["HEALTH_SUPPLY"])}, {cs_float(b["HEALTH_SUPPLY.a"])});')
    bindings, rules, audit = [], [], []
    for entry in index["assignments"]:
        unit_id, skill_id, buff_id = entry["unit_id"], entry["skill_id"], entry["buff_id"]
        fighter = fighters[unit_id]
        slot = fighter["assignedSkills"][entry["slot_1based"] - 1]
        assert slot["skillId"] == skill_id
        skill = skills[skill_id]
        f, slot_fields = fields(skill), fields(slot)
        assert f.get("buff_id", 0) == buff_id
        text = " ".join(re.sub(r"#[0-9a-fA-F]{6}", "", skill["russianDescription"]).split())
        category = classify(skill_id, text.lower(), fighter["unitType"], approved, reviewed, buff_id)
        b = buffs.get(buff_id)
        if b:
            assert f["buff.name"] == b["name"]
            bindings.append(f"Bind({unit_id}, {skill_id}, {buff_id});")
        growth = sum(g["value"] for g in entry["growths"] if g["field"] == "HEALTH_SUPPLY")
        damage = f.get("damage_type", 0)
        radius = f.get("aoe_radius", 0)
        direct, periodic = approved.get(skill_id, (0, 0))
        hit_evidence = ("hit_and_periodic" if skill_id in described_hits else
                        "periodic_without_separate_hit" if skill_id in described_periodic else "not_established")
        if skill_id in approved:
            assert b and b["time"] > 0 and b["HEALTH_SUPPLY"] <= 0 and growth < 0
            assert not b["control_effects"] and b["HEALTH_SUPPLY.a"] == 0
            assert f.get("affected_camp") == -1 and f.get("active_type") == 1 and f.get("actions[1]")
            assert not direct or direct == damage
            assert (skill_id in described_hits) if direct else (skill_id in described_periodic)
            assert not f.get("tile_piercing") and not f.get("chain_jumps") and not f.get("vampirev_p")
            assert f.get("aoe_form", "") in ("", "circle", "halfcircle")
            assert bool(radius) == bool(f.get("aoe_form", ""))
            type_word = {1: "физическая", 2: "магическая", 4: "универсальная"}[periodic]
            assert type_word in skill["russianDescription"].splitlines()[0].lower()
            rules.append(f"AddRule({unit_id}, {skill_id}, {cs_float(growth)}, {direct}, {periodic}, {cs_float(radius)});")
        audit.append({
            "unit_id": unit_id, "unit_type": fighter["unitType"], "skill_id": skill_id, "skill_name": skill["russianName"],
            "buff_id": buff_id, "classification": category, "description_hit_evidence": hit_evidence,
            "v8_route": entry["v8_route"], "unlock_rank": slot_fields.get("unlock", ""),
            "action": f.get("actions[1]", ""), "source_damage_type": damage, "runtime_direct_type": direct, "runtime_periodic_type": periodic,
            "target": f.get("target_type", 0), "target_camp": f.get("target_camp", 0), "affected_camp": f.get("affected_camp", 0),
            "area_origin": f.get("aoe_origin", ""), "area_form": f.get("aoe_form", ""), "area_radius": radius,
            "track_type": f.get("track_type", 0), "speed_xy": f.get("tile_speed_xy", 0), "time": b["time"] if b else "",
            "health_supply": b["HEALTH_SUPPLY"] if b else "", "growth_health_supply": growth, "russian_description": text,
        })
    ids = {r["skill_id"] for r in audit}
    assert set(approved) | set(reviewed) | described_hits | described_periodic <= ids
    assert len(buffs) == 132 and len(bindings) == 134 and len(rules) == 12 and len(audit) == 170
    csharp = ("// Generated by Tools/import_periodic_buffs.py from the published tables.\n"
              "namespace BattleArena.Combat\n{\n    internal static class PeriodicEffectTable\n    {\n"
              "        internal static void Populate()\n        {\n"
              + "\n\n".join("\n".join("            PeriodicEffectCatalog." + line for line in group) for group in (lines, bindings, rules))
              + "\n        }\n    }\n}\n")
    stream = io.StringIO(newline="")
    writer = csv.DictWriter(stream, fieldnames=audit[0], delimiter="\t", lineterminator="\n")
    writer.writeheader()
    writer.writerows(audit)
    for path, value in ((COMBAT / "PeriodicEffectTable.cs", csharp), (SOURCE / "periodic-applications.tsv", stream.getvalue())):
        if check:
            if path.read_bytes() != value.encode("utf-8"):
                raise ValueError(f"Regenerate {path.name}")
        else:
            path.write_bytes(value.encode("utf-8"))
    print(len(audit), "assignments,", len(buffs), "buffs,", len(rules), "runtime rules")
    print(dict(Counter(r["classification"] for r in audit)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="compare generated files with checked-in data")
    run(parser.parse_args().check)
