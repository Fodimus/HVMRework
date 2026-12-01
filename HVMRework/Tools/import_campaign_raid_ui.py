"""Build the campaign raid window and the controls shown on the published guest account."""
from pathlib import Path
from xml.etree import ElementTree as ET
from web_ui_skins import ROOT, UI, background, skin, meta

out = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/FirstEpisode"

def save(name, texture):
    path = out / (name + ".png")
    texture.save(path, optimize=True)
    meta(path, out.parent / "Interface/Star.png.meta")

def rect(widget):
    return tuple(map(int, widget.get("position").split()))

card = ET.parse(UI / "battle_start/campaign_window.layout").find("Widget")
panels = [(7, 30, 345, 277, "#79aec5")]
for box in card.findall("Widget"):
    if box.get("skin") == "nx_common_panel":
        panels.append((*rect(box), "pattern:panel"))
panels.extend([(19, 134, 321, 26, "nx_common_panel_line"), (5, 4, 70, 26, "nx_common_panel_line")])
save("RaidStageWindow", background(359, 312, panels))
save("RaidReceiptWindow", background(362, 266, [(7, 30, 348, 229, "#80b0c6"),
     (13, 50, 336, 75, "pattern:panel"), (13, 151, 336, 57, "pattern:panel"),
     (5, 4, 70, 26, "nx_common_panel_line")]))
save("RaidCount", skin("nx_common_gray_button", 80, 28))
save("SquadPetWindow", background(448, 301, [
    (8, 33, 433, 222, "#79aec5"), (8, 258, 433, 34, "#79aec5")]))
for key, style in [("TierTwoStar", "nx_common_hero_upgrade_star"), ("TierThreeStar", "nx_common_hero_up_gold_star")]:
    save(key, skin(style, 15, 15))
templates = ET.parse(UI / "common/nx_templates.xml")
for key, direction in [("RaidLess", "prev"), ("RaidMore", "next")]:
    root = templates.find(f".//Resource[@name='nx_common_button_{direction}']/Widget")
    _, _, width, height = rect(root)
    face = skin(root.get("skin"), width, height, "disabled")
    arrow = root.find("Widget")
    x, y, w, h = rect(arrow)
    face.alpha_composite(skin(arrow.get("skin"), w, h), (2*x, 2*y))
    save(key, face)
