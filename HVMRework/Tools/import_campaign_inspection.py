"""Rebuild the campaign task markers and inspection balloons from their public UI skins."""
from xml.etree import ElementTree
from PIL import Image, ImageChops

from web_ui_skins import ROOT, UI, background, meta, skin, skins


def main():
    out = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/FirstEpisode"
    for relative in ("campaign/skin.xml", "player_cell/nx_skin.xml", "battle_end/skin.xml"):
        for row in ElementTree.parse(UI / relative).iter("Resource"):
            if row.get("type") == "ResourceSkin":
                skins[row.get("name")] = row
    elements = [
        ("StageBossFrame", "nx_main_avatar_frame", 35, 35, "normal_2"),
        ("StageBossMask", "nx_player_cell_mask_44", 31, 31, "normal"),
        ("StageBossLabel", "ng_campaign_boss_panel", 49, 14, "normal"),
        ("StageSmallItemFrame", "nx_item_frame_36x31", 36, 31, "normal"),
        ("StageSmallItemMask", "nx_item_mask_38x33", 36, 30, "normal"),
        ("StageSelectedFrame", "nx_common_blue_panel_active_frame", 235, 62, "normal"),
        ("StageTaskFrame", "nx_common_yellow_panel_active_frame", 235, 62, "normal"),
        ("StageDisabledBlades", "nx_common_blades", 24, 20, "disabled"),
        ("StageFight", "nx_common_gold_button", 37, 31, "normal"),
        ("StageLockedFight", "nx_common_gold_button", 37, 31, "disabled"),
        ("StageEarnedStar", "nx_common_star", 16, 15, "normal"),
        ("StageMissingStar", "nx_common_star", 16, 15, "disabled"),
        ("DefeatBanner", "ng_battle_end_header_blue", 395, 160, "normal"),
    ]
    for direction in ("up", "down"):
        for position in ("left", "center", "right"):
            elements.append((f"StageHint_{direction}_{position}",
                             f"ng_common_popup_bg_{direction}_{position}", 173, 74, "normal"))
    for name, source, width, height, state in elements:
        path = out / (name + ".png")
        skin(source, width, height, state).save(path, optimize=True)
        meta(path, out / "Hint.png.meta")

    mask = skin("nx_common_background_mask", 235, 62)
    for name, pattern in (("StageOpenPanel", "nx_panel_background_pattern"),
                          ("StageLockedPanel", "nx_pattern_passive")):
        tile = Image.open(UI / "common" / (pattern + "_x2.png")).convert("RGBA")
        fill = Image.new("RGBA", mask.size)
        for y in range(0, fill.height, tile.height):
            for x in range(0, fill.width, tile.width):
                fill.paste(tile, (x, y))
        path = out / (name + ".png")
        ImageChops.multiply(fill, mask).save(path, optimize=True)
        meta(path, out / "Hint.png.meta")

    for state in ("normal", "disabled"):
        button = skin("nx_common_blue_button", 25, 26, state)
        button.alpha_composite(skin("nx_common_arrow_forward", 17, 17, state), (8, 8))
        path = out / ("DefeatArrow_" + state + ".png")
        button.save(path, optimize=True)
        meta(path, out / "Hint.png.meta")
    path = out / "DefeatWindow.png"
    background(480, 320, [(13, 100, 454, 170, "pattern:panel")]).save(path, optimize=True)
    meta(path, out / "Hint.png.meta")


if __name__ == "__main__":
    main()
