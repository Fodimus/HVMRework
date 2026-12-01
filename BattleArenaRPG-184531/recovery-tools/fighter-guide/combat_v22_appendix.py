"""Three linked v22 pages. Source coefficients stay in the published skill and assignment tables."""
import csv


SPELLS = (
    (5, 52, (12, 24, 42, 51), "Четыре попадания по текущей цели."),
    (21, 212, (23,), "Текущая цель. Один магический удар."),
    (33, 333, (31,), "Текущая цель. Возможно оглушение на 3 с."),
    (537, 5373, (17,), "Случайный живой вражеский герой-лекарь."),
    (619, 6193, (18,), "Ближайший враг и противники в радиусе 150."),
    (691, 6913, (20, 23, 26), "Три лечения. Случайный союзник на каждом импульсе."),
    (5033, 50333, (31,), "У босса тот же эффект оглушения, что у №333."),
    (100001, 1000012, (8,), "Ближайший враг. Отталкивание на 60 единиц."),
    (100005, 1000052, (29,), "Лечение союзника с наименьшим остатком HP."),
)
PETS = (5117, 5120, 5130, 5149, 5103, 5114, 5131, 5144, 5151, 5153, 5155, 5167)
TAGS = {"unholy":"Нечисть","beast":"Звери","dwarf":"Гномы","ordu":"Орда","robot":"Роботы",
        "sea_guards":"Морские стражи","hunter":"Охотники","light":"Силы света"}
SECTIONS = {(u,k): "v22-spells" for u,k,_,_ in SPELLS}
SECTIONS.update({(p,p*10+4):"v22-pets" for p in PETS})
SECTIONS.update({(3,34):"v22-casts", (5,52):"v22-casts"})
PAGES = 3


def label(x):
    return f"{x:g}".replace(".",",")


def source_link(g, unit, skill, x, y, w, h):
    g.link(f"v22-source-{unit}-{skill}", x,y,w,h)


def header(g, section, target, title, kicker, intro):
    color = g.secColor[section]
    g.running(section)
    g.c.bookmarkPage(target)
    g.c.addOutlineEntry(title, target, level=0 if target=="v22-casts" else 1, closed=False)
    g.txt(g.L,67,kicker,9.5,"Bold",color)
    g.txt(g.L,103,title,27,"Bold")
    return g.para(g.L,129,intro,g.CW,10.5,15)


def nav(g, section, links):
    for x, text, dest in links:
        g.txt(x,785,text,9.1,"Semi",g.secColor[section])
        g.link(dest,x-1,771,g.width(text,"Semi",9.1)+3,20)
    g.end(section)


def skill_icon(g, unit, skill, x, y, size):
    card=next(c for c in g.profiles[unit][0] if c["id"]==skill)
    assert g.photo(card["icon"],x,y,size),(unit,skill)


