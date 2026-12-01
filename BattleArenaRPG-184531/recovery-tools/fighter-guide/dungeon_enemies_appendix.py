"""Observed Dungeon gates. Portraits, formation order and individual unit-card links."""
import csv
import json

from PIL import Image
from reportlab.lib.utils import ImageReader


def integer(value):
    return f"{value:,}".replace(",", " ")


def load(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


class DungeonEnemiesAppendix:
    def __init__(self, project, sources):
        self.project = project
        self.evidence = load(sources / "dungeon-observations.json")
        self.pages = len(self.evidence["pages"])
        self.floors = {r["Number"]: r for r in load(
            project / "Assets/BattleArena/Dungeon/Resources/BattleArena/Dungeon.json")["Floors"]}
        path = project / "Docs/Наблюдения/Подземелье/unity-expedition.tsv"
        with path.open(encoding="utf-8-sig", newline="") as file:
            expedition = list(csv.DictReader(file, delimiter="\t"))
        assert [int(r["floor"]) for r in expedition] == list(range(1, 11))
        for r in expedition:
            observed = sum(self.evidence["webAttempts"][r["floor"]].values())
            assert float(r["damage"]) == float(r["enemy_max"]) == observed and float(r["enemy_remaining"]) == 0
        self.damage = sum(int(r["damage"]) for r in expedition)
        self.experience = sum(int(r["battle_xp"]) for r in expedition)
        self.kitty = int(expedition[-1]["kitty_stones_end"])
        assert expedition[-1]["milestone_type_id_amount"] == f"1/135/{self.kitty}"

    @staticmethod
    def portrait(g, key):
        for pack in ("main", "additional"):
            candidate = g.ROOT / "port-assets" / pack / "gamedata/art/avatar" / (key + ".jpg")
            if candidate.is_file():
                return candidate
        raise FileNotFoundError(key)

    def draw(self, g):
        units = {r["id"]: r for r in g.units}
        color = g.secColor[2]
        for index, page in enumerate(self.evidence["pages"]):
            floors = page["floors"]
            g.running(2)
            destination = "dungeon-enemies-" + str(index+1)
            g.c.bookmarkPage(destination)
            g.c.addOutlineEntry(f"Подземелье · этажи {floors[0]}–{floors[-1]}", destination,
                                level=0 if index == 0 else 1, closed=False)
            g.txt(g.L, 67, f"СОСТАВЫ ПРОТИВНИКОВ    /    ЭТАЖИ {floors[0]}–{floors[-1]}", 9.5, "Bold", color)
            g.txt(g.L, 104, "Противники Подземелья", 28, "Bold")
            if index == 0:
                intro = ("Портреты стоят в том же порядке, что у ворот. Нажмите на бойца, чтобы открыть его "
                         "характеристики и способности. Здоровье пятёрки измерено по урону в боях веб-версии.")
            else:
                intro = (f"В Windows-сборке отряд прошёл все 10 этажей и снял те же {integer(self.damage)} HP. "
                         f"Команда заработала {self.experience} опыта. После перезапуска сохранились прохождение и "
                         f"{self.kitty} квантов Китти.")
            g.para(g.L, 131, intro, g.CW, 10.1, 14.5)
            g.box(g.L, 167, g.CW, 24, color)
            g.txt(g.L+7, 183, "Этаж", 9.4, "Bold", g.paper)
            g.txt(g.L+62, 183, "Защитники у ворот, слева направо", 9.4, "Semi", g.paper)
            g.txt(g.R-8, 183, "Всего HP", 9.4, "Bold", g.paper, True)
            for row_index, floor in enumerate(floors):
                data = self.floors[floor]
                total = sum(self.evidence["webAttempts"][str(floor)].values())
                if data.get("GateHealth"):
                    assert sum(data["GateHealth"]) == total, floor
                assert len(data["GateUnits"]) == len(data["GatePortraits"]), floor
                y = 192+row_index*68
                if row_index % 2 == 0:
                    g.box(g.L, y, g.CW, 67, "#F4F1ED")
                g.txt(g.L+7, y+23, str(floor), 15, "Bold", color)
                g.txt(g.L+7, y+42, f"Ур. {data['Level']}", 8.7, "Semi")
                stars = data["Stars"]
                star_label = "звезда" if stars == 1 else "звезды" if 2 <= stars <= 4 else "звёзд"
                g.txt(g.L+7, y+56, f"{stars} {star_label}", 8.4, "Semi", g.mute)
                for pos, (unit_id, portrait_key) in enumerate(zip(data["GateUnits"], data["GatePortraits"])):
                    x = g.L+62+pos*77
                    g.photo(self.portrait(g, portrait_key), x, y+3, 31)
                    name = g.title(units[unit_id])
                    size = 8.75
                    while size > 6.8 and g.width(name, "Semi", size) > 74:
                        size -= .2
                    g.txt(x, y+46, name, size, "Semi")
                    g.txt(x, y+59, f"№{unit_id}", 8.2, "Regular", g.mute)
                    g.link(f"u{unit_id}", x-1, y+2, 73, 62)
                g.txt(g.R-8, y+34, integer(total), 13.7, "Bold", color, True)
            g.txt(g.L, 555, page["heading"], 14, "Bold")
            for pos, shot in enumerate(page["shots"]):
                x = g.L + pos*(g.CW+15)/2
                g.txt(x, 577, shot["caption"], 9.25, "Semi", color)
                evidence = self.project / "Docs/Наблюдения/Подземелье" / shot["image"]
                with Image.open(evidence) as raw:
                    frame = raw.crop(shot["crop"]) if shot.get("crop") else raw.copy()
                width = (g.CW-15)/2
                height = min(133, width*frame.height/frame.width)
                width = height*frame.width/frame.height
                g.c.drawImage(ImageReader(frame.convert("RGB")), x, g.H-586-height, width, height)
            bottom = g.para(g.L, 740, page["observation"], g.CW, 9.65, 13.4)
            assert bottom < 783, (floor, bottom)
            if index+1 < self.pages:
                upcoming = self.evidence["pages"][index+1]["floors"]
                label = f"Этажи {upcoming[0]}–{upcoming[-1]} →"
                g.txt(g.R, 791, label, 9.2, "Semi", color, True)
                g.link("dungeon-enemies-"+str(index+2), g.R-125, 778, 125, 20)
            if index:
                previous = self.evidence["pages"][index-1]["floors"]
                g.txt(g.L, 791, f"← Этажи {previous[0]}–{previous[-1]}", 9.2, "Semi", color)
                g.link("dungeon-enemies-"+str(index), g.L, 778, 125, 20)
            g.end(2)
