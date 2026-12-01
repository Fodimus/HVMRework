"""Published single-branch ally auras supported by Unity v17."""
from dataclasses import dataclass
import csv


@dataclass(frozen=True)
class Effect:
    unit: int
    owner: str
    name: str
    attribute: str
    tag: str
    slot: int
    rank: int
    level: int
    base: float
    step: float

    def at(self,level):
        return self.base+self.step*(level-1)


class AlliedAppendix:
    groups=(
        ("allied-magic","Магическая сила и пробивание",(354,394,1000034,5224,6414)),
        ("allied-primary","Атака и основные атрибуты",(334,50334,5854,6494,5874,5904,6024)),
        ("allied-limited","Бонус по метке союзника",(345,6454,6694)),
        ("allied-titans","Ауры четырнадцати титанов",(60013,60053,60063,60093,60103,60143,60193,60223,60233,60243,60253,60343,60363,60373)),
    )
    pages=len(groups)
    labels={"AGILITY":"Ловкость","INTELLIGENCE":"Интеллект","MAGIC_STRENGTH":"Магическая сила",
            "MAGIC_RESISTANCE":"Сопротивление магии","IGNORE_MAGIC_RESISTANCE":"Пробивание магии",
            "PHYSICAL_ARMOR":"Броня","PHYSICAL_ARMOR_PENETRATION":"Пробитие брони","PHYSICAL_DAMAGE":"Физическая атака"}
    tag_names={"":"все союзники","hunter":"Охотники","light":"Силы света"}
    ink="#594979"
    pale="#F2EFF7"

    def __init__(self,slots,skills,loc,extra,growth_labels,project):
        self.folder=project/"Docs/Наблюдения/Навыки"
        self.sections={sid:key for key,_,ids in self.groups for sid in ids}
        self.rows={}
        for uid,group in slots.items():
            for i,assignment in enumerate(group,1):
                sid=assignment["skill_id"]
                if sid not in self.sections:continue
                s=skills[sid]
                gr,=assignment["growths"]
                assert gr["field"]=="base_value" and gr["mul"]==1 and gr["descr_type"] in growth_labels
                tag=s["aura_tag"]
                assert s["active_type"]==3 and not s.get("buff_id") and tag in self.tag_names and s["aura_coeff"]==(0 if tag else 1)
                assert s["passive_attr"]==s["plus_attr"] and s["passive_attr"] in self.labels
                name=loc[f"skill.{sid}.name"]
                descr=loc[f"skill.{sid}.descr"]
                assert "союзник" in descr or sid==345 and "охотник" in descr
                if sid in (394,1000034): assert s["target_camp"]==s["affected_camp"]==-1 and "союзников" in descr and gr["descr_type"]=="increase_every_ally_magic_power"
                assert sid not in self.rows
                self.rows[sid]=Effect(uid,loc.get(f"hero.{uid}.name") or extra[str(uid)],name,s["passive_attr"],tag,
                    i,assignment["unlock"],assignment["init_level"],s["base_value"],gr["value"])
        assert set(self.rows)==set(self.sections) and sum(not e.tag for e in self.rows.values())==26

    def header(self,g,key,title,n):
        g.c.bookmarkPage(key);g.c.addOutlineEntry(title,key,level=0 if n==0 else 1,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold");g.txt(g.R,28,"Приложение Л  /  Союзные ауры",8.4,"Semi",self.ink,True)
        g.line(g.L,37,g.R);g.txt(g.L,72,title,22,"Bold")
        g.txt(g.L,94,"Бонусы действующего отряда  /  правила Unity v17",10,"Semi",self.ink)

    def table(self,g,ids,top,height,tagged=False):
        for x,t,align in [(g.L+4,"Боец и навык",0),(g.L+213,"Характеристика",0),(g.R-146,"База",1),(g.R-100,"Шаг",1),(g.R-52,"Старт",1),(g.R-5,"Затем",1)]:
            g.txt(x,top,t,8.1,"Semi",g.mute,align)
        for i,sid in enumerate(ids):
            y=top+9+i*height;r=self.rows[sid]
            if i%2==0:g.box(g.L,y,g.CW,height,self.pale)
            size=min(height-6,38)
            g.photo(g.image_for(g.appendix.units[r.unit]),g.L+3,y+3,size)
            x=g.L+size+11
            g.txt(x,y+13,r.owner,9.7,"Bold",self.ink)
            g.txt(x,y+26,f"№{sid} · {r.name}",8.45)
            attr=self.labels[r.attribute]
            g.txt(g.L+213,y+15,attr,8.7,"Semi")
            if tagged:g.txt(g.L+213,y+29,self.tag_names[r.tag],8.2,"Semi",self.ink)
            for xx,num in ((g.R-146,r.base),(g.R-100,r.step),(g.R-52,r.at(r.level)),(g.R-5,r.at(r.level+1))):
                g.txt(xx,y+21,g.fmt(num),9.1,"Semi",self.ink if xx>=g.R-52 else g.ink,True)
            g.link("allied-skill-"+str(sid),g.L,y,g.CW,height)
        return top+9+len(ids)*height

    def draw(self,g):
        for index,(key,title,ids) in enumerate(self.groups):
            self.header(g,key,title,index)
            intro=(
                "Каждый из пяти навыков открывается на ранге 7 с уровня 41 и действует на всех союзников. Для каждого уровня после первого к базе добавляется один шаг. «Старт» и «Затем» показывают бонус на уровнях 41 и 42.",
                "Все семь навыков действуют на союзников. Четвёртый слот открывается на ранге 7 с уровня 41. В таблице приведены база, прибавка за уровень и итог на уровнях 41 и 42. Охотница за черепами относится к противникам и усиливает свою сторону.",
                "Три навыка требуют у получателя определённую метку. Союзникам с другой меткой эти ауры дают нулевую прибавку. В таблице показано, сколько получает подходящий союзник при открытии навыка и на следующем уровне.",
                "Все четырнадцать аур занимают третий слот, открываются на ранге 3 с уровня 1 и помогают союзникам титана. «Старт» и «Затем» означают уровни навыка 1 и 2. Каждый шаг прибавляется в единицах характеристики.",
            )
            g.para(g.L,130,intro[index],g.CW,10,14.5)
            bottom=self.table(g,ids,197,(48,51,65,34)[index],index==2)
            self.note(g,index,bottom)
            nk,nt,_=self.groups[(index+1)%self.pages]
            g.txt(g.R,783,nt+" →",9,"Semi",self.ink,True);g.link(nk,g.R-235,767,235,25);g.end(1)

    def note(self,g,index,y):
        if index==0:
            g.txt(g.L,y+29,"Кого усиливают Алхимик и Герда",12,"Bold")
            g.para(g.L,y+49,"У №394 и №1000034 поля стороны равны −1. Русские описания и подпись роста прямо указывают на союзников. В Unity обе ауры повышают магическую силу своей стороны на 246 при открытии.",g.CW,9.6,13.6)
            self.campaign(g,y+101)
        if index==1:
            g.txt(g.L,y+33,"Как читать основные атрибуты",12,"Bold")
            g.para(g.L,y+57,"«Багровый пакт» даёт каждому союзнику 210 интеллекта при открытии. В модели Unity это также 504 магической силы и 21 сопротивления магии. Союзнику с основным интеллектом прибавляется ещё 210 физической атаки.",g.CW,9.8,14.4)
            self.network(g,y+132)
        if index==2:
            g.txt(g.L,y+34,"Охотники и силы света",12.5,"Bold")
            g.para(g.L,y+58,"«Плазменный щит» открывается на ранге 12 с уровня 61 и прибавляет охотникам 304 брони. «Аура защитника» и «Вдохновение музы» открываются на ранге 7 с уровня 41. Первая даёт силам света 410 магической силы. Вторая даёт охотникам 4 003 магической силы. Опубликованная база равна 3, а каждый уровень прибавляет 100.",g.CW,9.8,14.2)
            self.projectile(g,y+135)
        if index==3:
            g.txt(g.L,y+26,"Точная дробь Протектора",11.7,"Bold")
            g.para(g.L,y+46,"У навыка №60253 исходная база 0,00125, шаг роста +5. Поэтому на уровне 2 «Стальной страж» даёт 5,00125 единицы сопротивления магии. В подписи роста указано сопротивление магии без знака процента.",g.CW,9.5,13.6)

    @staticmethod
    def read(path):
        if not path.exists():return []
        with path.open(encoding="utf-8-sig",newline="") as fp:return list(csv.DictReader(fp,delimiter="\t"))

    def campaign_hit(self,sid):
        r=next((r for r in self.read(self.folder/"alliance-stage112.tsv") if int(r["skill"])==sid),None)
        if not r:return None
        assert float(r["damage"])>max(float(r["damage_without_penetration_aura"]),float(r["damage_without_magic_auras"]))
        assert abs(float(r["hp_before"])-float(r["hp_after"])-float(r["damage"]))<.02 and abs(float(r["penetration_aura"])-33.6)<.01
        return r

    def campaign(self,g,y):
        hit=self.campaign_hit(5163)
        if not hit:return
        assert int(hit["magic_aura"])==656
        w=(g.CW-15)/2;h=w*9/16
        g.txt(g.L,y,"Лилия и Мерлин на этапе 112",12,"Bold")
        for i,name in enumerate(("alliance-lily-skill.png","alliance-merlin-hit.png")):
            g.c.drawImage(str(self.folder/name),g.L+i*(w+15),g.H-y-12-h,w,h)
        b=y+12+h+14
        g.para(g.L,b,"За 17 000 золота и одно очко Лилия повысила «Успокаивающий дурман» с 41 до 42. Пробивание магии союзников выросло с 32,8 до 33,6.",w,8.8,12.3)
        end=g.para(g.L+w+15,b,f"Мерлин получил +656 магической силы. На такте {hit['tick']} его луч снял у Минотавра {hit['damage']} HP. Расчёт без прибавки пробивания дал {hit['damage_without_penetration_aura']} HP, без обеих аур магической силы — {hit['damage_without_magic_auras']} HP.",w,8.8,12.3)
        assert end<781

    def projectile(self,g,y):
        hit=self.campaign_hit(5472)
        if not hit:return
        assert int(hit["magic_aura"])==246 and 0<int(hit["launch_tick"])<=int(hit["tick"])
        g.txt(g.L,y,"Жрец вуду и «Голодный дух»",12,"Bold")
        w=248;h=w*9/16
        g.c.drawImage(str(self.folder/"alliance-voodoo-hit.png"),g.L,g.H-y-12-h,w,h)
        x=g.L+w+15
        body=f"На этапе 112 Жрец вуду получил 246 магической силы от Алхимика и 33,6 пробивания от Лилии. Снаряд №5472 выпущен на такте {hit['launch_tick']}. На такте {hit['tick']} он снял у Минотавра {hit['damage']} HP. Без прибавки пробивания расчёт дал {hit['damage_without_penetration_aura']} HP, без ауры магической силы — {hit['damage_without_magic_auras']} HP."
        g.para(x,y+27,body,g.CW-w-15,9.7,14.2)

    def network(self,g,y):
        rows=self.read(self.folder.parent/"Арена/магические-ауры-v17.tsv")
        if not rows:return
        examples=[r for r in rows if r["rules"]=="17" and r["hp_without_354"] and r["hp_without_394"]
                  and float(r["hp_lost"])>float(r["hp_without_354"])>0 and float(r["hp_lost"])>float(r["hp_without_394"])>0]
        r=next(r for r in examples if r["attacker"]=="35" and r["target"]=="1" and r["skill"]=="352" and r["attacker_seat"]=="0" and r["critical"]=="0")
        g.txt(g.L,y,"Один и тот же удар на сетевой арене",11.8,"Bold",self.ink)
        body=f"На такте {r['tick']} Лилия сняла у Грома {r['hp_lost']} HP навыком №{r['skill']}. В повторе без ауры Лилии удар снял {r['hp_without_354']} HP, без ауры Алхимика — {r['hp_without_394']} HP, без «Пневматического щита» — {r['hp_without_6414']} HP. Каждый раз отключали одну ауру с обеих сторон в повторе того же матча."
        end=g.para(g.L,y+21,body,g.CW,9.4,13.5)
        assert end<779
