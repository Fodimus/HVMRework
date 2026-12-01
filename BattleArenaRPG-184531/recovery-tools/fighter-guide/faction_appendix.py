"""Two independently trained branches of ten published faction auras."""
from dataclasses import dataclass
import csv


@dataclass(frozen=True)
class Branch:
    field: str
    base: float
    step: float

    def at(self, level):
        return self.base + self.step * (level - 1)


class FactionAppendix:
    pages = 3
    groups = (
        ("faction-magic", "Магическая сила и сопротивление", (85, 196, 515, 5095)),
        ("faction-physical", "Физическая атака и защита", (565, 5045, 5055, 5065)),
        ("faction-attributes", "Интеллект и ловкость", (5165, 5264)),
    )
    tags = {"ordu":"Орда","unholy":"Нечисть","light":"Силы света","robot":"Роботы","sea_guards":"Морские стражи"}
    attrs = {"MAGIC_RESISTANCE":"Сопротивление магии","MAGIC_STRENGTH":"Магическая сила",
             "PHYSICAL_DAMAGE":"Физическая атака","PHYSICAL_ARMOR":"Броня","PHYSICAL_ARMOR_PENETRATION":"Пробитие брони",
             "INTELLIGENCE":"Интеллект","AGILITY":"Ловкость"}
    ink = "#335B78"
    pale = "#EDF3F7"

    def __init__(self, slots, skills, loc, labels, project):
        self.folder=project/"Docs/Наблюдения/Навыки"
        self.sections={sid:key for key,_,ids in self.groups for sid in ids}
        self.rows={}
        for uid,assigned in slots.items():
            for slot,assignment in enumerate(assigned,1):
                sid=assignment["skill_id"]
                if sid not in self.sections:continue
                skill=skills[sid]
                assert sid not in self.rows and skill["active_type"]==3 and skill["aura_coeff"]==.5
                growth=assignment["growths"]
                assert len(growth)==2 and all(g["mul"]==1 and g["descr_type"] in labels for g in growth)
                assert skill["aura_tag"] in growth[0]["descr_type"] and any(s in growth[1]["descr_type"] for s in ("other","orher"))
                assert growth[0]["field"]=="base_value" and growth[1]["field"] in ("script_arg1","script_arg6")
                other_base=skill["script_args"][int(growth[1]["field"].removeprefix("script_arg"))-1]
                self.rows[sid]=(uid,loc[f"hero.{uid}.name"],loc[f"skill.{sid}.name"],slot,assignment["unlock"],
                    assignment["init_level"],self.tags[skill["aura_tag"]],self.attrs[skill["passive_attr"]],
                    Branch("base_value",skill["base_value"],growth[0]["value"]),
                    Branch(growth[1]["field"],other_base,growth[1]["value"]))
        assert set(self.rows)==set(self.sections)

    def card(self,g,sid,y):
        uid,hero,name,slot,rank,level,tag,attribute,main,other=self.rows[sid]
        g.photo(g.image_for(g.appendix.units[uid]),g.L,y,44)
        x=g.L+56
        g.txt(x,y+12,hero+" · "+name,12.1,"Bold",self.ink)
        g.txt(g.R,y+12,f"№{sid} →",8.7,"Semi",self.ink,True)
        g.link("faction-skill-"+str(sid),g.L,y-2,g.CW,48)
        g.txt(x,y+31,f"{attribute}   /   слот {slot}   /   ранг {rank}   /   начальный уровень {level}",8.9,"Semi",g.mute)
        g.box(g.L,y+54,g.CW,48,self.pale)
        for i,(recipient,branch) in enumerate(((tag,main),("Остальные союзники",other))):
            yy=y+72+i*19
            g.txt(g.L+9,yy,recipient,9.1,"Semi")
            g.txt(g.L+151,yy,f"{g.fmt(branch.base)} + {g.fmt(branch.step)} × (L − 1)",9.25)
            g.txt(g.L+352,yy,"+"+g.fmt(branch.at(level)),10.0,"Bold",self.ink,True)
            g.txt(g.R-9,yy,"+"+g.fmt(branch.at(level+1)),9.4,"Semi",self.ink,True)

    def draw(self,g):
        for index,(key,title,ids) in enumerate(self.groups):
            g.c.bookmarkPage(key);g.c.addOutlineEntry(title,key,level=0 if index==0 else 1,closed=False)
            g.txt(g.L,28,"BATTLE ARENA",9,"Bold")
            g.txt(g.R,28,"Приложение К  /  Фракционные ауры",8.4,"Semi",self.ink,True)
            g.line(g.L,37,g.R)
            g.txt(g.L,72,title,22,"Bold")
            g.txt(g.L,94,"Прибавка для своей фракции и остальных союзников  /  Unity v16",10,"Semi",self.ink)
            intros=(
                "У каждой ауры две шкалы роста. Найдите метку получателя и выберите соответствующую строку. L означает уровень навыка у владельца ауры. Последние два столбца показывают прибавку при открытии навыка и после первого улучшения.",
                "Физическая атака определяет силу удара. Броня уменьшает входящий физический урон, а пробитие снижает учитываемую броню цели. На этой странице показаны единицы соответствующих характеристик до общего расчёта урона.",
                "Базу для остальных союзников у обоих героев задаёт шестой аргумент навыка. При открытии Мерлин даёт силам света 380 интеллекта, прибавляя 912 магической силы и 38 сопротивления магии. У Медузы 130 ловкости дают морскому стражу с основной ловкостью 182 физической атаки, 10,4 брони и 52 единицы рейтинга физического крита.",
            )
            g.para(g.L,129,intros[index],g.CW,10,14.6)
            g.txt(g.L+9,203,"Кому",8.2,"Semi",g.mute)
            g.txt(g.L+151,203,"Формула бонуса",8.2,"Semi",g.mute)
            g.txt(g.L+352,203,"При открытии",8.2,"Semi",g.mute,True)
            g.txt(g.R-9,203,"Уровнем выше",8.2,"Semi",g.mute,True)
            for i,sid in enumerate(ids):self.card(g,sid,224+i*129)
            if index==1: self.arena(g)
            if index==2: self.observation(g)
            next_key,next_title,_=self.groups[(index+1)%self.pages]
            g.txt(g.R,783,next_title+" →",9.2,"Semi",self.ink,True)
            g.link(next_key,g.R-260,765,260,28)
            g.end(1)

    def arena(self,g):
        trace=self.folder.parent/"Арена/фракционные-ауры-v16.tsv"
        if not trace.exists():return
        with trace.open(encoding="utf-8-sig",newline="") as f:
            r=next(r for r in csv.DictReader(f,delimiter="\t") if r["tick"]=="48" and r["attacker"]=="504" and r["target"]=="1" and r["critical"]=="0")
        assert (r["attack_aura"],r["armor_aura"])==("304","73")
        g.txt(g.L,735,"Влад против Грома на арене Windows",10.6,"Bold",self.ink)
        g.para(g.L,753,f"На такте 48 удар №5041 снял {r['hp_lost']} HP. В повторных расчётах того же удара без «Когтей скверны» потеря составила {r['hp_without_5045']} HP, без «Силового поля» — {r['hp_without_565']} HP.",g.CW,9.0,12.3)

    def observation(self,g):
        g.txt(g.L,490,"Силовое поле Чемпиона",13,"Bold")
        g.para(g.L,515,"На уровне 61 робот получает 170 брони, другой союзник — 73. В строке ауры указан также коэффициент 0,5. Две самостоятельные шкалы роста задают точную прибавку для каждой группы.",g.CW,10,14.5)
        trace=self.folder/"faction-stage112.tsv"
        if not trace.exists():return
        with trace.open(encoding="utf-8-sig",newline="") as f:rows=list(csv.DictReader(f,delimiter="\t"))
        human=next(r for r in rows if r["attacker"]=="101" and r["target"]=="1" and r["critical"]=="False" and r["armor_bonus"]=="73" and r["damage"]=="119")
        robot=next(r for r in rows if r["attacker"]=="103" and r["target"]=="14" and r["critical"]=="True" and r["armor_bonus"]=="170" and r["damage"]=="208")
        for hit in (human,robot):
            assert float(hit["damage_without_bonus"])>float(hit["damage"])>0 and abs(float(hit["hp_before"])-float(hit["hp_after"])-float(hit["damage"]))<.02
        width=(g.CW-15)/2; h=width*9/16; y=576
        frame=self.folder/"faction-champion-skill.png"
        fight=self.folder/"faction-stage112-hit.png"
        g.c.drawImage(str(frame),g.L,g.H-y-h,width,h)
        g.c.drawImage(str(fight),g.L+width+15,g.H-y-h,width,h)
        g.para(g.L,y+h+15,f"Две строки брони в карточке Чемпиона. На такте {human['tick']} у Грома было +73 брони. Удар Бойца снял {human['damage']} HP при расчётных {human['damage_without_bonus']} HP без ауры.",width,8.7,12.1)
        bottom=g.para(g.L+width+15,y+h+15,
                f"Этап 112, такт {robot['tick']}. Вспышка попала критическим ударом по Разрушителю. С бонусом +170 брони он потерял {robot['damage']} HP. Расчёт без ауры дал {robot['damage_without_bonus']} HP.",width,8.7,12.1)
        assert bottom<779
