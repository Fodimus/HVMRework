"""Bake inventory and shared controls from the published UI atlas and window layouts."""
from PIL import Image, ImageChops
from io import BytesIO
from xml.etree import ElementTree as ET
from web_ui_skins import ROOT, UI, background, meta, skin
from import_hero_roster_art import write_roster_frame

out = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
out.mkdir(exist_ok=True)
meta(out, out.parent / "Interface.meta")

def write(name, image):
    target = out / (name + ".png")
    buffer = BytesIO()
    image.save(buffer, format="PNG", optimize=True)
    encoded = buffer.getvalue()
    if not target.exists() or target.read_bytes() != encoded:
        target.write_bytes(encoded)
    meta(target, out.parent / "Interface/Star.png.meta")

def frame(filename, name, surround):
    window = ET.parse(UI / filename).find("Widget")
    _, _, w, h = map(int, window.get("position").split())
    regions = list(surround)
    for child in window.findall("Widget"):
        if child.get("skin") == "nx_common_panel":
            x, y, width, height = map(int, child.get("position").split())
            regions.append((x, y, width, height, "pattern:panel"))
    write(name, background(w, h, regions))

frame("inventory/window.layout", "Bag", [(6,31,468,281,"#78aabe")])
write("BagEmpty", background(480,318,[(6,31,468,281,"#78aabe")]))
frame("inventory/sell_item_window.layout", "Sale", [(6,30,233,183,"#78aabe")])
frame("inventory/craft_fragments_window.layout", "CraftFragments", [(6,30,233,237,"#78aabe")])
write("CraftArrow", skin("ng_common_gold_arrow_mini_right",23,23))
write("QuantityTrack", skin("ng_settings_progress_bg",147,24))
write("QuantityFill", skin("ng_settings_progress_fg",147,24))
write("QuantityHandle", skin("ng_settings_progress_slider",24,24))
for name, symbol, y, h in [("QuantityLess","minus",10,6), ("QuantityMore","plus",5,16)]:
    face = skin("nx_common_blue_button",28,28)
    face.alpha_composite(skin("nx_common_blue_"+symbol,16,h), (12,2*y))
    write(name,face)
write("FragmentType", Image.open(UI.parent / "images/icons/loot/icon_puzzle_x2.png").convert("RGBA"))
write("QuantumSelection", skin("nx_sphere_select_51x46",34,38))
for name, badge in [("PetStoneBadge","pet_stone"),
                    ("TitanStoneBadge","titan_stone"),("LegendStoneBadge","legend_stone"),
                    ("UniqueStoneBadge","unic_stone"),("LegendTitanStoneBadge","legend_titan_stone")]:
    write(name, Image.open(UI.parent / f"images/icons/loot/icon_{badge}_x2.png").convert("RGBA"))
frame("inventory/hero_choose.layout","QuantumHeroes",[(6,30,414,242,"#78aabe"),(13,41,400,26,"nx_common_panel_line")])
frame("inventory/exchange_quantum_window.layout","ExchangeQuanta",[(6,30,233,203,"#78aabe")])
cell_mask = skin("nx_common_blue_panel_mask",130,52)
cell_tile = Image.open(UI / "common/nx_pattern_active_x2.png").convert("RGBA")
cell = Image.new("RGBA",cell_mask.size)
for y in range(0,cell.height,cell_tile.height):
    for x in range(0,cell.width,cell_tile.width):
        cell.paste(cell_tile,(x,y))
cell.putalpha(ImageChops.multiply(cell.getchannel("A"),cell_mask.getchannel("A")))
write("QuantumHeroCell",cell)
write("QuantumMask", skin("nx_sphere_mask_51x46",33,38))
write("QuantumFrame", skin("nx_sphere_frame_51x46",41,46))
write("LegendQuantumFrame", skin("nx_legend_sphere_frame_51x46",41,46))
for name, key in [("QuantumStone","stone"),("LegendQuantumStone","legend_sphere")]:
    write(name, Image.open(UI.parent / f"images/icons/loot/icon_{key}_x2.png").convert("RGBA"))
frame("inventory/use_exp_window.layout","UsePotion",[(7,30,446,243,"#7bafc7"),(13,41,434,26,"nx_common_panel_line")])
write_roster_frame()
for name, source, w, h, state in [
    ("Tab","nx_common_tab_button_skin",73,27,"normal"),
    ("TabActive","nx_common_tab_button_skin",73,27,"normal_checked"),
    ("Green","nx_common_green_button",199,28,"normal"),
    ("Blue","nx_common_blue_button",90,28,"normal"),
    ("Price","nx_common_panel_line",107,26,"normal")]:
    image = skin(source,w,h,state)
    if name in ("Tab", "TabActive"):
        tab = ET.parse(UI / "common/nx_templates.xml").find(".//Resource[@name='nx_common_tab_button']/Widget")
        key = "CheckedColour" if name == "TabActive" else "NormalColour"
        color = tab.find(f"Property[@key='{key}']").get("value")
        image = ImageChops.multiply(image, Image.new("RGBA", image.size, color))
    write(name, image)

write("HeroPlate",background(206,64,[(0,0,206,64,"pattern:panel")]))

# Faction icons used by heroes_info/window.layout.
for tag in ("elf","robot","unholy","dwarf","ordu","sea_guards","beast","hunter","light","fly"):
    write("Tag_"+tag, Image.open(UI.parent / f"images/icons/tags/{tag}.png").convert("RGBA"))
write("HeroDetail",background(480,310,[(6,30,274,215,"pattern:panel"),(284,30,190,274,"#307192")]))
# hero_modal uses gothic when no skin-specific backdrop has been supplied.
gothic = UI.parents[1] / "additional/gamedata/art/back_heroes/hero_bg_gothic.jpg"
write("hero_bg_gothic",Image.open(gothic).convert("RGB"))
