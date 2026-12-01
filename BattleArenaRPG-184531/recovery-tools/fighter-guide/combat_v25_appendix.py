"""Published fifth-slot injury modifiers and measurements from the normal campaign."""
from combat_v22_appendix import nav, skill_icon
from combat_v23_appendix import heading, number, table
from combat_v24_appendix import picture

PAGES = 2
ASSIGNMENTS = {(unit, unit * 10 + 5) for unit in (9, 543, 609, 611, 642, 660, 666, 673, 689, 721)}


def integer(value):
    return f"{int(float(value)):,}".replace(",", " ")


def contact_formula(row):
    if row["augmentation_skill_id"] in {"95", "5435"}:
        return "Только рана"
    terms = []
    if float(row["skill.base_value"]):
        terms.append(number(row["skill.base_value"]))
    step = int(float(row["growths[base_value].value"]))
    if step:
        terms.append(f"{step}n")
    scale = float(row["skill.plus_mul"])
    if scale:
        attr = {"MAGIC_STRENGTH": "М", "PHYSICAL_DAMAGE": "А"}[row["skill.plus_attr"]]
        terms.append(attr if scale == 1 else f"{number(scale)} × {attr}")
    return " + ".join(terms)


def draw_rules(g, project):
    heading(g, 1, "v25-injuries", "Ранящие ультимейты", "ПРАВИЛА БОЯ 25    /    ПЯТЫЙ НАВЫК")
    g.para(g.L,131,"На ранге 12 эти герои открывают пятый навык с уровня 61. После попадания ультимейта "
           "выживший противник получает периодический урон. Восемь навыков также усиливают сам удар. "
           "В Unity рана наследует школу урона ультимейта и за тик снимает не больше оставшихся HP.",g.CW,10.7,15)
    g.txt(g.L,189,"n = уровень пятого навыка − 1. А = физическая атака, М = магическая сила.",10,"Semi",g.teal)
    x1,x2=g.L+254,g.L+390
    g.txt(g.L+5,219,"Навык и его ультимейт",9.6,"Bold")
    g.txt(x1,219,"Добавка к удару",9.6,"Bold")
    g.txt(x2,219,"Урон за один тик",9.6,"Bold")
    rows=table(project/"Assets/BattleArena/Combat/Source~/UltimateInjuryModifiers.tsv")
    assert {(int(r["unit_id"]),int(r["augmentation_skill_id"])) for r in rows}==ASSIGNMENTS
    for i,row in enumerate(rows):
        uid=int(row["unit_id"])
        sid=int(row["augmentation_skill_id"])
        parent=int(row["parent_skill_id"])
        base=-float(row["buff.HEALTH_SUPPLY"])
        step=-float(row["growths[HEALTH_SUPPLY].value"])
        duration=int(row["buff.time_seconds"])
        assert (int(row["unlock_rank"]),int(row["initial_level"]))==(12,61) and base+60*step==int(row["periodic_loss_l61_before_mitigation"])
        assert g.loc[f"skill.{sid}.name"]==row["augmentation_ru"] and g.loc[f"skill.{parent}.name"]==row["parent_ru"]
        y=229+i*49
        if i%2==0:g.box(g.L,y,g.CW,47,"#EDF3F0")
        skill_icon(g,uid,sid,g.L+5,y+7,28)
        g.txt(g.L+40,y+17,row["augmentation_ru"]+f" · №{sid} →",9.5,"Bold",g.teal)
        g.txt(g.L+40,y+32,row["hero_ru"]+" · "+row["parent_ru"],8.2)
        g.link(f"v25-source-{sid}",g.L,y,244,46)
        g.txt(x1,y+20,contact_formula(row),9.6,"Semi")
        g.txt(x2,y+18,f"{number(base)} + {number(step)}n",9.6,"Semi")
        g.txt(x2,y+33,f"Ур. 61 · {integer(base+60*step)} HP · {duration} с",8.2)
    arena=table(project/"Docs/Наблюдения/Арена/ранения-ультимейтов-v25.tsv")
    direct=next(r for r in arena if r["event"]=="direct" and r["modifier_skill"]=="6425" and r["target"]=="9" and r["tick"]=="373")
    burn=next(r for r in arena if r["event"]=="periodic" and r["target"]==direct["target"] and r["modifier_skill"]=="6425" and r["first_contact"]==direct["tick"])
    assert direct["critical"]=="1" and direct["hp_before"]==direct["control_hp_before"] and direct["modifier_level"]=="62"
    g.txt(g.L,738,"На арене · Рыцарь стали и «Пиротехника» уровня 62",10.7,"Bold",g.teal)
    g.para(g.L,754,f"На такте {direct['tick']} критический удар по Космодесантнику снял {integer(direct['hp_lost'])} HP. "
           f"Контроль без пятого навыка дал {integer(direct['damage_without_modifier'])} HP. На такте {burn['tick']} "
           f"рана сняла ещё {integer(burn['hp_lost'])} HP.",g.CW,9.2,12)
    nav(g,1,[(g.L,"← Указатель героев","toc1"),(335,"«Напалм» в кампании →","v25-campaign")])


