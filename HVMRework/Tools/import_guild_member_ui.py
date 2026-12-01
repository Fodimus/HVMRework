"""Render the guild member list, chat and confirmation from the shipped MyGUI skins."""
from io import BytesIO
from xml.etree import ElementTree

from PIL import Image, ImageChops

from web_ui_skins import ROOT, UI, background, meta, skin, skins


dest = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
for source in ("guild/skin.xml", "player_cell/nx_skin.xml", "top/nx_skin.xml"):
    for node in ElementTree.parse(UI / source).iter("Resource"):
        if node.get("type") == "ResourceSkin":
            skins[node.get("name")] = node


def save(name, image):
    path = dest / (name + ".png")
    data = BytesIO()
    image.save(data, "PNG", optimize=True)
    if not path.exists() or path.read_bytes() != data.getvalue():
        path.write_bytes(data.getvalue())
    meta(path, dest.parent / "Interface/Star.png.meta")


def pattern(width, height, texture="nx_panel_background_pattern"):
    tile = Image.open(UI / "common" / (texture + "_x2.png")).convert("RGBA")
    panel = Image.new("RGBA", (2 * width, 2 * height))
    for y in range(0, panel.height, tile.height):
        for x in range(0, panel.width, tile.width):
            panel.paste(tile, (x, y))
    panel.putalpha(ImageChops.multiply(panel.getchannel("A"), skin("nx_common_background_mask", width, height).getchannel("A")))
    return panel


base = background(480, 320, [])
fill = skin("nx_common_panel_fill", 468, 284)
base.alpha_composite(ImageChops.multiply(fill, Image.new("RGBA", fill.size, "#7bafc7")), (12, 60))
save("GuildChatWindow", base)
base.alpha_composite(pattern(454, 70), (26, 72))
base.alpha_composite(pattern(454, 36), (26, 220))
save("GuildMemberWindow", base)
save("GuildRosterRow", pattern(454, 35))
save("GuildRosterOwnRow", pattern(454, 35, "nx_panel_green_background_pattern"))
save("GuildRatingPanel", pattern(105, 26))
save("GuildActivityPanel", pattern(130, 27))
save("GuildActivityIcon", Image.open(UI.parents[1] / "ui-sprites/icons_currency_guild_activity_points.png").convert("RGBA"))
save("GuildLeavePrompt", background(226, 105, []))
for name, source, width, height, state in (
    ("GuildLeaveFace", "nx_common_red_button", 26, 26, "normal"),
    ("GuildExitSign", "ng_guild_exit", 20, 20, "normal"),
    ("GuildMemberInfoFace", "ng_common_info", 27, 20, "normal"),
    ("GuildAvatarMask", "nx_player_cell_mask_24", 24, 25, "normal"),
    ("GuildAvatarFrame", "nx_player_cell_frame_35", 35, 35, "normal_0"),
    ("GuildAvatarLevel", "nx_player_level_star_nano", 14, 13, "normal"),
    ("GuildOrder", "nx_top_button", 100, 27, "normal"),
    ("GuildOrderActive", "nx_top_button", 100, 27, "normal_checked"),
    ("GuildChatRow", "nx_common_panel_fill", 455, 42, "normal"),
    ("GuildFilterBox", "ng_settings_checkbox_bg", 17, 17, "normal"),
    ("GuildFilterTick", "nx_common_checkbox_selector", 21, 17, "normal"),
    ("GuildPostFace", "nx_common_gold_button", 80, 28, "normal"),
    ("GuildLeaveConfirmFace", "nx_common_red_button", 89, 28, "normal"),
):
    save(name, skin(source, width, height, state))
