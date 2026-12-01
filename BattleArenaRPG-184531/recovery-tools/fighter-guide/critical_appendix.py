"""Two special shots, critical hit resolution and the tested pet bonds in Unity v14."""
import csv
import json


class CriticalAppendix:
    pages=3
    accent="#875128"
    pale="#F7EFE3"

    def __init__(self,project):
        evidence=project/"Assets/BattleArena/Combat/Source~/CriticalShots.json"
        data=json.loads(evidence.read_bytes())
        self.skills={entry["id"]:entry for owner in data["owners"] for entry in owner["assignments"]}
        assert self.skills[5823]["skill"]["tile_speed_xy"]==500 and self.skills[5502]["skill"]["track_type"]==0
        assert [(self.skills[n]["slot"]["unlock"],self.skills[n]["slot"]["init_level"]) for n in (5502,5823)]==[(2,1),(4,21)]
        self.path=project/"Docs/Наблюдения/Навыки"
        self.log=self.read(self.path/"critical-shots-stage113.tsv")

    @staticmethod
    def read(path):
        if not path.exists(): return []
        with path.open(encoding="utf-8-sig",newline="") as fp: return list(csv.DictReader(fp,delimiter="\t"))

    def heading(self,g,key,title,sub,level):
        g.c.bookmarkPage(key)
        g.c.addOutlineEntry(title,key,level=level,closed=False)
        g.txt(g.L,28,"BATTLE ARENA",9,"Bold")
        g.txt(g.R,28,"Приложение З  /  Критические удары",8.4,"Semi",self.accent,True)
        g.line(g.L,37,g.R)
        g.txt(g.L,72,title,22,"Bold")
        g.txt(g.L,94,sub,10,"Semi",self.accent)

    def next(self,g,key,label):
        g.txt(g.R,783,label,9,"Semi",self.accent,True)
        g.link(key,g.R-290,767,290,24)
        g.end(1)

    def card(self,g,uid,text):
        g.photo(g.image_for(g.appendix.units[uid]),g.L,115,70)
        g.para(g.L+83,130,text,g.CW-83,10,14)
        g.txt(g.L+83,184,"Характеристики и остальные способности героя →",8.7,"Semi",self.accent)
        g.link("u"+str(uid),g.L,113,g.CW,81)

    def formula(self,g,formula,comment):
        g.box(g.L,233,g.CW,76,self.pale)
        g.txt(g.L+12,254,"Мощность до крита, брони и щита",9.2,"Semi",self.accent)
        g.txt(g.L+12,275,formula,12,"Bold")
        g.txt(g.L+12,296,comment,9.3)

    @staticmethod
    def number(raw):
        number=float(raw)
        return f"{number:,.2f}".replace(","," ").replace(".",",").rstrip("0").rstrip(",")

    def combat(self,g,id,screenshot,desc):
        hits=[r for r in self.log if r["event"]=="Damage" and r["skill"]==str(id) and float(r["amount"])>0]
        if not hits: return
        first=hits[0]; counts=sum(r["critical"]=="True" for r in hits)
        assert id!=5823 or counts==len(hits)
        chosen=[r for r in self.log if r["event"]=="Attack" and r["skill"]==str(id)]
        hpField="eligible_HP_min" if id==5823 else "eligible_HP_max"
        assert chosen and all(r["HP_after"]==r[hpField] for r in chosen)
        g.txt(g.L,562,"Что произошло на этапе 113",12.5,"Bold")
        path=self.path/screenshot; w=263; h=w*9/16; y=579
        g.c.drawImage(str(path),g.L,g.H-y-h,w,h)
        g.txt(g.L,y+h+15,desc,8.1,"Semi",g.mute)
        totals=f"Попаданий: {len(hits)}. Критических: {counts}."
        body=(f"{totals} На такте {first['tick']} у цели №{first['target']} было {self.number(first['HP_before'])} HP. "
              f"Удар снял {self.number(first['amount'])} HP, осталось {self.number(first['HP_after'])}. "
              "Клиент сохранил победу отряда.")
        if id==5502:
            ordinary=next(r for r in hits if r["critical"]=="False")
            same=next(r for r in hits if r["target"]==ordinary["target"] and r["critical"]=="True" and float(r["HP_after"])>0)
            body=(f"{totals} По цели №{ordinary['target']} патрон снял {self.number(ordinary['amount'])} HP обычным попаданием и "
                  f"{self.number(same['amount'])} HP критическим. Видимая надпись над бойцом совпала с журналом.")
        end=g.para(g.L+w+15,y+15,body,g.CW-w-15,9.4,14)
        assert end<y+h

    def draw(self,g):
        self.heading(g,"critical-fire","Алая жрица. Воспламенение","№5823  /  физический снаряд  /  автоматический навык",0)
        self.card(g,582,"Жрица выбирает одного противника с наименьшим текущим запасом здоровья в радиусе 600. Навык открывается на ранге 4 с уровня 21. Успешное физическое попадание всегда критическое.")
        self.formula(g,"10 + 20 × (уровень навыка − 1) + физическая атака","При открытии на уровне 21 к текущей атаке прибавляется 410.")
        g.txt(g.L,350,"Как снаряд находит цель",13,"Bold")
        g.para(g.L,374,"Анимация длится 1,33 с. Через 1 с Жрица выпускает огонь, который следует за выбранной целью со скоростью 500 единиц/с. Даже вблизи на полёт отводится минимум 0,24 с. Если цель погибнет или перейдёт на сторону Жрицы, снаряд исчезнет. За применение Жрица получает 290 энергии. Начальная и повторная перезарядки составляют 6 с, общая — 3 с.",g.CW,9.7,14.4)
        g.txt(g.L,464,"Откуда берётся дополнительная атака",13,"Bold")
        g.para(g.L,488,"«Зеленый огонь» №5824 открывается на ранге 7 и добавляет 3 + 50 × (уровень − 1) к физической атаке. На начальном уровне 41 это 2 003. Пятый навык «Очищение огнем» усиливает ульту «Расплата».",g.CW,9.7,14.4)
        self.combat(g,5823,"critical-shots-fireball.png","Полёт огня в кампании Windows.")
        self.next(g,"critical-cartridge","Дикая кошка и «Пробивающий патрон» →")

        self.heading(g,"critical-cartridge","Дикая кошка. Пробивающий патрон","№5502  /  физическое попадание  /  автоматический навык",1)
        self.card(g,550,"Дикая кошка выбирает противника с наибольшим текущим запасом здоровья в радиусе 300. Навык открывается на ранге 2 с уровня 1. Русское описание указывает высокую вероятность крита.")
        self.formula(g,"10 + 30 × (уровень навыка − 1) + физическая атака","Нижний порог шанса критического удара в Unity составляет 75%.")
        g.txt(g.L,347,"Когда попадает патрон",13,"Bold")
        g.para(g.L,370,"Из 1,67 с анимации до попадания проходит 1,03 с. В исходной строке задан эффект взрыва на цели. При применении Кошка получает 150 энергии. До первой готовности проходит 6 с, повторная перезарядка занимает 5 с, общая — 3 с.",g.CW,9.7,14.2)
        g.txt(g.L,441,"«Разрывная пуля» и три добивания",13,"Bold")
        g.para(g.L,464,"На ранге 12 пассивный навык №5505 даёт 10 + 30 × (уровень − 1) личной атаки. Каждое убийство ультой «Тройной выстрел» добавляет к следующим попаданиям этой ульты ещё 20 + 50 × (уровень №5505 − 1). Предел — три усиления за бой. При начальном уровне 61 это 1 810 личной атаки и до 9 060 к ульте. Убийство патроном сохраняет прежнее число усилений.",g.CW,9.7,14.2)
        self.combat(g,5502,"critical-shots-contact.png","Критическое попадание патрона в кампании Windows.")
        self.next(g,"critical-rules","Общие правила критического попадания →")

        self.heading(g,"critical-rules","Как рассчитывается критический урон","Физический и магический рейтинги  /  правила Unity v14",1)
        g.para(g.L,132,"У попавшего физического удара проверяется физический рейтинг, у магического — магический. В рейтинг входят собственные характеристики, экипировка, связь питомца и действующие ауры. Снаряд сохраняет значение на момент выпуска.",g.CW,10,14.6)
        g.box(g.L,195,g.CW,88,self.pale)
        g.txt(g.L+12,218,"R = максимум из нуля и рейтинга атакующего",10,"Semi",self.accent)
        g.txt(g.L+12,243,"Шанс = R / (300 + R) × коэффициент навыка / 100",12.2,"Bold")
        g.txt(g.L+12,266,"При R = 300 коэффициент 100 даёт 50%, а коэффициент 50 даёт 25%.",9.4)
        g.para(g.L,313,"У 1 998 из 2 388 исходных навыков коэффициент равен 100, у 383 — нулю. Свойство также принимает значения 50, 70 и 110. Знаменатель с константой 300, усиление мощности в 1,5 раза и нижний порог 75% для патрона выбраны для Unity. Точные проценты веб-версии требуют отдельного измерения.",g.CW,9.7,14.4)
        g.txt(g.L,402,"Почему тип урона имеет значение",13,"Bold")
        g.para(g.L,426,"У Сирены №5 «Воющий шторм» №50 масштабируется от физической атаки и наносит магический урон. За вероятность критического удара отвечает магический рейтинг. У лечения и постепенной потери HP свои правила. Физическое уклонение и иммунитет цели проверяются до крита.",g.CW,9.7,14.4)
        g.link("u5",g.L,411,g.CW,69)
        g.txt(g.L,506,"Восемь связей питомцев изменили исход попадания",13,"Bold")
        g.para(g.L,529,"На уровне связи 100 и ранге питомца 12 четыре связи с физическим рейтингом и четыре с магическим превратили обычный удар в критический в одинаковых парах контрольных боёв. Например, №5118 у Сирены изменил базовый удар с 444 до 666 HP, №5138 у неё же изменил «Воющий шторм» с 1 958 до 2 937 HP, №5119 у Грома — с 1 763 до 2 644 HP.",g.CW,9.7,14.4)
        g.link("pet-list-0",g.L,514,g.CW,82)
        self.ordinary_critical(g)
        self.next(g,"critical-fire","К «Воспламенению» Алой жрицы →")

    def ordinary_critical(self,g):
        records=[r for r in self.read(self.path/"critical-stage112.tsv") if r["skill"]=="50"]
        if not records: return
        example=next(r for r in records if r["tick"]=="997" and r["target"]=="103")
        assert example["critical"]=="True" and float(example["amount"])==4545
        hits=[r for r in records if r["target"]=="32"]
        assert [r["amount"] for r in hits]==["2528","3792"] and sum(r["critical"]=="True" for r in records)==3
        g.txt(g.L,618,"«Воющий шторм» в Windows",12.6,"Bold")
        w=234; h=w*9/16; y=630
        g.c.drawImage(str(self.path/"critical-stage112-storm.png"),g.L,g.H-y-h,w,h)
        g.txt(g.L,y+h+13,"Магический крит по Вспышке на этапе 112.",8.1,"Semi",g.mute)
        body=("У трёх из шести контактов сработал крит. По одной цели шторм снял 2 528 и 3 792 HP. "
              "На такте 997 он снял у Вспышки 4 545 HP, с 6 975 до 2 430. Золотая надпись показывает "
              "потерю здоровья после защиты, округления и ограничения остатком HP.")
        end=g.para(g.L+w+14,y+12,body,g.CW-w-14,9.15,13.1)
        network=self.read(self.path.parent/"Арена/критические-попадания-v14.tsv")
        pair=[r for r in network if r["tick"] in ("1228","1242") and r["skill_id"]=="5500" and r["seat"]=="0" and r["actor_id"]==r["target_id"]=="550"]
        assert {(r["result"],r["hp_removed"]) for r in pair}=={("normal","1644"),("critical","2466")}
        end=g.para(g.L+w+14,end+4,"Два клиента также воспроизвели сетевой бой до хода 54. У Дикой кошки один и тот же навык по одной цели снял 1 644 HP обычным ударом и 2 466 HP критическим.",g.CW-w-14,8.8,12.1,"Regular",g.mute)
        assert end<y+h+8
