"""Bake the published roster's upgrade markers, quantum icons and two progress-bar sizes."""
from xml.etree import ElementTree

from PIL import Image

from import_unowned_hero_window import write
from web_ui_skins import UI, background, skin, skins


def write_roster_frame():
    # nx_common_window.client_bg is nx_common_panel_light with a six-unit margin.
    frame=background(460,320,[])
    pane=Image.new("RGBA",(896,568),"#7bafc7")
    pane.putalpha(skin("nx_common_panel_fill",448,284).getchannel("A"))
    frame.alpha_composite(pane,(12,60))
    write("Heroes",frame)


if __name__ == "__main__":
    write_roster_frame()
    tile=Image.open(UI / "common/nx_panel_background_pattern_x2.png").convert("RGBA")
    plate=Image.new("RGBA",(412,128))
    for y in range(0,plate.height,tile.height):
        for x in range(0,plate.width,tile.width):
            plate.paste(tile,(x,y))
    plate.putalpha(skin("nx_common_background_mask",206,64).getchannel("A"))
    write("RosterPlate",plate)
    for node in ElementTree.parse(UI / "hero_info/skin.xml").iter("Resource"):
        if node.get("type") == "ResourceSkin":
            skins[node.get("name")] = node
    write("RosterSkillUp", skin("nx_common_green_array_up", 15, 15))
    write("RosterGearPlus", skin("ng_hero_info_icon_plus_outline", 12, 12))
    for state in (0, 2):
        icon = skin("nx_equip_search", 45, 45, "normal_" + str(state))
        write("RosterSearch" + str(state), icon)
    for shape in ("sphere", "unic_sphere", "legend_sphere"):
        write("Roster_" + shape, Image.open(UI.parent / ("images/icons/loot/icon_" + shape + "_x2.png")).convert("RGBA"))
    for size, w, h in (("Small", 75, 12), ("Large", 117, 16)):
        write("RosterBar" + size, skin("nx_common_progress_bg", w, h))
        fill = skin("nx_common_progress_fg_mask", w, h)
        orange = Image.new("RGBA", fill.size, (254, 113, 0, 255))
        orange.putalpha(fill.getchannel("A"))
        orange.alpha_composite(skin("nx_common_progress_fg_overlay", w, h))
        write("RosterFill" + size, orange)
