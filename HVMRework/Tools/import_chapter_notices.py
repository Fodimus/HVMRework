"""Import chapter announcement requirements, icons, labels and modal frame."""
import json
from PIL import Image
from web_ui_skins import ROOT, UI, background, meta

source = ROOT.parent / "BattleArenaRPG-184531/game-tables/campaign-story"
res = ROOT / "Assets/BattleArena/Resources/BattleArena"
presentation = res / "Presentation"
target = presentation / "ChapterNotices"
target.mkdir(exist_ok=True)
meta(target, presentation / "City.meta")
template = presentation / "Interface/Star.png.meta"
chapters = []
for row in json.loads((source / "chapters.json").read_text(encoding="utf8")):
    normal = next(level for level in row["levels"] if level["level"] == 1)
    chapters.append({"Id": row["id"], "TeamLevel": normal["unlock_level"],
                     "RequiredStage": normal["required_stage"], "FirstStage": normal["stages"][0]["id"]})
    if row["id"] > 1:
        icon = target / f"Chapter{row['id']}.png"
        Image.open(UI.parent / f"images/scenes/campaign/icons/map_{row['id']}_icon.png").save(icon)
        meta(icon, template)
text = json.loads((source / "chapter-notice-ru.json").read_text(encoding="utf8"))
catalog = res / "CampaignChapterNotices.json"
catalog.write_text(json.dumps({"Chapters": chapters, "Heading": text["alert.mechanics_unlock.header_chapter_next"],
    "Description": text["alert.mechanics_unlock.description_chapter_next"], "Show": text["alert.mechanics_unlock.show"]},
    indent=2, ensure_ascii=False) + "\n", encoding="utf8")
meta(catalog, res / "CampaignStages.json.meta")
frame = presentation / "Windows/ChapterNotice.png"
background(360,269,[(6,30,348,233,"pattern:panel")]).save(frame)
meta(frame,template)
