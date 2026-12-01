"""Generate the Unity catalog from the recovered archive and baked figures (Python 3.9+, Pillow)."""
import argparse
import csv
import hashlib
from io import BytesIO
import json
from pathlib import Path
from PIL import Image, ImageOps


PROJECT = Path(__file__).resolve().parents[1]
RESOURCES = PROJECT / "Assets/BattleArena/Resources/BattleArena"


def write_changed(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    if not path.exists() or path.read_bytes() != data:
        path.write_bytes(data)


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def table_fields(row):
    """Retain the source types and one-based indexes of nested list elements."""
    values = {"numbers": [], "texts": [], "flags": []}

    def visit(key, value):
        if isinstance(value, dict):
            for child, item in value.items():
                visit(f"{key}.{child}" if key else child, item)
        elif isinstance(value, list):
            for index, item in enumerate(value, 1):
                visit(f"{key}[{index}]", item)
        elif value is not None:
            group = "flags" if isinstance(value, bool) else "texts" if isinstance(value, str) else "numbers"
            values[group].append({"key": key, "value": value})

    visit("", row)
    return values


def by_id(rows):
    index = {row["id"]: row for row in rows}
    if len(index) != len(rows):
        raise ValueError("Duplicate numeric source ID")
    return index


def image_index(root, folder):
    images = {}
    # A CDN patch takes precedence over the bundled default image.
    for source in ("main", "additional"):
        for image in (root / "port-assets" / source / "gamedata/art" / folder).glob("*.jpg"):
            images[image.stem] = image
    return images


def restore_skill_icons(root, slots):
    images = image_index(root, "skill_icon")
    names = {slot["icon"] for unit in slots.values() for slot in unit["groups"] if slot["icon"]}
    source = root / "additional-content"
    objects = {}
    for filename in ("manifest.json", "remote-catalog.json"):
        manifest = source / filename
        if manifest.is_file():
            objects.update((row["id"], row) for row in read(manifest))
    for name in sorted(names - images.keys()):
        if Path(name).name != name or "/" in name or "\\" in name:
            raise ValueError(f"Unexpected skill icon name {name!r}")
        relative = f"gamedata/art/skill_icon/{name}.jpg"
        path_id = hashlib.md5(relative.encode("utf-8")).hexdigest()
        entry = objects.get(path_id)
        if not entry:
            continue
        data = (source / "objects" / path_id).read_bytes()
        if (len(data) != entry["bytes"] or hashlib.md5(data).hexdigest() != entry["md5"]
                or not data.startswith(b"\xff\xd8\xff")):
            raise ValueError(f"Skill icon differs from the published JPEG: {relative}")
        target = root / "port-assets" / "additional" / relative
        write_changed(target, data)
        images[name] = target
    return images


def import_portrait(unit, portraits):
    name = unit["name"]
    source = portraits.get(name)
    target = RESOURCES / "Portraits" / (name + ".jpg")
    if source:
        write_changed(target, source.read_bytes())
        return "gamedata/art/avatar/" + source.name
    # Clones, summons and tutorial variants can have their own rig but no shipped portrait.
    sheet = RESOURCES / "Presentation/Actors" / f"{unit['id']}_idle.png"
    if not sheet.is_file():
        return ""
    with Image.open(sheet) as animation:
        pose = animation.convert("RGBA").crop((0, 0, animation.width // 4, animation.height // 2))
    bounds = pose.getchannel("A").point(lambda a: 255 if a > 12 else 0).getbbox()
    if not bounds:
        raise ValueError(f"Empty portrait pose for {name}")
    pose = ImageOps.contain(pose.crop(bounds), (164, 164), Image.Resampling.LANCZOS)
    canvas = Image.new("RGB", (176, 176), (19, 36, 53))
    canvas.paste(pose, ((176 - pose.width) // 2, (176 - pose.height) // 2), pose)
    data = BytesIO()
    canvas.save(data, "JPEG", quality=94, subsampling=0)
    write_changed(target, data.getvalue())
    return "Resources/BattleArena/Portraits/" + target.name


def build(root):
    directory = root / "game-tables/live-balance"
    units = by_id(read(directory / "units.json"))
    slots = by_id(read(directory / "skill_slots.json"))
    skills = by_id(read(directory / "skills.json"))
    locale_file = directory / "localization-ru.json"
    locale = read(locale_file) if locale_file.is_file() else {}
    if not units or not skills or units.keys() != slots.keys():
        raise ValueError("Unit and skill-slot tables are incomplete or from different exports")
    with (root / "hero-logic-index.csv").open(encoding="utf-8-sig", newline="") as source:
        logic = {r["hero_script"]: r for r in csv.DictReader(source)}
    available_scripts = {p.stem for p in (root / "extracted/main/data/gamedata/scripts").glob("*.lua")}
    available_scripts.update(p.stem for p in (root / "additional-content/named-scripts/gamedata/scripts").glob("*.lua"))
    portraits = image_index(root, "avatar")
    icons = restore_skill_icons(root, slots)
    for name in {slot["icon"] for row in slots.values() for slot in row["groups"]}:
        if name in icons:
            image = icons[name]
            write_changed(RESOURCES / "SkillIcons" / image.name, image.read_bytes())
    observations = {}
    for card in read(root / "game-tables/hero-cards/observations.json")["heroes"]:
        number = card["unitId"]
        if number not in units or card["unitKey"] != units[number]["name"]:
            raise ValueError(f"Observed card does not match unit {number}")
        observations.setdefault(number, []).append(table_fields(card))
    fighters = []
    for unit_id, unit in sorted(units.items()):
        key, script = unit["name"], unit.get("script")
        basic = unit["basic_skill_id"]
        if basic not in skills:
            raise ValueError(f"Missing basic skill {basic} for unit {unit_id}")
        portrait_path = import_portrait(unit, portraits)
        assignments = []
        for slot in slots[unit_id]["groups"]:
            skill_id = slot["skill_id"]
            linked = slot["skill"]
            if skill_id not in skills or linked["id"] != skill_id or linked["name"] != skills[skill_id]["name"]:
                raise ValueError(f"Skill relation mismatch for unit {unit_id}, skill {skill_id}")
            icon = icons.get(slot["icon"])
            assignments.append({"skillId": skill_id, "iconPath": f"gamedata/art/skill_icon/{icon.name}" if icon else "",
                                "fields": table_fields(slot)})
        module = logic.get(script, {})
        references = module.get("skill_identifiers_in_script", "")
        fighters.append({
            "unitId": unit_id, "sourceKey": key, "unitType": unit["unit_type"], "basicSkillId": basic,
            "russianName": locale.get(f"hero.{unit_id}.name", ""),
            "scriptPath": f"gamedata/scripts/{script}.lua" if script in available_scripts else "",
            "portraitPath": portrait_path,
            "skillsReferencedInScript": [s for s in references.split(" | ") if s],
            "unitFields": table_fields(unit), "assignedSkills": assignments,
            "observedCharacterCards": observations.get(unit_id, []),
        })
    skill_rows = [{"id": number, "sourceKey": row["name"], "russianName": locale.get(f"skill.{number}.name", ""),
                   "russianDescription": locale.get(f"skill.{number}.descr", ""), "fields": table_fields(row)}
                  for number, row in sorted(skills.items())]
    # Each independent record is on its own line so changes remain reviewable.
    def records(rows):
        return ",\n".join(json.dumps(row, ensure_ascii=False, allow_nan=False, separators=(",", ":")) for row in rows)
    catalog = '{"fighters":[\n' + records(fighters) + '\n],"skills":[\n' + records(skill_rows) + '\n]}\n'
    write_changed(RESOURCES / "Fighters.battlefighters", catalog.encode("utf-8"))
    print(f"{len(fighters)} units, {len(skill_rows)} skills, {sum(len(x['assignedSkills']) for x in fighters)} slot links")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("recovery_directory", type=Path)
    build(parser.parse_args().recovery_directory.resolve())
