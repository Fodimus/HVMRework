"""Generate the equipment enchantment resource from the saved public configuration."""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "Assets/BattleArena/Items/Enchanting/Source~/enchanting.json"
OUTPUT = ROOT / "Assets/BattleArena/Resources/BattleArena/EquipmentEnchanting.json"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    source = json.loads(SOURCE.read_text(encoding="utf-8"))
    grades = []
    for row in source["enchant_levels"]:
        maximum = row["max_level"]
        grades.append({"Quality": row["equip_rank"], "GoldPrice": row["price"],
                       "Points": [row[f"price{i}"] for i in range(1, maximum + 1)],
                       "Return": [row[f"return{i}"] for i in range(1, maximum + 1)]})
    if [len(g["Points"]) for g in grades] != [0, 1, 3, 5, 5, 5]:
        raise ValueError("Unexpected equipment quality rows")
    # Restrict the material picker to loose hero gear, fragments, scrolls and the
    # dedicated three dusts. Other economy items may also contain enhance_value.
    materials = [{"Id": row["id"], "Points": row["enhance_value"]} for row in source["materials"]
                 if row["category"] in (1, 2, 3, 6, 9) and row["enhance_value"] > 0]
    data = {"OpenLevel": source["open_level"], "Grades": grades, "Materials": sorted(materials, key=lambda r: r["Id"])}
    output = json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n"
    if args.check:
        if OUTPUT.read_text(encoding="utf-8") != output:
            raise SystemExit("Equipment enchantment resource differs from source")
    else:
        OUTPUT.write_bytes(output.encode("utf-8"))
    print(f"{len(grades)} grades, {len(materials)} material IDs, level {data['OpenLevel']}")


if __name__ == "__main__":
    main()
