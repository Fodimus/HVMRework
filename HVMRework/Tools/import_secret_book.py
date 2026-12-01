"""Import the published illustrations and print layout of the ten-chapter comic."""
import argparse
import json
from pathlib import Path
import re
from shutil import copyfile
import uuid
from xml.etree import ElementTree

from PIL import Image, ImageOps


project = Path(__file__).resolve().parents[1]
source = project.parent / "BattleArenaRPG-184531/port-assets"
output = project / "Assets/BattleArena/Resources/BattleArena/Presentation/SecretBook"
output.mkdir(exist_ok=True)
copyfile(source / "main/shared/gamedata/art/story_event/bg.jpg", output / "Room.jpg")
chapters = source / "additional/gamedata/art/story_event/chapters"
for chapter in range(1, 11):
    for side in (1, 2):
        copyfile(chapters / f"ch{chapter}_{side}.png", output / f"Chapter{chapter}Page{side}.png")

# The open-book attachment contains the left half. Its right half in the rig
# uses the same attachment reflected across the binding.
rig = source / "main/images/animations/story_book"
region = (rig / "skeleton.atlas").read_text().split("\nbook_open\n", 1)[1].split("\n  index:", 1)[0]
fields = dict(line.strip().split(": ", 1) for line in region.splitlines())
assert fields["rotate"] == "false"
x, y = map(int, fields["xy"].split(","))
w, h = map(int, fields["size"].split(","))
with Image.open(rig / "skeleton.png") as atlas:
    half = atlas.crop((x, y, x+w, y+h))
    half.save(output / "BindingHalf.png")

ui = source / "main/ui/story_event"
skins = ElementTree.parse(ui / "nx_skin.xml")
with Image.open(ui / "atlas_x2.png") as atlas:
    for resource, state, name in [
        ("nx_book_pointer_right","normal_1","NextLocked"),
        ("nx_book_pointer_right","normal","Next"),
        ("nx_book_pointer_left","normal","Previous"),
        ("nx_book_dot","normal_0","DotSelected"),
        ("nx_book_dot","normal_1","Dot")]:
        entry = skins.find(f".//Resource[@name='{resource}']//State[@name='{state}']")
        x, y, w, h = (int(n)*2 for n in entry.get("offset").split())
        tile = atlas.crop((x, y, x+w, y+h))
        if entry.get("flip") == "h":
            tile = ImageOps.mirror(tile)
        tile.save(output / (name+".png"))

# Keep the original, non-power-of-two page proportions and the text-box alignment.
settings = (output.parent / "EpisodeBattle/DialogPanel.png.meta").read_text(encoding="utf-8")

# The original mission window supplies the order for the art and cover rigs.
# Cover positions follow each second reward on the photographed 18-stop track.
track = json.loads((project / "Tools/Source/story-book-track.json").read_text(encoding="utf-8"))
catalog = {"rewards": track["free"], "chapters": []}
cover_dir = output.parent / "SecretMission"
for chapter, (stars, art_number) in enumerate(track["covers"], 1):
    cover = "OpenCover" if chapter == 1 else f"OpenCover{chapter}"
    if chapter > 2:
        copyfile(chapters / f"art_{art_number}.png", cover_dir / (cover + ".png"))
    catalog["chapters"].append({"number": chapter, "stars": stars, "art": art_number, "cover": cover})
(output / "Catalog.json").write_text(json.dumps(catalog, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")

def import_captions(locale):
    """Read the static table constructor only. No game script is executed or shipped."""
    source_file = project.parent / "BattleArenaRPG-184531/decompiled/main/data/scripts/window/actions/story_event/book.lua"
    source_text = source_file.read_text(encoding="utf-8")
    constructor = source_text.split("L10_1 = {}", 1)[1].split("function ", 1)[0]
    registers = {"L10_1": {}}
    for raw in constructor.splitlines():
        line = raw.strip()
        if not line:
            continue
        match = re.fullmatch(r"(L\d+_1)(?:\[(\d+)\]|\.(position|size))? = (\{\}|L\d+_1|-?\d+(?:\.\d+)?)", line)
        if not match:
            raise ValueError("Unexpected book layout entry: "+line)
        target, index, field, expression = match.groups()
        value = {} if expression=="{}" else registers[expression] if expression.startswith("L") else float(expression)
        if index or field:
            registers[target][int(index) if index else field] = value
        else:
            registers[target] = value
    for number, sides in registers["L10_1"].items():
        record = {"left": [], "right": []}
        line = 1
        for side, name in ((1, "left"), (2, "right")):
            for box in sides[side].values():
                key = f"story_event_book.ch{number}_{line}"
                caption = locale.get(key)
                if not caption or caption==key:
                    raise ValueError("Missing Russian caption "+key)
                record[name].append(dict(text=caption, x=box["position"][1], y=box["position"][2],
                                         w=box["size"][1], h=box["size"][2]))
                line += 1
        (output / f"Chapter{number}.json").write_text(json.dumps(record, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")

args = argparse.ArgumentParser(description=__doc__)
args.add_argument("--locale", type=Path,
                  default=project.parent / "BattleArenaRPG-184531/game-tables/live-balance/story-book-locale-ru.json",
                  help="Russian key/value export from application.getLocalizedString")
options = args.parse_args()
if options.locale:
    import_captions(json.loads(options.locale.read_text(encoding="utf-8-sig")))
for image in sorted((*output.glob("*.png"), *output.glob("*.jpg"), *output.glob("*.json"), *cover_dir.glob("OpenCover*.png"))):
    meta = image.with_suffix(image.suffix + ".meta")
    if not meta.exists():
        guid = uuid.uuid5(uuid.NAMESPACE_URL, image.relative_to(project).as_posix()).hex
        template = (output / "Chapter1.json.meta").read_text(encoding="utf-8") if image.suffix == ".json" else settings
        meta.write_text("\n".join("guid: " + guid if line.startswith("guid: ") else line
                                  for line in template.splitlines()) + "\n", encoding="utf-8")
