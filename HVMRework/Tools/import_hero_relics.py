"""Import the published skill names, localized descriptions and artwork. Variant IDs are separate."""
import argparse
import hashlib
import json
from pathlib import Path
from xml.etree import ElementTree

from PIL import Image
from web_ui_skins import ROOT, UI, background, meta, skin, skins

ARCHIVE = ROOT.parent / "BattleArenaRPG-184531"
RESOURCES = ROOT / "Assets/BattleArena/Resources/BattleArena"
WINDOWS = RESOURCES / "Presentation/Windows"
CATALOG = RESOURCES / "HeroRelicSkills.json"
CONTENT = ARCHIVE / "additional-content"


def write_art(image, name):
    path = WINDOWS / name
    image.save(path, optimize=True)
    meta(path, WINDOWS / "Bag.png.meta")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--locale", type=Path, help="Output of the public client's getLocalizedString")
    parser.add_argument("--calendar", type=Path, help="Saved published tournament and bastion season tables")
    args = parser.parse_args()
    old = json.loads(CATALOG.read_text(encoding="utf-8"))["skills"] if CATALOG.exists() else []
    sources = {row["id"]: row.get("sources", []) for row in old}
    if args.calendar:
        calendar = json.loads(args.calendar.read_text(encoding="utf-8"))
        sources = {}
        for kind in ("tournament", "bastion"):
            for event in calendar[kind + "_seasons"]:
                skill = event.get("relic_skill")
                if skill:
                    sources.setdefault(skill, []).append(dict(kind=kind, season=event["id"], end=event["to"]))
    if args.locale:
        locale = json.loads(args.locale.read_text(encoding="utf-8"))
    else:
        locale = {}
        for row in old:
            locale[f"relic.{row['id']}.name"] = row["name"]
            locale[f"relic.{row['id']}.descr"] = row["description"]
    raw = json.loads((ARCHIVE / "game-tables/live-balance/unical_skills.json").read_text(encoding="utf-8"))
    objects = {row["id"]: row for row in json.loads((CONTENT / "remote-manifest.json").read_text(encoding="utf-8"))}
    icons = ["unknown_relic"]
    skills = []
    for source in sorted(raw, key=lambda item: item["id"]):
        icon = str(source["icon"])
        if icon not in icons:
            icons.append(icon)
        key = f"relic.{source['id']}."
        skills.append(dict(id=source["id"], name=locale[key + "name"], description=locale[key + "descr"],
                           index=icons.index(icon), sources=sources.get(source["id"], [])))
    for start in range(0, len(icons), 400):
        group = icons[start:start + 400]
        atlas = Image.new("RGB", (2000, (len(group) + 19) // 20 * 100))
        for i, icon in enumerate(group):
            logical = f"gamedata/art/item_icon/{icon}.jpg"
            entry = objects[hashlib.md5(logical.encode()).hexdigest()]
            file = CONTENT / entry["object"]
            if hashlib.sha256(file.read_bytes()).hexdigest() != entry["sha256"]:
                raise ValueError(f"Hash mismatch for {logical}")
            with Image.open(file) as original:
                atlas.paste(original.convert("RGB").resize((100, 100)), (i % 20 * 100, i // 20 * 100))
        write_art(atlas, f"HeroRelicIcons{start // 400}.png")
    for node in ElementTree.parse(UI / "relic/nx_skin.xml").iter("Resource"):
        if node.get("type") == "ResourceSkin":
            skins[node.get("name")] = node
    write_art(skin("nx_relic_medium_frame", 46, 46), "HeroRelicFrame.png")
    write_art(skin("nx_relic_nano_mask", 45, 45), "HeroRelicMask.png")
    write_art(background(460, 280, [(13, 41, 434, 26, "nx_common_panel_line")]), "UseHeroRelic.png")
    CATALOG.write_text(json.dumps(dict(skills=skills), ensure_ascii=False, separators=(",", ":")) + "\n", encoding="utf-8")
    meta(CATALOG, RESOURCES / "HeroExperience.json.meta")
    print(f"{len(skills)} published skills, {len(icons)-1} distinct source icons and the original fallback")


if __name__ == "__main__":
    main()
