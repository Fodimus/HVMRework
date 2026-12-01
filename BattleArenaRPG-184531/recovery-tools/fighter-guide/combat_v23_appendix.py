"""Faction pet coefficients, paired combat results and the city's Titan collection."""
import csv
from collections import Counter


PET_IDS = (5102, 5122, 5154, 5106, 5147, 5152, 5159, 5164, 5160)
PET_SKILLS = {p * 10 + 4 for p in PET_IDS}
ATTRIBUTES = {"HIT": "Меткость", "DODGE": "Уклонение", "VAMPIREV": "Вампиризм",
              "PHYSICAL_ARMOR_PENETRATION": "Пробивание брони", "IGNORE_MAGIC_RESISTANCE": "Игнор. маг. защиты"}
TAGS = {"hunter": "Охотники", "light": "Силы света", "beast": "Звери", "unholy": "Нечисть", "ordu": "Орда"}
ELEMENTS = (("time", "Время"), ("void", "Пустота"), ("destiny", "Судьба"), ("shadow", "Тень"), ("sun", "Солнце"))
PAGES = 2


def table(path):
    with path.open(encoding="utf-8-sig", newline="") as source:
        return list(csv.DictReader(source, delimiter="\t"))


def number(value):
    return format(float(value), "g").replace(".", ",")


def heading(g, section, dest, title, category):
    g.running(section)
    g.c.bookmarkPage(dest)
    g.c.addOutlineEntry(title, dest, level=0, closed=False)
    g.txt(g.L, 67, category, 9.4, "Bold", g.secColor[section])
    g.txt(g.L, 103, title, 25, "Bold")


def pet_page(g, project):
    heading(g, 4, "v23-utility", "Меткость, вампиризм и пробивание", "ПИТОМЦЫ    /    ПРАВИЛА БОЯ 23")
    g.para(g.L, 133, "На ранге 7 открывается четвёртый навык уровня 41. Аура действует на живых союзников "
           "указанной фракции. Бонус равен базе плюс рост за каждый уровень после первого плюс доля "
           "характеристики самого питомца.", g.CW, 10.4, 15)
    folder = project / "Docs/Наблюдения/Питомцы"
    sources = {int(r["pet_id"]): r for r in table(folder / "коэффициенты-аур-v23.tsv")}
    checks = table(folder / "проверка-аур-v23.tsv")
    assert len(checks) == 36 and set(sources) == set(PET_IDS)
    for x, label in ((5, "Питомец / навык"), (135, "Характеристика / кому"), (287, "База + рост × n + доля"), (431, "Ур. 41 → 42")):
        g.txt(g.L + x, 204, label, 8.7, "Bold", g.secColor[4])
    for i, uid in enumerate(PET_IDS):
        r = sources[uid]
        sid = int(r["skill_id"])
        skill = g.skills[sid]
        slot = next(s for s in g.groups[uid] if s["skill_id"] == sid)
        assert (slot["unlock"], slot["init_level"], skill["aura_tag"], skill["passive_attr"]) == (7, 41, r["tag"], r["stat"])
        for level in (41, 42):
            subset = [c for c in checks if int(c["pet_id"]) == uid and int(c["aura_level"]) == level]
            assert {c["seat"] for c in subset} == {"0","1"} and all(abs(float(c["bonus"])-float(r[f"power{level}"])) < .002 for c in subset)
        y = 215 + i * 37
        if i % 2 == 0:
            g.box(g.L, y, g.CW, 36, "#EDF3EA")
        g.txt(g.L + 5, y + 15, r["pet_name"], 9.7, "Bold")
        g.txt(g.L + 5, y + 28, f"№{sid} →", 8.5, "Semi", g.secColor[4])
        g.link(f"v23-source-{sid}", g.L, y, 128, 35)
        g.txt(g.L + 135, y + 15, ATTRIBUTES[r["stat"]], 9.2, "Semi")
        g.txt(g.L + 135, y + 28, TAGS[r["tag"]], 8.9)
        abbr = {"INGENUITY":"И", "QUICKNESS":"П", "SPIRIT":"Д"}[r["plus_attr"]]
        formula = f"{number(r['base'])} + {number(r['step'])}n + {number(r['plus_mul'])} × {abbr}"
        g.txt(g.L + 287, y + 22, formula, 8.5)
        g.txt(g.L + 431, y + 22, f"{number(r['power41'])} → {number(r['power42'])}", 8.3, "Semi")
    g.para(g.L, 573, "n — уровень навыка минус один. И — INGENUITY, П — QUICKNESS, Д — SPIRIT. "
           "В примере питомец уровня 65 с двумя звёздами, шесть рангов завершены, ячейки седьмого ранга пусты.",
           g.CW, 9.3, 14)
    g.txt(g.L, 636, "Что изменилось в бою", 15, "Bold")
    def sample(uid):
        return next(r for r in checks if r["pet_id"] == str(uid) and r["aura_level"] == "41" and r["seat"] == "0")
    blaze, roc, corvus, cat = map(sample, (5102, 5106, 5147, 5160))
    assert (blaze["miss_without"], blaze["miss_with"], roc["miss_without"], roc["miss_with"]) == ("1","0","0","1")
    g.para(g.L, 664, f"С Блейзом охотник попал и снял {blaze['damage_with']} HP. Без питомца он промахнулся. "
           f"С Рухом зверь уклонился от удара на {roc['damage_without']} HP. Под аурой Корвуса атакующий вернул "
           f"{corvus['heal_with']} HP. Котсумэ усилил магический удар с {cat['damage_without']} до {cat['damage_with']} HP. "
           "Для каждой пары совпадают начальное состояние и последовательность боевых решений.", g.CW, 10.3, 15)
    arena = table(project / "Docs/Наблюдения/Арена/пробивание-и-вампиризм-питомцев-v23.tsv")
    magic = next(r for r in arena if r["tick"] == "317" and r["pet_id"] == "5160" and r["skill"] == "93" and r["target"] == "19")
    heal = next(r for r in arena if r["tick"] == "60" and r["pet_id"] == "5152" and r["skill"] == "191" and r["target"] == "1")
    assert magic["match_id"] == heal["match_id"] and magic["matched_contact"] == "magic_penetration" and heal["matched_contact"] == "life_steal"
    g.para(g.L, 733, f"В матче двух Windows-клиентов Котсумэ усилил удар Космодесантника с {magic['damage_control']} "
           f"до {magic['damage']} HP. Со Смотрителем Чёрный лорд восстановил {heal['heal']} HP вместо {heal['heal_control']}, "
           f"нанося Грому те же {heal['damage']} урона.", g.CW, 9.8, 14, color=g.secColor[4])
    g.txt(g.L, 784, "← Указатель питомцев", 9.3, "Semi", g.secColor[4])
    g.link("toc4", g.L, 770, 155, 21)
    g.end(4)


