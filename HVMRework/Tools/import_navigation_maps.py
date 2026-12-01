"""Bake the city panorama and retain original city/chapter coordinates for Unity."""
import json
import shutil
from pathlib import Path
import xml.etree.ElementTree as ET

import numpy as np
from PIL import Image, ImageEnhance

from battle_figure_rig import Rig
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, render


RESOURCES = PROJECT / "Assets/BattleArena/Resources/BattleArena"
OUT = RESOURCES / "Presentation/City"
ROUTES = {1: "Кампания", 2: "Арена", 3: "Космопорт", 4: "Мастерская сундуков", 5: "Зал магии",
          6: "Альянс", 7: "Портал времени", 9: "Рынок", 14: "Портал испытаний",
          15: "Остров стражей", 18: "Турнир", 19: "Подземелье", 22: "Питомцы", 28: "Титаны"}
# Several timed offers share an anchor; they are separate from the permanent city.
TIMED = {21, 25, 26, 27, 29}


def content(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def bake_building(root, row):
    name = row.get("animation")
    if name is None:
        with Image.open(root / (row["name"] + ".png")) as im:
            return im.convert("RGBA"), 0, 0
    rig = Rig(DEFAULT_ARCHIVE, name, {"idle", "idle_1", "idle1"}, folder=root/name)
    rig.clips["setup"] = (0, [])
    clip = next(key for key in ("idle", "idle_1", "idle1", "setup") if key in rig.clips)
    pose = rig.pose(clip, 0)
    points = np.concatenate([draw.vertices for draw in pose])
    low, high = np.floor(points.min(axis=0)) - 1, np.ceil(points.max(axis=0)) + 1
    frame = render(pose, 1, low, high)
    bounds = frame.getchannel("A").getbbox()
    if not bounds:
        raise ValueError("Empty city building: " + name)
    return frame.crop(bounds), int(low[0]+bounds[0]), int(low[1]+bounds[1])


def main():
    tables = DEFAULT_ARCHIVE / "game-tables/embedded"
    root = DEFAULT_ARCHIVE / "port-assets/main/images/scenes/main/map"
    OUT.mkdir(parents=True, exist_ok=True)
    desc = ET.parse(root / "bg5/description.xml").getroot()
    city = Image.new("RGB", (int(desc.attrib["width"]), int(desc.attrib["height"])))
    for tile in desc.findall("img"):
        source = root / "bg5" / Path(tile.attrib["file"]).with_suffix(".jpg")
        with Image.open(source) as picture:
            city.paste(picture, (int(tile.attrib["x"]), int(tile.attrib["y"])))

    buildings = []
    eligible = [r for r in content(tables/"building_types.json") if r["id"] not in TIMED]
    for row in sorted(eligible, key=lambda r: (r.get("order", 0), r["position"]["y"]+r["origin"]["y"])):
        frame, dx, dy = bake_building(root, row)
        x, y = row["position"]["x"], row["position"]["y"]
        if row["id"] in ROUTES:
            frame.save(OUT / f"Building{row['id']}.png", optimize=True)
            buildings.append(dict(Id=row["id"], Name=ROUTES[row["id"]], X=x+dx, Y=y+dy,
                                  Width=frame.width, Height=frame.height, AnchorX=x+row["origin"]["x"],
                                  AnchorY=y+row["origin"]["y"]))
        else:
            if row["name"] not in ("waterfall1", "waterfall2"):
                frame = ImageEnhance.Color(frame).enhance(.55)
            city.paste(frame, (x+dx,y+dy), frame)
    city.save(OUT/"Panorama.jpg", quality=92)
    shutil.copyfile(DEFAULT_ARCHIVE/"port-assets/ui-sprites/scenes_ui_lock.png", OUT/"ChapterLock.png")

    chapters = []
    for row in content(tables/"campaign_map.json"):
        chapter_id = row["id"]
        with Image.open(RESOURCES/f"Presentation/Maps/Chapter{chapter_id}.png") as island:
            chapters.append(dict(Id=chapter_id, X=row["position"]["x"], Y=row["position"]["y"],
                                 Width=island.width, Height=island.height, AnchorX=row["origin"]["x"],
                                 AnchorY=row["origin"]["y"], Order=row.get("order",0)))
    if len(buildings) != len(ROUTES) or {r["Id"] for r in chapters} != set(range(1,25)):
        raise ValueError("Missing city routes or chapters")
    payload = dict(Width=city.width, Height=city.height, Buildings=buildings, Chapters=chapters)
    (RESOURCES/"NavigationMaps.json").write_text(json.dumps(payload,ensure_ascii=False,indent=2)+"\n", encoding="utf-8")
    print(f"{city.size}, {len(buildings)} city routes, {len(chapters)} chapters")


if __name__ == "__main__":
    main()
