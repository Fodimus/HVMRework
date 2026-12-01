"""Render the collection card stage and its controls from the archived client."""
from io import BytesIO
from xml.etree import ElementTree

from PIL import Image, ImageChops
from web_ui_skins import ROOT, UI, skin, skins, meta


DEST = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
ART_ROOTS = [UI.parent / "gamedata/art", UI.parents[1] / "additional/gamedata/art"]


def write(key, image):
    path = DEST / (key + ".png")
    encoded = BytesIO()
    image.save(encoded, format="PNG", optimize=True)
    if not path.is_file() or path.read_bytes() != encoded.getvalue():
        path.write_bytes(encoded.getvalue())
    meta(path, DEST / "Bag.png.meta")


def source(relative):
    return Image.open(next(root / relative for root in ART_ROOTS if (root / relative).is_file()))


def main():
    for entry in ElementTree.parse(UI / "hero_info/skin.xml").iter("Resource"):
        if entry.get("type") == "ResourceSkin":
            skins[entry.get("name")] = entry
    mask = skin("nx_common_background_mask", 274, 215).getchannel("A")
    gradient = skin("nx_big_gradient_hero_bg", 274, 90)
    # hero_modal samples a centered 3x rectangle in a 1280x720 source image.
    for theme in ("vast", "forest", "gothic"):
        image = source(f"back_heroes/hero_bg_{theme}.jpg").convert("RGBA")
        if theme != "gothic":
            write("hero_bg_" + theme, image.convert("RGB"))
        backdrop = image.resize((548, 430), Image.Resampling.LANCZOS, (229, 37.5, 1051, 682.5))
        backdrop.alpha_composite(gradient, (0, -2))
        backdrop.putalpha(mask)
        write("HeroStage_" + theme, backdrop)
    for theme in ("vast", "forest", "gothic", "leg"):
        stand = source(f"common/heroes_stands/hero_stand_{theme}.png").convert("RGBA")
        write("HeroStand_" + theme, stand.resize((204, 92), Image.Resampling.LANCZOS))
    for key, resource, w, h in (
        ("HeroSkillsTab", "ng_hero_info_skill_tab", 22, 20),
        ("HeroSkinTab", "ng_hero_info_skin_tab", 22, 20),
        ("HeroInfoTab", "ng_hero_info_params_tab", 22, 20),
        ("HeroPower", "ng_common_power_icon", 17, 20),
        ("HeroSkillLock", "ng_hero_info_lock", 32, 32),
        ("HeroFindGear", "nx_equip_search", 45, 45),
        ("HeroAddGear", "ng_hero_info_icon_plus_outline", 12, 12),
    ):
        write(key, skin(resource, w, h))
    tile = Image.open(UI / "common/nx_panel_background_pattern_x2.png").convert("RGBA")
    panel = Image.new("RGBA", (356, 104))
    for y in range(0, panel.height, tile.height):
        for x in range(0, panel.width, tile.width):
            panel.paste(tile, (x, y))
    panel.putalpha(ImageChops.multiply(panel.getchannel("A"), skin("nx_common_background_mask", 178, 52).getchannel("A")))
    write("HeroSkillRow", panel)


if __name__ == "__main__":
    main()
