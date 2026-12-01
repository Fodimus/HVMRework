"""Recover the guild's two badge layers, frame and modal skins from the shipped catalog."""
from pathlib import Path
import csv
import hashlib
import re
from xml.etree import ElementTree
from PIL import Image, ImageChops
from web_ui_skins import ROOT, UI, background, meta, skin, skins

archive=ROOT.parent / "BattleArenaRPG-184531"
dest=ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
template=dest.parent / "Interface/Star.png.meta"
with (archive/"active-catalog.csv").open(encoding="utf-8-sig",newline="") as fp:
    rows={row["path_hash"]:row for row in csv.DictReader(fp)}
for row in ElementTree.parse(UI/"guild/skin.xml").iter("Resource"):
    if row.get("type")=="ResourceSkin":
        skins[row.get("name")]=row

def write(name,image):
    path=dest/(name+".png")
    image.save(path,optimize=True)
    meta(path,template)

mask=skin("ng_guild_icon_mask",64,64).getchannel("A")
icons=(archive/"decompiled/main/data/scripts/window/guild/icons.lua").read_text()
for kind,listing in re.findall(r'\["(\w+)"\]\s*=\s*\{(.*?)\}',icons,re.S):
    names=re.findall(r'"([^"]+)"',listing)
    atlas=Image.new("RGBA",(8*128,5*128))
    for index,name in enumerate(names):
        logical="gamedata/art/guild_icon/"+name+(".jpg" if kind=="bg" else ".nxi")
        entry=rows[hashlib.md5(logical.encode()).hexdigest()]
        source=archive/entry["local_file"]
        assert hashlib.md5(source.read_bytes()).hexdigest()==entry["md5"]
        im=Image.open(source).convert("RGBA")
        im.putalpha(ImageChops.multiply(im.getchannel("A"),mask))
        atlas.paste(im,(index%8*128,index//8*128))
    write("GuildBadges"+kind.upper(),atlas)
write("GuildBadgeFrame",skin("ng_guild_icon_frame",62,75))
write("GuildWindow",background(480,320,[(7,31,466,282,"pattern:panel")]))
write("GuildBadgeWindow",background(292,261,[(13,41,266,76,"pattern:panel"),(13,122,266,87,"pattern:panel")]))
write("GuildRow",skin("nx_common_panel_line",454,32))

def patterned_panel(width,height,texture):
    tile=Image.open(UI/("common/"+texture+"_x2.png")).convert("RGBA")
    image=Image.new("RGBA",(width*2,height*2))
    for top in range(0,image.height,tile.height):
        for left in range(0,image.width,tile.width):
            image.paste(tile,(left,top))
    mask=skin("nx_common_background_mask",width,height).getchannel("A")
    image.putalpha(ImageChops.multiply(image.getchannel("A"),mask))
    return image

write("RecruitmentCell",patterned_panel(446,38,"nx_panel_background_pattern"))
write("RecruitmentTags",patterned_panel(94,26,"nx_panel_background_pattern"))
write("RecruitmentTag",patterned_panel(110,24,"nx_pattern_passive"))
selected=patterned_panel(110,24,"nx_panel_dark_green_background_pattern")
selected.alpha_composite(skin("nx_common_blue_panel_active_frame",110,24))
write("RecruitmentTagSelected",selected)
write("RecruitmentInfo",skin("ng_common_info_small",20,20))
write("RecruitmentEditor",background(480,320,[(17,41,446,44,"pattern:panel"),(17,85,446,53,"pattern:panel")]))
write("RecruitmentGem",Image.open(archive/"port-assets/ui-sprites/icons_currency_gems.png").convert("RGBA"))
for tag in ("active","international","newbies","rating"):
    entry=rows[hashlib.md5(("gamedata/art/advertisements/"+tag+".nxi").encode()).hexdigest()]
    source=archive/entry["local_file"]
    assert hashlib.md5(source.read_bytes()).hexdigest()==entry["md5"]
    write("Recruitment-"+tag,Image.open(source).convert("RGBA"))

write("MercenarySlot",patterned_panel(414,74,"nx_panel_background_pattern"))
write("MercenaryAlliance",background(473,309,[(8,57,458,244,"#7bafc7")]))
write("MercenaryPicker",background(413,288,[(6,28,401,254,"pattern:panel")]))
write("GoldButton",skin("nx_common_gold_button",80,48))
write("MercenaryRecall",skin("nx_common_red_button",100,28))
write("MercenaryCollect",skin("nx_common_gold_button",100,28))
write("GuildGate",background(360,282,[(6,30,348,214,"pattern:panel")]))
guild_notice=rows[hashlib.md5(b"gamedata/art/mechanics_announce/guild.nxi").hexdigest()]
guild_notice_source=archive/guild_notice["local_file"]
assert hashlib.md5(guild_notice_source.read_bytes()).hexdigest()==guild_notice["md5"]
write("GuildGateBanner",Image.open(guild_notice_source).convert("RGBA"))
