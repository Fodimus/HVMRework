"""Render hero relic sockets and their two dialogs from the published client assets."""
import csv
import hashlib
from pathlib import Path

from PIL import Image, ImageChops
from web_ui_skins import ROOT, UI, background, meta, skin

archive = ROOT.parent / "BattleArenaRPG-184531"
destination = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"


def save(name, picture):
    target = destination / (name + ".png")
    picture.save(target, optimize=True)
    meta(target, destination / "Bag.png.meta")


with (archive / "active-catalog.csv").open(encoding="utf-8-sig", newline="") as stream:
    catalog = {entry["path_hash"]: entry for entry in csv.DictReader(stream)}
images = [(f"RelicSocket{q}", f"gamedata/art/common/hero_relic/socket_{q}.nxi") for q in (0,5,6,7)]
images += [(f"RelicCore{q}", f"gamedata/art/common/hero_relic/core_{q}.nxi") for q in (5,6,7)]
images.append(("RelicSocketScene","gamedata/art/actions/relic_chain_slot.nxi"))
for name, logical in images:
    entry = catalog[hashlib.md5(logical.encode()).hexdigest()]
    file = archive / entry["local_file"]
    assert hashlib.md5(file.read_bytes()).hexdigest() == entry["md5"]
    save(name, Image.open(file).convert("RGBA"))
save("RelicSocketCoin", Image.open(archive / "port-assets/ui-sprites/icons_currency_relic_socket_coins.png").convert("RGBA"))
save("RelicSocketSetup", background(300,274,[(6,30,288,238,"#0f222f"),(6,4,60,26,"nx_common_panel_line")]))
save("RelicSocketConfirm", background(256,172,[(6,30,244,108,"#7bafc7")]))
save("RelicPrimaryInfo", background(246,304,[(13,41,219,70,"pattern:panel"),(13,119,219,131,"pattern:panel")]))
def panel(w, h, tint=None):
    pattern = Image.open(UI / "common/nx_panel_background_pattern_x2.png").convert("RGBA")
    result = Image.new("RGBA", (2*w, 2*h))
    for y in range(0, result.height, pattern.height):
        for x in range(0, result.width, pattern.width):
            result.paste(pattern, (x,y))
    if tint:
        result = ImageChops.multiply(result,Image.new("RGBA",result.size,tint))
    result.putalpha(ImageChops.multiply(result.getchannel("A"), skin("nx_common_background_mask",w,h).getchannel("A")))
    return result


hero_panel = Image.new("RGBA",(168,112))
for x,w in ((0,42),(44,40)):
    hero_panel.alpha_composite(panel(w,56,"#b0aeae"), (2*x,0))
save("RelicHeroPanels",hero_panel)
choose = background(480,318,[])
choose.alpha_composite(panel(233,268),(26,74))
choose.alpha_composite(panel(215,268),(504,74))
save("RelicChooseWindow",choose)
save("RelicConfirmButton", skin("nx_common_gold_button",208,28))
