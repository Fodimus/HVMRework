"""Reassemble the published campaign panorama, fog shapes and island reveal masks."""
import json
import math
import random
import shutil
import struct
from pathlib import Path
from xml.etree import ElementTree

import numpy as np
from PIL import Image, ImageFilter
from web_ui_skins import ROOT, UI, background, meta


ART = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation"
DEST = ART / "Maps"
SOURCE = UI.parent / "images/scenes/campaign/map"
SPRITES = UI.parents[1] / "ui-sprites"
META = ART / "FirstEpisode/OpeningArchipelago.jpg.meta"


def save_texture(name, image, **options):
    path = DEST / name
    image.save(path, **options)
    meta(path, META)
    return path


def main():
    layout = ElementTree.parse(SOURCE / "background_new/description.xml").getroot()
    width, height = int(layout.get("width")), int(layout.get("height"))
    panorama = Image.new("RGB", (width, height))
    for tile in layout.findall("img"):
        path = SOURCE / "background_new" / Path(tile.get("file")).with_suffix(".jpg")
        with Image.open(path) as part:
            panorama.paste(part, (int(tile.get("x")), int(tile.get("y"))))
    for x in range(0, width, 1024):
        save_texture(f"Atlas{x//1024}.jpg", panorama.crop((x, 0, min(width, x+1024), height)), quality=96)

    # Distribute the eight source clouds on a repeatable sheet; crossing borders wrap.
    rng = random.Random(184531)
    clouds = []
    for source in sorted(SPRITES.glob("scenes_spaceport_cloud*.png")):
        # The published sprite sheet stores premultiplied RGB. Pillow and Unity's
        # straight-alpha UI compositor otherwise darken every translucent edge twice.
        pixels = np.array(Image.open(source).convert("RGBA"))
        alpha = np.maximum(pixels[:, :, 3:4].astype(np.float32), 1)
        pixels[:, :, :3] = np.minimum(255, pixels[:, :, :3].astype(np.float32) * 255 / alpha).astype(np.uint8)
        clouds.append(Image.fromarray(pixels))
    assert len(clouds) == 8
    size = 1024
    fog = Image.new("RGBA", (size, size))
    for y in range(0, size, 64):
        for x in range(0, size, 64):
            if rng.random() > .3:
                continue
            shape = rng.choice(clouds)
            # The campaign cloud array contains the original sprite and a 1.2x copy.
            side = round(shape.width * rng.choice((1.0, 1.2)))
            shape = shape.resize((side, side), Image.Resampling.LANCZOS)
            cx = x + rng.randrange(-30, 31) - side//2
            cy = y + rng.randrange(-30, 31) - side//2
            for dx in (-size, 0, size):
                for dy in (-size, 0, size):
                    fog.alpha_composite(shape, (cx+dx, cy+dy))
    path = save_texture("AtlasClouds.png", fog, optimize=True)
    info = Path(str(path) + ".meta")
    info.write_text(info.read_text().replace("wrapU: 1", "wrapU: 0").replace("wrapV: 1", "wrapV: 0"))

    # Each region clears the clouds only over its own silhouette. Pack small alpha
    # patches, including soft shore edges, for combining when a profile opens the map.
    step = 8
    mw, mh = math.ceil(width / step), math.ceil(height / step)
    regions = json.loads((ART.parent/"NavigationMaps.json").read_text(encoding="utf8"))["Chapters"]
    data = bytearray(struct.pack("<hhh", mw, mh, len(regions)))
    for row in regions:
        region = Image.open(SOURCE / f"chapter_img_{row['Id']}_new.png").convert("RGBA")
        assert region.size == (row["Width"], row["Height"])
        plane = Image.new("L", (width, height))
        plane.paste(region.getchannel("A"), (row["X"], row["Y"]))
        small = plane.resize((mw, mh), Image.Resampling.BOX).filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.GaussianBlur(1.4))
        l, t, r, b = small.getbbox()
        patch = small.crop((l,t,r,b))
        data.extend(struct.pack("<hhhhh", row["Id"],l,t,patch.width,patch.height))
        data.extend(patch.tobytes())
    (DEST/"AtlasReveal.bytes").write_bytes(data)
    for name, source in (("RegionStar", "icons_star"), ("RegionEmptyStar", "icons_disabled_star")):
        path = DEST / (name+".png")
        shutil.copyfile(SPRITES / (source+".png"), path)
        meta(path, META)
    save_texture("RegionMessage.png", background(226,116,[]), optimize=True)
    print(f"{width}x{height}, {len(regions)} island masks, {len(clouds)} fog shapes")


if __name__ == "__main__":
    main()
