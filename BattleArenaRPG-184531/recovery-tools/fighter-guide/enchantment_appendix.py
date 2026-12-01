"""Magic Hall example with the actual paid campaign slot and its recovery."""
import csv
import json


def read_rows(path):
    with path.open(encoding="utf-8-sig", newline="") as handle:
        return list(csv.DictReader(handle, delimiter="\t"))


def arena_example(project):
    events=read_rows(project/"Docs/Наблюдения/Арена/зачарование-v18.tsv")
    row=next(r for r in events if (r["rules"],r["seat"],r["attacker"],r["target"],r["skill"],r["critical"])==
             ("18","0","35","1","352","0") and r["without_lily_item_310_stars"] and
             int(r["hp_lost"])>int(r["without_lily_item_310_stars"]))
    return (f"Два клиента Windows воспроизвели матч по правилам v18. На такте {row['tick']} умение №352 Лилии сняло у Грома "
            f"{row['hp_lost']} HP. При повторе с тем же составом и случайной последовательностью обнуление только пяти звёзд "
            f"на «Могучем кристалле» №310 Лилии дало {row['without_lily_item_310_stars']} HP.")


def draw(g, project):
    source = project / "Assets/BattleArena"
    cfg = json.loads((source / "Items/Enchanting/Source~/enchanting.json").read_text(encoding="utf-8"))
    items = json.loads((source / "Resources/BattleArena/ItemsCatalog.json").read_text(encoding="utf-8"))
    item = next(i for i in items["Items"] if i["Id"] == 181)
    slots = next(h for h in items["Heroes"] if h["UnitId"] == 1)["Ranks"][1]["ItemIds"]
    assert slots[3] == 181 and item["Quality"] == 2
    cost = cfg["enchant_levels"][1]
    assert (cost["price"], cost["price1"], cost["return1"]) == (1400, 8, 8)
    assert {s["Key"]: (s["BaseValue"], s["EnhancementGrowth"]) for s in item["Stats"]} == {
        "HP_RECOVERY": (90, 60), "PHYSICAL_ARMOR": (5, 3)}
    folder = project / "Docs/Наблюдения/Зал магии"
    battle = {r["attribute"]: r for r in read_rows(folder / "enchantment-fight.tsv")}
    for stat, gain in (("PHYSICAL_ARMOR", 3), ("HP_RECOVERY", 60)):
        r = battle[stat]
        assert (r["hero"], r["slot"], r["item"], r["stars"]) == ("1", "4", "181", "1")
        assert abs(float(r["worn"])-float(r["without_star"])-gain)<.001
    assert (folder / "enchantment-rank.txt").read_text(encoding="utf-8-sig").strip().split("\t") == ["2","3","368","0","2"]
    f = lambda number: f"{float(number):.3f}".rstrip("0").rstrip(".").replace(".",",")
    ink = "#345B61"
    g.running(1)
    g.c.bookmarkPage("magic-hall")
    g.c.addOutlineEntry("Зал магии · надетый предмет", "magic-hall", level=0, closed=False)
    g.txt(g.L,65,"СНАРЯЖЕНИЕ ГЕРОЯ   /   ЗАЛ МАГИИ",9.5,"Bold",ink)
    g.txt(g.L,101,"Звезда на шлеме Грома",27,"Bold")
    g.para(g.L,127,"Зал магии открывается на уровне команды 20. Зачарование усиливает конкретную надетую вещь. У Грома на втором ранге «Золотой шлем» №181 занимает четвёртую ячейку. До первой звезды ему нужно 8 очков.",g.CW,10.2,14.5)
    w=(g.CW-14)/2
    h=w*9/16
    top=182
    for i, name in enumerate(("enchantment-preview.png","enchantment-rank-dust.png")):
        g.c.drawImage(str(folder/name),g.L+i*(w+14),g.H-top-h,w,h)
    g.para(g.L,top+h+17,"Две мерцающие пыльцы №368 дали по 4 очка. Первая заполнила шкалу до 4/8. Вторая дала звезду и повысила характеристики шлема.",w,9,12.7)
    g.para(g.L+w+14,top+h+17,"После повторного запуска шлем сохранил звезду. Слияние шести вещей подняло Грома на третий ранг. В рюкзак вернулись две пыльцы №368.",w,9,12.7)
    g.txt(g.L,416,"Что прибавилось в бою",14,"Bold")
    for x,label in ((g.L+7,"Параметр"),(g.L+218,"Шлем до и после"),(g.L+365,"Гром на этапе 1")):
        g.txt(x,443,label,9.3,"Semi",g.mute)
    for i,(key,label,stat) in enumerate((("PHYSICAL_ARMOR","Физическая броня","5 → 8"),
                                          ("HP_RECOVERY","Здоровье между волнами","90 → 150 HP"))):
        y=453+i*30
        if i==0:g.box(g.L,y,g.CW,29,"#EAF2F0")
        r=battle[key]
        g.txt(g.L+7,y+19,label,10,"Semi")
        g.txt(g.L+218,y+19,stat,10,"Regular")
        g.txt(g.L+365,y+19,f(r["without_star"])+" → "+f(r["worn"]),10,"Bold",ink)
    g.txt(g.L,542,"Материалы и золото",13,"Bold")
    g.para(g.L,564,"Пыльца №368, №369 и №370 даёт 4, 24 и 80 очков. Белое снаряжение зачаровать нельзя. Зелёное допускает одну звезду, синее — три, фиолетовое, оранжевое и красное — пять.",g.CW,9.8,14)
    g.para(g.L,610,"В Unity поле цены трактуется как золото за зачисленное очко. Для шлема это 8 × 1 400 = 11 200 золота. Расчёт возврата при слиянии учитывает завершённые звёзды и выдаёт пыльцу доступными номиналами.",g.CW,9.8,14)
    g.txt(g.L,679,"Усиленная экипировка на арене",13,"Bold")
    g.para(g.L,702,arena_example(project),g.CW,9.8,14)
    g.txt(g.L,783,"Гром · карточка героя →",9,"Semi",ink)
    g.link("u1",g.L,767,175,25)
    g.end(1)