def casts(g, project):
    header(g,1,"v22-casts","Пламя и Сирена","ПРАВИЛА 22    /    ЭНЕРГИЯ И ПОПАДАНИЯ",
        "Пламя возвращает энергию за выпущенную атаку. Сирена поражает одного противника четырьмя "
        "импульсами. Нажмите название навыка, чтобы перейти к его исходной строке.")
    for y,unit,skill,title in [(184,3,34,"Пламенный ритуал"),(367,5,52,"Наводнение")]:
        skill_icon(g,unit,skill,g.L,y-3,40)
        g.txt(g.L+52,y+10,title,19,"Bold")
        g.txt(g.L+52,y+29,f"{g.title(g.by_id[unit])}   ·   №{skill}   ·   карточка →",9.7,"Semi",g.teal)
        source_link(g,unit,skill,g.L,y-4,270,44)
    g.para(g.L,248,"Седьмой ранг открывает навык уровня 41. Прибавка равна 0,5 × уровень навыка: "
           "20,5 энергии на 41-м и 21 на 42-м. В Unity она начисляется на первой метке выпуска "
           "действия. До выпуска прерванная атака бонуса не даёт.",g.CW,10.6,15)
    g.box(g.L,300,g.CW,42,"#E7F2EF")
    g.txt(g.L+11,318,"Обычная атака №31  ·  110 + 20,5 = 130,5 энергии",10.5,"Bold",g.teal)
    g.txt(g.L+11,333,"№32 по трём целям: 120 + 21 = 141. При пяти свободных единицах ритуал даёт ровно 5.",9.4)
    g.para(g.L,429,"Второй ранг, навык от первого уровня. Каждый импульс наносит магический урон, "
        "чья исходная сила равна 40 + 4,4 × (уровень − 1) + 0,4 × физическая атака Сирены. "
        "Затем применяются магические сопротивление и крит. Первый запуск через 6 с, перезарядка 9 с.",g.CW,10.6,15)
    g.txt(g.L,500,"Метки от начала применения",12.5,"Bold")
    for index,frame in enumerate((12,24,42,51)):
        x=g.L+index*(g.CW+5)/4
        g.box(x,514,(g.CW-15)/4,37,"#E7F2EF")
        g.txt(x+8,530,f"{label(frame/30)} с",11,"Bold",g.teal)
        g.txt(x+8,543,f"кадр {frame} из расчёта 30/с",8,"Regular",g.mute)
    evidence=project/"Docs/Наблюдения/Арена"
    stem="заклинания-и-ритуал-v22"
    with (evidence/(stem+".tsv")).open(encoding="utf-8-sig",newline="") as file:
        trace=list(csv.DictReader(file,delimiter="\t"))
    assert {r["match_id"] for r in trace}=={"64950345af884240972abec73fd3bf97"}
    burns=[r for r in trace if r["skill"]=="34" and r["event"]=="Energy"]
    assert len(burns)==32
    points=[]
    for side in ("0","1"):
        energy=next(r for r in burns if r["tick"]=="136" and r["seat"]==side)
        wave=[r for r in trace if r["skill"]=="52" and r["cast_tick"]=="213" and r["seat"]==side]
        assert [int(r["tick"]) for r in wave]==[225,237,255,264] and all(r["target"]=="1" for r in wave)
        assert len({r["amount"] for r in wave})==1 and energy["pool_before"]=="110"
        points.append((label(float(energy["pool_after"])),wave[0]["amount"]))
    g.txt(g.L,586,"Один бой двух клиентов Windows",13.5,"Bold")
    width=271
    g.c.drawImage(str(evidence/(stem+".png")),g.L,g.H-601-width*9/16,
                  width,width*9/16,preserveAspectRatio=True,anchor="c")
    body=(f"Такт 136. У Пламени с навыком 41 энергия выросла со 110 до {points[0][0]}, "
          f"с навыком 42 — до {points[1][0]}.\n"
          f"Обе Сирены начали «Наводнение» на такте 213. Каждая попала по вражескому Грому: "
          f"первая нанесла четыре удара по {points[0][1]} HP, вторая — по {points[1][1]} HP.")
    bottom=g.para(g.L+width+14,614,body,g.CW-width-14,10.1,14.4)
    assert bottom<760
    nav(g,1,[(g.L,"Девять боевых назначений →","v22-spells"),(g.L+280,"Ауры критического удара →","v22-pets")])


def spells(g):
    header(g,1,"v22-spells","Девять боевых назначений","ПРАВИЛА 22    /    УРОН, ЛЕЧЕНИЕ И КОНТРОЛЬ",
        "У восьми строк задан цепной луч с одним звеном. У «Наводнения» маршрут прямой. "
        "В формулах n — уровень навыка минус один. Кадры даны от начала анимации при 30 кадрах в секунду.")
    g.box(g.L,171,g.CW,20,g.teal)
    g.txt(g.L+7,185,"Боец и способность",9.3,"Bold",g.paper)
    g.txt(g.L+222,185,"Сила одного импульса и цель",9.3,"Bold",g.paper)
    for i,(unit,skill,frames,effect) in enumerate(SPELLS):
        y=195+i*55
        if i%2==0:g.box(g.L,y,g.CW,54,"#EFF4F2")
        f=g.skills[skill]
        assignment=next(r for r in g.groups[unit] if r["skill_id"]==skill)
        assert f["chain_jumps"]==1 and f["track_type"]==(0 if skill==52 else 2)
        growth=next(a["value"] for a in assignment["growths"] if a["field"]=="base_value")
        name=g.loc.get(f"skill.{skill}.name") or f["name"]+"¹"
        g.txt(g.L+7,y+15,g.title(g.by_id[unit]),10.1,"Bold")
        g.txt(g.L+7,y+29,name,9.1,"Semi",g.teal)
        g.txt(g.L+7,y+44,f"№{skill} · ранг {assignment['unlock']} · навык от ур. {assignment['init_level']}",8.1,"Regular",g.mute)
        source_link(g,unit,skill,g.L,y,215,53)
        stat="физ. атака" if f["plus_attr"]=="PHYSICAL_DAMAGE" else "маг. сила"
        mul=("" if f["plus_mul"]==1 else label(f["plus_mul"])+" × ")+stat
        g.txt(g.L+222,y+15,f"{label(f['base_value'])} + {label(growth)} × n + {mul}",10.2,"Bold")
        g.txt(g.L+222,y+29,effect,9.0)
        g.txt(g.L+222,y+44,"Кадры: "+", ".join(map(str,frames)),8.3,"Regular",g.mute)
    g.para(g.L,711,"¹ Для босса №50333 указан исходный ключ способности. Русское название в таблице "
           "отсутствует. У Амелии каждый импульс в Unity заново выбирает живого союзника, включая саму "
           "Амелию. Один союзник может получить несколько импульсов.",g.CW,9.3,13.5)
    nav(g,1,[(g.L,"← Пламя и Сирена","v22-casts"),(g.L+280,"Ауры критического удара →","v22-pets")])


