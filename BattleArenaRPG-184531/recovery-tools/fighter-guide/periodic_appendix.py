"""Draw the published periodic status tables and links to every selected fighter skill."""
from math import ceil
import csv
import json


class PeriodicAppendix:
    page_size = 34
    core = (72, 222, 5013, 5072)
    routes = {"inactive_active":"выкл.", "inactive_type_5":"выкл.", "manual":"ручн.", "automatic":"авто", "basic":"база"}

    def __init__(self, project, first):
        src = project / "Assets/BattleArena/Combat/Source~"
        full = json.loads((src/"periodic-buffs-by-assignment.json").read_bytes())
        four = json.loads((src/"periodic-buffs.json").read_bytes())
        self.rows = sorted(full["assignments"], key=lambda row:(row["skill_id"],row["unit_id"],row["slot_1based"]))
        self.by_key = {(row["unit_id"],row["skill_id"]):row for row in self.rows}
        self.buffs = {row["id"]:row for row in full["buffs"]}
        self.four = {item["skill_id"]:item["buff_id"] for item in four["selection"]}
        with (src / "periodic-applications.tsv").open(encoding="utf-8-sig", newline="") as f:
            applications = list(csv.DictReader(f, delimiter="\t"))
        self.playable = sorted((r for r in applications if r["classification"] in
                                {"impact_then_periodic", "periodic_only"}), key=lambda r:int(r["skill_id"]))
        self.active_keys = {(int(r["unit_id"]), int(r["skill_id"])) for r in self.playable}
        assert len(applications) == len(self.rows) and len(self.active_keys) == 12
        assert sum(r["classification"] == "impact_then_periodic" for r in self.playable) == 5
        assert sum(r["v8_route"] == "inactive_active" for r in self.playable) == 7
        self.first=first
        self.pages=1+ceil(len(self.rows)/self.page_size)
        assert full["rules_version"]==8 and set(self.four)==set(self.core)
        full_defs = {b["id"]:b for b in four["rows"]}
        for bid in self.four.values():
            assert all(self.buffs[bid][k]==full_defs[bid][k] for k in ("name","time","HEALTH_SUPPLY","HEALTH_SUPPLY.a"))
        assert all(b["HEALTH_SUPPLY.a"]==0 for b in self.buffs.values())
        self.destinations = {}

    @staticmethod
    def shown(g,num):
        return g.fmt(num).replace("-","−") if num is not None else "—"

    @staticmethod
    def growth(row):
        direct=[v for v in row["growths"] if v["field"]=="HEALTH_SUPPLY"]
        return direct[0]["value"] if row["buff_id"] and len(direct)==1 else None

    def mark_card(self,g,uid,sid,top):
        if (uid,sid) not in self.by_key: return
        key=f"periodic-skill-{uid}-{sid}"
        g.c.bookmarkHorizontalAbsolute(key,g.H-top+3)
        self.destinations[uid,sid]=g.c.getPageNumber()
        g.link(f"periodic-row-{uid}-{sid}",g.R-86,top+4,86,18)

    def footer(self,g):
        g.line(g.L,805,g.R)
        g.txt(g.L,821,"К таблице эффектов",8,"Semi",g.teal);g.link("periodic-index",g.L,807,94,19)
        g.txt(g.L+106,821,"К содержанию",8,"Semi",g.teal);g.link("front",g.L+101,807,82,19)
        g.txt(g.W/2,821,"Battle Arena  /  184531",7.9,"Regular",g.mute)
        g.txt(g.R,821,f"{g.c.getPageNumber()}   /   {g.total}",8,"Semi",g.ink,True);g.c.showPage()

    def heading(self,g,key,title,level):
        g.c.bookmarkPage(key);g.c.addOutlineEntry(title,key,level=level,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold",g.ink)
        g.txt(g.R,28,"Приложение Д  /  Периодические эффекты",8.4,"Semi",g.teal,True)
        g.line(g.L,37,g.R);g.txt(g.L,72,title,21,"Bold")

    def draw(self,g):
        assert set(self.destinations)==set(self.by_key)
        self.heading(g,"periodic-index","Периодические эффекты",0)
        g.para(g.L,97,"В Unity v9 периодический урон действует у 12 назначений. Семь автоматических навыков стали доступны в бою, ещё пять получили эффект при прежнем способе применения. Нажмите строку, чтобы открыть карточку.",g.CW,9.4,13)
        labels=[(5,"Навык и ID"),(196,"Эфф. ID"),(249,"База"),(292,"Рост"),(338,"Сек."),(377,"Начало"),(470,"Стр.")]
        g.box(g.L,142,g.CW,21,g.teal)
        for x,word in labels:g.txt(g.L+x,157,word,8.7,"Semi",g.paper)
        for i,application in enumerate(self.playable):
            sid,uid,bid = (int(application[k]) for k in ("skill_id","unit_id","buff_id"))
            r=self.by_key[uid,sid]; b=self.buffs[bid]; y=165+i*19
            assert bid == r["buff_id"]
            if i%2==0:g.box(g.L,y,g.CW,19,"#EEF4F2")
            name=f"{sid}  {application['skill_name']}"
            size=8.8 if g.width(name,"Semi",8.8)<188 else 7.9
            assert g.width(name,"Semi",size)<189, name
            g.txt(g.L+5,y+13,name,size,"Semi")
            onset="удар + эффект" if application["classification"]=="impact_then_periodic" else "эффект"
            for x,word in [(196,str(bid)),(249,self.shown(g,b["HEALTH_SUPPLY"])),(292,self.shown(g,self.growth(r))),(338,self.shown(g,b["time"])),(377,onset),(470,str(self.destinations[uid,sid]))]:
                g.txt(g.L+x,y+13,word,8.65,"Semi" if x==470 else "Regular",g.teal if x==470 else g.ink)
            g.link(f"periodic-skill-{uid}-{sid}",g.L,y,g.CW,19)
        g.txt(g.L,419,"Как читать числа",12.6,"Bold")
        g.para(g.L,439,"База взята из buffs.HEALTH_SUPPLY, рост — из skill_slots.growths для того же поля, длительность — из buffs.time. У пяти навыков эффекту предшествует прямой удар со своим уроном. Остальные семь накладывают только постепенный эффект.",g.CW,9.1,13)
        g.txt(g.L,500,"Таймер в Unity",12.6,"Bold")
        g.para(g.L,521,"Первое списание HP происходит через 30 тактов (1 с) после попадания, следующие — каждую секунду до конца эффекта включительно. Повтор того же эффекта от того же бойца обновляет длительность и силу, сохраняя ближайшее списание. Другие источники действуют независимо. Это правила переноса. В гостевой веб-версии интервал и повторное наложение в бою пока не измерены.",g.CW,9.1,13)
        g.txt(g.L,606,"Назначения и ссылки на карточки",12.6,"Bold")
        absent=sum(not r["buff_id"] for r in self.rows);inactive=[r for r in self.rows if r["in_v8_inactive_114"]]
        g.para(g.L,625,f"Полная выборка — {len(self.rows)} назначений. У {len(self.rows)-absent} есть ссылка на один из {len(self.buffs)} эффектов, у {absent} ссылка отсутствует. Среди {len(inactive)} отключённых в v8 назначений прямая связь есть у 92 с 91 уникальным эффектом.",g.CW,9.1,13)
        for i in range(self.pages-1):
            chunk=self.rows[i*self.page_size:(i+1)*self.page_size]
            x=g.L+(i%3)*171;y=686+(i//3)*26
            text=f"{chunk[0]['skill_id']}–{chunk[-1]['skill_id']}  ·  стр. {self.first+1+i}"
            g.txt(x,y,text,9,"Semi",g.teal);g.link(f"periodic-list-{i}",x,y-13,163,19)
        g.para(g.L,757,"Источники — periodic-buffs-by-assignment.json, periodic-buff-rows.json.gz и periodic-applications.tsv. На страницах 905–909 отметка v9 ведёт к той же карточке, что и номер страницы.",g.CW,8.3,11,"Regular",g.mute)
        self.footer(g)
        for i in range(self.pages-1):self.table(g,i)

    def table(self,g,ix):
        chunk=self.rows[ix*self.page_size:(ix+1)*self.page_size]
        self.heading(g,f"periodic-list-{ix}",f"Назначения навыков {chunk[0]['skill_id']}–{chunk[-1]['skill_id']}",1)
        g.para(g.L,97,"База и время относятся к строке buffs. Рост указан только при прямой ссылке на эффект и единственном приросте поля HEALTH_SUPPLY. Прочерк означает отсутствие такой связи или значения. Столбец v8 хранит прежний маршрут. «Да» в v9 означает проверенный постепенный эффект.",g.CW,9,13)
        cols=[(4,"Навык и ID"),(165,"Боец ID"),(214,"Эфф. ID"),(264,"База"),(312,"Рост"),(361,"Время, с"),(411,"v8"),(444,"v9"),(473,"Стр.")]
        g.box(g.L,146,g.CW,20,g.teal)
        for x,word in cols:g.txt(g.L+x,160,word,8.5,"Semi",g.paper)
        for n,r in enumerate(chunk):
            uid,sid,bid=r["unit_id"],r["skill_id"],r["buff_id"];b=self.buffs.get(bid,{})
            y=168+n*17.6
            if n%2==0:g.box(g.L,y,g.CW,17.6,"#EEF4F2")
            g.c.bookmarkHorizontalAbsolute(f"periodic-row-{uid}-{sid}",g.H-y+2)
            nm=f"{sid}  "+g.skillname(g.skills[sid],g.appendix.units[uid])
            size=8.35
            if g.width(nm,"Semi",size)>153:size=7.5
            lines=g.lines(nm,153,"Semi",size)
            assert len(lines)<=2,nm
            for k,word in enumerate(lines):g.txt(g.L+4,y+(7.8 if len(lines)>1 else 12)+k*8.2,word,size,"Semi",g.ink)
            for x,word in [(165,str(uid)),(214,str(bid) if bid else "—"),(264,self.shown(g,b.get("HEALTH_SUPPLY"))),(312,self.shown(g,self.growth(r))),(361,self.shown(g,b.get("time"))),(411,self.routes[r["v8_route"]]),(444,"да" if (uid,sid) in self.active_keys else "—"),(473,str(self.destinations[uid,sid]))]:
                g.txt(g.L+x,y+12,word,8.5,"Semi" if x==473 else "Regular",g.teal if x==473 else g.ink)
            g.link(f"periodic-skill-{uid}-{sid}",g.L,y,g.CW,17.6)
        g.txt(g.L,782,"Единица времени — секунда. Длительность 999 и нулевая база переданы буквально из полей time и HEALTH_SUPPLY.",8.1,"Regular",g.mute)
        self.footer(g)