def titan_page(g):
    heading(g, 5, "titans-city-index", "Коллекция Титанов", "ГОРОД    /    УРОВЕНЬ КОМАНДЫ 40")
    units = sorted((u for u in g.units if u["unit_type"] == 5), key=lambda u: u["id"])
    counts = Counter(u["element"][0] for u in units)
    assert len(units) == 39 and sum(len(g.groups[u["id"]]) for u in units) == 253
    assert [counts[k] for k,_ in ELEMENTS] == [7,8,9,7,8]
    g.para(g.L, 132, "В городе откройте здание «Титаны». В коллекции можно просмотреть всех 39 титанов "
           "или выбрать одну из пяти стихий. Нажмите портрет в этом указателе, чтобы открыть карточку "
           "с характеристиками и навыками.", g.CW, 10.3, 14.5)
    width = g.CW/3
    top = 192
    for element, label in ELEMENTS:
        family = [u for u in units if u["element"] == [element]]
        g.txt(g.L, top, f"{label}  ·  {len(family)}", 12.3, "Bold", g.secColor[5])
        for i, u in enumerate(family):
            x = g.L + (i % 3)*width
            y = top + 8 + (i // 3)*29
            assert g.photo(g.image_for(u), x, y, 24)
            g.txt(x + 29, y + 10, g.title(u).removeprefix("Титан "), 9.8, "Semi")
            g.txt(x + 29, y + 22, f"№{u['id']}  ·  стр. {g.card_start[u['id']]} →", 7.8, "Regular", g.mute)
            g.link("u"+str(u["id"]), x, y, width-3, 26)
        top += 115
    g.txt(g.L, 784, "← Алфавитный указатель титанов", 9.3, "Semi", g.secColor[5])
    g.link("toc5", g.L, 770, 180, 21)
    g.end(5)


def draw(g, project):
    pet_page(g, project)
    titan_page(g)
