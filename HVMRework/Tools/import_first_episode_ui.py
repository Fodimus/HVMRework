"""Bake the public MyGUI skins used by stage info, hero_choose and battle_end.

All widget positions are in the client's 480 x 320 coordinate system. The atlas
and standalone artwork are the authored x2 variants; stretch only the MyGUI
center strips, so the metal borders and corner rivets retain their thickness.
"""
from pathlib import Path
from xml.etree import ElementTree
import json
import math
from PIL import Image, ImageFilter, ImageOps
from web_ui_skins import ROOT, UI, skin, meta, background

OUT = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/FirstEpisode"
SPRITES = UI.parents[1] / "ui-sprites"

def save(name, im):
    path = OUT / (name + ".png")
    im.save(path, optimize=True)
    meta(path, OUT.parent / "Interface/Star.png.meta")


OUT.mkdir(exist_ok=True)
meta(OUT, OUT.parent / "Interface.meta")
save("EpisodeWindow", background(360, 312, [
    (7,30,346,277,"#6ca1ba"), (14,42,332,56,"pattern:panel"),
    (14,108,332,67,"pattern:panel"), (14,183,332,71,"pattern:panel"),
    (31,135,309,24,"nx_common_panel_line"), (14,269,247,23,"nx_common_panel_line"),
    (7,4,69,23,"nx_common_panel_line")]))
save("SquadWindow", background(480, 320, [
    (91,29,383,225,"#307192"), (6,258,468,56,"#7bafc7"),
    (15,275,62,25,"nx_common_panel_line"), (97,275,284,25,"nx_common_panel_line"),
    (6,239,80,20,"nx_common_panel_line")]))
save("ResultWindow", background(480, 320, [
    (13,107,454,26,"nx_common_panel_line"), (13,206,454,60,"pattern:panel"),
    (13,280,332,26,"nx_common_panel_line")]))
save("PauseWindow", background(440, 230, [
    (7,30,426,193,"#80b1c9"), (25,109,390,24,"nx_common_panel_line")]))
save("RegionWindow", background(260,314,[(6,30,248,279,"#86b3c7")]))
save("StageRow", background(235,62,[(1,1,233,60,"pattern:panel")]))
for name, source, w, h, *state in [
    ("HeroFrame","nx_hero_cell_frame",62,62), ("LevelStar","nx_hero_cell_level_star",20,20),
    ("ItemMask","nx_item_mask_51x46",51,46), ("ItemFrame","nx_item_frame_51x46",51,46),
    ("SmallStar","nx_common_hero_star",15,15), ("BigStar","nx_common_big_star",40,40),
    ("EmptyStar","nx_common_big_star",40,40,"disabled"), ("Chosen","nx_common_choose_tick",33,25),
    ("FightButton","nx_common_gold_button",80,41), ("DisabledFight","nx_common_gray_gold_button",80,41,"disabled"),
    ("MapGold","nx_common_gold_button",52,52), ("MapGreen","nx_common_green_button",25,26),
    ("MapLabel","nx_common_panel_line",91,25), ("ProgressDot","nx_common_red_dot",11,11),
    ("GoldButton","nx_common_gold_button",118,28), ("BlueButton","nx_common_blue_button",25,26),
    ("CloseButton","nx_common_red_button",25,26), ("Cross","nx_common_red_cross",15,15),
    ("GrayClose","nx_common_red_button",25,26,"disabled"), ("GrayBack","nx_common_blue_button",25,26,"disabled"),
    ("BackArrow","nx_common_arrow_back",15,15), ("Blades","nx_common_blades",24,20),
    ("Power","ng_common_power_icon",13,17), ("Tab","nx_hero_choose_tab",86,27),
    ("SelectedTab","nx_hero_choose_tab",86,27,"normal_checked"),
    ("Slot","nx_hero_cell_placeholder",44,44), ("ExperienceBar","nx_common_progress_bg",62,13),
    ("Hint","ng_common_popup_bg_down_center",181,89), ("SideHint","ng_common_popup_bg_left_center",181,89),
    ("WaveCheck","green_check_av2",40,40), ("SoundMuted","nx_main_icon_sound",25,25,"normal_checked"),
    *((k,"nx_hero_choose_icon_"+v,16,16) for k,v in [
        ("All","all"),("Tank","shield"),("Assassin","dagger"),("Specialist","glove"),("Healer","heal")])
]:
    save(name, skin(source, w, h, *state))
save("VictoryBanner", Image.open(UI / "battle_end/header_gold_x2.png"))
save("LootGlow",Image.open(UI / "actions/ui_art_v2/Glow_blue_x2.png"))
save("PortraitReadyMask",Image.open(UI.parent / "images/scenes/battle/gradient_mask.png"))
shade=Image.new("RGBA",(192,192))
for y in range(192):
    for x in range(192):
        distance=math.hypot((x-95.5)/96,(y-95.5)/96)
        t=min(1,max(0,(distance-.36)/.64))
        shade.putpixel((x,y),(0,0,0,round(255*t*t*(3-2*t))))
