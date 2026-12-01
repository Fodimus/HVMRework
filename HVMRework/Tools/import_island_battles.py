"""Build the five complete island battle lines from public special_stages and special_battles."""
import argparse
import csv
import gzip
import hashlib
from pathlib import Path
import json

from import_time_portal import ARCHIVE, ASSETS, RESOURCE, images, json_bytes, make_wave, read, write


SNAPSHOT = ASSETS / "Portals/Source~/island-battles.json.gz"
STAGE_FIELDS = ("id", "exercise_id", "stage_level", "MP_bonus", "energy_cost", "energy_return", "exp_reward",
                "fail_exp_reward", "hero_exp_reward", "required_stage")


def capture(path):
    rows = read(path)
    return {"stages": [{k: r[k] for k in STAGE_FIELDS if k in r} for r in rows["special_stages"]],
            "battles": rows["special_battles"]}


def island_wave(raw, fighters):
    wave = make_wave(raw, fighters)
    effect = raw.get("exercise_action")
    if not effect:
        return wave
    rule = (effect["function"], effect["param"])
    if rule == ("monster_add_buff", "PHYSICAL_IMMUNE"):
        wave["TrialImmuneDamageType"] = 1
    elif rule == ("monster_add_buff", "MAGICAL_IMMUNE"):
        wave["TrialImmuneDamageType"] = 2
    elif rule == ("hero_add_buff", "HEALTH_SUPPLY"):
        modifier, = effect["modify"]
        assert modifier["key"] == "HEALTH_SUPPLY" and modifier["value"] < 0
        wave["TrialHealthSupply"] = modifier["value"]
    else:
        raise ValueError(f"Unknown island rule {rule}")
    return wave


def build(data):
    time = read(ASSETS / "Portals/Source~/time-portal.json")
    trials = read(ASSETS / "Trials/Source~/trials.json")
    names = {q["progress_data"][0]: time["ru"][f"quest.daily.{q['id']}.name"] for q in time["quests_daily"]}
    names.update({x["map"]["id"]: x["name"] for x in trials["islands"]})
    fighters = {f["unitId"]: f["sourceKey"] for f in read(RESOURCE / "Fighters.battlefighters")["fighters"]}
    battles = {r["id"]: r for r in data["battles"]}
    assert len(battles) == len(data["stages"]) == 510
    assert set(battles) == {s["id"] for s in data["stages"]}
    islands = []
    for node, name in sorted(names.items()):
        rows = sorted((s for s in data["stages"] if s["exercise_id"] == node), key=lambda s: s["stage_level"])
        assert [row["stage_level"] for row in rows] == list(range(1, 103))
        stages = []
        for row in rows:
            waves = [island_wave(w, fighters) for w in battles[row["id"]]["waves"]]
            assert [w["Id"] for w in waves] == [1, 2, 3]
            stages.append(dict(Id=row["id"], Name=name, StageGroup=node, Level=row["stage_level"], RequiredStageId=row["required_stage"],
                               EnergyGainMultiplier=row["MP_bonus"], TimeoutSeconds=180 if node >= 20003 else 0,
                               EnergyCost=row.get("energy_cost", 0), EnergyReturn=row.get("energy_return", 0),
                               ExperienceReward=row.get("exp_reward", 0), FailureExperienceReward=row.get("fail_exp_reward", 0),
                               HeroExperienceReward=row.get("hero_exp_reward", 0), Waves=waves, Rewards=[], FirstRewards=[], ChapterDrops=[]))
        islands.append(dict(ExerciseId=node, Stages=stages))
    return dict(Islands=islands)


def backgrounds(data, check):
    names = {w["bg"] for battle in data["battles"] for w in battle["waves"]}
    manifest = ASSETS / "Portals/Source~/island-backgrounds.json"
    source_index = ARCHIVE / "additional-content/logical-paths.csv"
    if source_index.is_file():
        with source_index.open(encoding="utf-8-sig", newline="") as f:
            index = {r["path_hash"]: r for r in csv.DictReader(f)}
        verified = {}
        for name in sorted(names):
            logical = f"gamedata/art/backgrounds/{name}.jpg"
            path_hash = hashlib.md5(logical.encode()).hexdigest()
            row = index[path_hash]
            verified[name] = dict(path=logical, path_hash=path_hash, content_md5=row["content_md5"], size=int(row["bytes"]))
        write(manifest, json_bytes(verified, 2), check)
    verified = read(manifest)
    assert set(verified) == names
    images({"backgrounds": verified}, ARCHIVE, check)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--capture", type=Path, help="public JSON rows for the five exercises")
    cli.add_argument("--check", action="store_true")
    args = cli.parse_args()
    if args.capture:
        raw = capture(args.capture)
        if args.check:
            assert json.loads(gzip.decompress(SNAPSHOT.read_bytes())) == raw
        else:
            write(SNAPSHOT, gzip.compress(json_bytes(raw), mtime=0), False)
    data = json.loads(gzip.decompress(SNAPSHOT.read_bytes()))
    result = build(data)
    write(RESOURCE / "IslandBattles.json", json_bytes(result), args.check)
    backgrounds(data, args.check)
    print("5 islands, 510 stages, 1530 waves,", sum(len(w["monsters"]) for b in data["battles"] for w in b["waves"]), "enemy placements")
