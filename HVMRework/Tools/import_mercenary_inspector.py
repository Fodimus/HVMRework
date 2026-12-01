"""Recover the camp's read-only fighter card and its navigation from the shipped MyGUI resources."""
from xml.etree import ElementTree as ET
from PIL import Image, ImageChops

from web_ui_skins import ROOT, UI, background, meta, skin, skins

dest = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
for row in ET.parse(UI / "hero_info/skin.xml").iter("Resource"):
    if row.get("type") == "ResourceSkin":
        skins[row.get("name")] = row


def save(name, image):
    path = dest / (name + ".png")
    image.save(path, optimize=True)
    meta(path, dest / "HeroDetail.png.meta")


def tint(image, value):
    rgb = bytes.fromhex(value.lstrip("#"))
    channels = image.split()
    return Image.merge("RGBA", [channels[i].point(lambda n, f=f: n * f // 255)
                                for i, f in enumerate(rgb)] + [channels[3]])

def panel(kind, width, height):
    if kind == "nx_common_panel_light":
        return skin("nx_common_panel_fill", width, height)
    assert kind == "nx_common_panel"
    tile = Image.open(UI / "common/nx_panel_background_pattern_x2.png").convert("RGBA")
    surface = Image.new("RGBA", (2 * width, 2 * height))
    for y in range(0, surface.height, tile.height):
        for x in range(0, surface.width, tile.width):
            surface.paste(tile, (x, y))
    surface.putalpha(ImageChops.multiply(surface.getchannel("A"),skin("nx_common_background_mask",width,height).getchannel("A")))
    return surface


layout = ET.parse(UI / "mercenary/hero_window.layout")
frame = skin("nx_hero_info_fill_dark_blue", 480, 310)
for name in ("client_bg_left_bottom", "client_bg_right"):
    widget = layout.find(f".//Widget[@name='{name}']")
    x, y, w, h = map(int, widget.get("position").split())
    tile = panel(widget.get("skin"), w, h)
    frame.alpha_composite(tint(tile, widget.find("Property[@key='Colour']").get("value")), (x * 2, y * 2))
frame.alpha_composite(skin("nx_common_background_frame", 480, 310))
save("MercenaryHeroCard", frame)
left = skins["nx_common_big_pointer_left"].find("BasisSkin/State[@name='normal']")
assert left.get("flip") == "h"
save("MercenaryPrevious", skin("nx_common_big_pointer_left", 29, 49).transpose(Image.Transpose.FLIP_LEFT_RIGHT))
save("MercenaryNext", skin("nx_common_big_pointer_right", 29, 49))
save("MercenaryListCell", panel("nx_common_panel", 165, 56))
save("MercenarySendPrompt", background(226, 135, []))
