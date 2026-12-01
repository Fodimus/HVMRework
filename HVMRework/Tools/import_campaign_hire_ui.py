"""Render the published campaign squad messages and hire controls."""
from web_ui_skins import ROOT, background, meta, skin


def short_squad_frame():
    width, height = 226, 103
    image = background(width, height, [])
    outline = skin("nx_common_background_frame", width, height).getchannel("A")
    # Retain the atlas's exterior transparency and the solid patterned interior.
    for y in range(outline.height):
        row = outline.crop((0, y, outline.width, y + 1)).tobytes()
        first, last = row.find(b"\xff"), row.rfind(b"\xff")
        if first >= 0:
            outline.paste(255, (first, y, last + 1, y + 1))
    image.putalpha(outline)
    return image


def main():
    dest = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
    textures = {
        "CampaignHireLocked": skin("nx_common_green_button", 80, 22, "disabled"),
        "CampaignHireMessage": background(226, 124, []),
        "ShortSquadMessage": short_squad_frame(),
        "ShortSquadCancel": skin("nx_common_red_button",89,28),
        "ShortSquadGo": skin("nx_common_green_button",89,28),
        "CampaignHireConfirm": background(360, 212, [
            (6, 30, 348, 144, "pattern:panel"),
            (12, 140, 336, 30, "nx_common_panel_line"),
            (6, 4, 80, 26, "nx_common_panel_line")]),
    }
    for name, image in textures.items():
        path = dest / (name + ".png")
        image.save(path, optimize=True)
        meta(path, dest / "Bag.png.meta")


if __name__ == "__main__":
    main()
