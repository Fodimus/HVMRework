"""Ultimate damage channels, a Windows campaign fight and the Titan world map."""
import json
from collections import Counter
from combat_v22_appendix import nav, skill_icon
from combat_v23_appendix import heading, number, table
from combat_v24_appendix import picture
from combat_v25_appendix import integer

PAGES = 4
OWNERS = {616, 649, 653, 686, 692, 697, 699, 719, 720}
CARDS = {(unit, unit * 10 + 5) for unit in OWNERS}
LIVE_CARDS = {(649,6490),(653,6530),(697,6970)}


def formula(row, growth):
    modifier = row["modifier"]
    primary = growth["field"] == "base_value"
    base = modifier["base_value"] if primary else modifier["script_args"][0]
    terms = [integer(base)] if base else []
    terms.append(f"{number(growth['value'])}n")
    if primary and modifier["plus_mul"]:
        stat = {"PHYSICAL_DAMAGE": "А", "MAGIC_STRENGTH": "М"}[modifier["plus_attr"]]
        factor = modifier["plus_mul"]
        terms.append(stat if factor == 1 else number(factor) + " × " + stat)
    return " + ".join(terms)


def rules_page(g, project):
    data = json.loads((project/"Assets/BattleArena/Combat/Source~/UltimateDamageModifiers.json").read_text(encoding="utf-8"))
    rows = data["assignments"]
    assert {(r["unit_id"], r["modifier"]["id"]) for r in rows} == CARDS
    heading(g, 1, "v26-bypass", "Урон в обход защиты", "ГЕРОИ   /   ПЯТЫЙ НАВЫК   /   ПРАВИЛА БОЯ 26")
    g.para(g.L,133,"С ранга 12 эти герои могут усилить ультимейт. Навык открывается на уровне 61. "
           "Первая добавка проходит через броню или сопротивление магии цели. Вторая целиком входит в то же попадание.",g.CW,10.5,15)
    g.txt(g.L,192,"n = уровень пятого навыка − 1. А = физическая атака. М = магическая сила.",9.6,"Semi",g.teal)
    for offset, label in ((4,"Герой и усиление"),(235,"Добавка до защиты"),(383,"Добавка в обход защиты")):
        g.txt(g.L+offset,222,label,9.3,"Bold")
    for index,row in enumerate(sorted(rows,key=lambda r:r["unit_id"])):
        y = 234 + 46*index
        uid = row["unit_id"]
        sid = row["modifier"]["id"]
        assert (row["unlock"],row["initial_level"]) == (12,61) and g.loc[f"skill.{sid}.name"] == row["modifier_ru"]
        if index % 2 == 0: g.box(g.L,y,g.CW,44,"#EDF3F0")
        skill_icon(g,uid,sid,g.L+5,y+7,28)
        g.txt(g.L+40,y+16,row["modifier_ru"]+f" · №{sid} →",9,"Bold",g.teal)
        g.txt(g.L+40,y+32,row["unit_ru"],8.6)
        g.link(f"v26-source-{sid}",g.L,y,228,43)
        normal, bypass = "—", None
        for growth in row["growths"]:
            value = formula(row,growth)
            if sid == 6165 or "holy_damage" in growth["descr_type"]: bypass = value
            else: normal = value
        assert bypass is not None
        g.txt(g.L+235,y+25,normal,9,"Semi")
        g.txt(g.L+383,y+25,bypass,9,"Semi")
    g.para(g.L,678,"«Лунный пепел» №6925 обходит защиту только у целей, чьё здоровье перед ударом ниже 50%. "
           "У «Обжигающего клейма» №6995 этот эффект действует только на целителей. Обычная добавка в обоих случаях сохраняется.",g.CW,9.8,14)
    g.para(g.L,739,"Правило Unity. Обе части используют один критический бросок. Физический щит поглощает общий физический урон. "
           "Округление, потеря HP и возврат здоровья от вампиризма рассчитываются один раз.",g.CW,9.4,13)
    nav(g,1,[(g.L,"← Карточка рейнджера","v26-source-6495"),(335,"Проверка в кампании →","v26-ranger")])


