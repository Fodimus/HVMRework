"""Compare Unity's dungeon data with the recorded run and its archived source images."""
from pathlib import Path
import json

HERE = Path(__file__).resolve().parent
DUNGEON = HERE.parent
ARENA = DUNGEON.parent
DATA = json.loads((DUNGEON / "Resources/BattleArena/Dungeon.json").read_text(encoding="utf-8"))
SOURCE = json.loads((HERE / "observations.json").read_text(encoding="utf-8"))
IMAGES = (HERE / SOURCE["SourceDirectory"]).resolve()
ITEMS = {i["Id"] for i in json.loads((ARENA / "Resources/BattleArena/ItemsCatalog.json").read_text(encoding="utf-8"))["Items"]}
HEROES = {u["SoulStoneId"] for u in json.loads((ARENA / "Resources/BattleArena/HeroCollection.json").read_text(encoding="utf-8"))["Heroes"]}

def category(reward):
    if reward.get("RandomHeroQuantum"):
        assert reward["Type"] == 1 and reward["Amount"] == 1
        return "hero quantum x1"
    if reward["Type"] == 1:
        assert reward["ItemId"] in ITEMS
        return f"item x{reward['Amount']}"
    return f"{reward['Type']}x{reward['Amount']}"

def main():
    floors = DATA["Floors"]
    assert [r["Number"] for r in floors] == list(range(1, len(floors) + 1))
    assert [o["Floor"] for o in SOURCE["Floors"]] == [r["Number"] for r in floors]
    for floor, observation in zip(floors, SOURCE["Floors"]):
        n = floor["Number"]
        assert len(floor["GateUnits"]) == len(floor["GatePortraits"]) == len(floor["GateHealth"]) == len(floor["GateBaseHealth"]) == 5, n
        assert len(set(floor["GateUnits"])) == 5 and min(floor["GateHealth"]) > 0 and min(floor["GateBaseHealth"]) > 0, n
        assert (ARENA / "Resources/BattleArena/Presentation/Fields" / (floor["Background"] + ".jpg")).is_file(), n
        assert sum(floor["GateHealth"]) == sum(observation["DamageByAttempt"]), n
        assert sorted(category(r) for r in floor["ChestPool"]) == sorted(observation["Pool"]), n
        assert len(set(observation["Pool"])) == 3 and set(floor["QuantumItemIds"]) <= HEROES, n
        for field in ("Gate", "Result", "Chest"):
            assert (IMAGES / observation[field]).is_file(), (n, field)
    numbered = [m["Floor"] for m in DATA["Milestones"]]
    assert numbered == sorted(set(numbered))
    previews = {r["Floor"]: r for r in SOURCE["FutureMilestones"]}
    for row in DATA["Milestones"]:
        if row["Floor"] > len(floors):
            preview = previews[row["Floor"]]
            reward, = row["Rewards"]
            assert reward["ObservedName"] == preview["Name"] and reward["Amount"] == preview["Amount"]
            assert reward["Type"] == 0 and (IMAGES / preview["Proof"]).is_file()
            continue
        for reward in row["Rewards"]:
            assert reward["Type"] == 1 and reward["ItemId"] in ITEMS and reward["Amount"] > 0
    print(f"{len(floors)} observed floors, {5*len(floors)} gate positions, {len(numbered)} milestones")

if __name__ == "__main__":
    main()
