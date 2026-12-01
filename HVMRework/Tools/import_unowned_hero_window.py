"""Bake the unrecruited hero frame and read-only rune tree from the published MyGUI layouts."""
from io import BytesIO
from xml.etree import ElementTree as ET

from web_ui_skins import ROOT, UI, background, meta, skin, skins


def write(name, image):
    out = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
    path = out / (name + ".png")
    buffer = BytesIO()
    image.save(buffer, format="PNG", optimize=True)
    if not path.exists() or path.read_bytes() != buffer.getvalue():
        path.write_bytes(buffer.getvalue())
    meta(path, out / "Bag.png.meta")


def position(node):
    return tuple(map(int, node.get("position").split()))


def build():
    for node in ET.parse(UI / "rune/nx_skin.xml").iter("Resource"):
        if node.get("type") == "ResourceSkin":
            skins[node.get("name")] = node
    layout = ET.parse(UI / "not_opened_hero/not_opened_dark_wnd.layout")
    lower = position(layout.find(".//Widget[@name='client_bg_left_bottom']"))
    right = position(layout.find(".//Widget[@name='client_bg_right']"))
    write("UnownedHero", background(480,310,[(*lower, "pattern:panel"), (*right, "#307192")]))
    write("HeroRunesTab", skin("ng_hero_info_runes_tab",22,20))
    add = skin("nx_common_green_button",25,26)
    add.alpha_composite(skin("nx_common_plus",12,13),(14,12))
    write("HeroSourceAdd", add)
    tree = skin("nx_rune_tree_bg",180,265)
    groups = ET.parse(UI / "hero_info/rune_tree.layout")
    for block in groups.iter("Widget"):
        if not block.get("name","").startswith("block_"):
            continue
        bx,by,_,_ = position(block)
        link = block.find("Widget[@skin='ng_rune_tree_bg']")
        lx,ly,w,h = position(link)
        tree.alpha_composite(skin("ng_rune_tree_bg",w,h,"normal_2"), ((2+bx+lx)*2,(2+by+ly)*2))
        # Maps for individual rune families aren't present in the recovered unit definitions.
        # Retain the authored socket positions with neutral empty frames.
        for slot in block.findall("Widget[@skin='nx_rune_32']"):
            sx,sy,w,h = position(slot)
            tree.alpha_composite(skin("nx_common_panel_line",w,h), ((2+bx+sx)*2,(2+by+sy)*2))
    write("HeroUnownedRuneTree",tree)


if __name__ == "__main__":
    build()