def campaign_page(g, project):
    folder = project/"Docs/Наблюдения/Навыки"
    contacts = table(folder/"bypass-145.tsv")
    first = next(r for r in contacts if r["case"] == "trained" and float(r["hp_after"]) > 0)
    off = next(r for r in contacts if r["case"] == "untrained" and r["tick"] == first["tick"] and r["slot"] == first["slot"])
    assert first["hp_before"] == off["hp_before"] and first["ordinary_bonus"] == "21010" and first["bypass_bonus"] == "18100"
    target = g.loc[f"hero.{first['target']}.name"]
    heading(g,1,"v26-ranger","«Последнее родео» в кампании","ОДИНОКИЙ РЕЙНДЖЕР   /   УЛЬТИМЕЙТ №6490")
    g.para(g.L,135,"Этап 145 «Затерянная бухта». Для сравнения взяты два одинаковых отряда. В первом бою рейнджер изучил "
           "«Последнее родео» до уровня 61. В контрольном бою «Шквальный огонь» запущен на том же такте при отключённом пятом навыке.",g.CW,10.6,15)
    picture(g,folder/"bypass-145-contact.png",g.L,205,319)
    g.txt(g.L+333,226,"Попадание по цели",12,"Bold",g.teal)
    g.para(g.L+333,251,f"Такт {first['tick']}. {target}, ячейка {first['slot']}. Перед выстрелом у цели "
           f"{integer(first['hp_before'])} HP.",g.CW-333,10,14)
    g.txt(g.L+333,325,"С усилением · −"+integer(first["hp_lost"])+" HP",10.6,"Bold")
    g.txt(g.L+333,350,"В контроле · −"+integer(off["hp_lost"])+" HP",10.6,"Bold")
    g.line(g.L,422,g.R)
    g.txt(g.L,454,"Откуда берётся разница",15,"Bold")
    g.para(g.L,481,"На уровне 61 «Последнее родео» даёт 10 + 350 × 60 = 21 010 к мощности «Шквального огня». "
           "Защита уменьшает эту часть вместе с базовым уроном залпа. Ещё 100 + 300 × 60 = 18 100 входит в попадание в обход защиты.",g.CW,10.6,15)
    picture(g,folder/"bypass-card-6495.png",g.L,551,318)
    g.txt(g.L+333,578,"Уровень 61 → 62",11,"Bold",g.teal)
    g.para(g.L+333,603,"Следующий уровень добавит 350 к обычной части и 300 к урону, проходящему через защиту. На карточке героя "
           "оба значения меняются отдельно.",g.CW-333,10,14)
    nav(g,1,[(g.L,"← Девять усилений","v26-bypass"),(346,"Карта титанов →","v26-titans-map")])


def titan_page(g, project):
    folder = project/"Docs/Наблюдения/Титаны"
    source = g.ROOT/"game-tables/embedded/titans_pve_map.json"
    points = json.loads(source.read_text(encoding="utf-8-sig"))
    assert len({r["id"] for r in points}) == 96 and all(r["id"] == r["opponent_id"] for r in points)
    assert Counter(r["animation"] for r in points) == {
        "common":71, "titans":10, "security":8, "double_boss":4, "guard":2, "main_boss":1}
    boss = next(r for r in points if r["animation"] == "main_boss")
    assert (boss["id"], boss["position"]["x"], boss["position"]["y"]) == (96,1401,718)
    heading(g,5,"v26-titans-map","Карта противников титанов","ТИТАНЫ   /   ГОРОД С УРОВНЯ КОМАНДЫ 40")
    g.para(g.L,134,"В городе войдите в здание «Титаны» и выберите на домашней карте вход в PvE. "
           "На карте можно осмотреть точки и вернуться в дом титанов.",g.CW,10.6,15)
    picture(g,folder/"titan-pve-v26.png",g.L,199,337)
    g.txt(g.L+351,225,"96 точек",13,"Bold",g.teal)
    g.para(g.L+351,253,"71 обычная точка, 10 точек титанов, 8 точек охраны, 4 двойных босса, 2 стража и главный босс.",g.CW-351,10.2,16)
    g.line(g.L,425,g.R)
    g.txt(g.L,455,"Главный босс · точка 96",15,"Bold")
    picture(g,folder/"titan-boss-96-v26.png",g.L,482,337)
    g.para(g.L+351,503,"В таблице карты точке с координатами (1401, 718) соответствует противник с ID 96. "
           "Узлы карты доступны для осмотра. Состав отряда этой точки, стоимость боя и его награда в сохранённых данных пока не установлены.",g.CW-351,10,15)
    nav(g,5,[(g.L,"← Коллекция по стихиям","titans-city-index"),(232,"Апокалипсис →","u6001"),(379,"Арена и серия выстрелов →","v26-volley")])


