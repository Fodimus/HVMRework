"""Rebuild the Hydra scoreboard from the archived MyGUI skins, icons and chest rig."""
from pathlib import Path
import shutil
import sys
import tempfile
from xml.etree import ElementTree

from PIL import Image
import numpy as np

PROJECT = Path(__file__).resolve().parents[4]
sys.path.insert(0, str(PROJECT / "Tools"))
from battle_figure_rig import Rig
from import_battle_figures import render, visible_bounds
from web_ui_skins import UI, background, meta, skin, skins

ARCHIVE = UI.parents[2]
OUT = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
TEMPLATE = OUT / "GuildRow.png.meta"


def save(name, image):
    path = OUT / ("Hydra" + name + ".png")
    image.save(path, optimize=True)
    meta(path, TEMPLATE)


def chest():
    original = UI.parent / "images/chests"
    with tempfile.TemporaryDirectory() as temp:
        folder = Path(temp)
        shutil.copyfile(original / "guild_boss.bin", folder / "skeleton.bin")
        shutil.copyfile(original / "guild_boss.png", folder / "skeleton.png")
        atlas = (original / "guild_boss.atlas").read_text()
        atlas = atlas.replace("guild_boss.png", "skeleton.png").replace("_common.png", "@images/chests/_common.png")
        (folder / "skeleton.atlas").write_text(atlas)
        rig = Rig(ARCHIVE, "guild_boss", {"static", "jamp"}, folder=folder)
        for key, frames, name in (("static", 1, "Chest"), ("jamp", 12, "ChestReady")):
            poses = [rig.pose(key, rig.clips[key][0] * i / frames) for i in range(frames)]
            bounds = [visible_bounds(pose) for pose in poses]
            lo = np.min([b[0] for b in bounds], axis=0)
            hi = np.max([b[1] for b in bounds], axis=0)
            scale = 125 / max(hi - lo)
            sheet = Image.new("RGBA", (128 * frames, 128))
            for i, pose in enumerate(poses):
                image = render(pose, scale, lo, hi)
                sheet.paste(image, (128*i + (128-image.width)//2, (128-image.height)//2))
            save(name, sheet)
            print(name, frames, "frames", rig.clips[key][0], "seconds")


if __name__ == "__main__":
    for definition in ElementTree.parse(UI/"player_cell/nx_skin.xml").iter("Resource"):
        if definition.get("type")=="ResourceSkin":
            skins[definition.get("name")]=definition
    save("Ranking", background(480,320,[(6,4,85,26,"nx_common_panel_line"),
         (10,34,460,44,"pattern:panel"),(55,56,201,14,"nx_common_progress_bg")]))
    save("Members", background(480,320,[]))
    save("Rules", background(392,286,[(6,30,380,250,"pattern:panel")]))
    save("ChestInfo", background(258,106,[(6,66,246,34,"pattern:panel")]))
    save("GuildInfo", background(480,320,[(8,36,454,85,"pattern:panel"),(8,125,454,36,"pattern:panel")]))
    save("MemberInfo", background(370,240,[(6,30,358,88,"pattern:panel"),(6,123,358,81,"pattern:panel")]))
    save("Info", skin("ng_common_info",27,20))
    avatar=Image.new("RGBA",(70,70))
    image=Image.open(ARCHIVE/"port-assets/additional/gamedata/art/avatar/unknown_avatar.jpg").convert("RGBA").resize((48,50),Image.Resampling.LANCZOS)
    image.putalpha(skin("nx_player_cell_mask_24",24,25).getchannel("A"))
    avatar.alpha_composite(image,(12,8))
    avatar.alpha_composite(skin("nx_player_cell_frame_35",35,35,state="normal_0"))
    save("Avatar",avatar)
    save("PlayerLevel",skin("nx_player_level_star_nano",14,13))
    save("Row", skin("nx_common_panel_line",460,36))
    save("Points", skin("nx_common_panel_line",75,26))
    icons = UI.parent / "images/icons"
    for name,file in (("Soul","boss_soul_x2.png"),("Clock","clock_battle_icon_x2.png")):
        save(name, Image.open(icons / file).convert("RGBA"))
    sheet = Image.new("RGBA",(64*8,64))
    for i in range(1,9):
        image = Image.open(icons / f"challenge/challenge_league_{i}_small.png").convert("RGBA")
        image.thumbnail((62,62),Image.Resampling.LANCZOS)
        sheet.paste(image,((i-1)*64+(64-image.width)//2,(64-image.height)//2))
    save("Leagues", sheet)
    chest()