def pets(g, project):
    header(g,4,"v22-pets","Ауры критического удара","ПРАВИЛА 22    /    ПИТОМЦЫ",
        "На седьмом ранге четвёртый навык повышает рейтинг критического удара у живых союзников "
        "с указанной особенностью. Бонус = база + рост × (уровень навыка − 1) + доля характеристики питомца.")
    filename=project/"Docs/Наблюдения/Питомцы/критические-ауры-v22-контроль.tsv"
    with filename.open(encoding="utf-8-sig",newline="") as f: data=list(csv.DictReader(f,delimiter="\t"))
    assert len(data)==48
    for k,(heading,part,y) in enumerate((("Физический крит",PETS[:4],186),("Магический крит",PETS[4:],370))):
        g.txt(g.L,y,heading,14,"Bold")
        g.box(g.L,y+10,g.CW,20,g.secColor[4])
        for x,txt in ((6,"Питомец / навык"),(133,"Получатели"),(237,"База + рост × n + доля"),(402,"Ур. 41 → 42")):
            g.txt(g.L+x,y+24,txt,8.8,"Bold",g.paper)
        for j,p in enumerate(part):
            skill=p*10+4
            f=g.skills[skill]
            slot=next(s for s in g.groups[p] if s["skill_id"]==skill)
            assert slot["unlock"]==7 and slot["init_level"]==41
            assert f["passive_attr"]==("PHYSICAL_CRIT" if k==0 else "MAGICAL_CRIT")
            growth=next(a["value"] for a in slot["growths"] if a["field"]=="base_value")
            vals=[float(next(r["aura_bonus"] for r in data if int(r["pet_id"])==p and int(r["aura_level"])==level)) for level in (41,42)]
            area=y+32+j*30
            if j%2==0:g.box(g.L,area,g.CW,29,"#F0F4ED")
            g.txt(g.L+6,area+12,g.title(g.by_id[p]),9.6,"Bold")
            g.txt(g.L+6,area+24,f"№{skill} →",8,"Semi",g.secColor[4])
            source_link(g,p,skill,g.L,area,127,28)
            g.txt(g.L+133,area+18,TAGS[f["aura_tag"]],9)
            stat={"INGENUITY":"И","QUICKNESS":"П","SPIRIT":"Д"}[f["plus_attr"]]
            g.txt(g.L+237,area+18,f"{label(f['base_value'])} + {label(growth)}n + {label(f['plus_mul'])} × {stat}",9)
            g.txt(g.L+402,area+18," → ".join(label(v) for v in vals),9,"Semi")
    g.para(g.L,675,"Д — SPIRIT, П — QUICKNESS, И — INGENUITY. Пример рассчитан для питомца уровня 65, "
           "с двумя звёздами, шестью завершёнными рангами и пустыми ячейками седьмого ранга.",g.CW,9.2,13)
    arena=project/"Docs/Наблюдения/Арена/заклинания-и-ритуал-v22.tsv"
    with arena.open(encoding="utf-8-sig",newline="") as file:
        actual=list(csv.DictReader(file,delimiter="\t"))
    observed=[]
    for tick,skill in ((205,42),(754,331)):
        hit=next(r for r in actual if int(r["tick"])==tick and int(r["skill"])==skill)
        assert hit["critical"]=="1" and hit["critical_without_pet"]=="0"
        observed.append((label(float(hit["amount"])),label(float(hit["damage_without_pet"]))))
    g.para(g.L,718,"Все 12 аур проверены в 48 парах ударов по одному seed. В повторе сетевого боя "
           f"Страж повысил урон «Пожирателей» Ворона с {observed[0][1]} до {observed[0][0]} HP, "
           f"Алый огонек повысил урон физической атаки №331 с {observed[1][1]} до {observed[1][0]} HP. "
           "Множитель крита в Unity равен 1,5.",g.CW,9.8,13.5)
    nav(g,4,[(g.L,"← Девять боевых назначений","v22-spells"),(g.L+280,"Пламя и Сирена →","v22-casts")])


def draw(g,project):
    casts(g,project)
    spells(g)
    pets(g,project)
