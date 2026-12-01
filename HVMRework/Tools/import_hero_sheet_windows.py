"""Bake original hero dialog skins and the two authored summon-effect timelines."""
from xml.etree import ElementTree

import numpy as np
from PIL import Image, ImageChops

from battle_figure_rig import Rig
from import_battle_figures import render
from web_ui_skins import ROOT, UI, background, meta, skin


def write(name, image):
    dest = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
    path = dest / (name + ".png")
    image.save(path, optimize=True)
    meta(path, dest / "Bag.png.meta")


def frame(layout):
    root = ElementTree.parse(UI / layout).find("Widget")
    _, _, width, height = map(int, root.get("position").split())
    result = background(width, height, [])
    tile = Image.open(UI / "common/nx_panel_background_pattern_x2.png").convert("RGBA")

    def paint(node, left, top):
        x, y, w, h = map(int, node.get("position").split())
        x, y = x + left, y + top
        source = node.get("skin")
        if source in ("nx_common_panel", "nx_common_panel_light"):
            mask = skin("nx_common_background_mask", w, h).getchannel("A")
            patch = Image.new("RGBA", mask.size, "#78aabe")
            if source == "nx_common_panel":
                for ty in range(0, patch.height, tile.height):
                    for tx in range(0, patch.width, tile.width):
                        patch.paste(tile, (tx, ty))
            patch.putalpha(ImageChops.multiply(patch.getchannel("A"), mask))
            result.alpha_composite(patch, (2*x, 2*y))
        elif source == "nx_common_panel_line":
            result.alpha_composite(skin(source, w, h), (2*x, 2*y))
        for child in node.findall("Widget"):
            if child.find("Property[@key='Visible'][@value='false']") is None:
                paint(child, x, y)

    for child in root.findall("Widget"):
        if child.find("Property[@key='Visible'][@value='false']") is None:
            paint(child, 0, 0)
    return result


def summon_effects():
    archive = ROOT.parent / "BattleArenaRPG-184531"
    folder = UI.parent / "images/scenes/new_hero/hero_show_stand"
    rig = Rig(archive, folder.name, {"start", "loop"}, folder=folder)
    # The authored effect rig is drawn at 0.2. Keep its origin fixed at the actor's feet.
    for clip in ("start", "loop"):
        sheet = Image.new("RGBA", (4*384, 4*256))
        for index in range(16):
            pose = rig.pose(clip, rig.clips[clip][0]*index/16, allow_empty=True)
            if pose:
                frame = render(pose, .20, np.array([-960, -1080]), np.array([960, 200]))
                sheet.paste(frame, (index%4*384, index//4*256))
        write("HeroReveal" + clip.title(), sheet)


if __name__ == "__main__":
    write("HeroParameters", frame("hero_info/hero_info_atribs_window.layout"))
    write("HeroEvolutionResult", frame("alerts/improve_hero_window.layout"))
    write("HeroStoneSources", frame("alerts/how_to_get_window.layout"))
    write("HeroStoneSourcesShort", frame("alerts/how_get_legend_hero_window.layout"))
    write("HeroListThumb", skin("nx_common_scroll_bar", 8, 27))
    forward = skin("nx_common_blue_button", 25, 26)
    forward.alpha_composite(skin("nx_common_arrow_forward", 17, 17), (8, 8))
    write("HeroSourceForward", forward)
    write("HeroStarFilled", skin("nx_common_star_outline", 16, 15, "normal"))
    write("HeroStarOutline", skin("nx_common_star_outline", 16, 15, "disabled"))
    for suffix, icon in [("Normal", "sphere"), ("Legend", "legend_sphere"), ("Unique", "unic_sphere")]:
        write("HeroSource" + suffix, Image.open(UI.parent / ("images/icons/loot/icon_" + icon + "_x2.png")))
    write("HeroRevealStand", Image.open(UI.parents[1] / "additional/gamedata/art/common/heroes_stands/hero_stand_gothic.png"))
    write("HeroRevealLegendStand", Image.open(UI.parents[1] / "additional/gamedata/art/common/heroes_stands/hero_stand_leg.png"))
    summon_effects()
