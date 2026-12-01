"""Fourth-slot pet faction auras, read from the published unit, slot and skill tables."""
import csv


class TaggedPetAppendix:
    groups = (
        ("pets-v19-physical", "Ауры физической атаки", "PHYSICAL_DAMAGE",
         (51094,51114,51214,51244,51264,51324,51354,51434,51574,51614,51634), 2, 5132, "pet-cat-aura"),
        ("pets-v19-magic", "Ауры магической силы", "MAGIC_STRENGTH",
         (51124,51194,51344,51364,51384,51424,51464,51484,51564), 4, 5134, "pet-fly-aura"),
    )
    defense_key="pets-v20-defense"
    defenses=(
        ("Броня", "PHYSICAL_ARMOR", (51154,51234)),
        ("Сопротивление магии", "MAGIC_RESISTANCE", (51134,51164,51254,51284,51334,51454,51584,51664)),
    )
    pages = len(groups)+1
    tags={"robot":"Роботы","elf":"Эльфы","hunter":"Охотники","ordu":"Орда","unholy":"Нечисть",
          "sea_guards":"Морские стражи","light":"Силы света","beast":"Звери","fly":"Полет","dwarf":"Гномы"}
    ink="#31604B"

    def __init__(self, slots, skills, loc, extra, project):
        self.folder=project/"Docs/Наблюдения/Питомцы"
        sets=[(key,attribute,ids) for key,_,attribute,ids,*_ in self.groups]
        sets.extend((self.defense_key,attribute,ids) for _,attribute,ids in self.defenses)
        self.sections={sid:key for key,_,ids in sets for sid in ids}
        self.hero_links={hero:key for key,_,_,_,hero,_,_ in self.groups}
        self.hero_links.update({14:self.defense_key,42:self.defense_key})
        self.rows={}
        for key,attribute,ids in sets:
            for sid in ids:
                uid=sid//10
                assignment=slots[uid][3]
                skill=skills[sid]
                assert (assignment["skill_id"],assignment["unlock"],assignment["init_level"])==(sid,7,41)
                assert skill["active_type"]==3 and skill["affected_camp"]==skill["target_camp"]==1
                assert skill["passive_attr"]==attribute and skill["plus_attr"] in ("QUICKNESS","SPIRIT","INGENUITY")
                growth,=assignment["growths"]
                assert growth["field"]=="base_value" and growth["value"]>0 and growth["mul"]==1
                if sid==51564:
                    assert growth["descr_type"]=="increase_magic_crit"
                target=self.tags[skill["aura_tag"]]
                assert target.lower() in loc[f"skill.{sid}.descr"].lower()
                name=loc.get(f"hero.{uid}.name") or extra[str(uid)]
                self.rows[sid]=(name,loc[f"skill.{sid}.name"].strip(),target,skill["base_value"],
                    growth["value"],skill["plus_attr"],skill["plus_mul"])

    @staticmethod
    def read_tsv(path):
        with path.open(encoding="utf-8-sig",newline="") as f:
            return list(csv.DictReader(f,delimiter="\t"))

    def table_row(self,g,sid,y,index,height=30):
        owner,name,tag,base,step,stat,mul=self.rows[sid]
        if index%2==0:g.box(g.L,y,g.CW,height,"#EDF3EF")
        g.photo(g.image_for(g.appendix.units[sid//10]),g.L+2,y+2,24)
        g.txt(g.L+32,y+12,owner,9.3,"Bold",self.ink)
        g.txt(g.L+32,y+24,f"№{sid} · {name}",8.35)
        g.txt(g.L+202,y+18,tag,9)
        g.txt(g.L+293,y+18,g.fmt(base),9,"Semi")
        g.txt(g.L+330,y+18,g.fmt(step),9,"Semi")
        g.txt(g.L+371,y+18,f"{g.fmt(mul)} × {stat}",9)
        g.link(f"pet-aura-{sid}",g.L,y,g.CW,height)

    def draw_defense(self,g):
        g.running(4)
        g.c.bookmarkPage(self.defense_key)
        g.c.addOutlineEntry("Защитные ауры питомцев",self.defense_key,level=1,closed=False)
        g.txt(g.L,68,"ПИТОМЦЫ   /   ФРАКЦИОННЫЕ АУРЫ   /   V20",9.3,"Bold",self.ink)
        g.txt(g.L,101,"Защитные ауры питомцев",26,"Bold")
        g.para(g.L,127,"Четвёртый навык выбранного питомца открывается на ранге 7 с уровня 41. Броня снижает входящий физический урон, сопротивление магии — магический. Союзнику достаточно одной указанной метки.",g.CW,10.2,14.3)
        g.txt(g.L,171,"Прибавка = база + шаг × (уровень навыка − 1) + коэффициент × характеристика питомца.",9.6,"Semi",self.ink)
        for dx,label in ((5,"Питомец и способность"),(202,"Получатели"),(293,"База"),(330,"Шаг"),(371,"От характеристики питомца")):
            g.txt(g.L+dx,196,label,8.5,"Semi",g.mute)
        y=205
        for label,_,ids in self.defenses:
            g.txt(g.L+4,y+10,label,10,"Bold",self.ink)
            y+=16
            for i,sid in enumerate(ids):
                self.table_row(g,sid,y,i,27)
                y+=27
            y+=5
        y+=17
        g.txt(g.L,y,"Попадания в кампании",14,"Bold")
        for i,(stem,hero,pet) in enumerate((("pet-pixie-aura",42,5113),("pet-bowie-aura",14,5115))):
            r=next(row for row in self.read_tsv(self.folder/(stem+"-hits.tsv")) if int(row["target"])==hero)
            loss,control=map(float,(r["damage_with_pet"],r["damage_without_pet"]))
            assert loss<control and abs(float(r["hp_before"])-float(r["hp_after"])-loss)<.01
            x=g.L+i*(g.CW+14)/2
            pet_name=self.rows[pet*10+4][0]
            hero_name=g.title(g.appendix.units[hero])
            g.txt(x,y+23,f"{pet_name} и {hero_name}",10.3,"Bold",self.ink)
            g.link(f"u{hero}",x,y+9,(g.CW-14)/2,18)
            attacker=g.title(g.appendix.units[int(r["actor"])])
            g.para(x,y+40,f"Этап 55, такт {r['tick']}. Навык №{r['skill']} бойца «{attacker}» снял {g.fmt(loss)} HP. При тех же параметрах удара без ауры расчёт даёт {g.fmt(control)} HP.",(g.CW-14)/2,9.4,12.6)
            g.c.drawImage(str(self.folder/(stem+"-battle.png")),x,g.H-y-154,136,76.5)
        contacts=self.read_tsv(self.folder.parent/"Арена/защитные-ауры-питомцев-v20.tsv")
        def network_hit(pet,hero,skill):
            return next(r for r in contacts if (int(r["pet_id"]),int(r["target"]),int(r["skill"]))==(pet,hero,skill)
                        and int(r["hp_lost"])<int(r["hp_without_defender_pet"]))
        pixie=network_hit(5113,42,352)
        bowie=network_hit(5115,25,251)
        g.para(g.L,707,f"Сетевая Арена. С Пикси удар Лилии по Хранителю леса снял {pixie['hp_lost']} HP вместо {pixie['hp_without_defender_pet']}. "
               f"С Боуги Штурмовик потерял {bowie['hp_lost']} HP вместо {bowie['hp_without_defender_pet']}. Повтор обоих клиентов совпал.",
               g.CW,9.4,13,"Semi",self.ink)
        g.para(g.L,739,"Отважный летун защищает летающих союзников. У Жала подпись роста упоминает нечисть, хотя описание и метка навыка указывают на роботов. В Unity «Покровительство» защищает роботов.",g.CW,9.4,13,"Regular",g.mute)
        g.end(4)

    def draw(self,g):
        controls=self.read_tsv(self.folder/"фракционные-ауры-v19-контроль.tsv")
        network=self.read_tsv(self.folder.parent/"Арена/фракционные-ауры-питомцев-v19.tsv")
        for n,(key,title,attribute,ids,hero,example,stem) in enumerate(self.groups):
            g.running(4)
            g.c.bookmarkPage(key)
            g.c.addOutlineEntry(title+" питомцев",key,level=0 if n==0 else 1,closed=False)
            g.txt(g.L,68,"ПИТОМЦЫ   /   ФРАКЦИОННЫЕ АУРЫ   /   V19",9.3,"Bold",self.ink)
            g.txt(g.L,102,title,27,"Bold")
            g.para(g.L,129,"Четвёртая способность выбранного питомца открывается на 7-м ранге с уровня 41. Прибавку получают все живые бойцы его стороны с указанной особенностью. Достаточно одной совпадающей метки.",g.CW,10.2,14.3)
            g.para(g.L,173,"Прибавка = база + шаг × (уровень навыка − 1) + коэффициент × характеристика питомца.",g.CW,9.7,13,"Semi",self.ink)
            for x,t in ((g.L+5,"Питомец и способность"),(g.L+202,"Получатели"),(g.L+293,"База"),(g.L+330,"Шаг"),(g.L+371,"От характеристики питомца")):
                g.txt(x,204,t,8.5,"Semi",g.mute)
            for i,sid in enumerate(ids):
                self.table_row(g,sid,212+i*30,i)

            y=230+len(ids)*30
            owner=self.rows[example*10+4][0]
            hero_name=g.title(g.appendix.units[hero])
            g.txt(g.L,y,f"{owner} и {hero_name} в бою",14,"Bold")
            control=next(r for r in controls if r["rules"]=="19" and r["seat"]=="0" and int(r["pet_id"])==example)
            legacy=next(r for r in controls if r["rules"]=="18" and r["seat"]=="0" and int(r["hero"])==hero)
            assert control["tick"]==legacy["tick"] and control["critical"]==legacy["critical"]=="0"
            nfmt=lambda v:g.fmt(round(float(v),3))
            text=(f"В проверке симулятора питомец уровня 110 на 7-м ранге с двумя звёздами и навыком уровня 41 дал +{nfmt(control['bonus'])}. "
                  f"На такте {control['tick']} навык №{control['skill']} снял у Грома {control['hp_lost']} HP. Без ауры урон составил {legacy['hp_lost']} HP. "
                  "Тот же урон воспроизвёлся с другой стороны арены.")
            g.para(g.L,y+21,text,g.CW,9.6,13.6)
            native=self.read_tsv(self.folder/(stem+"-hits.tsv"))
            r=next(z for z in native if z["actor"]==str(hero) and float(z["damage_with_pet"])>float(z["damage_without_pet"]))
            target=g.title(g.appendix.units[int(r["target"])])
            pic=self.folder/(stem+"-battle.png")
            g.c.drawImage(str(pic),g.L,g.H-(y+81)-85,151,85)
            g.txt(g.L+165,y+96,"Этап 55 · Windows",10.3,"Bold",self.ink)
            native_text=(f"У питомца уровня 65 аура обучена до 42-го уровня. На такте {r['tick']} навык №{r['skill']} снял "
                f"{nfmt(r['damage_with_pet'])} HP с цели «{target}» при бонусе +{nfmt(r['aura'])}. "
                f"Расчёт того же попадания без прибавки дал {nfmt(r['damage_without_pet'])} HP.")
            g.para(g.L+165,y+115,native_text,g.CW-165,9.2,12.6)
            if n==1:
                g.para(g.L,y+197,"У Уголька №51564 подпись роста упоминает критический урон. Описание и целевое поле указывают на магическую силу. В Unity шаг 0,7 и коэффициент 0,012 повышают магическую силу союзников-зверей.",g.CW,9.5,13.4)
            arena=next(r for r in network if r["rules"]=="19" and int(r["pet_id"])==example and int(r["attacker"])==hero
                and int(r["skill"])==(21 if n==0 else 42) and float(r["attacker_bonus_from_pet"])>0
                and float(r["hp_lost"])>float(r["hp_without_own_pet"]))
            victim=g.title(g.appendix.units[int(arena["target"])])
            kind="критический удар" if arena["critical"]=="1" else "обычный удар"
            g.para(g.L,744,f"Сетевая арена v19. На такте {arena['tick']} цель «{victim}» потеряла {arena['hp_lost']} HP от навыка №{arena['skill']} ({kind}). "
                f"В повторе тех же команд без питомца атакующей стороны урон составил {arena['hp_without_own_pet']} HP.",
                g.CW,9.1,13,"Regular",g.mute)
            g.txt(g.L,782,f"{hero_name} · карточка героя →",9,"Semi",self.ink)
            g.link(f"u{hero}",g.L,767,172,24)
            other=self.groups[1-n]
            g.txt(g.R,782,other[1]+" →",9,"Semi",self.ink,True)
            g.link(other[0],g.R-178,767,178,24)
            g.end(4)
        self.draw_defense(g)
