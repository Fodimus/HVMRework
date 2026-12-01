"""Render the pet guide from the same published-data export used for progression."""
import csv
import json
from reportlab.lib.colors import HexColor
from ordinary_sphere import draw_ordinary_sphere


class PetAppendix:
    pages = 8
    implemented = {"HP", "INTELLIGENCE", "MAGIC_STRENGTH", "PHYSICAL_DAMAGE", "AGILITY",
                   "MAGIC_RESISTANCE", "STRENGTH", "IGNORE_MAGIC_RESISTANCE", "PHYSICAL_ARMOR", "HEAL_MOD", "HIT", "PHYSICAL_CRIT", "MAGICAL_CRIT", "ENERGY_SUPPLY", "HP_RECOVERY", "VAMPIREV"}
    stat_labels = {"HP_RECOVERY":"Восст. здоровья", "ENERGY_SUPPLY":"Приток энергии",
                   "HEAL_MOD":"Получаемое лечение", "IGNORE_MAGIC_RESISTANCE":"Проб. маг. защиты"}
    green = "#436728"
    soft = "#EDF3E8"

    def __init__(self, project, first):
        self.first = first
        self.data = json.loads((project/"Assets/BattleArena/Pets/Resources/BattleArena/Pets.json").read_bytes())
        self.art = project/"Assets/BattleArena/Resources/BattleArena/Presentation/Pets"
        self.map = json.loads((self.art/"Map.json").read_bytes())
        self.evidence = project/"Docs/Наблюдения/Питомцы"
        self.actions = json.loads((self.evidence/"common-sphere-actions.json").read_bytes())
        self.pets = sorted(self.data["Pets"], key=lambda r:r["Id"])
        assert [p["Id"] for p in self.pets] == list(range(5101,5169))
        assert [p["StoneItemId"] for p in self.pets] == list(range(3010,3078))
        self.applied = sum(p["ConnectionStat"] in self.implemented for p in self.pets)
        assert self.applied == 68 and all(p["ConnectionBase"] == 1 for p in self.pets)
        assert len(self.map["Places"]) == 18 and (self.art/"Assignments.jpg").is_file()

    def heading(self, g, key, title, sub, level):
        g.c.bookmarkPage(key)
        g.c.addOutlineEntry(title,key,level=level,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold");g.txt(g.R,28,"Приложение Е  /  Питомцы и хозяева",8.4,"Semi",self.green,True)
        g.line(g.L,37,g.R);g.txt(g.L,71,title,22,"Bold");g.txt(g.L,94,sub,10,"Semi",self.green)

    def footer(self, g, next_key=None, label=None):
        if next_key:
            g.txt(g.R,783,label,9,"Semi",self.green,True);g.link(next_key,g.R-270,767,270,24)
        g.end(4)

    def draw(self, g):
        self.acquisition(g);self.development(g)
        for i in range(2):self.table(g,i)
        self.active_companion(g)
        draw_ordinary_sphere(g,self)

    def acquisition(self,g):
        self.heading(g,"pet-system","Как получить питомца","Уровень команды 23  /  здание №22 «Питомцы»",0)
        x=g.L; y=116; w=311; h=w*self.map["Height"]/self.map["Width"]
        g.c.drawImage(str(self.art/"Assignments.jpg"), x,g.H-y-h,width=w,height=h)
        for site in self.map["Places"]:
            px=x+site["X"]*w/self.map["Width"]; py=y+site["Y"]*h/self.map["Height"]
            g.c.setFillColor(HexColor("#274438"));g.c.setStrokeColor(HexColor("#E7F4D9"));g.c.setLineWidth(.6)
            g.c.circle(px,g.H-py,4.5,fill=1,stroke=1)
            g.c.setFillColor(HexColor("#FFFFFF"));g.c.setFont("Bold",5.6);g.c.drawCentredString(px,g.H-py-1.9,str(site["Place"]))
        g.txt(x,y+h+15,"Карта поручений. Отмечены все 18 возможных мест.",8.2,"Regular",g.mute)
        bx=x+w+17;bw=g.R-bx
        g.txt(bx,136,"Что выдаётся при открытии",11.2,"Bold")
        for i,(img,number,word) in enumerate([("summon",self.data["StartStones"],"камня призыва"),
                                               ("scroll",self.data["StartScrolls"],"свитков силы")]):
            yy=150+i*35;g.photo(self.art/(img+".png"),bx,yy,25)
            g.txt(bx+32,yy+17,f"{number} {word}",10.5,"Semi")
        g.para(bx,239,"Камни обменивают на личные кванты. Свитки расходуют на развитие. Подарок при первом открытии здания в Unity сохраняется за профилем.",bw,9,13)
        g.txt(x,365,"Где заработать камни и свитки",13.2,"Bold")
        g.para(x,386,"Отправьте пять героев на поручение. Один запуск требует ключ. Ключ восстанавливается за 2 часа, предел запаса — 12. Экспертные поручения дают камни для следующего призыва.",g.CW,9.4,13)
        self.small_table(g,426,[(5,"Поручение"),(151,"Время в пути"),(254,"Окно на карте"),(375,"Свитки"),(445,"Камни¹")],
                         [("Обычное","1 ч","2 ч","1","—"),("Трудное","3 ч","6 ч","4","—"),("Экспертное","8 ч","16 ч","12","1")])
        g.para(x,513,"¹ Исходная строка эксперта задаёт вероятность 100. В Unity за завершение выдают один камень. Отдельной величины выплаты в строке нет.",g.CW,8.4,12,"Regular",g.mute)
        g.txt(x,558,"Как работают сферы призыва",13.2,"Bold")
        rows=[]
        for s in self.data["Spheres"]:
            count=sum(p["Arena"]<=s["PoolArena"] for p in self.pets)
            rows.append((s["Name"],str(s["StoneCost"]),str(s["RequiredLeague"]),str(count),str(self.data["SphereDrops"])))
        self.small_table(g,573,[(5,"Сфера"),(151,"Цена в камнях"),(254,"Лига Арены"),(375,"Питомцев²"),(445,"Кванты")],rows)
        g.para(x,659,"² В Unity открытая сфера выбирает питомца для каждого из пяти квантов с равной вероятностью. Повторы допустимы. Пул включает все строки до порога арены 3, 7 или 16. Точные веса веб-версии неизвестны.",g.CW,8.7,12.5,"Regular",g.mute)
        g.para(x,717,"Для найма одного питомца нужно 180 его личных квантов. Четыре обычные сферы дают всего 20 квантов. У всех 68 питомцев начальные 2 звезды и ранг 1.",g.CW,10,14,"Semi")
        self.footer(g,"pet-development","К развитию и связи с героем →")

    def small_table(self,g,y,cols,rows):
        g.box(g.L,y,g.CW,17,self.green)
        for offset,label in cols:g.txt(g.L+offset,y+12,label,8.4,"Semi",g.paper)
        for i,row in enumerate(rows):
            top=y+18+i*18
            if i%2==0:g.box(g.L,top,g.CW,18,self.soft)
            for (offset,_),value in zip(cols,row):g.txt(g.L+offset,top+12.5,value,8.8,"Regular")

    def development(self,g):
        self.heading(g,"pet-development","Развитие и связь с героем","Как дойти от найма до постоянной прибавки хозяину",1)
        g.txt(g.L,128,"Уровень и ранг",13.2,"Bold")
        g.para(g.L,149,"На 23-м уровне команды питомец может дойти до уровня 24. Предел растёт вместе с командой. В Unity для набора опыта подходят зелья 169, 218, 290 и 440. Они дают 24, 120, 600 и 3 000 опыта. Излишек сохраняется. Вид расходника для питомцев в веб-версии отдельно не установлен.",g.CW,9.5,14)
        g.para(g.L,223,"Для каждого ранга назначены шесть предметов. В Unity предмет собирается за свитки в размере его материальной стоимости и 10 000 золота. После заполнения всех шести мест проверьте требуемый уровень следующего ранга.",g.CW,9.5,14)
        ranks=self.data["LevelForRank"][:13]
        g.box(g.L,276,g.CW,44,self.soft);g.txt(g.L+7,291,"Новый ранг",8.3,"Semi");g.txt(g.L+7,309,"Мин. уровень",8.3,"Semi")
        for i,lv in enumerate(ranks):
            right=g.L+106+i*32.4
            g.txt(right,291,str(i+1),8.5,"Semi",g.ink,True);g.txt(right,309,str(lv),8.5,"Regular",g.ink,True)
        g.para(g.L,344,"Для связи нужны 11 повышений, 66 предметов и уровень питомца 130. После достижения 2 звёзд следующая эволюция стоит 450 личных квантов и 1 800 000 золота. Повышение ранга и прибавка звезды — отдельные действия.",g.CW,9.5,14)
        g.txt(g.L,413,"Кого можно связать",13.2,"Bold")
        g.para(g.L,434,"У питомца и открытого героя должен совпасть тег. У героя может быть один питомец, а у питомца один хозяин. Связь действует и при выборе другого питомца активным. После смены хозяина в Unity уровень связи возвращается к 1. Для повышения тратятся свитки, уровень связи ограничивает уровень питомца.",g.CW,9.5,14)
        g.box(g.L,506,g.CW,61,self.soft)
        g.txt(g.L+10,528,"Прибавка к атрибуту  =  1 + (уровень связи − 1) × рост",12,"Bold",self.green)
        g.txt(g.L+10,551,"Пикси и Стрела имеют тег elf. При росте 150 связь уровня 3 даёт Стреле +301 HP.",9.2)
        g.txt(g.L,601,"Что уже действует в бою Unity",13.2,"Bold")
        g.para(g.L,622,"В v12 в расчётах действовали 54 связи, в v13 с меткостью — 57, в v14 с критическими ударами — 65. В v15 работают все 68. Зубастик восполняет энергию хозяина, Рух лечит его при переходе между волнами, а Мортик возвращает здоровье от прямого урона. Подробности и примеры — на стр. 923–925.",g.CW,9.5,14)
        g.link("wave-recovery",g.L,609,g.CW,66)
        g.para(g.L,693,"В контрольном расчёте связь уровня 3 с Огоньком дала +81 к атаке, а с Бомбардиром +7 к броне. Обычный удар на 294 вырос до 335 у усиленного атакующего. При усилении только брони цели удар снизился до 285.",g.CW,9.3,13.5,"Regular",g.mute)
        self.footer(g,"pet-list-0","Все 68 питомцев, их кванты и связь →")

    def table(self,g,index):
        group=self.pets[index*34:(index+1)*34]
        self.heading(g,f"pet-list-{index}",f"Связи питомцев {group[0]['Id']}–{group[-1]['Id']}",
                     "Откройте строку, чтобы перейти к пяти способностям питомца.",1)
        g.para(g.L,119,"Квант — ID личного предмета для найма и эволюции. Рост прибавляется за каждый уровень связи после первого. «В бою» означает влияние на формулу Unity, «параметр» — зарегистрированное значение.",g.CW,9,13)
        cols=[(4,"Питомец"),(103,"ID"),(139,"Квант"),(183,"Тег хозяина"),(252,"Атрибут"),(363,"Рост"),(401,"Действие"),(469,"Стр.")]
        g.box(g.L,154,g.CW,19,self.green)
        for offset,label in cols:g.txt(g.L+offset,167,label,8.5,"Semi",g.paper)
        for i,p in enumerate(group):
            y=175+i*17.2
            if i%2==0:g.box(g.L,y,g.CW,17.2,self.soft)
            uid=p["Id"];stat=p["ConnectionStat"]
            g.c.bookmarkHorizontalAbsolute(f"pet-row-{uid}",g.H-y+2)
            values=[p["Name"],str(uid),str(p["StoneItemId"]),p["Tag"],self.stat_labels.get(stat,g.attr(stat).capitalize()),
                    g.fmt(p["ConnectionGrowth"]),"в бою" if stat in self.implemented else "параметр",str(g.card_start[uid])]
            for j,((offset,_),val) in enumerate(zip(cols,values)):
                size=8.5; font="Semi" if j in (0,7) else "Regular"
                space=(cols[j+1][0] if j+1<len(cols) else g.CW)-offset-4
                while g.width(val,font,size)>space and size>6.5:size-=.25
                assert g.width(val,font,size)<=space,(uid,val)
                g.txt(g.L+offset,y+12,val,size,font,self.green if j==7 else g.ink)
            g.link("u"+str(uid),g.L,y,g.CW,17.2)
        if index==0:self.footer(g,"pet-list-1","Следующие 34 питомца →")
        else:self.footer(g,"pet-actions","Три питомца обычной сферы в бою →")

    def active_companion(self,g):
        self.heading(g,"pet-actions","Бомбардир в кампании","Часовой механизм  /  питомец №5110, навыки 51101 и 51102",1)
        u=g.appendix.units[5110]
        g.photo(g.image_for(u),g.L,112,67)
        g.link("u5110",g.L,112,67,67)
        y=g.para(g.L+80,130,"Выбранный в коллекции Бомбардир запускает мину в противника с наибольшим текущим здоровьем. Через три секунды после выстрела мина взрывается вокруг выбранной цели. Магический урон получают живые противники в круге радиуса 200.",g.CW-80,9.8,14)
        g.txt(g.L+80,y+4,"Открыть все пять способностей Бомбардира →",8.5,"Semi",self.green)
        g.link("u5110",g.L+76,y-9,268,20)
        g.txt(g.L,204,"Сколько урона даёт мина",13.2,"Bold")
        g.para(g.L,225,"Основной удар равен 1 000 + 90 × (уровень первого навыка − 1) + 1,7 × INGENUITY. На ранге 2 открывается «Крупная цель». Если танк пережил основной удар, он получает ещё один магический удар силой 100 + 120 × (уровень второго навыка − 1) + 2,5 × SPIRIT.",g.CW,9.5,14)
        examples=self.actions["bombardier_port_examples"]["profiles"]
        rows=[]
        for row in examples:
            a=row["attributes"]
            rows.append((f"{row['level']}  /  {row['rank']}",str(a["SPIRIT"]),str(a["INGENUITY"]),
                         str(a["QUICKNESS"]),g.fmt(row["mine"]),g.fmt(row["tank_bonus"])))
        self.small_table(g,270,[(5,"Уровень / ранг"),(106,"SPIRIT"),(173,"INGENUITY"),(258,"QUICKNESS"),(342,"Осн. удар"),(429,"Ещё танку")],rows)
        g.para(g.L,340,"Оба примера рассчитаны до защиты цели при 2 звёздах и уровне навыков 1. После повышения ранга шесть предметов сохраняют прибавки в 36 SPIRIT, 34 INGENUITY и 52 QUICKNESS. Во второй строке текущие ячейки пусты.",g.CW,9.1,13)
        g.txt(g.L,398,"Когда срабатывает",12.6,"Bold")
        g.para(g.L,418,"В кампании Unity при 2 звёздах первый выстрел происходит через 16 с, взрыв — через 19 с от начала боя. Скорость снаряда в таблице равна 600. Интервал в порте рассчитан по восьми значениям стоимости. Исходная подсказка связывает сокращение ожидания со звёздами.",g.CW,9.15,12.5)
        g.para(g.L,470,"В правилах v12 «Магнитная мина» притягивает противников и наносит постепенный урон 3 с в круге радиуса 300. «Протекторат» повышает магическую защиту союзников-гномов. Условия обоих слотов приведены на стр. 917.",g.CW,8.8,12,"Regular",g.mute)
        g.link("ordinary-comparison",g.L,459,g.CW,37)
        with (self.evidence/"pet-bombardier-resume-hits.tsv").open(encoding="utf-8-sig",newline="") as stream:
            events=list(csv.DictReader(stream,delimiter="\t"))
        hits=[r for r in events if r["event"]=="Damage"]
        count_blast=sum(r["event"]=="PetMineExploded" for r in events)
        primary=sum(r["skill"]=="51101" for r in hits)
        support=sum(r["skill"]=="51102" for r in hits)
        tank=[r for r in hits if r["target_id"]=="19" and r["tick"]=="1050"]
        assert [r["skill"] for r in tank]==["51101","51102"] and tank[0]["hp_after"]==tank[1]["hp_before"]
        proof=json.loads((self.evidence/"pet-mine-entry.json").read_bytes())
        assert proof["energyAtEntry"]==proof["energyAfter"] and proof["goldAfter"]==1523
        g.box(g.L,511,g.CW,86,self.soft)
        g.txt(g.L+9,529,"Windows  /  Этап 55 «Замок стенаний»",11.5,"Bold",self.green)
        observed=(f"После перезапуска бой начался заново по той же попытке. {count_blast} взрыва дали {primary} основных и {support} дополнительных "
                  f"попадания. У танка №19 осталось {tank[0]['hp_after']} из {tank[0]['hp_before']} HP после мины и {tank[1]['hp_after']} HP после «Крупной цели». "
                  f"Победа на 2 звезды принесла 523 золота и {proof['xpAfter']-proof['xpBefore']} опыта отряда. Каждый герой получил 12 опыта. "
                  f"Книга льда и свиток «Крушитель» в первой проверке выпали по 1, во второй — по 2. При перезапуске сохранились "
                  f"{proof['goldAfter']} золота и запас энергии — {proof['energyAfter']}.")
        bottom=g.para(g.L+9,548,observed,g.CW-18,9.05,12)
        assert bottom-12 <= 592
        g.txt(g.L,622,"Другие питомцы обычной сферы",12.6,"Bold")
        entries=[(5104,"Скример","Его бомбы поражают двух случайных противников и обездвиживают их на 2 с. Две поддержки добавляют взрыв радиуса 200, затем горение и обездвиживание. Аура усиливает магическую силу Орды."),
                 (5105,"Спрутти","Кольцо щупалец замедляет противников в радиусе 800 и наносит постепенный урон 7 с. База изменения здоровья −500, рост −4,5 за уровень. Две поддержки снижают броню и магическую защиту, аура снижает меткость противников. Интервал действия в веб-версии не измерен.")]
        for i,(uid,name,description) in enumerate(entries):
            y=637+i*65
            g.photo(g.image_for(g.appendix.units[uid]),g.L,y,47)
            g.txt(g.L+58,y+12,f"{name}  ·  {uid}  →",9.8,"Semi",self.green)
            g.para(g.L+58,y+28,description,g.CW-58,8.85,12.5)
            g.link("u"+str(uid),g.L,y,g.CW,64)
        self.footer(g,"ordinary-screamer","Скример в кампании →")
