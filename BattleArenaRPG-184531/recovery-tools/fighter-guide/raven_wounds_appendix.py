"""Raven's fifth-slot support, published coefficients and measured v21 contacts."""
import csv


def rows(path):
    with path.open(encoding="utf-8-sig", newline="") as stream:
        return list(csv.DictReader(stream, delimiter="\t"))


def number(value):
    return f"{float(value):,.2f}".rstrip("0").rstrip(".").replace(",", " ").replace(".", ",")


def draw(g, project):
    original = g.skills[45]
    slot = next(s for s in g.groups[4] if s["skill_id"] == 45)
    ult = g.skills[40]
    assert (slot["unlock"], slot["init_level"], slot["growths"][0]["value"]) == (12, 61, 15)
    assert (original["base_value"], original["plus_attr"], original["plus_mul"], original["script_args"][:2]) == (500, "MAGIC_STRENGTH", 1, [200, 20])
    assert (ult["aoe_radius"], ult["base_value"], ult["plus_mul"]) == (800, 119, .8)
    skills = project / "Docs/Наблюдения/Навыки"
    arena = project / "Docs/Наблюдения/Арена"
    campaign = rows(skills / "raven-wounds-122.tsv")
    network = rows(arena / "энергетические-раны-v21.tsv")
    previous = rows(arena / "энергетические-раны-v20-v21.tsv")
    tournament = rows(project / "Docs/Наблюдения/Турнир/энергетические-раны-v21.tsv")
    cup = next(r for r in tournament if r["rules"] == "21" and r["matched"] == "1" and
               r["target"] == "4" and float(r["energy_burned"]) == 200 and
               float(r["hp_lost"]) > float(r["hp_without_45"]))
    assert previous and all(r["rules"] == "20" and r["matched"] == "1" and
                            float(r["hp_lost"]) == float(r["hp_without_45"]) and
                            float(r["energy_burned"]) == 0 for r in previous)
    contact = next(r for r in campaign if r["mode"] == "campaign" and float(r["burn"]) == 200)
    reference = next(r for r in campaign if r["mode"] == "without45" and
                     all(r[k] == contact[k] for k in ("cast", "tick", "wave", "slot", "target", "critical")) and
                     abs(float(r["hp_before"]) - float(contact["hp_before"])) < .03)
    assert float(reference["damage"]) < float(contact["damage"]) and float(reference["burn"]) == 0
    neighbor = next(r for r in campaign if r["mode"] == "campaign" and r["slot"] != contact["slot"] and
                    all(r[k] == contact[k] for k in ("cast", "tick", "wave", "target", "damage", "energy_after_hit")) and
                    float(r["burn"]) == 0)
    match = next(r for r in network if r["matched"] == "1" and float(r["energy_burned"]) > 0
                 and float(r["hp_lost"]) > float(r["hp_without_45"]))
    g.running(1)
    g.c.bookmarkPage("raven-wounds")
    g.c.addOutlineEntry("Ворон · Энергетические раны", "raven-wounds", level=0, closed=False)
    g.txt(g.L, 66, "ВОРОН   /   ПОДДЕРЖКА УЛЬТИМЕЙТА   /   UNITY v21", 9.5, "Bold", g.teal)
    g.txt(g.L, 103, "Энергетические раны", 28, "Bold")
    g.para(g.L, 129, "На ранге 12 Ворон открывает навык №45. Он усиливает «Демонический гнев» №40. "
           "Ультимейт поражает противников в круге радиусом 800 вокруг Ворона. "
           "Метка попадания в анимации стоит на 0,8 с.", g.CW, 10.4, 15)

    g.box(g.L, 177, g.CW, 95, "#EAF3F0")
    g.txt(g.L+12, 198, "Из чего складывается магический урон", 12, "Bold", g.teal)
    g.txt(g.L+12, 220, "№40 · Ультимейт", 9.8, "Semi")
    g.txt(g.L+145, 220, "119 + 17,6 × (уровень №40 − 1) + 0,8 × магическая сила", 9.8)
    g.txt(g.L+12, 241, "№45 · Добавка", 9.8, "Semi")
    g.txt(g.L+145, 241, "500 + 15 × (уровень №45 − 1) + магическая сила", 9.8)
    g.txt(g.L+12, 260, "При открытии на уровне 61 база добавки равна 1 400. На уровне 62 она возрастает до 1 415.", 9.1)

    g.txt(g.L, 300, "Как работает сжигание энергии в Unity", 14, "Bold")
    g.para(g.L, 322, "Весь удар проходит одну проверку крита и один расчёт сопротивления. "
           "Каждая пережившая его цель получает обычную энергию за урон. Затем с вероятностью 20% "
           "Ворон сжигает у неё до 200 энергии. У каждой цели свой бросок. Эти единицы и порядок "
           "расчёта выбраны для порта. В опубликованной таблице стоят числа 200 и 20 без подписей.",
           g.CW, 10, 15)

    g.txt(g.L, 405, "Этап 122 · кампания Windows", 14, "Bold")
    w = 308
    h = w*9/16
    g.c.drawImage(str(skills/"raven-wounds-122-burn.png"), g.L, g.H-421-h, w, h)
    x = g.L+w+15
    target = g.loc.get("hero."+contact["target"]+".name", "Цель №"+contact["target"])
    g.txt(x, 442, f"{target} · такт {contact['tick']}", 11, "Bold", g.teal)
    g.para(x, 466, f"Обе цели потеряли по {number(contact['damage'])} HP. "
           f"Без №45 тот же удар снял {number(reference['damage'])} HP. "
           f"После удара у обеих было {number(contact['energy_after_hit'])} энергии. "
           f"У цели в позиции {contact['slot']} осталось {number(contact['energy_after_burn'])}, "
           f"в позиции {neighbor['slot']} — {number(neighbor['energy_after_burn'])}.",
           g.R-x, 10.3, 15)
    g.txt(g.L, 610, "Перед боем Ворон поднял навык с 61 до 62 за 61 500 золота и одно очко навыков.", 8.7, "Regular", g.mute)

    g.txt(g.L, 628, "Один удар на сетевой арене", 14, "Bold")
    target_name = g.loc.get("hero."+match["target"]+".name", "№"+match["target"])
    g.para(g.L, 652, f"В согласованном матче двух клиентов Windows, такт {match['tick']}, цель — {target_name}. "
           f"С навыком №45 уровня {match['wounds_level']} ультимейт снял {number(match['hp_lost'])} HP. "
           f"При повторе с теми же командами, целью и признаком крита отключение только №45 у атакующей стороны "
           f"дало {number(match['hp_without_45'])} HP. Энергия цели после попадания и сжигания — "
           f"{number(match['energy_after_hit'])} → {number(match['energy_after_burn'])}.",
           g.CW, 10.2, 15)
    g.para(g.L, 721, f"В первой фазе турнира Ворон потерял {number(cup['hp_lost'])} HP, в повторе без №45 — "
           f"{number(cup['hp_without_45'])} HP. В смешанном матче по правилам v20 все сравнения "
           f"({len(previous)} из {len(previous)}) дали одинаковый урон, сжиганий энергии не было.",
           g.CW, 9.2, 13, color=g.mute)
    g.txt(g.L, 780, "Ворон · карточка героя →", 9.2, "Semi", g.teal)
    g.link("u4", g.L, 765, 177, 23)
    g.txt(g.R, 780, "№45 · исходная строка способности →", 9.2, "Semi", g.teal, True)
    g.link("raven-wounds-card", g.R-195, 765, 195, 23)
    g.end(1)
