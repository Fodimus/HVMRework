"""Import city event configuration, landscape tiles, and published window skins."""
import argparse
import gzip
import json
import shutil
from pathlib import Path
from xml.etree import ElementTree as ET
from PIL import Image
import numpy as np
from battle_figure_rig import Rig
from import_battle_figures import render
from web_ui_skins import ROOT, UI, background, meta, skin, skins

ART = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation"
ARCHIVE = ROOT.parent / "BattleArenaRPG-184531"
OUT = ART / "CityEvents"
SNAPSHOT = ROOT / "Assets/BattleArena/CityEvents/Source~/published-city-events.json.gz"


def read(path):
    return json.loads(path.read_text("utf-8-sig"))


def select(row, fields):
    return {k: row[k] for k in fields.split() if k in row}


def capture_source(capture):
    tables=read(capture/"event-reference-tables-output.txt")
    calendar=read(capture/"event-calendar.json")
    seasons=read(capture/"event-season.json")
    mail=[r for r in tables["quests_daily"] if r.get("window")=="inbox"]
    titles=read(capture/"quests-translations.json")
    snapshot=dict(
        mail=mail, spaceport_levels=tables["spaceport_levels"], spaceport_map_hexes=tables["spaceport_map_hexes"],
        valor_tree_rewards=tables["valor_tree_rewards"],valor_tree_pass=tables["valor_tree_pass"],
        valor_tree=seasons["valor_tree"],valor_quests=[r["id"] for r in tables["quests_daily"] if "valor_tree" in r.get("modificator",[])],
        team_levels=[r for r in read(capture/"campaign-team_levels.json") if "spaceport" in r["unlocks"]],
        calendar={n:[select(r,"id from to start_at length level") for r in calendar[n]] for n in
                  ("tournament_seasons","bastion_seasons","quantum_converter")},
        locale={f"quest.daily.{r['id']}.{k}":titles[f"quest.daily.{r['id']}.{k}"] for r in mail for k in ("name","descr")})
    SNAPSHOT.parent.mkdir(parents=True,exist_ok=True)
    raw=json.dumps(snapshot,ensure_ascii=False,separators=(",",":")).encode("utf-8")
    SNAPSHOT.write_bytes(gzip.compress(raw,mtime=0))


def export_data():
    tables=json.loads(gzip.decompress(SNAPSHOT.read_bytes()))
    text=tables["locale"]
    mail = []
    for row in tables["mail"]:
        record = select(row, "id triggers show_time rewards")
        record["title"] = text[f"quest.daily.{row['id']}.name"]
        record["description"] = text[f"quest.daily.{row['id']}.descr"]
        record["icon"] = Path(row["icon"]).stem
        mail.append(record)
    ports = []
    for row in tables["spaceport_levels"]:
        record = select(row, "id spaceport_complexity map_size scan_type bonus_gold final_chest_type_name")
        record["opponents"] = [select(x, "opponent_id is_clon opponent_team_power_from opponent_team_power_to hp_mod pd_mod chest_type_name") for x in row["opponents"]]
        ports.append(record)
    layouts = ET.parse(UI/"valor_tree/valor_tree_window.layout")
    nodes = [dict(name=w.get("name"), bounds=[int(i) for i in w.get("position").split()])
             for w in layouts.iter("Widget") if (w.get("name") or "").startswith(("reward_", "line_"))
             and (w.get("name") or "")[-1].isdigit()]
    schedule = [select(x, "id level start_at length skin points_by_quest rewards_config pass_config") for x in tables["valor_tree"]]
    valors = [dict(name=x["name"], nodes=[select(r, "num type id tag amount level points prev_rewards is_big choose pass_lock") for r in x["list"]])
              for x in tables["valor_tree_rewards"]]
    levels = tables["team_levels"]
    required, = [r["level"] for r in levels if "spaceport" in r["unlocks"]]
    calendar=tables["calendar"]
    mail_seasons=[dict(trigger=trigger,start=x["from"],end=x["to"]) for trigger,key in
                  ((13,"tournament_seasons"),(16,"bastion_seasons")) for x in calendar[key]]
    mail_seasons.extend(dict(trigger=14,start=x["start_at"],end=x["start_at"]+x["length"],level=x["level"],id=x["id"]) for x in calendar["quantum_converter"])
    defaults={f["declaration"]["name"]:f["declaration"].get("default")
              for f in read(ARCHIVE/"game-tables/schemas.json")["spaceport_settings_def"]}
    practice_xp=[defaults["spaceport_team_exp_"+tier] for tier in ("normal","hard","expert")]
    data = dict(spaceportLevel=required, spaceportPracticeXp=practice_xp, mail=mail, mailSeasons=mail_seasons, flights=ports, hexRows=tables["spaceport_map_hexes"],
                seasons=schedule, trees=valors, treeLayout=nodes,
                valorDailyQuests=tables["valor_quests"])
    target = ART.parent / "CityEvents.json"
    target.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":"))+"\n", "utf-8")
    meta(target, ART.parent / "NavigationMaps.json.meta")


