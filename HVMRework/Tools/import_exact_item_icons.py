"""Resolve requested item keys through the published art.image path and verify the JPEG payload."""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import re
import uuid


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("keys",nargs="+")
    args=parser.parse_args()
    root=Path(__file__).resolve().parents[1]
    archive=root.parent/"BattleArenaRPG-184531"
    resources=root/"Assets/BattleArena/Resources/BattleArena"
    out=resources/"ItemIcons"
    template=(out/"1321.jpg.meta").read_text()
    keys={item["Icon"] for item in json.loads((resources/"ItemsCatalog.json").read_text(encoding="utf-8-sig"))["Items"]}
    with (archive/"active-catalog.csv").open(encoding="utf-8-sig",newline="") as file:
        assets={row["path_hash"]:row for row in csv.DictReader(file)}
    for key in args.keys:
        if key not in keys or not re.fullmatch(r"[A-Za-z0-9_]+",key):
            raise ValueError(f"Unknown item icon {key}")
        # gamedata/specs/items_def.lua declares this exact art.image format.
        name=f"gamedata/art/item_icon/{key}.jpg"
        digest=hashlib.md5(name.encode("utf-8")).hexdigest()
        row=assets.get(digest)
        if not row:
            print(f"{key}: absent ({digest})")
            continue
        data=(archive/row["local_file"]).read_bytes()
        if (row["logical_path"] not in ("",name) or hashlib.md5(data).hexdigest()!=row["md5"] or
                len(data)!=int(row["bytes"]) or not data.startswith(b"\xff\xd8\xff")):
            raise ValueError(f"Invalid JPEG or metadata for {name}")
        path=out/(key+".jpg")
        if path.exists() and path.read_bytes()!=data:
            raise ValueError(f"Existing icon differs for {key}")
        if not path.exists():
            path.write_bytes(data)
        meta=out/(path.name+".meta")
        if not meta.exists():
            guid=uuid.uuid5(uuid.NAMESPACE_URL,path.relative_to(root).as_posix()).hex
            meta.write_text(re.sub(r"(?m)^guid: .*","guid: "+guid,template))
        print(f"{name}  {digest}  {row['md5']}")


if __name__=="__main__":
    main()
