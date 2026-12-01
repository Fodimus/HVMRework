"""Pack published pet, development and summons tables for Unity and the arena server."""
import argparse
import gzip
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "Docs/Наблюдения/Питомцы"
ASSETS = ROOT / "Assets/BattleArena"
OUTPUT = ASSETS / "Pets/Resources/BattleArena/Pets.json"


def load(p):
    data = gzip.decompress(p.read_bytes()) if p.suffix == ".gz" else p.read_bytes()
    return json.loads(data.decode("utf-8-sig"))


def pack():
    t = load(SRC / "published-pet-tables.json.gz")
    words = load(SRC / "pet-texts-ru.json")
    equipment = {a["id"]: a["ranks"] for a in t["pet_equipment_slots"]}
    pets = []
    for p in load(SRC / "pets-and-skill-slots.json.gz"):
        skills = p["skills"]
        owner = skills[4]
        assert owner["active_type"] == 6 and owner["unlock"] == 12
        growth, = [g["value"] for g in owner["growths"] if g["field"] == "passive_1"]
        ranks = equipment[p["id"]]
        gear = [rank[f"equip{i}_id"] for rank in ranks for i in range(1, 7)]
        assert len(gear) == 23 * 6 and all(gear)
        pets.append(dict(Id=p["id"], Name=p["name"], Tag=p["tags"][0], StoneItemId=p["soul_stone_id"],
                         SourceKey=p["key"], InitialRank=p["initial_rank"], InitialStars=p["initial_stars"],
                         Arena=p["get_level"], HeroIds=p["matching_heroes_by_tag"], GearIds=gear,
                         ConnectionSkillId=owner["id"], ConnectionStat=owner["parameters"]["passive_1"],
                         ConnectionBase=owner["parameters"]["passive_1_base"], ConnectionGrowth=growth,
                         SkillIds=[x["id"] for x in skills], SkillUnlockRanks=[x["unlock"] for x in skills],
                         SkillInitialLevels=[x["init_level"] for x in skills]))
        assert len(p["tags"]) == 1
    spheres = [dict(Id=i, Name=words["pets.summon." + s["type"]], StoneCost=s["price"],
                    RequiredLeague=s["need_arena"], PoolArena=s["pet_arena"])
               for i, s in enumerate(t["assignments_summon"], 1)]
    slot = next(s for s in t["chest_slots"] if s["id"] == 7001)
    assert slot["min_variants"] == slot["max_variants"] == slot["level_count"][0] == 5
    settings = t["pets_settings"]
    min_rank = {r: min((x["level"] for x in t["pets_levels"] if x["rank"] == r), default=0)
                for r in range(1, 24)}
    result = dict(OpenLevel=settings["level_add_battle"], StartStones=settings["start_pet_coins"],
                  StartScrolls=settings["start_pet_fragments"], ScrollGearValue=settings["pet_fragments_enhance_value"],
                  SphereDrops=slot["min_variants"], Pets=pets, Spheres=spheres,
                  MaxLevelByTeam=[x["max_pet_level"] for x in t["team_level_limits"]],
                  ExperienceByLevel=[x["exp"] for x in t["pets_levels"]],
                  SkillPrices=[x["price"] for x in t["pet_skills_levelups"]], LevelForRank=list(min_rank.values()),
                  Evolution=[dict(Stars=x["id"], RecruitStones=x["summon_fragments"], Stones=x["upgrade_fragments"],
                                  Gold=x["upgrade_price"]) for x in t["pets_evolve_levels"]],
                  Equipment=[dict(Id=x["id"], Name=words[f"pet_slot.{x['id']}.name"], RequiredLevel=x["level"],
                                  GoldCost=x["price"], MaterialValue=x["need_value"], Spirit=x.get("SPIRIT", 0),
                                  Ingenuity=x.get("INGENUITY", 0), Quickness=x.get("QUICKNESS", 0))
                             for x in t["pets_slots"]],
                  Potions=[dict(ItemId=x["id"], Experience=x["exp"]) for x in load(ASSETS / "Progression/Potions/Source~/items.json")
                           if x["category"] == 7])
    assert len(pets) == 68 and len(result["Equipment"]) == 72 and len(result["Potions"]) == 4
    return (json.dumps(result, ensure_ascii=False, separators=(",", ":")) + "\n").encode()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_bytes() != pack():
            raise SystemExit("Pets.json needs regeneration")
    else:
        OUTPUT.parent.mkdir(parents=True, exist_ok=True)
        OUTPUT.write_bytes(pack())
