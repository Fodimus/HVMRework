"""Physical accuracy in the port and the Joker's support triggered by a miss."""
import csv
import json
from collections import Counter


class AccuracyAppendix:
    pages=2
    blue="#23596B"

    def __init__(self,project):
        self.observations=project/"Docs/Наблюдения/Навыки"
        self.native=json.loads((project/"Assets/BattleArena/Combat/Source~/JokerRupture.json").read_bytes())
        assert self.native["owner"]==578 and len([r for r in self.native["visual_events"] if r["event"]=="ult_dmg"])==3

    def heading(self,g,key,title,sub,level):
        g.c.bookmarkPage(key)
        g.c.addOutlineEntry(title,key,level=level,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold")
        g.txt(g.R,28,"Приложение Ж  /  Меткость и уклонение",8.4,"Semi",self.blue,True)
        g.line(g.L,37,g.R)
        g.txt(g.L,72,title,21.5,"Bold")
        g.txt(g.L,94,sub,10.0,"Semi",self.blue)

    def nav(self,g,target,label):
        g.txt(g.R,783,label,9,"Semi",self.blue,True)
        g.link(target,g.R-290,767,290,24)
        g.end(1)

    @staticmethod
    def read_tsv(path):
        with path.open(encoding="utf-8-sig",newline="") as fp:
            return list(csv.DictReader(fp,delimiter="\t"))

    def draw(self,g):
        self.heading(g,"joker-rupture","Безумец и «Разрыв сущности»","Физический удар №5780 и магическая поддержка №5785  /  правила Unity v13",0)
        g.photo(g.image_for(g.appendix.units[578]),g.L,113,64)
        g.para(g.L+78,127,"Безумец выбирает одну случайную живую цель в радиусе 800, телепортируется к ней и бьёт три раза. На применение нужно 1 000 энергии. Навык открывается на первом ранге.",g.CW-78,9.9,14)
        g.txt(g.L+78,177,"К исходной карточке бойца →",8.7,"Semi",self.blue)
        g.link("u578",g.L,112,g.CW,69)
        g.txt(g.L,215,"Когда происходит попадание",13,"Bold")
        g.para(g.L,238,"В боевой таблице пять меток, а в визуальной дорожке три события удара мечом. Unity переносит бойца к цели через 1,16 с и разрешает попадания через 2,17, 2,67 и 3,10 с. Весь клип длится 4,9 с. Дальнейшие удары прекращаются, если цель погибла или перешла на другую сторону.",g.CW,9.5,14)
        g.box(g.L,307,g.CW,83,"#E9F1F3")
        g.txt(g.L+9,327,"Мощность одного попадания до защиты",10.5,"Bold",self.blue)
        g.txt(g.L+9,348,"10 + 30 × (уровень 5780 − 1) + 0,5 × физическая атака",10.2,"Semi")
        g.para(g.L+9,368,"При открытой поддержке добавляется 3 + 150 × (уровень 5785 − 1). По цели с ролью «Танк» порт умножает итог на 1,3.",g.CW-18,9.15,12.5)
        g.txt(g.L,426,"Что меняет «Поддержка»",13,"Bold")
        g.para(g.L,449,"Пятый слот открывается на ранге 12 с уровня навыка 61. При промахе поддержка наносит той же цели магический урон. В Unity его мощность до сопротивления равна 4 + 200 × (уровень 5785 − 1). На уровне 61 это 12 004 магической мощности за промах и +9 003 к силе физического удара. Соответствие двух прибавок исходным полям выбрано по описанию.",g.CW,9.5,14)
        network=self.read_tsv(self.observations.parent/"Арена/физические-контакты-v13.tsv")
        pair=[r for r in network if r["tick"]=="411" and r["actor_id"]=="578" and r["target_id"]=="39"]
        assert [(r["skill_id"],r["result"],r["hp_removed"]) for r in pair]==[("5780","miss","0"),("5785","magic_echo","6410")]
        g.para(g.L,520,"В сетевом матче двух Windows-клиентов на такте 411 Безумец промахнулся по Алхимику №39. При меткости −113,192 и уклонении 5 вероятность промаха составила 28,26%. В тот же такт поддержка сняла 6 410 HP магическим ударом. Оба клиента воспроизвели исход после перезапуска.",g.CW,9.1,13,"Regular",g.mute)
        log=self.observations/"joker-rupture-events.tsv"
        scene=self.observations/"joker-rupture-contact.png"
        if log.is_file() and scene.is_file():
            data=self.read_tsv(log)
            physical=[r for r in data if r["event"]=="Damage" and r["skill"]=="5780"]
            casts=sum(r["event"]=="Ultimate" and r["skill"]=="5780" for r in data)
            first=physical[0]
            self.capture(g,590,scene,"Нажатие ульты в бою кампании Windows.",
                f"На этапе 112 игрок применил «Разрыв сущности» {casts} раз. Журнал записал {len(physical)} физических попаданий. Первое из них сняло у цели №{first['target']} {first['amount'].replace('.',',')} HP. В этом же сценарии проверены исходная анимация и сохранение победы.")
        self.nav(g,"physical-accuracy","Как меткость влияет на физический удар →")

        self.heading(g,"physical-accuracy","Когда физический удар промахивается","Меткость атакующего, уклонение цели и аура Спрутти  /  правила Unity v13",1)
        g.para(g.L,129,"В базовых строках всех 477 бойцов HIT и DODGE равны нулю. Значения в бою меняют снаряжение, ранги, изученные навыки и связи с питомцами. Русские описания называют физические атаки. Числовая зависимость вероятности от двух характеристик выбрана для Unity.",g.CW,9.7,14)
        g.box(g.L,190,g.CW,64,"#E9F1F3")
        g.txt(g.L+10,213,"Перевес уклонения = максимум из 0 и (DODGE цели − HIT атакующего)",10,"Semi",self.blue)
        g.txt(g.L+10,237,"Вероятность промаха = перевес / (300 + перевес)",12,"Bold",self.blue)
        g.para(g.L,281,"При равной или более высокой меткости промах невозможен. Перевес уклонения 100 даёт 25%, перевес 300 — 50%. Магический удар не бросает эту проверку. У выпущенного физического снаряда сохраняется меткость атакующего в момент выстрела.",g.CW,9.5,14)
        g.txt(g.L,351,"Как действует «Хозяин морей»",13,"Bold")
        g.para(g.L,375,"Аура Спрутти уменьшает HIT всех противников. В v12 это было изменение параметра. В v13 оно повышает шанс промаха обычных физических атак. При промахе у цели сохраняются здоровье, энергия от входящего урона и запас физического щита.",g.CW,9.5,14)
        g.txt(g.L,449,"Три связи, изменившие результат первого удара",12.5,"Bold")
        g.para(g.L,471,"В трёх контрольных парах на одном случайном числе герой с пустой связью промахнулся под вражеской аурой Спрутти. При связи уровня 100 Дрейк дал Сирене +30,7 меткости, Финт Ли дал Грому +40,6, Лео дал Охотнице +50,5. Те же удары сняли 444, 515 и 416 HP соответственно.",g.CW,9.55,14)
        log=self.observations/"accuracy-stage55.tsv"
        scene=self.observations/"accuracy-physical-miss.png"
        if log.is_file() and scene.is_file():
            data=self.read_tsv(log)
            counts=Counter(row["event"] for row in data)
            first=next(r for r in data if r["event"]=="Miss")
            chance=f"{float(first['miss_chance'])*100:.2f}".replace(".",",")
            self.capture(g,548,scene,"Надпись «Промах» над целью в Windows.",
                f"На этапе 55 журнал показал {counts['Damage']} попаданий и {counts['Miss']} промахов физических атак противников. На такте {first['tick']} Черный лорд промахнулся по Грому. При HIT {first['hit'].replace('-','−').replace('.',',')} и DODGE 0 шанс составлял {chance}%. У Грома сохранилось {first['HP_after']} HP.")
        g.para(g.L,733,"У Королевы созвездий №603 навык «Укрытие в тенях» повышает уклонение начального состава до конца боя и усиливает «Сияние луны». Лечение второго уровня восстанавливает 40 HP без поддержки, 18 050 с поддержкой уровня 61 и 18 350 с уровнем 62.",g.CW,9.1,13)
        g.link("u603",g.L,717,g.CW,45)
        self.nav(g,"ordinary-octopus","Кольцо и аура Спрутти →")

    def capture(self,g,y,path,caption,text):
        w=267; h=w*9/16
        g.c.drawImage(str(path),g.L,g.H-y-h,w,h)
        g.txt(g.L,y+h+14,caption,8.1,"Semi",g.mute)
        bottom=g.para(g.L+w+15,y+12,text,g.CW-w-15,9.2,13.1)
        assert bottom<y+h
