"""Build or verify the equipment recipe resource from the published craft table."""
import argparse
import json
from pathlib import Path


ARENA = Path(__file__).resolve().parents[1] / "Assets/BattleArena"
RESOURCES = ARENA / "Resources/BattleArena"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build(rows, items):
    item_ids = {item["Id"] for item in items["Items"]}
    recipes = {}
    for row in rows:
        target, price = row["item_id"], row["price"]
        if target in recipes or target not in item_ids or price < 0:
            raise ValueError(f"Invalid craft target or price: {target}")
        components = [{"ItemId": c["id"], "Count": c["count"]} for c in row["components"]]
        if not components or len({c["ItemId"] for c in components}) != len(components):
            raise ValueError(f"Empty or duplicated component in recipe {target}")
        if any(c["ItemId"] not in item_ids or c["Count"] < 1 for c in components):
            raise ValueError(f"Invalid component in recipe {target}")
        recipes[target] = {"ItemId": target, "GoldCost": price, "Ingredients": components}

    checked = set()

    def check_tree(item, visiting):
        if item in visiting:
            raise ValueError(f"Cyclic recipe at item {item}")
        if item in checked or item not in recipes:
            return
        for component in recipes[item]["Ingredients"]:
            check_tree(component["ItemId"], visiting | {item})
        checked.add(item)

    for item in recipes:
        check_tree(item, set())
    return {"Recipes": [recipes[item] for item in sorted(recipes)]}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    data = build(read(ARENA / "Items/Crafting/Source~/craft.json"), read(RESOURCES / "ItemsCatalog.json"))
    output = RESOURCES / "EquipmentCrafting.json"
    payload = (json.dumps(data, separators=(",", ":")) + "\n").encode("utf-8")
    if args.check:
        if not output.is_file() or output.read_bytes() != payload:
            parser.exit(1, "EquipmentCrafting.json differs from the published sources\n")
    elif not output.is_file() or output.read_bytes() != payload:
        output.write_bytes(payload)
    print(f"{len(data['Recipes'])} unique acyclic equipment recipes verified.")
