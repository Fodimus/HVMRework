"""Rebuild the original arena slots, timer and chest motion from the local web archive."""
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from shutil import copyfile
from xml.etree import ElementTree

import numpy as np
from PIL import Image, ImageChops

from import_battle_figures import DEFAULT_ARCHIVE, Rig
from ui_illustration_motion import atlas, write_clip
from web_ui_skins import ROOT, UI, background, meta, skin, skins


OUT = ROOT / "Assets/BattleArena/LeagueChests/Resources/BattleArena/ChestDock"
SOURCE = UI.parent / "images"
TEMPLATE = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/FirstEpisode/MapHeroes.png.meta"


def export_image(name, image):
    path = OUT / (name + ".png")
    image.save(path, optimize=True)
    meta(path, TEMPLATE)


def patterned(mask, pattern, width, height):
    tile = Image.open(UI / ("common/" + pattern + "_x2.png")).convert("RGBA")
    layer = Image.new("RGBA", (2*width, 2*height))
    for y in range(0, layer.height, tile.height):
        for x in range(0, layer.width, tile.width):
            layer.paste(tile, (x, y))
    layer.putalpha(ImageChops.multiply(layer.getchannel("A"), skin(mask, width, height).getchannel("A")))
    return layer


def panels():
    for node in ElementTree.parse(UI / "vip_tree/nx_skin.xml").iter("Resource"):
        if node.get("type") == "ResourceSkin":
            skins[node.get("name")] = node
    export_image("Tray", patterned("nx_common_background_mask", "nx_panel_background_pattern", 400, 90))
    export_image("AutoPanel", patterned("nx_common_background_mask_top", "nx_panel_background_pattern", 144, 22))
    cell = patterned("nx_common_blue_panel_mask", "nx_pattern_active", 60, 80)
    cell.alpha_composite(skin("nx_common_blue_panel_frame_pushed", 60, 80))
    export_image("Sealed", cell)
    export_image("Empty", skin("nx_common_panel_fill", 60, 80))
    export_image("Locked", skin("nx_panel_vip_dark_bg", 60, 80))
    export_image("ShadowChest", Image.open(DEFAULT_ARCHIVE / "port-assets/additional/gamedata/art/actions/shadow_chest.png"))
    for key in ("gems","gold"):
        export_image(key, Image.open(DEFAULT_ARCHIVE/f"port-assets/ui-sprites/icons_currency_{key}.png"))
    export_image("Ready", skin("nx_common_gold_button", 60, 82))
    export_image("Detail", background(258, 176, [(6, 66, 246, 104, "pattern:panel")]))
    backdrop = OUT/"Opening.jpg"
    copyfile(SOURCE/"scenes/chests/back_chests.jpg", backdrop)
    meta(backdrop, TEMPLATE)


class EffectRig(Rig):
    # The highlight in the timer header intentionally disappears between flashes.
    def pose(self, clip, time):
        return super().pose(clip, time, allow_empty=True)


def motion(name, folder, clips, origin, extent):
    rig = EffectRig(DEFAULT_ARCHIVE, name, set(clips), folder=folder)
    images = {key: Image.fromarray(v) for key, v in rig.regions.items()}
    coords = atlas(images, OUT/(name+"Atlas.png"), max(128, 2**int(np.ceil(np.log2(max(i.width+2 for i in images.values()))))))
    for source, suffix in clips.items():
        if rig.clips[source][0] == 0:
            rig.clips[source] = (1/15., rig.clips[source][1])
        write_clip(rig, source, OUT/(name+suffix+".bytes"), coords, list(images), np.array(origin), np.array(extent), 15, True)


def main():
    OUT.mkdir(exist_ok=True)
    meta(OUT, OUT.parent/"LeagueChestIcons.meta")
    panels()
    table = json.loads((ROOT/"Server/GuildService/ArenaChests.json").read_text())
    loot = json.loads((ROOT/"Server/GuildService/ArenaChestLoot.json").read_text())
    for kind in table["types"]:
        record = next(c for c in loot["types"] if c["id"] == kind["loot"])
        kind["art"] = record["drop_line"]
        kind["rewards"] = record["rewards"]
    rules = OUT/"Types.json"
    rules.write_text(json.dumps(table, ensure_ascii=False, separators=(",", ":"))+"\n", encoding="utf-8")
    meta(rules, ROOT/"Assets/BattleArena/Resources/BattleArena/Presentation/SecretBook/Chapter1.json.meta")
    motion("Timer", SOURCE/"animations/timer", {"loop":"Loop"}, (-50,-50), (100,100))
    # The source panel slides a narrow glint across a much wider authored bounding box.
    motion("Glint", SOURCE/"animations/panel", {"loop":"Loop"}, (-230,113), (460,86))
    for name in ("wood","silver","gold","royal","heroes","legend"):
        with TemporaryDirectory() as work:
            folder = Path(work)
            for ext in ("bin","png"):
                copyfile(SOURCE/"chests"/(name+"."+ext), folder/("skeleton."+ext))
            page = (SOURCE/"chests"/(name+".atlas")).read_text()
            page = page.replace(name+".png\n","skeleton.png\n").replace("_common.png\n","@images/chests/_common.nxi\n")
            (folder/"skeleton.atlas").write_text(page, encoding="utf-8")
            motion(name, folder, {"static":"Static","chest_ready":"Ready","chest_opening":"Opening",
                                  "chest_opened":"Distribute","chest_opened_2":"Opened"}, (-80,-124), (160,160))


if __name__ == "__main__":
    main()
