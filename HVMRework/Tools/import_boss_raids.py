"""Rebuild boss raid content from the two fully archived boss_battles records."""
import argparse
import json
from pathlib import Path


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def build(source, fighters):
    known = {f["unitId"]: f["sourceKey"] for f in fighters["fighters"]}
    gate, = [row["level"] for row in source["team_levels"] if "pve_bosses" in row["unlocks"]]
    assert source["pve_boss_chest"]["1"] == "first" and source["pve_boss_chest"]["2"] == "other"
    stages = []
    for record in source["boss_battles"]:
        waves = []
        for wave in record["waves"]:
            enemies = []
            for i, mob in enumerate(wave["monsters"], 1):
                uid = mob["id"]
                assert mob["def"] == {"id": uid, "name": known[uid]}
                enemies.append(dict(UnitId=uid, Slot=i, Level=mob["level"], Stars=mob["stars"],
                                    IsBoss=i == wave["boss_position"], VisualSizePercent=mob["size_mod"],
                                    HealthMultiplier=(mob["hp_mod"] or 100)/100, DamageMultiplier=(mob["pd_mod"] or 100)/100))
            waves.append(dict(Id=wave["id"], Background=wave["bg"], Enemies=enemies))
        boss, = [e for w in waves for e in w["Enemies"] if e["IsBoss"]]
        assert known[boss["UnitId"]] == record["boss"]["name"] and record["boss_id"] == record["boss"]["id"]
        battle = dict(Id=record["id"], Name=source["locale"][f"hero.{boss['UnitId']}.name"], EnergyCost=record["energy_cost"],
                      HeroExperienceReward=record["heroes_exp"], EnergyGainMultiplier=1, Waves=waves,
                      Rewards=[], FirstRewards=[], ChapterDrops=[])
        stages.append(dict(Battle=battle, Level=record["level"], BossId=record["boss_id"], BossUnitId=boss["UnitId"],
                           BossMoney=record["boss_money"], ChestId=record["chest"]["id"], ChestKey=record["chest_type_name"],
                           FirstChestId=record["first_chest"]["id"], FirstChestKey=record["first_chest_type_name"]))
    assert len({r["Battle"]["Id"] for r in stages}) == len(stages)
    return dict(RequiredTeamLevel=gate, Stages=stages)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[1]
    project = next(p for p in (root, *root.parents) if (p/"ProjectSettings/ProjectVersion.txt").is_file())
    assets = root/"Assets/BattleArena"
    data = build(read(assets/"BossRaids/Source~/boss-battles.json"), read(project/"Assets/BattleArena/Resources/BattleArena/Fighters.battlefighters"))
    output = assets/"Resources/BattleArena/BossRaids.json"
    payload = (json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n").encode("utf-8")
    if args.check:
        if output.read_bytes() != payload:
            parser.exit(1, "Boss raid resource differs from the archived data\n")
    else:
        output.write_bytes(payload)
    print(f"{len(data['Stages'])} boss stages and {sum(len(w['Enemies']) for s in data['Stages'] for w in s['Battle']['Waves'])} enemy positions.")
