"""Build the illustrated mission map from the published landscape, props and map coordinates."""
import json
import shutil
import xml.etree.ElementTree as ET
from PIL import Image
from battle_figure_rig import load_regions

from import_navigation_maps import DEFAULT_ARCHIVE, RESOURCES, bake_building, content


def main():
    root = DEFAULT_ARCHIVE / "port-assets/main/images/scenes/assignments/map"
    output = RESOURCES / "Presentation/Pets"
    output.mkdir(parents=True, exist_ok=True)
    background = root / "background"
    layout = ET.parse(background / "description.xml").getroot()
    map_image = Image.new("RGB", (int(layout.attrib["width"]), int(layout.attrib["height"])))
    for tile in layout.findall("img"):
        with Image.open((background / tile.attrib["file"]).with_suffix(".jpg")) as patch:
            map_image.paste(patch, (int(tile.attrib["x"]), int(tile.attrib["y"])))
    markers = []
    # Both the campaign landmarks and their clickable coordinates refer to the same original image.
    rows = content(DEFAULT_ARCHIVE / "game-tables/embedded/assignments_map.json")
    for row in sorted(rows, key=lambda r: (r.get("order", 0), r["position"]["y"])):
        x, y = row["position"]["x"], row["position"]["y"]
        if row.get("place_id"):
            with Image.open(root / (row["image"] + ".png")) as source:
                art = source.convert("RGBA")
            offset = row["image_offset"]
            map_image.paste(art, (x + offset["x"], y + offset["y"]), art)
            markers.append({"Place": row["place_id"], "X": x + row["origin"]["x"], "Y": y + row["origin"]["y"]})
        else:
            art, dx, dy = bake_building(root, row)
            map_image.paste(art, (x + dx, y + dy), art)
    if {m["Place"] for m in markers} != set(range(1, 19)):
        raise ValueError("Expected the published 18 mission locations")
    left, right = 440, 1600
    map_image.crop((left, 0, right, map_image.height)).save(output / "Assignments.jpg", quality=93)
    for marker in markers:
        marker["X"] -= left
    (output / "Map.json").write_text(json.dumps({"Width": right-left, "Height": map_image.height,
        "Places": sorted(markers, key=lambda m: m["Place"])}, indent=2)+"\n", encoding="utf-8")
    icons = DEFAULT_ARCHIVE / "port-assets/main/images/assignments"
    for name in ("scroll", "summon", "key"):
        shutil.copyfile(icons / (name + "_x2.png"), output / (name + ".png"))
    roots = [DEFAULT_ARCHIVE / "port-assets" / group for group in ("additional", "main")]
    folder = roots[0] / "gamedata/anim/PetGnom"
    mine = load_regions(folder, roots, "animation_PetGnom_bomb.atlas")
    Image.fromarray(mine["_0004_bomb_3"]).save(output / "Mine.png")
    blast = load_regions(folder, roots, "animation_PetGnom_explosion.atlas")
    frames = [Image.fromarray(blast[f"Fire_Splash_{frame:02d}"]) for frame in range(3, 20, 2)]
    width, height = frames[0].size
    sheet = Image.new("RGBA", (3 * width, 3 * height))
    for index, frame in enumerate(frames):
        sheet.paste(frame, (index % 3 * width, index // 3 * height))
    sheet.save(output / "MineBlast.png")


if __name__ == "__main__":
    main()
