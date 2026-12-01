"""Import the Russian titan names missing from the unit table; verify existing combat assets."""
import argparse
import json
from collections import Counter
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
ARCHIVE = PROJECT.parent / "BattleArenaRPG-184531"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--archive", type=Path, default=ARCHIVE)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    resources = PROJECT / "Assets/BattleArena/Resources/BattleArena"
    names = read(args.archive / "recovery-tools/fighter-guide/sources/extra-names.json")
    balance = read(resources / "Fighters.battlefighters")
    skills = {skill["id"]: skill for skill in balance["skills"]}
    units = sorted((unit for unit in balance["fighters"] if unit["unitType"] == 5), key=lambda u: u["unitId"])
    rows = [{"Id": u["unitId"], "Name": names[str(u["unitId"])]} for u in units]
    elements = Counter()
    counts = Counter()
    for unit in units:
        fields = {field["key"]: field["value"] for field in unit["unitFields"]["texts"]}
        elements[fields["element[1]"]] += 1
        if not (resources / "Portraits" / (unit["sourceKey"] + ".jpg")).is_file():
            raise ValueError("Missing portrait: " + unit["sourceKey"])
        for slot in unit["assignedSkills"]:
            skill = skills[slot["skillId"]]
            if not (resources / "SkillIcons" / Path(slot["iconPath"]).name).is_file():
                raise ValueError("Missing skill icon: " + slot["iconPath"])
            if skill["russianName"] and skill["russianDescription"]:
                counts["localized"] += 1
            elif skill["id"] == unit["basicSkillId"] and not skill["russianName"] and not skill["russianDescription"]:
                counts["basic"] += 1
            else:
                raise ValueError("Unexpected missing translation: " + str(skill["id"]))
    if elements != {"time": 7, "void": 8, "destiny": 9, "shadow": 7, "sun": 8} or counts != {"localized": 214, "basic": 39}:
        raise ValueError((elements, counts))
    destination = PROJECT / "Assets/BattleArena/Titans/Resources/BattleArena/TitanNames.json"
    result = {"Rows": rows}
    if args.check:
        if read(destination) != result:
            raise ValueError("TitanNames.json differs from the published names.")
    else:
        destination.write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{len(rows)} portraits and names, {sum(counts.values())} assigned skills and icons. {dict(elements)}")


if __name__ == "__main__":
    main()
