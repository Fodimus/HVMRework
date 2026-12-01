"""Death-triggered healing and one documented skill preview from the Windows game."""
from combat_v22_appendix import nav, skill_icon
from combat_v23_appendix import heading, table
from combat_v24_appendix import picture
from combat_v25_appendix import integer

PAGES=1
CARDS={(580,5804),(6001,60010)}
EVENTS="прикосновение-вампира-этап90.tsv"
CAMPAIGN_IMAGE="прикосновение-вампира-этап90.png"
PREVIEW_IMAGE="preview-apocalypse-ultimate.png"


def draw(g,project):
    source=project/"Docs/Наблюдения"
    skill=g.skills[5804]
    slot=next(s for s in g.groups[580] if s["skill_id"]==5804)
    assert (skill["base_value"],skill["plus_mul"],skill["damage_type"],skill["target_type"],skill["script_args"][0])==(3,0,3,2,2)
    assert (slot["unlock"],slot["init_level"],slot["growths"][0]["field"],slot["growths"][0]["value"])==(7,41,"base_value",100)
    heading(g,1,"v25-vampire-touch","«Прикосновение вампира»","МРАК    /    ПАССИВНЫЙ НАВЫК №5804")
    g.para(g.L,132,"Когда вражеский герой погибает, живой Мрак лечит двух случайных живых союзников. "
           "Получатели выбираются без повтора. В их число может попасть сам Мрак. Если жив только один "
           "союзник, лечение получает он.",g.CW,10.5,15)
    g.box(g.L,186,g.CW,51,"#E7F2EF")
    skill_icon(g,580,5804,g.L+8,193,35)
    g.txt(g.L+54,206,"Ранг 7  ·  Сила лечения на одного союзника = 3 + 100 × (L − 1)",11,"Bold",g.teal)
    g.txt(g.L+54,225,"L — уровень навыка. На уровне 41 это 4 003 HP, на уровне 42 — 4 103 HP.",9.2)
    g.link("v25-preview-source-5804",g.L,186,g.CW,51)
    events=table(source/"Навыки"/EVENTS)
    groups={}
    for r in events:
        if r["event"]=="Heal" and r["source"]=="580" and r["skill"]=="5804" and float(r["hp_gained"])>0:
            groups.setdefault((r["tick"],r["wave"],r["fallen_unit"],r["fallen_slot"]),[]).append(r)
    # The exported Windows frame shows wave 2 and the labels +4003 and +737.
    key,heals=next((k,rs) for k,rs in groups.items() if k[:3]==("975","2","27") and
                   {(r["recipient_unit"],r["hp_gained"]) for r in rs}=={("1","4003"),("580","737")})
    assert any((r["tick"],r["wave"],r["fallen_unit"],r["fallen_slot"])==key and r["event"]=="Death" for r in events)
    assert all(float(r["hp_after"])-float(r["hp_before"])==float(r["hp_gained"]) for r in heals)
    fallen=g.loc[f"hero.{key[2]}.name"]
    g.txt(g.L,267,"Этап 90 · лечение после гибели противника",14,"Bold",g.teal)
    picture(g,source/"Навыки"/CAMPAIGN_IMAGE,g.L,281,328)
    g.para(g.L+342,295,f"Волна {key[1]}, такт {key[0]}. Погиб вражеский герой «{fallen}». В тот же такт "
           "оба союзника получили здоровье.",g.CW-342,10,14)
    for i,r in enumerate(sorted(heals,key=lambda h:int(h["recipient_unit"]))):
        y=368+i*38
        recipient=g.loc[f"hero.{r['recipient_unit']}.name"]
        g.txt(g.L+342,y,f"{recipient}   +{integer(r['hp_gained'])} HP",10.5,"Bold",g.teal)
        g.txt(g.L+342,y+16,f"{integer(r['hp_before'])} → {integer(r['hp_after'])} HP",9.4)
    first=next(r for r in events if r["event"]=="Death" and r["tick"]=="500" and r["source"]=="1")
    assert any(r["event"]=="Heal" and r["tick"]==first["tick"] and r["source"]=="580" for r in events)
    g.para(g.L,486,"Лечение каждого союзника ограничено недостающим здоровьем. На первой волне "
           "навык сработал и тогда, когда противника добил Гром.",g.CW,9.5,14)
    g.line(g.L,517,g.R)
    g.txt(g.L,548,"Как посмотреть анимацию навыка",15,"Bold")
    picture(g,source/"Титаны"/PREVIEW_IMAGE,g.L,565,328)
    assert g.loc["skill.60010.name"]=="Поток смерти"
    g.txt(g.L+342,580,"Апокалипсис · №6001",10.6,"Bold",g.teal)
    g.para(g.L+342,604,"В коллекции титанов откройте карточку Апокалипсиса. Выберите «Поток смерти» "
           "(№60010) и нажмите «Анимация».",g.CW-342,10,15)
    g.para(g.L+342,676,"«Весь эффект» отдаляет камеру. «Повторить» запускает анимацию заново. "
           "«Закрыть» возвращает к навыку.",g.CW-342,9.5,14)
    nav(g,1,[(g.L,"← Карточка Мрака","v25-preview-source-5804"),(326,"Карточка Апокалипсиса →","v25-preview-source-60010")])
