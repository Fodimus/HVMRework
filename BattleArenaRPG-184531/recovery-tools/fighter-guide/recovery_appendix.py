"""Recovery during combat, recovery on a cleared wave, and damage-based life steal in v15."""
import csv
import json


class RecoveryAppendix:
    pages=4
    ink="#23645C"
    pale="#E9F3ED"

    def __init__(self,project):
        self.folder=project/"Docs/Наблюдения/Навыки"
        self.data=json.loads((project/"Assets/BattleArena/Combat/Source~/ResourceRecovery.json").read_bytes())
        assert self.data["ranks"]["owners_total"]==272 and self.data["unit_count"]==477
        self.wave=self.read("recovery-stage111.tsv")

    def read(self,name):
        p=self.folder/name
        if not p.exists(): return []
        with p.open(encoding="utf-8-sig",newline="") as fp:return list(csv.DictReader(fp,delimiter="\t"))

    def heading(self,g,key,title,subtitle,level):
        g.c.bookmarkPage(key);g.c.addOutlineEntry(title,key,level=level,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold")
        g.txt(g.R,28,"Приложение И  /  Здоровье и энергия",8.4,"Semi",self.ink,True)
        g.line(g.L,37,g.R)
        g.txt(g.L,72,title,22,"Bold");g.txt(g.L,95,subtitle,10,"Semi",self.ink)

    def foot(self,g,key,label):
        g.txt(g.R,783,label,9,"Semi",self.ink,True)
        g.link(key,g.R-290,768,290,22)
        g.end(1)

    def sub(self,g,y,title,text):
        g.txt(g.L,y,title,13,"Bold")
        return g.para(g.L,y+24,text,g.CW,9.8,14.4)

    def picture(self,g,y,filename,caption,paragraph):
        if not (self.folder/filename).exists():return
        w=246;h=w*9/16
        g.c.drawImage(str(self.folder/filename),g.L,g.H-y-h,w,h)
        g.txt(g.L,y+h+13,caption,8.1,"Semi",g.mute)
        end=g.para(g.L+w+15,y+12,paragraph,g.CW-w-15,9.3,13.4)
        assert end<y+h+7

    @staticmethod
    def num(value):
        return f"{float(value):,.2f}".replace(","," ").replace(".",",").rstrip("0").rstrip(",")

    def draw(self,g):
        self.heading(g,"wave-recovery","После победы над волной","Снаряжение, ранг и связь с Рухом  /  правила Unity v15",0)
        g.para(g.L,134,"Живые герои переходят к следующей группе противников с текущими HP и энергией. В этот момент порт применяет два отдельных бонуса. Подсказки предметов и рангов задают их размеры. Момент пополнения выбран для Unity.",g.CW,10.1,14.6)
        g.box(g.L,196,g.CW,78,self.pale)
        g.txt(g.L+12,220,"HP_RECOVERY  /  плоское восстановление здоровья",11.5,"Bold",self.ink)
        g.txt(g.L+12,247,"ENERGY_RECOVERY  /  плоское восстановление энергии",11.5,"Bold",self.ink)
        self.sub(g,317,"Что даёт Боевой нож","Предмет №107 доступен со второго уровня героя и прибавляет 15 к обоим видам восстановления. Всего в каталоге 35 предметов дают восстановление здоровья, 29 — энергии. На пустой шкале бонус прибавляется полностью. Возле предела заполняется только недостающее количество.")
        self.sub(g,420,"Как связаны ранг и питомец","У Грома по рангам 1, 2 и 12 вклад здоровья равен 0, 95 и 4 285. Вклад энергии равен 0, 15 и 660. У Руха №5106 с хозяином из группы зверей бонус связи добавляет 1 + 2 × (уровень связи − 1) к HP_RECOVERY. На уровне 100 это 199 дополнительных HP за переход. После финальной победы, в однораундовой арене и у павшего героя перехода с лечением нет.")
        g.link("u5106",g.L,425,g.CW,90)
        if self.wave:
            chosen=next(r for r in self.wave if r["skill"]=="51065" and r["between_waves"]=="True")
            knife=next(r for r in self.wave if r["target"]=="7" and r["skill"]=="0" and r["event"]=="Energy" and r["between_waves"]=="True")
            g.txt(g.L,568,"Переход в следующую волну на этапе 111",12.7,"Bold")
            self.picture(g,587,"recovery-wave.png","Первый переход между волнами в Windows.",
              f"При первом переходе Охотница с Боевым ножом получила {self.num(knife['amount'])} энергии. При втором, на такте {chosen['tick']}, Рух вылечил Звездную панду на {self.num(chosen['amount'])} HP. Здоровье выросло с {self.num(chosen['before'])} до {self.num(chosen['after'])}.")
        self.foot(g,"supply-abilities","Постепенное восстановление в бою →")

        self.heading(g,"supply-abilities","Восстановление во время боя","Три навыка героев и связь Зубастика  /  правила Unity v15",1)
        y=129
        for uid,title,body in [
                (12,"Китти · Освежающий импульс №124","Ранг 7, начальный уровень 41. Всем живым союзникам прибавляется 0,05 + 0,05 × (L − 1) энергии в секунду. При открытии выходит 2,05 в секунду, или 123 в минуту. Минутная единица подтверждается полем роста с множителем 60."),
                (536,"Стражница леса · Священная земля №5365","Ранг 12, начальный уровень 61. Постепенно лечит всех живых союзников. Сила импульса равна 3 + 2 × (L − 1), при открытии это 123 HP. Интервал в одну секунду выбран для Unity."),
                (555,"Взрывные братья · Постоянное обновление №5554","Ранг 7, начальный уровень 41. Герой восстанавливает себе 10 + 0,1 × (L − 1) энергии каждые 30 секунд. При открытии это 14 энергии. Интервал 30 секунд подтверждён и текстом, и аргументом навыка."),
                (5101,"Зубастик · Связь с хозяином №51015","Хозяину со знаком зверя добавляется 1 + 0,6 × (уровень связи − 1) к ENERGY_SUPPLY. На уровне 100 это 60,4 энергии за секунду. Если рядом Китти с начальной аурой, хозяин получает в сумме 62,45, пока на шкале хватает места.")]:
            g.photo(g.image_for(g.appendix.units[uid]),g.L,y-10,49)
            g.txt(g.L+62,y+1,title,11.3,"Bold",self.ink)
            bottom=g.para(g.L+62,y+22,body,g.CW-62,9.4,13.1)
            assert bottom<y+83
            g.link("u"+str(uid),g.L,y-12,g.CW,82)
            y+=96
        g.para(g.L,526,"Смерть источника прекращает его ауру. При смене стороны меняются получатели. На отравленном острове 123 восстановления и 75 яда за один импульс дают 48 HP лечения. При яде 170 тот же импульс снимает 47 HP.",g.CW,9.35,13.5)
        if self.wave:
            special=[r for r in self.wave if r["skill"]=="5554"]
            assert special and all(int(r["tick"])%900==0 for r in special)
            with (self.folder.parent/"Арена/ресурсы-v14-v15-сводка.tsv").open(encoding="utf-8-sig") as f:
                arena=[r for r in csv.DictReader(f,delimiter="\t") if r["rules"]=="15"]
            assert [r["events"] for r in arena if r["source_id"]=="51015"]==["40","34"]
            assert all(r["events"]=="0" for r in arena if r["source_id"]=="51065")
            g.txt(g.L,590,"Импульсы в боях Windows",12.7,"Bold")
            self.picture(g,608,"recovery-energy.png","Прибавки энергии в бою на этапе 111.",
              f"На такте 30 Зубастик дал 60,4 энергии, Китти — ещё 2,05. Взрывные братья получили {self.num(special[0]['amount'])} на такте {special[0]['tick']}. В сетевом бою на 45 ходов Зубастик пополнил энергию 40 и 34 раза у двух сторон. У Руха межволновых срабатываний не было. Оба клиента воспроизвели результат после открытия истории.")
        self.foot(g,"life-steal","Как прямой урон возвращает здоровье →")

        self.heading(g,"life-steal","Вампиризм от прямого попадания","Мортик, снаряжение, личные навыки и ауры  /  правила Unity v15",1)
        g.para(g.L,134,"Вампиризм лечит самого атакующего после прямого физического, магического или универсального урона. В расчёт входит здоровье, которое действительно потеряла цель. Сначала учитываются броня, сопротивление, щит и остаток HP жертвы.",g.CW,10.0,14.6)
        g.box(g.L,202,g.CW,74,self.pale)
        g.txt(g.L+12,224,"R = максимум из нуля и рейтинга вампиризма",9.7,"Semi",self.ink)
        g.txt(g.L+12,248,"Доля возврата = минимум из 1 и R / (300 + R) × K / 100",11.4,"Bold")
        g.para(g.L,308,"K — табличный коэффициент конкретного навыка. Он положителен у 695 из 2 388 строк. Формулу доли и шкалу 300 выбрали для Unity. Итог округляется, затем применяется модификатор получаемого лечения и предел здоровья атакующего.",g.CW,9.7,14.1)
        self.sub(g,398,"Какие атаки исцеляют","Промах, иммунитет, полное поглощение, периодическая потеря HP и добивание через казнь не дают возврата. Мёртвый стрелок не исцеляется от снаряда. У навыка №180 собственное полное восстановление от прямого урона.")
        self.sub(g,477,"Два способа вернуть здоровье","Мортик №5168 даёт хозяину рейтинг 1 + (уровень связи − 1). При связи уровня 100 Черный лорд вернул 173 HP с удара на 693 HP. У Костяного стрелка №700 «Крылатая смерть» №7002 посылает трёх мышей к случайным врагам в радиусе 600. Все три атакуют на отметке 0,7 с в анимации длительностью 1,333 с. Каждая возвращает снятые HP независимо от рейтинга.")
        g.link("u5168",g.L,479,g.CW,29)
        g.link("u700",g.L,510,g.CW,44)
        self.vampire_scene(g)
        self.foot(g,"cast-healing","Как навыки изменяют лечение →")
        self.cast_healing(g)

    def vampire_scene(self,g):
        records=self.read("lifesteal-stage112.tsv")
        if not records:return
        rows=[r for r in records if r["actor"]=="19" and r["tick"]=="165"]
        assert [(r["lost_hp"],r["restored"]) for r in rows]==[("1311","450"),("1967","675")]
        x=g.L
        w=(g.CW-15)/2; picwidth=min(224,w);height=picwidth*9/16;y=588
        g.txt(x,y-12,"Черный лорд и Мортик",11.6,"Bold",self.ink)
        g.c.drawImage(str(self.folder/"lifesteal-stage112-contact.png"),x,g.H-y-height,picwidth,height)
        g.para(x,y+height+15,"На такте 165 два попадания на 1 311 и 1 967 HP вернули 450 и 675 HP. Здоровье Черного лорда выросло с 23 560 до 24 685.",w,8.65,12.4)
        if (self.folder/"nosferatu-stage112-bats.png").exists():
            x=g.L+w+15
            g.txt(x,y-12,"Костяной стрелок · Крылатая смерть",10.4,"Bold",self.ink)
            g.c.drawImage(str(self.folder/"nosferatu-stage112-bats.png"),x,g.H-y-height,picwidth,height)
            self.bat_example(g,x,y+height+15,w)

    def bat_example(self,g,x,y,w):
        rows=self.read("nosferatu-stage112.tsv")
        heals=[r for r in rows if r["result"]=="hit+heal" and float(r["restored_hp"])>0]
        assert heals and any(r["bat"]=="3" for r in rows)
        bats=[r for r in heals if r["tick"]=="256"]
        assert [(r["recipient_id"],r["lost_hp"],r["restored_hp"]) for r in bats]==[("103","1862","1862"),("123","1486","1486"),("126","1829","582")]
        for r in bats:
            assert abs(float(r["caster_hp_after"])-float(r["caster_hp_before"])-float(r["restored_hp"]))<.02
        total=self.num(sum(float(r["restored_hp"]) for r in heals))
        bottom=g.para(x,y,f"На такте 256 две мыши вернули весь урон, 1 862 и 1 486 HP. Третья сняла 1 829 HP, до максимума вернулось 582. За весь этап — {total} HP лечения.",w,8.65,12.4)
        assert bottom<780

    def cast_healing(self,g):
        self.heading(g,"cast-healing","Исцеление навыками","Исходящая сила целителя и восприимчивость цели  /  правила Unity v15",1)
        g.para(g.L,136,"Когда навык напрямую лечит союзника, учитываются две характеристики. HEAL принадлежит целителю. HEAL_MOD принадлежит получателю и может меняться в зависимости от стороны и действующих аур.",g.CW,10.1,14.5)
        g.box(g.L,202,g.CW,79,self.pale)
        g.txt(g.L+12,226,"1. N = округлить(max(0, мощность навыка + HEAL))",10.3,"Semi",self.ink)
        g.txt(g.L+12,249,"2. Лечение = min(нехватка HP, округлить(N × max(0, 1 + HEAL_MOD)))",9.8,"Semi",self.ink)
        g.txt(g.L+12,270,"В исходных подсказках «Бонус лечения» дан в единицах, «Получаемое лечение» — в процентах.",8.5)
        self.sub(g,325,"Кто изменяет силу лечения","«Астральное единение» Дитя леса №5454 прибавляет союзным целителям 10 + 0,5 × (L − 1) к HEAL. На уровне 41 это +30 единиц на импульс. «Дыхание смерти» Черного ужаса №5534 уменьшает HEAL противников на 10 + 0,2 × (L − 1), на уровне 41 это −18. Автоматическое восстановление и вампиризм учитывают только модификатор получателя.")
        self.sub(g,441,"Кто изменяет получаемое исцеление","«Эпидемия» Доктора Кроуэлла №6964 уменьшает лечение противников на 90%. Союзникам с меткой Свет она также даёт +60 вампиризма на уровне 41. Союзные ауры титанов №60153, 60303 и 60333 прибавляют к HEAL_MOD соответственно 0,00125, 0,1 и 0,002 на первом уровне. Шаги роста составляют 0,00125, 0,003 и 0,001.")
        g.link("u696",g.L,444,g.CW,87)
        rows=self.read("healing-stage112.tsv")
        if rows:
            chosen=next(r for r in rows if r["target"]=="545" and float(r["HP_after"])>float(r["HP_before"]) and float(r["restored"])==float(r["heal_before_cap"]))
            capped=next((r for r in rows if r["target"]=="1" and float(r["restored"])<float(r["heal_before_cap"])),None)
            unboosted=next(r for r in rows if r["target"]=="1" and r["outgoing_bonus_hp"]=="50" and r["restored"]==r["heal_before_cap"])
            if capped:
                detail=f"Грому на такте {capped['tick']} из той же мощности хватило {self.num(capped['restored'])} HP до полной шкалы."
            else:
                detail=f"За бой журнал зарегистрировал {len(rows)} положительных исцелений этим навыком."
            g.txt(g.L,576,"Жрица леса на этапе 112",12.7,"Bold")
            self.picture(g,593,"healing-priestess-pulse.png","Лечение навыком «Прилив жизни» в Windows.",
              f"Бонус Жрицы +50 и аура Дитя леса +30 дали HEAL {self.num(chosen['outgoing_bonus_hp'])}. На такте {chosen['tick']} «Прилив жизни» прибавил Дитя леса {self.num(chosen['restored'])} HP, с {self.num(chosen['HP_before'])} до {self.num(chosen['HP_after'])}. {detail} В третьей волне при собственном бонусе +50 импульс дал {self.num(unboosted['restored'])} HP.")
        self.foot(g,"wave-recovery","К восстановлению между волнами →")
