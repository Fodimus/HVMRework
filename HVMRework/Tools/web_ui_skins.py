"""Render source MyGUI skin regions and borders at their authored two-pixel scale."""
from pathlib import Path
from xml.etree import ElementTree
import re
import uuid
from PIL import Image, ImageChops

ROOT = Path(__file__).resolve().parents[1]
UI = ROOT.parent / "BattleArenaRPG-184531/port-assets/main/ui"
skins = {}
for filename in ["common/nx_skin.xml", "common/skin.xml", "common/popup_skin.xml", "hero_cell/nx_skin.xml", "items/nx_skin.xml",
                 "hero_choose/skin.xml", "tutorial/skin.xml", "actions/ui_art_v2/skin.xml", "main/nx_skin.xml", "settings/skin.xml"]:
    for row in ElementTree.parse(UI / filename).iter("Resource"):
        if row.get("type") == "ResourceSkin":
            skins[row.get("name")] = row
atlases = {}


def skin(name, width, height, state="normal"):
    row = skins[name]
    original_w, original_h = map(int, row.get("size").split())
    source = UI.parent / row.get("texture").replace(".nxi", "_x2.png")
    if source not in atlases:
        atlases[source] = Image.open(source).convert("RGBA")
    dest = Image.new("RGBA", (width * 2, height * 2))
    for part in row.findall("BasisSkin"):
        variants = {s.get("name"): s for s in part.findall("State") if s.get("offset")}
        variant = variants.get(state, variants.get("normal"))
        if variant is None:
            continue
        x, y, w, h = map(int, part.get("offset").split())
        u, v, sw, sh = map(int, variant.get("offset").split())
        align = part.get("align", "").split()
        if part.get("type") == "SubSkinHalfHStretch":
            delta = width - original_w
            split = delta // 2
            if "Right" in align:
                x += split
                w += delta - split
            else:
                w += split
        elif "Stretch" in align or "HStretch" in align:
            w += width - original_w
        elif "Right" in align:
            x += width - original_w
        elif "HCenter" in align:
            x += (width - original_w) // 2
        if part.get("type") == "SubSkinHalfVStretch":
            delta = height - original_h
            split = delta // 2
            if "Bottom" in align:
                y += split
                h += delta - split
            else:
                h += split
        elif "Stretch" in align or "VStretch" in align:
            h += height - original_h
        elif "Bottom" in align:
            y += height - original_h
        elif "VCenter" in align:
            y += (height - original_h) // 2
        if min(w, h) <= 0 or sw == 0 or sh == 0:
            continue
        left, right = sorted((u, u + sw))
        top, bottom = sorted((v, v + sh))
        tile = atlases[source].crop((2*left, 2*top, 2*right, 2*bottom))
        if sw < 0:
            tile = tile.transpose(Image.Transpose.FLIP_LEFT_RIGHT)
        if sh < 0:
            tile = tile.transpose(Image.Transpose.FLIP_TOP_BOTTOM)
        tint = variant.get("color", "#ffffff")
        if part.get("type") == "ColorizedSubSkin" and tint != "#ffffff":
            tile = ImageChops.multiply(tile, Image.new("RGBA", tile.size, tint))
        dest.alpha_composite(tile.resize((2*w, 2*h), Image.Resampling.BILINEAR), (2*x, 2*y))
    return dest


def meta(file, template):
    path = Path(str(file) + ".meta")
    prior = path.read_text() if path.exists() else None
    key = uuid.uuid5(uuid.NAMESPACE_URL, file.relative_to(ROOT).as_posix()).hex
    data = prior or re.sub(r"(?m)^guid: .*", "guid: " + key, template.read_text())
    for old,new in [("enableMipMap: 1","enableMipMap: 0"),("nPOTScale: 1","nPOTScale: 0"),
                    ("textureCompression: 1","textureCompression: 0"),("wrapU: 0","wrapU: 1"),("wrapV: 0","wrapV: 1")]:
        data=data.replace(old,new)
    if data!=prior:
        path.write_text(data)


def background(w, h, panels):
    base = Image.new("RGBA", (2*w, 2*h))

    def region(x, y, width, height, name):
        if name.startswith("#"):
            base.paste(name, (2*x, 2*y, 2*(x+width), 2*(y+height)))
        elif name.startswith("pattern:"):
            tile = Image.open(UI / ("common/nx_" + name[8:] + "_background_pattern_x2.png")).convert("RGBA")
            fill = Image.new("RGBA", (2*width, 2*height))
            for ty in range(0, fill.height, tile.height):
                for tx in range(0, fill.width, tile.width):
                    fill.paste(tile, (tx, ty))
            base.alpha_composite(fill, (2*x, 2*y))
        else:
            base.alpha_composite(skin(name, width, height), (2*x, 2*y))

    region(0, 0, w, h, "pattern:window")
    for panel in panels:
        region(*panel)
    region(0, 0, w, h, "nx_common_background_frame")
    return base


