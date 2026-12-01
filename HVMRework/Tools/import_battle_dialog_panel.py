"""Extract the authored nine-slice speech panel from the recovered MyGUI atlas."""
from pathlib import Path
import uuid
import xml.etree.ElementTree as ET
from PIL import Image

project = Path(__file__).resolve().parents[1]
source = project.parent / "BattleArenaRPG-184531/port-assets/main"
resource = ET.parse(source / "ui/common/skin.xml").find(".//Resource[@name='nx_battle_dialog_bg']")
texture_path = Path(resource.get("texture"))
atlas = Image.open(source / texture_path.with_name(texture_path.stem + "_x2.png")).convert("RGBA")
width, height = map(int, resource.get("size").split())
panel = Image.new("RGBA", (width*2, height*2))
for part in resource.findall("BasisSkin"):
    x, y, w, h = map(int, part.get("offset").split())
    sx, sy, sw, sh = map(int, part.find("State[@name='normal']").get("offset").split())
    assert (w,h) == (sw,sh)
    panel.paste(atlas.crop((2*sx,2*sy,2*(sx+w),2*(sy+h))), (2*x,2*y))
dest = project / "Assets/BattleArena/Resources/BattleArena/Presentation/EpisodeBattle/DialogPanel.png"
panel.save(dest)
meta = dest.with_suffix(".png.meta")
if not meta.exists():
    template = dest.with_name("SpeechBubble.png.meta").read_text(encoding="utf-8")
    guid = uuid.uuid5(uuid.NAMESPACE_URL, dest.relative_to(project).as_posix()).hex
    meta.write_text("\n".join("guid: " + guid if line.startswith("guid: ") else line
                              for line in template.splitlines()) + "\n", encoding="utf-8")
