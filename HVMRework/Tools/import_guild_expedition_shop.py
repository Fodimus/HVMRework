"""Bake the expedition shop and its roster button from the published MyGUI skins."""
from io import BytesIO
from PIL import Image, ImageChops
from web_ui_skins import ROOT, UI, background, meta, skin

dest = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"


def save(name, image):
    file = dest / (name + ".png")
    data = BytesIO()
    image.save(data, "PNG", optimize=True)
    if not file.exists() or file.read_bytes() != data.getvalue():
        file.write_bytes(data.getvalue())
    meta(file, dest.parent / "Interface/Star.png.meta")


save("GuildShopClosed", skin("nx_common_gray_green_button", 70, 28))
save("GuildShopOpen", skin("nx_common_gray_green_button", 70, 28, "normal_checked"))
save("GuildShopDot", skin("nx_common_red_dot", 11, 11))
save("GuildShopCoin", Image.open(UI.parents[1] / "ui-sprites/icons_currency_expedition_coins.png").convert("RGBA"))
save("GuildShopWindow", background(473, 320, []))
save("GuildShopPurchase", background(353, 281, [
    (13, 41, 327, 91, "pattern:panel"), (13, 177, 327, 26, "nx_common_panel_line"),
    (13, 241, 205, 26, "nx_common_panel_line")
]))

texture = Image.open(UI / "common/nx_pattern_active_x2.png").convert("RGBA")
tile = Image.new("RGBA", (280, 188))
for y in range(0, tile.height, texture.height):
    for x in range(0, tile.width, texture.width):
        tile.paste(texture, (x, y))
tile.putalpha(ImageChops.multiply(tile.getchannel("A"),skin("nx_common_blue_panel_mask",140,94).getchannel("A")))
tile.alpha_composite(skin("nx_common_blue_panel_frame_pushed",140,94))
save("GuildShopTile", tile)