save("TutorialSpot",shade)
save("ScrollType",Image.open(UI.parent / "images/icons/loot/icon_scroll_x2.png"))
for name, sprite in [("Lock","scenes_ui_lock"), ("Coin","icons_currency_gold"),
                     ("Energy","icons_currency_energy"), ("Experience","icons_currency_exp")]:
    save(name, Image.open(SPRITES / (sprite + ".png")))
for name, source in [("MapHeroes","heroes"),("MapBag","bag"),("MapQuests","book")]:
    save(name, Image.open(UI / ("main/nx_icon_"+source+"_x2.png")))

# The recorded guest camera starts at source X=153. Composite the actual sea
# subdivisions and only the first visible islands. Chapter overlays and buttons
# remain independent, live UI elements. These two outcomes cover the guest's
# single unlocked region; later worlds continue to use the pannable atlas.
world = UI.parent / "images/scenes/campaign/map"
sea = world / "background_new"
land = Image.new("RGBA",(1800,720))
for tile in ElementTree.parse(sea/"description.xml").iter("img"):
    x,y=int(tile.get("x")),int(tile.get("y"))
    if x < land.width:
        land.paste(Image.open(sea / (Path(tile.get("file")).stem+".jpg")),(x,y))
regions = json.loads((OUT.parents[1]/"NavigationMaps.json").read_text(encoding="utf-8"))["Chapters"]
for row in sorted(regions,key=lambda r:(r["Order"],r["Id"])):
    x,y=row["X"], row["Y"]
    if x >= land.width:
        continue
    number=row["Id"]
    patch=Image.open(world/f"chapter_img_{number}_new.png").convert("RGBA")
    if number!=1:
        tones={2:("#394440","#94a19b"),3:("#362e44","#8e89a3"),4:("#2a3529","#9da595")}
        dark,light=tones.get(number,("#38352f","#aaa28e"))
        color=ImageOps.colorize(ImageOps.grayscale(patch),dark,light).convert("RGBA")
        color.putalpha(patch.getchannel("A"))
        patch=color
    land.alpha_composite(patch,(x,y))
clouds=[(2,218,-52,276,178),(4,319,-41,235,194),(3,380,-37,165,165),
        (4,236,35,199,182),(5,351,41,227,175),(4,394,129,218,194),
        (1,318,125,173,173),(2,499,112,167,189),(2,176,198,138,152),
        (4,560,17,127,163),(2,893,144,197,180),(5,932,207,171,184),
        (2,1016,189,210,179),(4,1190,169,275,163),(5,1297,201,192,188),
        (1,943,329,140,159),(5,888,381,139,177),(5,1305,503,257,175),
        (2,1039,535,208,165),(4,1028,604,240,191),(1,838,615,141,171),
        (2,309,510,117,151),(4,160,464,141,181),(5,127,608,187,184)]
for shape,x,y,w,opacity in clouds:
    cloud=Image.open(SPRITES/f"scenes_spaceport_cloud{shape}_big.png").convert("RGBA")
    cloud=cloud.resize((w,round(cloud.height*w/cloud.width)),Image.Resampling.LANCZOS)
    cloud.putalpha(cloud.getchannel("A").point(lambda a:a*opacity//255))
    land.alpha_composite(cloud,(x,y))
map_path=OUT/"OpeningArchipelago.jpg"
land.crop((153,0,1689,720)).convert("RGB").save(map_path,quality=93,optimize=True)
meta(map_path, OUT.parent/"Interface/Star.png.meta")
tag=Image.open(SPRITES/"scenes_ui_panel_02.png").convert("RGBA")
label=Image.new("RGBA",(224,30))
label.paste((31,27,23,236),(14,3,210,27))
for side in (0,1):
    half=tag.crop((side*tag.width//2,0,(side+1)*tag.width//2,tag.height))
    half.thumbnail((20,30))
    label.alpha_composite(half,(0 if side==0 else label.width-half.width,0))
save("IslandNameplate",label)

# The tutorial cursor is recorded on the unobstructed first focus. Separate its
# neutral glove and dark edge from the blue UI. Only this pointer uses a capture.
capture = ROOT / "Docs/Наблюдения/Первый эпизод/Оригинал/04-squad.png"
hand = Image.open(capture).convert("RGB").crop((484,105,556,187))
mask = Image.new("L", hand.size)
for y in range(hand.height):
    for x in range(hand.width):
        r,g,b = hand.getpixel((x,y))
        if r > 100 and r >= g and g >= b-4 and max(r,g,b)-min(r,g,b) < 53:
            mask.putpixel((x,y),255)
# Keep just the contiguous glove; the level badge below has a few neutral pixels too.
pending=[(32,39)]
body=Image.new("L",hand.size)
while pending:
    x,y=pending.pop()
    if not (0 <= x < mask.width and 0 <= y < mask.height) or mask.getpixel((x,y))==0:
        continue
    body.putpixel((x,y),255)
    mask.putpixel((x,y),0)
    pending.extend(((x-1,y),(x+1,y),(x,y-1),(x,y+1)))
mask=body
mask = mask.filter(ImageFilter.MaxFilter(5)).filter(ImageFilter.GaussianBlur(.6))
hand.putalpha(mask)
save("TutorialHand", hand)
