"""Pack the original collection portraits by hero, preserving the JPEGs byte for byte."""
import argparse
import json
import re
import uuid
from io import BytesIO
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
ARCHIVE = PROJECT.parent / "BattleArenaRPG-184531"
OUT = PROJECT / "Assets/BattleArena/Resources/BattleArena/HeroAppearances"
FAMILIES = ("rare", "heroic", "epic")


def content():
    data = ARCHIVE / "game-tables/live-balance/units.json"
    units = json.loads(data.read_text(encoding="utf-8-sig"))
    heroes = sorted((row for row in units if row["unit_type"] == 1), key=lambda row: row["id"])
    portraits = {}
    rigs = set()
    for section in ("main", "additional"):
        root = ARCHIVE / "port-assets" / section / "gamedata"
        for file in (root / "art/avatar").glob("*.jpg"):
            portraits.setdefault(file.stem, file)
        rigs.update(file.parent.name for file in (root / "anim").glob("*/skeleton.bin")
                    if file.with_name("skeleton.atlas").exists())
    variants = {row["skelet"]: [] for row in heroes}
    for key, portrait in portraits.items():
        match = re.fullmatch(r"(.+)_(rare|heroic|epic)_(\d+)", key)
        if match and match[1] in variants:
            variants[match[1]].append((FAMILIES.index(match[2])+1, int(match[3]), key, portrait))

    records = []
    for row in heroes:
        base = row["skelet"]
        assert base in portraits
        record = {"unitId": row["id"], "baseKey": base, "variants": []}
        blob = bytearray()
        for family, number, key, portrait in sorted(variants[base]):
            jpg = portrait.read_bytes()
            assert jpg.startswith(b"\xff\xd8") and jpg.endswith(b"\xff\xd9"), portrait
            record["variants"].append({"key": key, "family": family, "number": number, "offset": len(blob),
                                       "length": len(jpg), "hasRig": key in rigs})
            blob.extend(jpg)
        records.append(record)
        if blob:
            yield f'{row["id"]}.bytes', blob
    yield "Catalog.json", (json.dumps({"heroes": records}, separators=(",", ":")) + "\n").encode()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    check = parser.parse_args().check
    if not check:
        OUT.mkdir(exist_ok=True)
    expected = set()
    for name, payload in content():
        path = OUT / name
        expected.add(path.name)
        if not path.is_file() or path.read_bytes() != payload:
            if check:
                raise RuntimeError(f"Stale appearance pack {path}")
            path.write_bytes(payload)
    if expected != {p.name for p in OUT.iterdir() if p.suffix in {".json",".bytes"}}:
        raise RuntimeError("Unexpected appearance pack in output directory")
    from web_ui_skins import meta as texture_meta, skin
    frame = OUT.parent / "Presentation/Windows/AppearanceSelection.png"
    encoded = BytesIO()
    skin("nx_common_blue_panel_active_frame",178,80).save(encoded,format="PNG")
    if not frame.exists() or encoded.getvalue() != frame.read_bytes():
        if check:
            raise RuntimeError(f"Stale selection frame {frame}")
        frame.write_bytes(encoded.getvalue())
    if not check:
        texture_meta(frame,frame.parent / "HeroPlate.png.meta")
    # The playable opening and the recorded hero cards show these same costumes.
    # A normal imported texture can be shared by collection, squad and battle HUDs.
    looks = OUT.parent / "HeroEquippedLooks"
    if not check:
        looks.mkdir(exist_ok=True)
        texture_meta(looks,OUT.parent/"Presentation.meta")
    for unit in ("HeroThunder","HeroArrow","HeroForestPriestess"):
        name=unit+"_rare_1.jpg"
        source=ARCHIVE/"port-assets/main/gamedata/art/avatar"/name
        picture=looks/name
        if not picture.exists() or picture.read_bytes()!=source.read_bytes():
            if check:
                raise RuntimeError(f"Stale equipped portrait {name}")
            picture.write_bytes(source.read_bytes())
        if not check:
            texture_meta(picture,frame.parent/"HeroPlate.png.meta")
    for path in [OUT] + [OUT/name for name in sorted(expected)]:
        meta = Path(str(path) + ".meta")
        if not meta.exists():
            if check:
                raise RuntimeError(f"Missing Unity metadata {path}")
            template = OUT.parent / ("Presentation.meta" if path == OUT else "HeroCollection.json.meta")
            guid = uuid.uuid5(uuid.NAMESPACE_URL, path.relative_to(PROJECT).as_posix()).hex
            meta.write_text(re.sub(r"(?m)^guid: .*$", "guid: " + guid, template.read_text()), encoding="utf-8")
    heroes = json.loads((OUT/"Catalog.json").read_text())["heroes"]
    rows = [variant for hero in heroes for variant in hero["variants"]]
    print(f'{len(heroes)} heroes, {len(rows)} variant portraits, {sum(v["hasRig"] for v in rows)} matching rigs')


if __name__ == "__main__":
    main()