def export_art():
    OUT.mkdir(exist_ok=True)
    meta(OUT, ART/"Interface.meta")
    tex = ART/"Interface/Star.png.meta"

    def put(name, image, parent=OUT):
        target = parent/name
        if isinstance(image, Path):
            shutil.copyfile(image,target)
        else:
            image.save(target)
        meta(target,tex)

    for xml in ("mail_events/nx_skin.xml", "valor_tree/nx_skin.xml"):
        for row in ET.parse(UI/xml).iter("Resource"):
            if row.get("type")=="ResourceSkin":
                skins[row.get("name")]=row
    put("Mail.png",background(480,312,[]),ART/"Windows")
    put("PortLevels.png",background(473,285,[]),ART/"Windows")
    def panels(rects):
        return [(x,y,w,h,"pattern:panel") for x,y,w,h in rects]
    put("PortOpponent.png",background(359,276,panels([(13,41,333,78),(13,127,333,89)])),ART/"Windows")
    put("PortResult.png",background(480,320,panels([(13,76,220,120),(247,76,220,120)])),ART/"Windows")
    put("MailIcon.png",UI/"main/nx_icon_mail_x2.png")
    put("Envelope.png",skin("nx_mail_letter_icon_closed",31,16))
    put("EnvelopeOpen.png",skin("nx_mail_letter_icon_opened",31,26))
    put("Panel.png",background(142,229,[(0,0,142,229,"pattern:panel")]))
    for key,w,h in [("nx_common_panel_line",134,26),
                    ("nx_valor_point",48,26),("cell_gold_frame_w_sh_mask",40,40),
                    ("arrow_du",39,33),("arrow_dd",39,33),("arrow_straight",40,16)]:
        put(key+".png",skin(key,w,h))
    skins_root=ARCHIVE/"extracted/main/data/shared/gamedata/art/valor_tree"
    for key in ("back","back_winter","back_halloween"):
        put(key+".jpg",skins_root/(key+".jpg"))
    sprites=ARCHIVE/"port-assets/ui-sprites"
    for key in ["icons_currency_"+name for name in ("spaceport_coins","valor_points_common","attackpoints","pet_coins",
                   "pet_fragments","paragon_mana","essence","skin_coins")]:
        put(key+".png",sprites/(key+".png"))
    shared=ARCHIVE/"port-assets/additional/gamedata/art"
    put("skillpoints.png",shared/"campaign_bp/icon_skillpoints.png")
    put("pair_chest.png",shared/"valor_tree/pair_chest_reward.png")
    for rune in (shared/"valor_tree").glob("add_rune_0*.png"):
        put(rune.name,rune)
    for metal in ("bronze","silver","gold"):
        for currency in ("gold","spaceport_coins"):
            name=f"chest_{metal}_{currency}.png"
            put(name,ARCHIVE/"port-assets/main/images/icons"/name)
    for path in (ARCHIVE/"port-assets/additional/gamedata/art/quests_icons").glob("*energy*"):
        if path.suffix==".png":
            put(path.name,path)
    tiles=ARCHIVE/"port-assets/additional/images/scenes/spaceport/world_batle_land"
    layout=ET.parse(tiles/"description.xml").getroot()
    board=Image.new("RGB",(int(layout.get("width")),int(layout.get("height"))))
    for tile in layout.findall("img"):
        with Image.open(tiles/Path(tile.get("file")).with_suffix(".jpg")) as image:
            board.paste(image,(int(tile.get("x")),int(tile.get("y"))))
    port=ARCHIVE/"port-assets/main/images/scenes/spaceport"
    deco=port/"world_batle_object"
    for tile in ET.parse(deco/"description.xml").getroot().findall("img"):
        with Image.open(deco/Path(tile.get("file")).with_suffix(".png")) as image:
            rgba=image.convert("RGBA");board.paste(rgba,(int(tile.get("x")),int(tile.get("y"))),rgba)
    for name in ("spaceship","platform","flag"):
        rig=Rig(ARCHIVE,name,{"loop"},folder=port/name)
        duration,_=rig.clips["loop"]
        count=round(duration*30)
        poses=[rig.pose("loop",duration*i/count) for i in range(count)]
        vertices=np.concatenate([v.vertices for frame in poses for v in frame])
        low=np.floor(vertices.min(axis=0))-1;high=np.ceil(vertices.max(axis=0))+1
        frames=[render(pose,1,low,high) for pose in poses]
        w,h=frames[0].size
        sheet=Image.new("RGBA",(w*6,h*((count+5)//6)))
        for i,f in enumerate(frames): sheet.paste(f,((i%6)*w,(i//6)*h))
        put(name+".png",sheet)
    target=OUT/"Spaceport.jpg"
    board.save(target,quality=92);meta(target,tex)
    meta(ART/"City/Building3.png",ART/"City/Building2.png.meta")


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--capture",type=Path,help="Refresh the archived public data from an existing capture.")
    arguments=parser.parse_args()
    if arguments.capture: capture_source(arguments.capture)
    export_data()
    export_art()
