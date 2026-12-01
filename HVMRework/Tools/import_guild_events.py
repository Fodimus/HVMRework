"""Render guild event cells from the web layouts, source atlas and boss avatar."""
from io import BytesIO
from xml.etree import ElementTree

from PIL import Image, ImageChops

from web_ui_skins import ROOT, UI, background, meta, skin, skins


OUT = ROOT / "Assets/BattleArena/Resources/BattleArena/Presentation/Windows"
for node in ElementTree.parse(UI/"player_cell/nx_skin.xml").iter("Resource"):
    if node.get("type")=="ResourceSkin":
        skins[node.get("name")]=node


def rect(widget):
    return tuple(map(int, widget.get("position").split()))


def panel(w,h):
    pattern=Image.open(UI/"common/nx_panel_background_pattern_x2.png").convert("RGBA")
    image=Image.new("RGBA",(2*w,2*h))
    for y in range(0,image.height,pattern.height):
        for x in range(0,image.width,pattern.width):
            image.paste(pattern,(x,y))
    mask=skin("nx_common_background_mask",w,h)
    image.putalpha(ImageChops.multiply(image.getchannel("A"),mask.getchannel("A")))
    return image


def paste_part(image,widget,state="normal",offset=(0,0)):
    x,y,w,h=rect(widget)
    image.alpha_composite(skin(widget.get("skin"),w,h,state),(2*(x+offset[0]),2*(y+offset[1])))


def save(name,image):
    path=OUT/("GuildEvent"+name+".png")
    data=BytesIO()
    image.save(data,"PNG",optimize=True)
    if not path.exists() or data.getvalue()!=path.read_bytes():
        path.write_bytes(data.getvalue())
    meta(path,OUT/"GuildRow.png.meta")


def render():
    cups=ElementTree.parse(UI/"guild/guild_cups_cell.layout").find("Widget")
    header=panel(454,44)
    paste_part(header,cups.find("Widget[@skin='nx_common_panel_line']"))
    cup_button=cups.find("Widget[@name='all_cups']")
    paste_part(header,cup_button,"disabled",offset=(-8,0))
    save("CupsStrip",header)
    boss=ElementTree.parse(UI/"guild/guild_boss_cell.layout").find("Widget")
    find=lambda name: boss.find(f".//Widget[@name='{name}']")
    row=panel(*rect(boss)[2:])
    avatar=find("boss_icon")
    x,y,w,h=rect(avatar)
    frame=find("boss_frame")
    fx,fy,_,_=rect(frame)
    portrait=Image.open(UI.parents[1]/"additional/gamedata/art/avatar/BossHydra.jpg").convert("RGBA")
    portrait=portrait.resize((2*w,2*h),Image.Resampling.LANCZOS)
    portrait.putalpha(skin(avatar.get("skin"),w,h).getchannel("A"))
    row.alpha_composite(portrait,(2*(fx+x),2*(fy+y)))
    paste_part(row,frame,"normal_2")
    save("BossRow",row)
    group=find("group")
    save("GroupButton",skin(group.get("skin"),*rect(group)[2:]))
    wallet=find("resource_panel")
    wallet_art=skin(wallet.get("skin"),*rect(wallet)[2:])
    add=ElementTree.parse(UI/"common/nx_templates.xml").find("Resource[@name='nx_common_green_button_add']/Widget")
    paste_part(wallet_art,add)
    paste_part(wallet_art,add.find("Widget"))
    icon=find("icon")
    x,y,w,h=rect(icon)
    ticket=Image.open(UI.parents[1]/"ui-sprites/icons_currency_boss_attackpoints.png").convert("RGBA")
    wallet_art.alpha_composite(ticket.resize((2*w,2*h),Image.Resampling.LANCZOS),(2*x,2*y))
    save("Wallet",wallet_art)
    button=find("go_to_battle")
    for name,state in (("Blades","normal"),("BladesReady","normal_checked")):
        face=skin(button.get("skin"),*rect(button)[2:],state)
        paste_part(face,button.find("Widget"))
        save(name,face)
    reward=find("get")
    save("Reward",skin(reward.get("skin"),*rect(reward)[2:]))
    popup=ElementTree.parse(UI/"alerts/buy_boss_attackpoints.layout").find("Widget")
    template=ElementTree.parse(UI/"actions/nx_template.xml").find("Resource[@name='nx_window_with_action']/Widget")
    outer_w,h=rect(popup)[2:]
    w=outer_w-rect(template.find("Widget[@skin='nx_common_background']"))[0]
    attempts_window=background(w,h,[])
    light=skin("nx_common_panel_fill",w-12,h-36)
    attempts_window.alpha_composite(ImageChops.multiply(light,Image.new("RGBA",light.size,"#7bafc7")),(12,60))
    x,y,pw,ph=rect(popup.find("Widget[@name='back_panel']"))
    attempts_window.alpha_composite(panel(pw,ph),(2*x,2*y))
    save("AttemptsWindow",attempts_window)


if __name__=="__main__":
    render()
