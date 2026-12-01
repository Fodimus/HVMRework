"""Restore the 25 archived start_quests and their three payouts."""
import argparse
import json
from pathlib import Path


ASSETS = Path(__file__).resolve().parents[1] / "Assets/BattleArena"
SOURCE = ASSETS / "Quests/Intro/Source~"

# Russian UI descriptions for progress_type when the archived locale has no matching entry.
OBJECTIVES = {
    "event_stage_win": "Победите в эпизодах кампании", "squad_invite_accepted": "Приглашение в отряд принято",
    "event_add_soul_stone": "Получите кванты героев", "event_improve_skill": "Улучшите навыки героев",
    "event_receive_item": "Получите предметы", "ask_item": "Запросите предметы",
    "event_spend_energy": "Потратьте энергию", "event_add_arena_coins": "Заработайте монеты Арены",
    "event_dungeon_battle": "Проведите бои в Подземелье", "event_donate_hero": "Передайте героев",
    "event_pvp_arena_chest_open": "Откройте сундуки Арены", "complete_stage": "Пройдите эпизод №18",
    "event_transfer_item": "Передайте предметы другому игроку", "event_spend_gold": "Потратьте золото",
    "event_enchant_equipment": "Зачаруйте снаряжение", "team_level": "Повысьте уровень команды",
    "pvp_arena_league_change": "Достигните лиги Арены", "event_spend_sign_coins": "Потратьте знаки",
    "event_add_gold_mercenary": "Получите золото за наёмников", "event_daily_quests_completed": "Завершите ежедневные задания",
    "event_guild_expedition_battle": "Проведите бои в экспедиции альянса", "event_spend_gems": "Потратьте кристаллы",
    "event_add_relic": "Получите реликвию", "event_add_spaceport_coins": "Заработайте монеты Космопорта",
    "event_take_guild_battle_pass_quest": "Получите награды заданий пропуска альянса",
}


def build():
    rows = json.loads((SOURCE / "start_quests.json").read_text(encoding="utf-8"))
    locale = json.loads((SOURCE / "russian.json").read_text(encoding="utf-8"))
    assert [r["id"] for r in rows] == list(range(1, 26))
    result = []
    for r in rows:
        group, target = r["group"], r["progress_target"]
        assert group == (r["id"] - 1) // 5 + 1 and r["triggers"] == [{"type": 17, "value": group - 1}]
        pay = {p["type"]: p["amount"] for p in r["rewards"]}
        assert set(pay) == {3,4,51} and len(r["rewards"]) == 3 and target > 0
        label = locale.get(f"start_quest.{r['id']}.descr", OBJECTIVES[r["progress_type"]])
        label = label.replace(": ${progress_target}", "").rstrip(".")
        result.append(dict(Id=r["id"], Group=group, Objective=r["progress_type"], Target=target,
                           StageId=(r.get("progress_data") or [0])[0], Label=label,
                           Gold=pay[3], Experience=pay[4], Points=pay[51]))
    return {"Quests": result}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check",action="store_true")
    args = parser.parse_args()
    path = ASSETS / "Resources/BattleArena/IntroQuests.json"
    result = json.dumps(build(),ensure_ascii=False,indent=2) + "\n"
    if args.check:
        if path.read_text(encoding="utf-8") != result:
            raise SystemExit("Intro quest resource is out of date.")
    else:
        path.write_text(result,encoding="utf-8")
    print("25 introductory quests and 75 payouts verified.")
