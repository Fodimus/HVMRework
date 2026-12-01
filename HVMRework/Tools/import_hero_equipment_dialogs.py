"""Prepare quick-equip and promotion windows using the shipped layouts and MyGUI atlas."""
from xml.etree import ElementTree

from PIL import Image

from import_unowned_hero_window import write
from web_ui_skins import UI, background, skin, skins


def place_mask(image, node, offset=(0, 0), height_delta=0):
    x, y, w, h = map(int, node.get("position").split())
    colour = node.find("Property[@key='Colour']").get("value")
    layer = Image.new("RGBA", (w*2, (h+height_delta)*2), colour)
    layer.putalpha(skin("nx_common_background_mask", w, h+height_delta).getchannel("A"))
    image.alpha_composite(layer, ((x+offset[0])*2, (y+offset[1])*2))


def build():
    root = ElementTree.parse(UI / "hero_info/fast_upgrade.layout").find("Widget")
    _, _, w, h = map(int, root.get("position").split())
    panel = root.find("Widget[@name='main_panel']")
    for rows in (1, 2):
        extra = (rows - 1)*51
        frame = background(w, h-16+extra, [])
        place_mask(frame, panel.find("Widget[@skin='nx_common_background_mask']"), (13,30))
        place_mask(frame, panel.find("Widget[@name='list']"), (13,14), extra)
        write("HeroEquipAll"+str(rows), frame)
    root = ElementTree.parse(UI / "alerts/improve_hero_dark_wnd.layout").find("Widget")
    _, _, w, h = map(int, root.get("position").split())
    outer = root.find("Widget[@skin='nx_common_background_mask']")
    attrs = outer.find("Widget[@name='attributes']")
    for include_skill in (False, True):
        frame = background(w, h, [])
        place_mask(frame, outer)
        place_mask(frame, attrs, (6,29), -35 if include_skill else 0)
        if include_skill:
            for node in ElementTree.parse(UI / "alerts/skin.xml").iter("Resource"):
                if node.get("type") == "ResourceSkin":
                    skins[node.get("name")] = node
            frame.alpha_composite(skin("list_gradient_blue",221,47),(86,330))
            stroke = skin("stroke_gradient_blue",221,11)
            frame.alpha_composite(stroke,(86,328))
            frame.alpha_composite(stroke,(86,418))
        write("HeroPromotionSkill" if include_skill else "HeroPromotion", frame)
    write("HeroPromotionFrame",skin("nx_hero_cell_frame",80,26))


if __name__ == "__main__":
    build()
