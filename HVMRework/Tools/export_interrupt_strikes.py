"""Rebuild the six v27 interrupt-skill evidence rows from published declarative tables."""
import hashlib
import json
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
ORIGINAL = PROJECT.parent / "BattleArenaRPG-184531"
SOURCE = PROJECT / "Assets/BattleArena/Combat/Source~"
IDS = (5062, 5382, 5432, 5762, 5913, 6063)


def load(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def keyed(rows, key="id"):
    return {row[key]: row for row in rows}


def main():
    tables = ORIGINAL / "game-tables"
    balance = tables / "live-balance"
    paths = {name: balance / (name+".json") for name in ("skills", "skill_slots", "units", "localization-ru")}
    paths["updated_animations"] = tables / "updates/animations.json"
    paths["embedded_animations"] = tables / "embedded/animations.json"
    paths["growth_labels"] = ORIGINAL / "recovery-tools/fighter-guide/sources/growth-labels.json"
    paths["buff_3"] = SOURCE / "InterruptBuff3.json"
    paths["buff_35"] = SOURCE / "arena-training-buffs.json"
    raw = {name: load(path) for name,path in paths.items()}
    units,skills,slots = (keyed(raw[name]) for name in ("units","skills","skill_slots"))
    metadata = {}
    for name,path in paths.items():
        metadata[name] = {
            "path":path.relative_to(PROJECT.parent).as_posix(),
            "sha256":hashlib.sha256(path.read_bytes()).hexdigest(),
        }
    animations = [keyed(raw[name],"name") for name in ("updated_animations","embedded_animations")]
    buffs = {3: raw["buff_3"]["row"],35: keyed(raw["buff_35"])[35]}
    rows = []
    for skill_id in IDS:
        unit_id = skill_id//10
        unit = units[unit_id]
        skill = skills[skill_id]
        slot, = [group for group in slots[unit_id]["groups"] if group["skill_id"]==skill_id]
        rig = unit["skelet"]
        clips = {}
        for action in skill["actions"]:
            updated,embedded = [a[rig]["anim"][action] for a in animations]
            if updated != embedded:
                raise ValueError(f"Compare both published animation versions for {rig}.{action}.")
            clips[action] = updated
        loc = raw["localization-ru"]
        buff = buffs[skill["buff_id"]]
        assert buff["control_effects"]==["stun"] and skill["track_type"]==0
        assert all(g["field"] in ("base_value","script_arg6") for g in slot["growths"])
        rows.append({
            "owner_id":unit_id,"owner_ru":loc[f"hero.{unit_id}.name"],"rig":rig,
            "skill_id":skill_id,"name_ru":loc[f"skill.{skill_id}.name"],"description_ru":loc[f"skill.{skill_id}.descr"],
            "skill_row":skill,"slot_row":slot,"growth_labels_ru":{
                g["descr_type"]:raw["growth_labels"][g["descr_type"]] for g in slot["growths"]
            },"clips":clips,"buff_row":{k:buff[k] for k in ("id","name","time","control_effects","level_check_probe","tenacity")},
        })
    export = {
        "rebuild":"python Tools/export_interrupt_strikes.py","sources":metadata,
        "port_rules_ru":[
            "Номинальная сила удара берётся из base_value, роста base_value и произведения plus_mul на plus_attr.",
            "Для живой цели после попадания порог оглушения в порте равен script_args[6] с ростом script_arg6 (нумерация исходной таблицы с единицы).",
            "У №5382 и 5762 порог равен уровню навыка. У №5062, 5432, 5913 и 6063 остаётся 1. Выше этого порога в порте проходит только урон.",
            "Баффы задают level_check_probe=20 и TENACITYATT. Точная вероятность контроля у цели выше порога в исходной игре неизвестна.",
        ],"assignments":rows,
    }
    (SOURCE / "InterruptStrikes.json").write_bytes((json.dumps(export,ensure_ascii=False,indent=2)+"\n").encode("utf-8"))


if __name__=="__main__":
    main()
