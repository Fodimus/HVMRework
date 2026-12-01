"""Export Titan map coordinates, original PvE flags and Titan UI icons from the published assets."""
import json
import re
import shutil
from pathlib import Path

import numpy as np
from PIL import Image
from battle_figure_rig import Rig
from import_battle_figures import DEFAULT_ARCHIVE, PROJECT, render


def main():
    tables = DEFAULT_ARCHIVE / "game-tables/embedded"
    art = DEFAULT_ARCHIVE / "port-assets"
    output = PROJECT / "Assets/BattleArena/Titans/Resources/BattleArena/TitanMaps"
    output.mkdir(parents=True, exist_ok=True)
    def rows(name):
        return json.loads((tables / (name+".json")).read_bytes())
    def point(row):
        return dict(Id=row["id"], Kind=row["animation"], X=row["position"]["x"], Y=row["position"]["y"],
                    OriginX=row["origin"]["x"], OriginY=row["origin"]["y"])

    home = [point(r) for r in rows("titans_home_map") if r["name"] != "bg"]
    places = [dict(point(r), Opponent=r["opponent_id"]) for r in rows("titans_pve_map")]
    assert [p["Id"] for p in places] == list(range(1,97)) and len(home)==6
    background = art / "additional/gamedata/art/backgrounds/titans_pve_map.jpg"
    with Image.open(background) as im:
        width,height = im.size
    shutil.copyfile(background,output/"Landscape.jpg")
    markers = []
    for name in sorted({p["Kind"] for p in places}):
        rig = Rig(DEFAULT_ARCHIVE, name, {"active"}, folder=art/"main/images/scenes/titans_pve/map"/name)
        pose = rig.pose("active",0)
        vertices = np.concatenate([d.vertices for d in pose])
        low = np.floor(vertices.min(axis=0))-1
        high = np.ceil(vertices.max(axis=0))+1
        frame = render(pose,1,low,high)
        bounds = frame.getchannel("A").getbbox()
        assert bounds
        frame = frame.crop(bounds)
        frame.save(output/(name+".png"),optimize=True)
        markers.append(dict(Kind=name,X=int(low[0])+bounds[0],Y=int(low[1])+bounds[1],
                            Width=frame.width, Height=frame.height))
    icons = {"Book":"main/ui/titans/icon_book_x2.png", "Items":"additional/gamedata/art/titans/action_quantum.png",
             "Market":"additional/gamedata/art/titans/pass_shop.png", "Arena":"ui-sprites/icons_currency_titans_arena_attack.png"}
    for icon,name in icons.items():
        shutil.copyfile(art/name,output/(icon+".png"))
    chest = art/"main/images/chests/titan_pairs.atlas"
    region = re.search(r"Chest/_0049_silver_dark\s+rotate: false\s+xy: (\d+),(\d+)\s+size: (\d+),(\d+)",
                       chest.read_text(encoding="utf-8"))
    x,y,w,h = map(int,region.groups())
    with Image.open(chest.with_suffix(".png")) as sheet:
        im = sheet.convert("RGBA").crop((x,y,x+w,y+h))
        im.crop(im.getchannel("A").getbbox()).save(output/"Chest.png")
    potion_rows = json.loads((PROJECT/"Assets/BattleArena/Titans/Source~/titan-potions.json").read_bytes())
    potions = [dict(ItemId=r["id"],Experience=r["exp"]) for r in potion_rows if r["category"]==17]
    data = dict(Width=width,Height=height,Home=home,Points=places,Markers=markers,Potions=potions)
    (output/"Maps.json").write_text(json.dumps(data,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")


if __name__=="__main__":
    main()
