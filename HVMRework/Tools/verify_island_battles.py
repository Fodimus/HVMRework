"""Cross-check the published island tables against the Unity resources, independently of import."""

import gzip
import hashlib
import json
from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1] / "Assets" / "BattleArena"
SOURCE = ROOT / "Portals" / "Source~"
RESOURCES = ROOT / "Resources" / "BattleArena"


def read(path):
    opener = gzip.open if path.suffix == ".gz" else open
    with opener(path, "rt", encoding="utf-8-sig") as stream:
        return json.load(stream)


def equal(actual, expected, location):
    if actual != expected:
        raise ValueError(f"{location}: expected {expected!r}, found {actual!r}")


def index(rows, key):
    result = {row[key]: row for row in rows}
    equal(len(result), len(rows), f"unique {key}")
    return result


def check_backgrounds():
    backgrounds = read(SOURCE / "island-backgrounds.json")
    for key, record in backgrounds.items():
        file = RESOURCES / "Presentation" / "Fields" / (key + ".jpg")
        data = file.read_bytes()
        equal(file.name, Path(record["path"]).name, key)
        equal(len(data), record["size"], key)
        equal(hashlib.md5(data).hexdigest(), record["content_md5"], key)
        equal(data[:3], b"\xff\xd8\xff", key)
    return set(backgrounds)


def wave_effect(raw):
    if not raw:
        return (0, 0)
    if raw["function"] == "monster_add_buff":
        return {"PHYSICAL_IMMUNE": (1, 0), "MAGICAL_IMMUNE": (2, 0)}[raw["param"]]
    equal((raw["function"], raw["param"]), ("hero_add_buff", "HEALTH_SUPPLY"), raw)
    bonus, = raw["modify"]
    equal(bonus["key"], "HEALTH_SUPPLY", raw)
    return (0, bonus["value"])


def check_wave(raw, wave, fighters, counter, sid):
    at = f"stage {sid} wave {raw['id']}"
    equal((wave["Id"], wave["Background"]), (raw["id"], raw["bg"]), at)
    equal((wave.get("TrialImmuneDamageType", 0), wave.get("TrialHealthSupply", 0)),
          wave_effect(raw.get("exercise_action")), at)
    equal(len(wave["Enemies"]), len(raw["monsters"]), at)
    for slot, (source, enemy) in enumerate(zip(raw["monsters"], wave["Enemies"]), 1):
        location = f"{at} slot {slot}"
        uid = source["id"]
        equal(source["def"], {"id": uid, "name": fighters[uid]["sourceKey"]}, location)
        equal(bool(fighters[uid]["russianName"]), True, location)
        boss = raw["boss_position"] == slot
        hp = raw["boss_hp_mod" if boss else "hp_mod"]
        pd = raw["boss_pd_mod" if boss else "pd_mod"]
        equal(enemy, dict(UnitId=uid, Level=source["level"], Stars=source["stars"], Slot=slot,
                          StartingEnergy=source["mp"], Money=source["money"], IsBoss=boss,
                          VisualSizePercent=raw["boss_size_mod"] if boss else 0,
                          HealthMultiplier=(hp or 100) / 100, DamageMultiplier=(pd or 100) / 100), location)
        counter["places"] += 1
        counter["bosses"] += boss
        counter["nonzero MP"] += source["mp"] > 0
    equal(sum(e["IsBoss"] for e in wave["Enemies"]), int(raw["boss_position"] != 0), at)
    counter["waves"] += 1


def main():
    source = read(SOURCE / "island-battles.json.gz")
    policy = read(SOURCE / "island-rules.json.gz")
    backgrounds = check_backgrounds()
    roster = index(read(RESOURCES / "Fighters.battlefighters")["fighters"], "unitId")
    islands = index(read(RESOURCES / "IslandBattles.json")["Islands"], "ExerciseId")
    rules = index(read(RESOURCES / "IslandRules.json")["Islands"], "Id")
    stages = index(source["stages"], "id")
    battles = index(source["battles"], "id")
    gates = index(policy["special_stages"], "id")
    drops = index(policy["special_stage_rewards"], "id")
    native_ids = {s["Id"] for group in islands.values() for s in group["Stages"]}
    for table in (stages, battles, gates, drops):
        equal(set(table), native_ids, "stage IDs")
    equal(set(islands), set(range(20001, 20006)), "exercises")
    active_backgrounds = set()
    count = Counter()
    for eid, island in islands.items():
        equal(len(island["Stages"]), 102, eid)
        rule = rules[eid]
        exercise = next(e for e in policy["exercises"] if e["id"] == eid)
        equal((rule["Days"], rule["Limit"]), (exercise["days"], exercise["daily_limit"]), eid)
        namestr = policy["ru"][f"exercise.{eid}.name"]
        for level, (stage, tier) in enumerate(zip(island["Stages"], rule["Stages"], strict=True), 1):
            sid = stage["Id"]
            raw, gate = stages[sid], gates[sid]
            equal(stage["StageGroup"], eid, sid)
            equal((raw["exercise_id"], raw["stage_level"]), (eid, level), sid)
            equal((stage["Name"], stage["Level"], stage["RequiredStageId"], stage["EnergyGainMultiplier"],
                   stage["ExperienceReward"], stage["HeroExperienceReward"]),
                  (namestr, level, raw["required_stage"], raw["MP_bonus"], raw["exp_reward"], raw["hero_exp_reward"]), sid)
            equal((tier["Id"], tier["Tier"], tier["RequiredLevel"], tier["TeamXp"], tier["HeroXp"]),
                  (sid, level, gate["unlock_level"], gate["exp_reward"], gate["hero_exp_reward"]), sid)
            # The source does not set a combat timeout or energy entry cost. Check the port's defaults separately.
            equal((stage["TimeoutSeconds"], stage["EnergyCost"], stage["EnergyReturn"],
                   stage["FailureExperienceReward"], stage["Rewards"], stage["FirstRewards"], stage["ChapterDrops"]),
                  (0 if eid in (20001, 20002) else 180, 0, 0, 0, [], [], []), sid)
            expected_drops = []
            for item in drops[sid]["rewards"]:
                equal((item["type"], item["probe"]), (1, 100), sid)
                low, high = item["amount"], item["max_amount"]
                if (sid, item["id"]) == (22202, 371):
                    # This source row alone reverses the endpoints; Unity presents the same interval in order.
                    equal((low, high), (4, 3), sid)
                    low, high = high, low
                expected_drops.append(dict(ItemId=item["id"], Min=low, Max=high))
            equal(tier["Rewards"], expected_drops, sid)
            count["drop rows"] += len(expected_drops)
            equal(len(stage["Waves"]), 3, sid)
            for raw_wave, wave in zip(battles[sid]["waves"], stage["Waves"], strict=True):
                check_wave(raw_wave, wave, roster, count, sid)
                active_backgrounds.add(wave["Background"])
            count["stages"] += 1
    equal(active_backgrounds, backgrounds, "active JPGs")
    print(", ".join(f"{k}={v}" for k, v in count.items()) + f", JPEG={len(backgrounds)}")


if __name__ == "__main__":
    main()
