"""v24 release. Coefficients come from the original data and navigation uses real skill cards."""
import csv
import json
from PIL import Image
from reportlab.lib.utils import ImageReader

from combat_v22_appendix import nav, skill_icon
from combat_v23_appendix import heading, number


PAGES = 2
SECTIONS = {(50, 502): "v24-stuns", (56, 563): "v24-stuns",
            (38, 384): "v24-piercing", (539, 5393): "v24-piercing", (561, 5612): "v24-piercing"}


def trace(path):
    with path.open(encoding="utf-8-sig", newline="") as source:
        return list(csv.DictReader(source, delimiter="\t"))


def card(g, uid, sid, y):
    slot = next(a for a in g.groups[uid] if a["skill_id"] == sid)
    skill_icon(g, uid, sid, g.L, y, 33)
    key = "skill." + str(sid) + ".name"
    g.txt(g.L+44,y+12,g.loc[key],14,"Bold")
    caption = f"{g.title(g.by_id[uid])}  ·  №{sid}  ·  ранг {slot['unlock']}  ·  навык с уровня {slot['init_level']} →"
    g.txt(g.L+44,y+28,caption,8.9,"Semi",g.teal)
    g.link(f"v24-source-{sid}",g.L,y,g.CW,34)
    return g.skills[sid], slot


def picture(g, path, x, y, width):
    with Image.open(path) as image:
        h = width * image.height / image.width
    g.c.drawImage(str(path),x,g.H-y-h,width=width,height=h)
    return y+h


def stuns(g, project):
    heading(g, 1, "v24-stuns", "Варвар и Чемпион", "ПРАВИЛА БОЯ 24    /    ОГЛУШЕНИЕ")
    g.para(g.L,131,"Оба удара могут на секунду прервать действие выжившего противника. "
           "У Варвара с уровнем навыка растёт порог оглушения. Чемпион дополнительно отбрасывает цель.",g.CW,10.8,15)
    a, sl = card(g,50,502,179)
    assert (a["buff_id"],a["aoe_origin"],a["aoe_form"],a["aoe_radius"],a["base_value"],a["plus_mul"]) == (5,"self","circle",200,30,0)
    assert [(r["field"],r["value"]) for r in sl["growths"]] == [("base_value",6),("script_arg6",1)]
    g.para(g.L,232,"Через 0,8 с после начала замаха Варвар наносит магический урон каждому врагу в радиусе "
           "200. Исходная сила удара равна 30 + 6 × (L − 1), где L — уровень навыка. Оглушение в Unity "
           "проходит по целям до уровня L включительно. Первая готовность через 3 с, перезарядка 8 с.",g.CW,10.4,15)
    a, sl = card(g,56,563,294)
    assert (a["buff_id"],a["knock_back"],a["knock_up"],a["base_value"],a["plus_attr"],a["plus_mul"]) == (5,52,.18,12,"PHYSICAL_DAMAGE",1)
    assert [(r["field"],r["value"]) for r in sl["growths"]] == [("base_value",12)]
    g.para(g.L,347,"Через 0,6 с Чемпион бьёт одного противника. Урон до защиты равен 12 + 12 × (L − 1) + "
           "физическая атака. Живая цель смещается на 52 единицы за 0,18 с. Порог оглушения в таблице "
           "остаётся равен 1. Более сильную цель можно отбросить. Первая готовность через 16 с, перезарядка 12 с.",g.CW,10.4,15)
    folder=project/"Docs/Наблюдения/Навыки"
    events=trace(folder/"stunning-14.tsv")
    groups={}
    for r in events:
        if r["event"]=="Stun" and r["skill"]=="502":
            groups.setdefault(r["tick"],[]).append(r)
    targets=next(v for v in groups.values() if len(v)>=2)
    push=next(r for r in events if r["event"]=="Knockback" and r["skill"]=="563")
    assert float(push["amount"])==52 and all(float(r["amount"])==1 for r in targets)
    tick=targets[0]["tick"]
    first_hits=[r for r in events if r["event"]=="Damage" and r["skill"]=="502" and r["tick"]==tick]
    strike=next(r for r in events if r["event"]=="Damage" and r["skill"]=="563" and r["tick"]==push["tick"] and r["slot"]==push["slot"])
    g.box(g.L,418,g.CW,57,"#E7F2EF")
    g.txt(g.L+10,439,"Обычная кампания  ·  этап 14 «Лунный лес»",12,"Bold",g.teal)
    assert len(first_hits)==2 and {r["target"] for r in first_hits}=={"104"} and first_hits[0]["amount"]==first_hits[1]["amount"]
    g.txt(g.L+10,458,f"Такт {tick} · оба волка потеряли по {number(first_hits[0]['amount'])} HP. Такт {push['tick']} · Чемпион снял {number(strike['amount'])} HP и отбросил цель.",9.8)
    picture(g,folder/"stunning-502-circle.png",g.L,489,474)
    nav(g,1,[(g.L,"← Указатель героев","toc1"), (321,"Сквозные снаряды →","v24-piercing")])