def arena_and_volley(g, project):
    arena = project/"Docs/Наблюдения/Арена"
    native = table(arena/"урон-в-обход-защиты-v26.tsv")
    older = table(arena/"урон-в-обход-защиты-v25-v26.tsv")
    assert len(older)==67 and all(r["rules"]=="25" and r["matched_control"]=="1" and
                                 float(r["bypass_after_defense"])==0 and r["hp_lost"]==r["damage_without_modifier"] for r in older)
    heading(g,1,"v26-volley","Урон на арене и «Магический залп»","ПРАВИЛА БОЯ 26   /   АРЕНА И КАМПАНИЯ WINDOWS")
    g.para(g.L,135,"Отряд Одинокого рейнджера победил за 39 ходов. В контрольном повторе пятый навык атакующего "
           "отключён. В расчётах ниже первое слагаемое уже учитывает защиту, второе проходит сквозь неё.",g.CW,10.6,15)
    for y,(uid,tick,target) in zip((200,317),((649,265,653),(653,316,29))):
        r=next(r for r in native if (int(r["actor"]),int(r["tick"]),int(r["target"]))==(uid,tick,target))
        sid=int(r["parent_skill"])
        assert (uid,sid) in LIVE_CARDS and r["matched_control"]=="1" and r["hp_before"]==r["control_hp_before"]
        assert (r["hp_lost"],r["damage_without_modifier"])==(("31593","1652") if uid==649 else ("21877","1455"))
        skill_icon(g,uid,sid,g.L,y,32)
        g.txt(g.L+43,y+13,f"{g.title(g.by_id[uid])} → {g.title(g.by_id[target])}",12,"Bold")
        g.txt(g.L+43,y+30,f"Такт {tick}   ·   №{sid}   ·   пятый навык уровня {r['modifier_level']} →",9,"Semi",g.teal)
        g.link(f"v26-live-{sid}",g.L,y,g.CW,34)
        defense="Броня 1 029,095" if uid==649 else "Магическое сопротивление 471,36"
        calc="4 443,07 + 27 150" if uid==649 else "5 407,27 + 16 470"
        grade="Крит" if uid==649 else "Обычное попадание"
        g.para(g.L,y+53,f"{defense}. {grade}: {calc} = {integer(r['hp_lost'])} HP после округления. "
               f"У цели осталось {integer(r['hp_after'])} из {integer(r['hp_before'])} HP. "
               f"Без усиления тот же удар снял {integer(r['damage_without_modifier'])} HP.",g.CW,10.2,15)
    g.para(g.L,431,"В смешанном матче клиентов v25 и v26 все 67 проверенных попаданий на прежних правилах "
           "совпали с контролем. Дополнительный урон в обход защиты равнялся нулю.",g.CW,9.8,14)
    g.line(g.L,482,g.R)
    assert g.title(g.by_id[697])=="Бесстрашная душа" and g.loc["skill.6970.name"]=="Магический залп"
    g.txt(g.L,512,"Бесстрашная душа · пять выстрелов за одно применение",15,"Bold")
    folder=project/"Docs/Наблюдения/Навыки"
    events=table(folder/"volley-145.tsv")
    series=next([r for r in events if r["cast"]==key] for key in dict.fromkeys(r["cast"] for r in events)
                if [int(r["shot"]) for r in events if r["cast"]==key]==[1,2,3,4,5])
    assert [int(r["impact_tick"])-int(r["cast_tick"]) for r in series]==[33,43,53,63,73]
    assert all(series[i]["critical"].lower() in ("1","true") for i in (1,3))
    assert len(events)==81 and series[0]["cast_tick"]=="243"
    picture(g,folder/"volley-145-second-shot.png",g.L,536,320)
    g.txt(g.L+333,555,"Этап 145 · №6970 →",10.5,"Bold",g.teal)
    g.link("v26-live-6970",g.L+332,538,165,25)
    g.para(g.L+333,581,"Попадания через 33, 43, 53, 63 и 73 такта после начала. Второй и четвёртый выстрелы "
           "всегда критические. Для остальных проверяется обычный шанс крита.",g.CW-333,10.1,14)
    g.para(g.L+333,678,"Снято HP по порядку: "+", ".join(integer(r["hp_lost"]) for r in series)+".",g.CW-333,9.6,14)
    g.para(g.L,739,"Ранг 11. Пятый навык оставался закрытым. За победный бой зарегистрировано 81 попадание с потерей HP.",g.CW,9.5,13)
    nav(g,1,[(g.L,"← Девять усилений","v26-bypass"),(282,"Карточка «Магического залпа» →","v26-live-6970")])


def draw(g, project):
    rules_page(g,project)
    campaign_page(g,project)
    titan_page(g,project)
    arena_and_volley(g,project)
