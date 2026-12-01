"""Rebuild the first-episode HUD from the published graphics and MyGUI skin rectangles."""
from pathlib import Path
import json
import re
import shutil
import uuid
import xml.etree.ElementTree as ET

from PIL import Image, ImageChops


PROJECT = Path(__file__).resolve().parents[1]
ARCHIVE = PROJECT.parent / "BattleArenaRPG-184531"
SOURCE = ARCHIVE / "port-assets" / "main"
OUT = PROJECT / "Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle"
OUT.mkdir(parents=True, exist_ok=True)


def skin(file, name, size, state="normal"):
    resource = ET.parse(SOURCE / "ui" / file).find(f".//Resource[@name='{name}']")
    atlas_path = Path(resource.get("texture")).with_suffix("")
    atlas = Image.open(SOURCE / (atlas_path.as_posix() + "_x2.png")).convert("RGBA")
    base_w, base_h = map(int, resource.get("size").split())
    w, h = size
    result = Image.new("RGBA", (w * 2, h * 2))
    for part in resource.findall("BasisSkin"):
        entry = part.find(f"State[@name='{state}']")
        if entry is None or not entry.get("offset"):
            continue
        x, y, pw, ph = map(int, part.get("offset").split())
        ax, ay, aw, ah = map(int, entry.get("offset").split())
        align = part.get("align", "").lower()
        if "right" in align:
            x += w - base_w
        if "bottom" in align:
            y += h - base_h
        if "hstretch" in align or align == "stretch":
            pw += w - base_w
        if "vstretch" in align or align == "stretch":
            ph += h - base_h
        patch = atlas.crop((2*ax, 2*ay, 2*(ax+aw), 2*(ay+ah)))
        result.alpha_composite(patch.resize((2*pw, 2*ph), Image.Resampling.BILINEAR), (2*x, 2*y))
    return result


for key, spec in {
    "Wallet": ("common/nx_skin.xml", "nx_common_panel_line", (75, 26)),
    "LootPanel": ("common/nx_skin.xml", "nx_common_panel_line", (60, 26)),
    "GoldControl": ("common/nx_skin.xml", "nx_common_gold_button", (30, 28)),
    "GreenControl": ("common/nx_skin.xml", "nx_common_green_button", (30, 28)),
    "Pause": ("battle/skin.xml", "ng_battle_icon_pause", (32, 26)),
    "Sound": ("main/nx_skin.xml", "nx_main_icon_sound", (25, 25)),
    "Resume": ("common/nx_skin.xml", "nx_common_green_button", (118, 28)),
    "Retire": ("common/nx_skin.xml", "nx_common_gray_button", (118, 28)),
    "Frame": ("hero_cell/nx_skin.xml", "nx_hero_cell_frame", (62, 62)),
    "Level": ("hero_cell/nx_skin.xml", "nx_hero_cell_level_star", (29, 30)),
}.items():
    skin(*spec).save(OUT / (key + ".png"))

icons = SOURCE / "images/icons"
sprites = ARCHIVE / "port-assets/ui-sprites"
for key, source in {
    "Gold": sprites / "icons_currency_gold.png", "Loot": icons / "icon_things_x2.png",
    "Clock": icons / "clock_battle_icon_x2.png", "WaveBack": icons / "battle_wave_back.png",
    "WaveActive": icons / "current_wave_icon.png", "WaveNext": icons / "not_completed_wave_icon.png",
    "WaveDone": icons / "completed_wave_icon.png", "Check": icons / "check_icon_x2.png",
    "Star": sprites / "battle_hero_star.png", "CardStar": sprites / "icons_star.png",
    "SkillRing": sprites / "battle_skill_frame.png", "BarBack": sprites / "battle_bar_bg_r.png",
    "NextWave": sprites / "battle_next_fight.png",
    "SpeechBubble": sprites / "scenes_battle_chat_bubble.png",
    "ReadyGlow": SOURCE / "images/scenes/battle/gradient.png",
}.items():
    shutil.copyfile(source, OUT / (key + ".png"))

mask = Image.open(sprites / "battle_skill_mask.png").convert("RGBA").getchannel("A")
slots = json.loads((ARCHIVE / "game-tables/live-balance/skill_slots.json").read_text(encoding="utf-8-sig"))
icons_by_skill = {g["skill_id"]: g["icon"] for r in slots for g in r["groups"] if g.get("icon")}
for unit, rig in [(1, "HeroThunder"), (2, "HeroArrow"), (45, "HeroForestPriestess")]:
    source = SOURCE / "gamedata/art/avatar" / (rig + "_rare_1.jpg")
    shutil.copyfile(source, OUT / f"Portrait{unit}.jpg")
    icon = PROJECT / f"Assets/BattleArena/Resources/BattleArena/SkillIcons/{icons_by_skill[unit * 10]}.jpg"
    im = Image.open(icon).convert("RGBA")
    im.putalpha(ImageChops.multiply(im.getchannel("A"), mask.resize(im.size, Image.Resampling.LANCZOS)))
    im.save(OUT / f"Skill{unit}.png")

# Keep the published pixels and alpha of the HUD at the native atlas dimensions.
# The dialogue poses have their own import settings from the figure baker.
template = OUT.parent / "FirstEpisode/HeroFrame.png.meta"
for path in sorted(OUT.iterdir()):
    if path.suffix not in (".png", ".jpg") or path.stem.startswith("Speaker"):
        continue
    meta = Path(str(path) + ".meta")
    if meta.exists():
        settings = meta.read_text(encoding="utf-8")
    else:
        guid = uuid.uuid5(uuid.NAMESPACE_URL, path.relative_to(PROJECT).as_posix()).hex
        settings = re.sub(r"(?m)^guid: .*", "guid: " + guid, template.read_text(encoding="utf-8"))
    for key in ["enableMipMap", "nPOTScale", "textureCompression"]:
        settings = re.sub(rf"(?m)^(\s*{key}:) \d+", r"\g<1> 0", settings)
    meta.write_text(settings, encoding="utf-8")