def piercing(g,project):
    heading(g, 1, "v24-piercing", "Сквозные снаряды", "ПРАВИЛА БОЯ 24    /    МАГИЧЕСКИЙ УРОН")
    g.para(g.L,132,"Снаряд летит по прямой через противников. Один выстрел может задеть нескольких врагов и "
           "каждого поражает однократно. Справа показаны кадры полёта. В формулах L — уровень навыка, "
           "М — магическая сила атакующего.",g.CW,10.8,15)
    effects=project/"Assets/BattleArena/Resources/BattleArena/Presentation/Effects"
    clips={r["skillId"]:r for r in json.loads((effects/"ProjectileClips.json").read_text(encoding="utf-8-sig"))["clips"]}
    for uid,sid,y,speed,range_,base,growth,coef in [
            (38,384,182,600,255,7.04,7.04,.32),
            (539,5393,285,350,600,30,30,1),
            (561,5612,388,600,600,10,40,1)]:
        a,slot=card(g,uid,sid,y)
        assert (a["tile_speed_xy"],a["max_range"],a["base_value"],a["plus_mul"],a["plus_attr"]) == (speed,range_,base,coef,"MAGIC_STRENGTH")
        assert a["tile_piercing"] and a["track_type"]==1 and slot["growths"][0]["value"]==growth
        clip=clips[sid]
        if sid==5612:
            assert set(clip["actionSlots"])=={63,144,146,147,148} and clip["frames"]==30
        columns,rows=clip.get("columns",4),clip.get("rows",4)
        frame=20 if sid==5612 else 6
        with Image.open(effects/f"Projectile{sid}.png") as sheet:
            w,h=sheet.width//columns,sheet.height//rows
            x0,y0=frame%columns*w,frame//columns*h
            sprite=sheet.crop((x0,y0,x0+w,y0+h)).convert("RGBA")
        sprite=sprite.crop(sprite.getchannel("A").getbbox())
        scale=min(89/sprite.width,26/sprite.height)
        width,height=sprite.width*scale,sprite.height*scale
        g.box(g.R-99,y,99,32,"#203748")
        g.c.drawImage(ImageReader(sprite),g.R-49.5-width/2,g.H-y-16-height/2,width,height,mask="auto")
        g.txt(g.L,y+54,f"Сила до защиты     {number(base)} + {number(growth)} × (L − 1) + {number(coef)} × М",10.8,"Semi")
        g.txt(g.L,y+73,f"Скорость {speed} ед./с   ·   дальность {range_}   ·   первая готовность {a['init_cd']} с   ·   перезарядка {a['cd']} с",9.5)
        g.line(g.L,y+86,g.R)
    g.para(g.L,496,"В таблицах указан признак сквозного полёта, а конечная дистанция снаряда равна нулю. "
           "В Unity пределом полёта служит дальность применения. Цели проверяются по текущему положению "
           "и радиусу столкновения. Пауки и зелёный след «Проклятого роя» взяты из исходной анимации атаки.",g.CW,10.4,15)
    folder=project/"Docs/Наблюдения/Арена"
    hits=[r for r in trace(folder/"сквозные-удары-и-оглушение-v24.tsv")
          if r["event"]=="Damage" and r["skill"]=="5393" and r["launch_tick"]=="324" and r["seat"]=="1"]
    assert [r["target"] for r in hits]==["50","38","561"] and all(r["distinct_victims"]=="3" for r in hits)
    assert all(int(r["hp_before"])-int(r["hp_after"])==int(r["amount"]) for r in hits)
    picture(g,folder/"сквозные-удары-и-оглушение-v24.png",g.L,570,326)
    g.para(g.L+342,586,"Арена · три цели",g.CW-342,12,15,"Bold",g.teal)
    g.para(g.L+342,613,"На кадре оба отряда в начале матча Windows. На такте 324 Падший выпустил один снаряд. "
           "Он последовательно поразил трёх противников.",g.CW-342,9.5,13)
    for i,(r,label) in enumerate(zip(hits,["Варвар","Фея","Королева пауков"])):
        g.txt(g.L+342,691+19*i,f"{r['tick']} · {label} · {r['amount']} HP",8.3,"Semi")
    nav(g,1,[(g.L,"← Варвар и Чемпион","v24-stuns"), (340,"Указатель героев →","toc1")])


def draw(g,project):
    stuns(g,project)
    piercing(g,project)
