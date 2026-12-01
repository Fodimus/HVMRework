"""Import the public arena map, league island poses and MyGUI controls into Unity."""
import csv
from hashlib import md5
from io import BytesIO
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from xml.etree import ElementTree

import numpy as np
from PIL import Image

from import_battle_figures import DEFAULT_ARCHIVE as archive, PROJECT, Rig
from ui_illustration_motion import atlas, write_clip
from web_ui_skins import UI, background, meta, skin, skins

sys.path.insert(0,str(archive/"recovery-tools"))
from export_art import entries,texture

out=PROJECT/"Assets/BattleArena/Resources/BattleArena/Presentation/ArenaMap"
out.mkdir(exist_ok=True)
meta(out,out.parent/"FirstEpisode.meta")
catalog={r["path_hash"]:r for r in csv.DictReader((archive/"active-catalog.csv").open(encoding="utf-8-sig"))}


def package(path):
    row=catalog[md5(path.encode()).hexdigest()]
    raw=(archive/row["local_file"]).read_bytes()
    if md5(raw).hexdigest()!=row["md5"]: raise ValueError(path)
    return {Path(str(key)):data for key,data in entries(raw)}


def graphic(name,image):
    dest=out/name
    if dest.suffix==".jpg":
        image.save(dest,quality=94)
    else:
        image.save(dest)
    meta(dest,out.parent/"FirstEpisode/MapHeroes.png.meta")


def panorama():
    skins.update({r.get("name"):r for r in ElementTree.parse(UI/"arena/nx_skin.xml").findall("Resource")})
    skins.update({r.get("name"):r for r in ElementTree.parse(UI/"player_cell/nx_skin.xml").findall("Resource")})
    collection=package("images/scenes/arena/background.bgp")
    desc=ElementTree.fromstring(collection[Path("description.xml")])
    im=Image.new("RGB",(int(desc.attrib["width"]),int(desc.attrib["height"])))
    for tile in desc.findall("img"):
        _,data=texture(collection[Path(tile.attrib["file"])])
        with Image.open(BytesIO(data)) as piece:
            im.paste(piece,(int(tile.attrib["x"]),int(tile.attrib["y"])))
    graphic("Clouds.jpg",im)
    for name,resource,w,h in [
        ("Rating","nx_main_icon_rating",50,50),("Replays","nx_main_icon_replay",50,50),
        ("Panel","nx_common_panel_line",166,22),("Search","nx_common_red_button",120,28),
        ("Previous","nx_common_big_pointer_left",29,49),("Next","nx_common_big_pointer_right",29,49),
        ("Flag","nx_arena_flag",65,50)]:
        image=skin(resource,w,h)
        if skins[resource].find("BasisSkin/State[@name='normal'][@flip='h']") is not None:
            image=image.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        graphic(name+".png",image)
    graphic("Shield.png",Image.open(archive/"port-assets/additional/gamedata/art/actions/arena_schield.png"))
    graphic("Coin.png",Image.open(archive/"port-assets/ui-sprites/icons_currency_arena_coins.png"))
    graphic("Soul.png",Image.open(UI.parent/"images/icons/soul_x2.png"))
    graphic("AvatarFrame.png",skin("nx_main_avatar_frame",52,52,"normal_0"))
    graphic("AvatarMask.png",skin("nx_player_cell_mask_44",44,44))
    graphic("TeamLevel.png",skin("nx_player_level_star_micro",22,22))
    graphic("RelicCoin.png",Image.open(archive/"port-assets/ui-sprites/icons_currency_relic_coins.png"))
    graphic("LeagueCard.png",background(388,281,[
        (6,30,377,245,"pattern:panel"),(163,55,213,50,"pattern:window"),
        (163,120,213,50,"pattern:window"),(13,192,363,72,"pattern:window")]))
    graphic("MatchSearch.png",background(359,166,[(13,41,333,78,"pattern:panel")]))
    graphic("Victory.png",Image.open(UI/"battle_end/header_gold_x2.png"))
    graphic("Defeat.png",Image.open(UI/"battle_end/header_blue_x2.png"))
    graphic("Outcome.png",background(480,320,[(12,101,456,130,"pattern:panel")]))


def league_catalog():
    definitions=json.loads((PROJECT/"Server/GuildService/ArenaLeagues.json").read_text(encoding="utf-8"))
    exchanges=json.loads((PROJECT/"Assets/BattleArena/Quests/Daily/Source~/item_requests.json").read_text(encoding="utf-8"))["item_requests"]
    chest_types=json.loads((PROJECT/"Server/GuildService/ArenaChestLoot.json").read_text(encoding="utf-8"))["types"]
    rewards={row["type"]:row["rewards"] for row in chest_types}
    manifest=[]
    for league in definitions["leagues"]:
        n=league["id"]
        trade=next(row for row in exchanges if row["league"]==n)
        quality=next(item for group in trade["categories"] if group["category"]==4 for item in group["qualities"] if item["quality"]==3)
        prizes=[]
        for i,key in enumerate(("arena_silver","arena_gold","arena_royal","arena_heroes"),1):
            level=max(1,n)
            guaranteed={r["type"]:r["amount"] for r in rewards[key] if r["level_from"]<=level
                        and (not r.get("level_to") or level<=r["level_to"])}
            prizes.append({"type":i,"coins":guaranteed.get(6,0),"relicCoins":guaranteed.get(12,0)})
        origin=[195,250,230,225][n] if n<4 else 256
        manifest.append({**league,"originX":origin,"request":quality["request"],"donate":quality["send"],"chests":prizes})
    path=out/"Leagues.json"
    path.write_text(json.dumps({"leagues":manifest},ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    meta(path,out.parent/"SecretBook/Chapter1.json.meta")
    return manifest


def islands(leagues):
    for league in leagues:
        n=league["id"]
        with TemporaryDirectory() as tmp:
            folder=Path(tmp)
            for name,data in package(f"images/scenes/arena/leagues/arena_{n}.nxa").items():
                if name.suffix==".nxi":
                    ext,data=texture(data);name=name.with_suffix(ext)
                (folder/name).write_bytes(data)
            rig=Rig(archive,"arena_"+str(n),{"loop"},folder=folder)
            images={key:Image.fromarray(pixels) for key,pixels in rig.regions.items()}
            coords=atlas(images,out/f"League{n}Atlas.png",2048)
            write_clip(rig,"loop",out/f"League{n}Motion.bytes",coords,list(images),
                       np.array([0.,0.]),np.array([512.,512.]),12,True)


if __name__=="__main__":
    panorama()
    islands(league_catalog())
