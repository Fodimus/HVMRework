"""Build the shared Unity/server Hydra catalog from archived declarative rows."""
import argparse
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "Assets/BattleArena"
SOURCE = ASSETS / "GuildBosses/Source~"
RESOURCES = ASSETS / "Resources/BattleArena"


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build():
    tables = read(SOURCE / "guild_boss_tables.json")
    config, = tables["guild_boss_configs"]["rows"]
    levels = tables["guild_boss_levels"]["rows"]
    assert [r["level"] for r in levels] == list(range(1, tables["guild_boss_levels"]["count"] + 1))
    fighters = read(RESOURCES / "Fighters.battlefighters")
    boss, = [f for f in fighters["fighters"] if f["unitId"] == config["boss_id"]]
    assert boss["sourceKey"] == config["unit_def"]["name"] and boss["unitId"] == config["unit_def"]["id"]
    skills = {s["id"]: s for s in fighters["skills"]}
    abilities = {a["id"]: a for a in read(SOURCE / "guild_boss_ability.json")}
    pool = []
    for ability_id in config["abilities"]:
        a = abilities[ability_id]
        assert skills[a["skill_id"]]["sourceKey"] == a["skill_def"]["name"]
        pool.append(dict(Id=a["id"], MinimumLevel=a["level"], SkillId=a["skill_id"],
                         SourceHeroId=a["hero_id"]))

    gate, = read(SOURCE / "guild_team_unlock.json")
    events = tables["guild_boss"]["rows"]
    assert all(e["boss_config_id"] == config["id"] and e["level"] == gate["level"] for e in events)
    assert (RESOURCES / "Presentation/Fields" / (config["background"] + ".jpg")).is_file()
    return dict(ConfigId=config["id"], UnitId=boss["unitId"], Name=boss["russianName"],
                Background=config["background"], RequiredTeamLevel=gate["level"], Tags=config["tags"],
                ParticipationText=read(SOURCE / "guild_boss_ru.json")["info.guild_boss_participation"],
                Abilities=pool, Levels=[dict(Level=r["level"], AbilityLevel=r["ability_level"],
                Health=r["HP"], Damage=r["damage"], Resistance=r["MAGIC_RESISTANCE"],
                Armor=r["PHYSICAL_ARMOR"], Scale=r["scale"], AbilityMultiplier=r["abilities_mod"],
                Skin=r["skin"]) for r in levels])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Check the current resource without changing it.")
    args = parser.parse_args()
    path = RESOURCES / "GuildBoss.json"
    data = build()
    result = json.dumps(data, ensure_ascii=False, indent=2) + "\n"
    if args.check:
        if path.read_text(encoding="utf-8") != result:
            raise SystemExit(f"Catalog out of date: {path}")
    else:
        path.write_text(result, encoding="utf-8")
    print(f"{len(data['Levels'])} levels, {len(data['Abilities'])} abilities, unit {data['UnitId']}.")