def draw_campaign(g, project):
    heading(g, 1, "v25-campaign", "Что добавляет «Напалм»", "ОБЫЧНАЯ КАМПАНИЯ    /    ЭТАП 120")
    folder=project/"Docs/Наблюдения/Навыки"
    rows=table(folder/"injury-120.tsv")
    live=[r for r in rows if r["mode"]=="campaign"]
    control=[r for r in rows if r["mode"]=="without95"]
    first=next(r for r in live if r["event"]=="PeriodicDamage")
    impacts=[r for r in live if r["event"]=="Impact" and r["target"]==first["target"] and r["slot"]==first["slot"]
             and r["wave"]==first["wave"] and int(r["tick"])<=int(first["tick"])]
    first_impact=impacts[0]
    ticks=[r for r in live if r["event"]=="PeriodicDamage" and r["wave"]==first["wave"]
           and r["target"]==first["target"] and r["slot"]==first["slot"]]
    assert int(first["tick"])-int(first_impact["tick"])==30 and float(first["hp_lost"])==1700 and len(ticks)>=2
    assert all(int(b["tick"])-int(a["tick"])==30 for a,b in zip(ticks,ticks[1:]))
    assert all(any(all(c[k]==r[k] for k in ("tick","wave","skill","target","slot","hp_before","hp_after","hp_lost"))
                   for c in control) for r in impacts) and all(c["event"]=="Impact" for c in control)
    g.para(g.L,131,"Космодесантник уровня 75, ранг 12, две звезды. Игрок нажал «Ракетный залп» в бою. "
           "Для сравнения тот же ультимейт повторили на том же такте с отключённым пятым навыком. "
           "Состав отряда и уровни остальных навыков совпадали.",g.CW,10.7,15)
    g.txt(g.L,200,"1. Попадание «Ракетного залпа»",13,"Bold",g.teal)
    picture(g,folder/"injury-120-rockets.png",g.L,213,300)
    name=g.loc[f"hero.{first['target']}.name"]
    g.para(g.L+315,222,f"Волна {first['wave']}. Цель — {name}. Первая ракета попала на такте {first_impact['tick']} "
           f"и сняла {integer(first_impact['hp_lost'])} HP. До первого периодического урона по цели зарегистрировано "
           f"{len(impacts)} прямых попаданий. Для каждого из них в контрольном бою совпали потеря здоровья и остаток HP.",
           g.CW-315,10,15)
    g.txt(g.L,418,"2. Первый периодический урон",13,"Bold",g.teal)
    picture(g,folder/"injury-120-napalm.png",g.L,431,300)
    g.para(g.L+315,441,f"Такт {first['tick']}. Урон от «Напалма» уровня 61 равен 800 + 15 × 60 = 1 700 HP. "
           f"Здоровье цели снизилось с {integer(first['hp_before'])} до {integer(first['hp_after'])} HP. "
           f"На такте {ticks[1]['tick']} цель получила ещё {integer(ticks[1]['hp_lost'])} HP урона.",g.CW-315,10,15)
    arena=project/"Docs/Наблюдения/Арена"
    periodic=[r["modifier_skill"] for r in table(arena/"ранения-ультимейтов-v25.tsv") if r["event"]=="periodic"]
    legacy=table(arena/"ранения-ультимейтов-v24-v25.tsv")
    assert all(r["rules"]=="24" and r["event"]=="direct" and r["matched_direct_without_modifier"]=="1" and
               r["hp_lost"]==r["damage_without_modifier"] and r["hp_after"]==r["control_hp_after"] for r in legacy)
    assert (periodic.count("6425"),periodic.count("95"),len(legacy))==(22,4,105)
    g.txt(g.L+315,536,"Два сетевых матча",10.5,"Bold",g.teal)
    g.para(g.L+315,554,"В матче v25 у «Пиротехники» 22 тика урона, у «Напалма» — 4. На прежних правилах "
           "105 прямых попаданий совпали с контролем, периодического урона было 0.",g.CW-315,9.4,13)
    g.box(g.L,628,g.CW,108,"#E7F2EF")
    g.txt(g.L+11,650,"Как отсчитывается время",12,"Bold",g.teal)
    g.para(g.L+11,673,"Правило переноса в Unity задаёт первый тик через секунду от попадания и следующие "
           "через каждую секунду. Новая ракета того же героя по той же цели продлевает рану. Уже назначенный "
           "тик наступает в прежний срок. При гибели цели и смене волны эффект заканчивается.",g.CW-22,10,15)
    g.txt(g.L+11,724,"После перезапуска · 3 звезды этапа, 1 006 золота и 4 опыта отряда за победу.",9.1,"Semi",g.teal)
    nav(g,1,[(g.L,"← Формулы десяти навыков","v25-injuries"),(347,"Карточка «Напалма» →","v25-source-95")])


def draw(g, project):
    draw_rules(g,project)
    draw_campaign(g,project)
