"""Append linked portal placements and versioned Unity behavior to the complete fighter guide."""
from collections import Counter, defaultdict
from pathlib import Path
import gzip
import json


def load(path):
    data = path.read_bytes()
    return json.loads(gzip.decompress(data) if path.suffix == ".gz" else data)


def ranges(values):
    intervals = []
    for value in sorted(set(values)):
        if intervals and value == intervals[-1][1] + 1:
            intervals[-1][1] = value
        else:
            intervals.append([value, value])
    return ", ".join(str(lo) if lo == hi else f"{lo}–{hi}" for lo, hi in intervals)


def bounds(values):
    values = tuple(values)
    lo, hi = min(values), max(values)
    return str(lo) if lo == hi else f"{lo}–{hi}"


class PortalAppendix:
    death_skills = {
        5015: "Лечит оставшихся в живых союзников.",
        5275: "Лечит союзников в пределах 1000 единиц.",
        6244: "Лечит союзников в радиусе 800.",
        6394: "Лечит союзников с учётом бонуса лечения владельца.",
        6114: "Наносит чистый урон противникам в радиусе 1000.",
        6254: "Наносит чистый урон противникам в радиусе 800.",
        6974: "Наносит чистый урон в радиусе 800 вокруг цели.",
        6404: "Наносит чистый урон противнику, убившему владельца.",
        6424: "Бьёт ранее атакованных противников в радиусе 800.",
        6524: "Бьёт по области и добивает убийцу с менее чем 30% HP.",
        6554: "При смерти героя бьёт случайного врага. Лимит — пять раз.",
        6934: "При смерти союзного героя лечит и заряжает выживших.",
        60332: "При смерти титана лечит союзников в радиусе 800.",
    }

    def __init__(self, project, first, units):
        source = project / "Assets/BattleArena/Portals/Source~"
        data = load(source / "island-battles.json.gz")
        rules = load(source / "island-rules.json.gz")
        self.rules = {island["id"]: island for island in rules["exercises"]}
        self.islands = sorted(self.rules)
        self.names = {i: rules["ru"][f"exercise.{i}.name"] for i in self.islands}
        self.first = first
        self.pages = 2 + len(self.islands)
        self.units = {u["id"]:u for u in units}
        self.by_unit = defaultdict(Counter)
        self.groups = defaultdict(lambda: defaultdict(list))
        self.stages = {s["id"]:s for s in data["stages"]}
        assert len(self.stages) == len(data["battles"]) == 510
        for battle in data["battles"]:
            stage = self.stages[battle["id"]]
            island, tier = stage["exercise_id"], stage["stage_level"]
            assert [w["id"] for w in battle["waves"]] == [1,2,3]
            for wave in battle["waves"]:
                for slot, unit in enumerate(wave["monsters"], 1):
                    uid = unit["id"]
                    assert uid in self.units and unit["def"]["id"] == uid
                    key = (uid, wave["id"], slot, slot == wave["boss_position"])
                    self.groups[island][key].append((tier, unit["level"], unit["stars"]))
                    self.by_unit[uid][island] += 1
        assert sum(sum(count.values()) for count in self.by_unit.values()) == 7324
        assert len(self.by_unit)==26 and sum(map(len,self.groups.values()))==144
        self.card_links = None

    def card_link(self, g, page):
        if self.card_links is None:
            self.card_links = {}
            for uid, first_page in g.card_start.items():
                target = "portal-index" if uid in self.by_unit else None
                text = "Острова и волны"
                if any(skill // 10 == uid for skill in self.death_skills):
                    target, text = "unity-deaths", "Механика Unity v8"
                if uid == 578:
                    target, text = "joker-rupture", "Разрыв сущности v13"
                if target:
                    for offset in range(len(g.eachrange(self.units[uid]))):
                        self.card_links[first_page + offset] = (target, text)
        if page in self.card_links:
            target,text=self.card_links[page]
            g.txt(g.L+86,821,text,8,"Semi",g.teal)
            g.link(target,g.L+83,806,112,19)

    def header(self,g,key,title,section,level):
        g.c.bookmarkPage(key)
        g.c.addOutlineEntry(title,key,level=level,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold",g.ink)
        g.txt(g.R,28,section,8.4,"Semi",g.teal,True)
        g.line(g.L,37,g.R)
        g.txt(g.L,73,title,23,"Bold")

    def finish(self,g):
        g.line(g.L,805,g.R)
        g.txt(g.L,821,"К островам",8,"Semi",g.teal)
        g.link("portal-index",g.L,807,75,19)
        g.txt(g.L+95,821,"К содержанию",8,"Semi",g.teal)
        g.link("front",g.L+90,807,86,19)
        g.txt(g.W/2,821,"Battle Arena  /  184531",7.9,"Regular",g.mute)
        g.txt(g.R,821,f"{g.c.getPageNumber()}   /   {g.total}",8,"Semi",g.ink,True)
        g.c.showPage()

    def draw(self,g):
        self.header(g,"portal-index","Противники двух порталов","Приложение В  /  Места появления",0)
        g.para(g.L,97,"В Портале времени и Портале испытаний пять островов. На каждом по 102 ступени и три волны в каждом бою. В таблицах special_stages и special_battles это 510 боёв, 1 530 волн и 7 324 позиции. Боец может занимать несколько позиций в одной волне.",g.CW,9.4,14)
        g.txt(g.L,153,"Остров",9,"Bold",g.mute)
        g.txt(g.L+195,153,"Бойцов",8.5,"Semi",g.mute)
        g.txt(g.L+255,153,"Позиций",8.5,"Semi",g.mute)
        g.txt(g.L+328,153,"С признаком босса",8.5,"Semi",g.mute)
        g.txt(g.R,153,"Страница",8.5,"Semi",g.mute,True)
        for i,node in enumerate(self.islands,1):
            y=159+(i-1)*16
            if i%2:g.box(g.L,y,g.CW,16,"#EFF5F2")
            gr=self.groups[node];g.txt(g.L+5,y+11,f"{i}. {self.names[node]}",9,"Semi",g.teal)
            g.txt(g.L+204,y+11,str(len({k[0] for k in gr})),8.9)
            g.txt(g.L+261,y+11,str(sum(map(len,gr.values()))),8.9)
            g.txt(g.L+350,y+11,str(sum(len(v) for k,v in gr.items() if k[-1])),8.9)
            g.txt(g.R-5,y+11,str(self.first+i),8.9,"Semi",g.teal,True)
            g.link("island"+str(node),g.L,y,g.CW,16)
        g.txt(g.L,266,"Указатель бойцов",14,"Bold")
        g.para(g.L,284,"Нажмите на имя, чтобы открыть карточку. Номер острова ведёт к строкам этого бойца с точными ступенями, волнами и позициями.",g.CW,9,13)
        g.box(g.L,309,g.CW,18,g.teal)
        for x,l in [(g.L+6,"Боец"),(g.L+190,"ID"),(g.L+250,"Номер острова"),(g.L+388,"Всего позиций"),(g.R-28,"Стр.")]:
            g.txt(x,321,l,8.6,"Semi",g.paper)
        for k,uid in enumerate(sorted(self.by_unit,key=lambda u:g.title(self.units[u]).casefold())):
            y=328+k*16
            if not k%2:g.box(g.L,y,g.CW,16,"#EFF5F2")
            g.txt(g.L+6,y+11,g.title(self.units[uid]),8.9,"Semi",g.ink)
            g.txt(g.L+190,y+11,str(uid),8.5)
            g.link("u"+str(uid),g.L,y,232,16)
            for node in sorted(self.by_unit[uid]):
                index=self.islands.index(node)+1;x=g.L+239+index*22
                g.txt(x,y+11,str(index),9,"Bold",g.teal)
                g.link(f"occ{node}-{uid}",x-5,y,18,16)
            g.txt(g.L+415,y+11,str(sum(self.by_unit[uid].values())),8.6,"Regular",g.ink,True)
            g.txt(g.R-5,y+11,str(g.card_start[uid]),8.6,"Semi",g.teal,True)
            g.link("u"+str(uid),g.R-40,y,40,16)
        g.txt(g.L,770,"Механика Unity v8 · способности при гибели",9,"Semi",g.teal)
        g.txt(g.R,770,str(self.first+self.pages-1),9,"Semi",g.teal,True)
        g.link("unity-deaths",g.L,750,g.CW,31)
        self.finish(g)
        for island in self.islands:self.island(g,island)
        self.unity(g)

    def island(self,g,node):
        group=self.groups[node];rule=self.rules[node]
        seq=self.islands.index(node)+1
        self.header(g,"island"+str(node),self.names[node],f"Остров {seq}  /  "+("Портал времени" if node<20003 else "Портал испытаний"),1)
        stages=sorted((v for v in self.stages.values() if v["exercise_id"]==node),key=lambda v:v["stage_level"])
        assert [s["stage_level"] for s in stages]==list(range(1,103))
        days=", ".join(v for v,active in zip(("пн","вт","ср","чт","пт","сб","вс"),rule["days"]) if active)
        g.txt(g.L,96,f"Остров {node}   ·   102 ступени   ·   {days}   ·   Попыток в день — {rule['daily_limit']}",9.4,"Semi",g.teal)
        g.para(g.L,118,"Каждая строка даёт одно точное место. Пометка «Б» означает совпадение номера позиции с boss_position в этой волне. Интервалы в столбце «Ступени» включают оба края. Диапазоны уровня и звёзд относятся только к указанным размещениям.",g.CW,9,13)
        g.para(g.L,164,f"Ступеням 1, 51 и 102 соответствуют ID боёв {stages[0]['id']}, {stages[50]['id']} и {stages[-1]['id']}. Номер ступени взят из stage_level.",g.CW,8.8,12)
        headers=[(5,"Боец и ID"),(179,"Волна"),(217,"Слот"),(247,"Босс"),(280,"Ступени"),(389,"Уровень"),(457,"Звёзды")]
        g.box(g.L,190,g.CW,19,g.teal)
        for x,word in headers:g.txt(g.L+x,203,word,8.6,"Semi",g.paper)
        sorted_keys=sorted(group,key=lambda k:(g.title(self.units[k[0]]).casefold(),k[1:]))
        step=min(22,555/len(sorted_keys));prev=None
        for n,key in enumerate(sorted_keys):
            uid,wave,slot,boss=key;rows=group[key];y=211+n*step;baseline=y+min(14,step*.7)
            if not n%2:g.box(g.L,y,g.CW,step,"#EFF5F2")
            if uid != prev:
                g.c.bookmarkHorizontalAbsolute(f"occ{node}-{uid}",g.H-y+2)
                name=f"{g.title(self.units[uid])} · {uid}"
                size=9
                while g.width(name,"Semi",size)>165:size-=.2
                g.txt(g.L+5,baseline,name,size,"Semi",g.ink)
                g.link("u"+str(uid),g.L,y,173,step)
            else:
                g.txt(g.L+5,baseline,str(uid),8,"Regular",g.mute)
            prev=uid
            tiers=ranges(t[0] for t in rows)
            assert g.width(tiers,"Regular",8.4)<107,(uid,tiers)
            for x,word in [(190,str(wave)),(225,str(slot)),(254,"Б" if boss else "·"),(280,tiers),(389,bounds(t[1] for t in rows)),(466,bounds(t[2] for t in rows))]:
                g.txt(g.L+x,baseline,word,8.4,"Regular",g.ink)
        g.txt(g.L,784,"Составы взяты из special_stages и special_battles. Таблица exercises задаёт календарь и лимит.",8.1,"Regular",g.mute)
        self.finish(g)

    def unity(self,g):
        self.header(g,"unity-deaths","Способности при гибели бойца","Приложение Г  /  Механика Unity v8",0)
        g.para(g.L,98,"В версии 8 порта событие смерти запускает 13 назначений навыков у 12 героев и одного титана. Нажатие на строку открывает описание и коэффициенты роста из таблиц клиента.",g.CW,9.6,14)
        g.box(g.L,141,g.CW,20,"#574487")
        g.txt(g.L+6,155,"ID",8.8,"Semi",g.paper);g.txt(g.L+50,155,"Навык и владелец",8.8,"Semi",g.paper);g.txt(g.L+254,155,"Применение в Unity",8.8,"Semi",g.paper)
        for i,(sid,descr) in enumerate(self.death_skills.items()):
            uid=sid//10;y=163+i*32
            if not i%2:g.box(g.L,y,g.CW,32,"#F4F1F8")
            g.txt(g.L+6,y+18,str(sid),9,"Semi","#574487")
            g.txt(g.L+50,y+12,g.loc[f"skill.{sid}.name"].strip(),9,"Semi",g.ink)
            g.txt(g.L+50,y+25,g.title(self.units[uid]),8.2,"Regular",g.mute)
            lines=g.lines(descr,g.CW-259,"Regular",8.5);assert len(lines)<=2
            for j,ln in enumerate(lines):g.txt(g.L+254,y+(12 if len(lines)>1 else 18)+11*j,ln,8.5)
            g.link("death-skill"+str(sid),g.L,y,g.CW,32)
        g.txt(g.L,608,"Правила исходных таблиц",12,"Bold")
        g.para(g.L,628,"Русские описания задают событие и получателей. В skills заданы тип урона, база, атрибут и множитель. В skill_slots заданы рост и ранг открытия. Для №6524 порог казни равен 30%. Для №6554 максимум составляет пять срабатываний за бой.",g.CW,9,13)
        g.txt(g.L,687,"Порядок обработки в Unity",12,"Bold")
        g.para(g.L,707,"Мощность фиксируется перед смертельным ударом. Вторичные смерти обрабатываются на том же такте. У №6934 энергия +500 следует из интерпретации неназванного аргумента. В исходном клиенте это число отдельно не измерялось. В Windows-бою на этапе 107 «Последнее слово» нанесло по 4 711 урона троим, «Нейробаланс» восстановил 6 010 здоровья Ворону.",g.CW,9,13)
        g.txt(g.L,783,"Периодические эффекты · база, рост и длительность",8.6,"Semi",g.teal)
        g.txt(g.R,783,str(g.periodic.first),8.6,"Semi",g.teal,True)
        g.link("periodic-index",g.L,769,g.CW,22)
        self.finish(g)
