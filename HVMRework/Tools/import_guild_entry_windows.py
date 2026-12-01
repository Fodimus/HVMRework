"""Bake the pre-membership alliance screens and small controls from the shipped MyGUI layouts."""
import csv
import hashlib
import re
from xml.etree import ElementTree as ET
from PIL import Image

from web_ui_skins import ROOT, UI, background, meta, skin, skins

dest = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
template = dest.parent / "Interface/Star.png.meta"
resources = {node.get("name"): node for node in ET.parse(UI / "common/nx_templates.xml").iter("Resource")}
for node in ET.parse(UI / "guild/skin.xml").iter("Resource"):
    if node.get("type") == "ResourceSkin":
        skins[node.get("name")] = node

def write(name, image):
    path = dest / (name + ".png")
    image.save(path, optimize=True)
    meta(path, template)

for suffix in ("prev", "next", "left", "right", "minus", "plus"):
    root = resources["nx_common_button_" + suffix].find("Widget")
    arrow = root.find("Widget")
    x, y, w, h = map(int, arrow.get("position").split())
    button = skin(root.get("skin"), 28, 28)
    icon = skin(arrow.get("skin"), w, h)
    state = skins[arrow.get("skin")].find("BasisSkin/State[@name='normal']")
    if state.get("flip") == "h":
        icon = icon.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
    button.alpha_composite(icon, (2*x, 2*y))
    write("GuildEntry" + suffix.title(), button)

write("GuildEntryWindow", background(480, 320, []))
write("GuildCreateWindow", background(480, 320, [(13, 36, 454, 238, "pattern:panel")]))
write("GuildEntryBadgeWindow", background(292, 261, [(13, 41, 266, 76, "pattern:panel"), (13, 125, 266, 87, "pattern:panel")]))
write("GuildSearchSettings", background(373, 252, []))
write("GuildSettingsWindow", background(480, 301, []))
write("GuildRegionWindow", background(130, 130, []))
write("GuildEntryDetail", background(480, 320, [(13, 36, 454, 70, "pattern:panel"), (13, 110, 454, 36, "pattern:panel")]))
write("GuildEntryLine", skin("nx_common_panel_line", 140, 26))
write("GuildEntryMiniFrame", skin("ng_guild_icon_frame_mini", 28, 34))

# The selectors show plain square swatches. The shield preview uses its own masked atlas.
archive = ROOT.parent / "BattleArenaRPG-184531"
with (archive / "active-catalog.csv").open(encoding="utf-8-sig", newline="") as fp:
    assets = {row["path_hash"]: row for row in csv.DictReader(fp)}
icons = (archive / "decompiled/main/data/scripts/window/guild/icons.lua").read_text()
for layer, listing in re.findall(r'\["(\w+)"\]\s*=\s*\{(.*?)\}', icons, re.S):
    texture = Image.new("RGBA", (8*48, 5*48))
    for i, name in enumerate(re.findall(r'"([^"]+)"', listing)):
        path = "gamedata/art/guild_icon/" + name + (".jpg" if layer == "bg" else ".nxi")
        row = assets[hashlib.md5(path.encode()).hexdigest()]
        source = archive / row["local_file"]
        assert hashlib.md5(source.read_bytes()).hexdigest() == row["md5"]
        with Image.open(source) as im:
            texture.paste(im.convert("RGBA").resize((48, 48), Image.Resampling.LANCZOS), ((i%8)*48, (i//8)*48))
    write("GuildSwatches"+layer.upper(), texture)
