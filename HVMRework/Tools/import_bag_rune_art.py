"""Assemble seven published hero-rune families and their matching spark icons."""
import hashlib
import io
import json
import runpy
from pathlib import Path
from xml.etree import ElementTree
from PIL import Image, ImageOps
from web_ui_skins import background, meta, skin, skins, UI

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT.parent / "BattleArenaRPG-184531"
CONTENT = SOURCE / "additional-content"
OUT = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows/RuneAtlas.png"
TYPES = ("hp", "pdmg", "mdmg", "pdef", "mres", "crm", "crp", "bottle")


def main():
    assets = {row["id"]: row for row in json.loads((CONTENT / "remote-manifest.json").read_text())}
    decode = runpy.run_path(str(SOURCE / "recovery-tools/export_art.py"))["texture"]
    atlas = Image.new("RGBA", (1024, 1024))
    for y, kind in enumerate(TYPES):
        for x in range(8):
            basename = f"bottle_{4010+x}" if kind == "bottle" else f"rune_{kind}_{1+x}"
            logical = f"gamedata/art/runes/{basename}.nxi"
            row = assets[hashlib.md5(logical.encode()).hexdigest()]
            obj = (CONTENT / row["object"]).read_bytes()
            if hashlib.sha256(obj).hexdigest() != row["sha256"]:
                raise ValueError(logical)
            icon = Image.open(io.BytesIO(decode(obj)[1])).convert("RGBA")
            icon=ImageOps.contain(icon, (124,124), Image.Resampling.LANCZOS)
            atlas.alpha_composite(icon, (x*128+(128-icon.width)//2, y*128+(128-icon.height)//2))
    atlas.save(OUT, optimize=True)
    meta(OUT, OUT.with_name("Bag.png.meta"))
    for resource in ("rune/nx_skin.xml", "actions/bg_skin.xml", "valor_tree/nx_skin.xml", "equality_arena/skin.xml"):
        for row in ElementTree.parse(UI / resource).iter("Resource"):
            if row.get("type")=="ResourceSkin":
                skins[row.get("name")]=row
    def save(image,name):
        output=OUT.with_name(name+".png")
        image.save(output,optimize=True)
        meta(output,OUT.with_name("Bag.png.meta"))
    frame=Image.new("RGBA",(760,500))
    frame.alpha_composite(skin("nx_common_panel_fill",376,246),(4,4))
    fill=Image.new("RGBA",frame.size,"#544a80")
    fill.putalpha(frame.getchannel("A"))
    fill.alpha_composite(skin("cell_gold_frame_w_sh_purp",380,250))
    save(fill,"RuneChoice")
    management=background(480,320,[])
    management.alpha_composite(skin("nx_rune_content_bg",266,272),(24,72))
    management.alpha_composite(skin("nx_rune_content_bg",184,272),(568,72))
    save(management,"RuneEquipment")
    for name,original,w,h in [("RuneCell","cell_gold_frame_w_sh_mask",80,80),
                               ("RuneCellSelected","cell_gold_frame_w_sh",80,80),
                               ("RuneCheck","choose_tick_mini",26,22),("RuneLevel","nx_rune_level",22,22)]:
        save(skin(original,w,h),name)
    print(f"Verified 56 rune icons and 8 spark icons: {OUT.name}")


if __name__ == "__main__":
    main()
