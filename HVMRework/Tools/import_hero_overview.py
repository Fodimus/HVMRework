"""Render the hero overview windows and the first Paragon ring from build 8782."""
from pathlib import Path
from xml.etree import ElementTree as ET

import numpy as np
from PIL import Image, ImageChops

from battle_figure_rig import Rig
from import_battle_figures import render
from import_hero_card_art import write
from web_ui_skins import ROOT, UI, background, skin


def card_tabs():
    tab = ET.parse(UI / "hero_info/common_window_opened.layout").find(".//Widget[@name='goto_skills']")
    for name, state, key in (("HeroTabNormal", "normal", "NormalColour"),
                             ("HeroTabSelected", "normal_checked", "CheckedColour")):
        frame = skin("nx_common_tab_button_skin", 40, 27, state)
        tint = tab.find(f"Property[@key='{key}']").get("value")
        write(name, ImageChops.multiply(frame, Image.new("RGBA", frame.size, tint)))
    write("HeroRuneInfo", skin("ng_common_info", 27, 20))


def main():
    archive = ROOT.parent / "BattleArenaRPG-184531"
    card_tabs()
    write("OverviewPet", background(441, 320, [
        (6, 33, 429, 280, "pattern:panel"), (12, 39, 417, 24, "nx_common_panel_line")]))
    write("OverviewParagon", background(414, 298, [
        (6, 33, 402, 258, "pattern:panel"), (6, 6, 82, 26, "nx_common_panel_line"),
        (90, 6, 82, 26, "nx_common_panel_line"), (206, 70, 190, 152, "pattern:window"),
        (206, 228, 90, 24, "nx_common_panel_line"), (206, 258, 90, 24, "nx_common_panel_line"),
        (306, 228, 90, 24, "nx_common_panel_line")]))
    potential = [(6, 6, 72, 24, "nx_common_panel_line"), (6, 32, 468, 20, "pattern:panel"),
                 (6, 56, 468, 174, "pattern:panel"), (292, 74, 176, 150, "nx_common_panel_line")]
    potential.extend((86, 74+38*i, 200, 36, "nx_common_panel_line") for i in range(4))
    write("OverviewPotential", background(480, 238, potential))
    write("HeroGrayButton", skin("nx_common_gray_green_button", 70, 28))
    setup = skin("nx_common_gold_button", 18, 18)
    setup.alpha_composite(skin("nx_common_gear", 13, 13), (6, 6))
    write("HeroSetupPet", setup)
    icons = archive / "port-assets/ui-sprites"
    for key, name in (("HeroMana","paragon_mana"),("HeroRareMana","paragon_mana2"),("HeroEssence","essence")):
        write(key, Image.open(icons/f"icons_currency_{name}.png").convert("RGBA"))
    for i, attr in enumerate(("STRENGTH", "INTELLIGENCE", "AGILITY")):
        write("ParagonStat"+str(i), Image.open(UI.parent/f"images/icons/paragon/{attr}_x2.png").convert("RGBA"))

    folder=UI.parent/"images/animations/paragon_ring"
    rig=Rig(archive,folder.name,{"idle_1"},folder=folder)
    duration=rig.clips["idle_1"][0]
    assert duration==4
    sheet=Image.new("RGBA",(1024,1024))
    for i in range(16):
        pose=rig.pose("idle_1",duration*i/16)
        frame=render(pose,.5,np.array([-28,73]),np.array([484,585]))
        sheet.paste(frame,(i%4*256,i//4*256))
    write("HeroParagonRing",sheet)


if __name__=="__main__":
    main()
