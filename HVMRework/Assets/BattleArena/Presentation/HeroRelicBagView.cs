using System;
using System.Linq;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    internal sealed class HeroRelicBagView
    {

        readonly CampaignCanvas core;
        internal HeroRelicBagView(CampaignCanvas core) => this.core = core;
        internal void HeroRelicIcon(RectTransform parent, HeroRelicStack item, float x, float y, float size)
        {
            int index = HeroRelicCatalog.Find(item.skillId)?.index ?? 0;
            var atlas = core.Art("Windows/HeroRelicIcons" + index / 400);
            var mask = core.GameWindowsPart.WindowArt(parent, "HeroRelicMask", x+size*3/51, y+size*3/51, size*45/51, size*45/51);
            mask.gameObject.AddComponent<Mask>().showMaskGraphic = false;
            var icon = UiWidgets.Picture(mask.rectTransform, "RelicIcon", 0, 0, size*45/51, size*45/51, atlas);
            if (atlas)
            {
                int cell = index % 400;
                float height = 100f / atlas.height;
                icon.uvRect = new Rect(cell % 20 / 20f, 1-(1+cell/20)*height, 1/20f, height);
            }
            core.GameWindowsPart.WindowArt(parent, "HeroRelicFrame", x+size*2/51, y+size*2/51, size*46/51, size*46/51);
        }

        public void ShowRelicInventory(HeroRelicStack[] rows, HeroRelicStack selected, Action<HeroRelicStack> select,
            Func<int,string> heroName, Func<int,Texture2D> portrait, Action chooseHero, Action remove, string notice)
        {
            float position = core.BagSaleView.BagPosition(InventoryCategory.Relics);
            var window = core.GameWindowsPart.OpenGameWindow("Backpack", selected == null ? "BagEmpty" : "Bag", 480,318, () => core.BackRequested?.Invoke());
            core.BagSaleView.DrawBagTabs(window, InventoryCategory.Relics);
            if (selected == null)
            {
                core.FirstEpisodePart.EpisodeModalText(window, "RelicEmpty", "Реликвий нет. Вы можете создать или купить их в Храме реликвий.",
                    13, 39, 454, 260, 14);
                return;
            }
            var list = core.BagSaleView.inventoryScroll = core.UiWidgets.Scroll(window, "RelicStacks", 13,39,240,262,262);
            float y = 6;
            int index = 0;
            foreach (var group in rows.GroupBy(r => r.heroId == 0 ? 0 : r.slot == 0 ? 1 : 2))
            {
                if (group.Key != 0)
                {
                    core.FirstEpisodePart.EpisodeModalText(list.content, "RelicSection"+group.Key,
                        group.Key == 1 ? "Используются" : "Используются в гнездах реликвий", 1,y,225,20,11);
                    y += 21;
                }
                int col = 0;
                foreach (var row in group)
                {
                    float x = 7 + col % 4 * 57, top = y + col / 4 * 58;
                    if (row == selected) core.GameWindowsPart.WindowArt(list.content, "HeroRelicMask", x, top,51,51).color = FirstEpisodePart.EpisodeIce;
                    HeroRelicIcon(list.content, row, x,top,51);
                    if (row.count > 1) core.FirstEpisodePart.EpisodeModalText(list.content,"RelicQuantity","×"+row.count,x+13,top+28,35,18,10,TextAnchor.LowerRight);
                    core.FirstEpisodePart.EpisodeClick(list.content, "BagRelic"+index++,x,top,51,51,()=>select(row));
                    col++;
                }
                y += ((col+3)/4)*58;
            }
            list.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical, Mathf.Max(262,y));
            list.verticalNormalizedPosition = position;
            var detail = UiWidgets.Area(window,"RelicDetail",260,45,199,252);
            DrawRelicDescription(detail,selected,selected.heroId == 0 ? 124 : 70);
            if (selected.heroId != 0)
            {
                core.FirstEpisodePart.EpisodeModalText(detail,"RelicOwner",heroName(selected.heroId),5,130,185,19,11);
                UiWidgets.Picture(detail,"RelicBearer",70,149,58,58,portrait(selected.heroId),true);
                core.FirstEpisodePart.EpisodeArt(detail,"HeroFrame",67,147,64,63);
                core.GameWindowsPart.WindowButton(detail,"RemoveHeroRelic","Снять","Green",0,226,199,28,remove);
            }
            else
            {
                core.GameWindowsPart.WindowButton(detail,"UseHeroRelic","Надеть","Green",0,190,199,28,chooseHero,!string.IsNullOrEmpty(selected.tag));
                core.GameWindowsPart.WindowButton(detail,"DismantleHeroRelic","Распылить","Blue",109,226,90,28,null,false);
            }
            if (!string.IsNullOrEmpty(notice)) core.FirstEpisodePart.EpisodeModalText(detail,"RelicNotice",notice,0,208,199,16,10,color:CampaignCanvas.Gold);
        }

        internal void DrawRelicDescription(RectTransform detail, HeroRelicStack selected, float noteHeight)
        {
            HeroRelicIcon(detail,selected,0,0,51);
            core.FirstEpisodePart.EpisodeModalText(detail,"RelicName",selected.Name,60,0,136,22,13,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail,"Available","В наличии:",60,22,82,17,10,TextAnchor.MiddleLeft);
            core.FirstEpisodePart.EpisodeModalText(detail,"RelicOwned",selected.count.ToString(),142,22,55,17,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            string tag = selected.tag == "any" ? "Любой герой" : Collection.HeroSkillDetails.TagName(selected.tag);
            if (!string.IsNullOrEmpty(tag)) core.FirstEpisodePart.EpisodeModalText(detail,"RelicTag",tag,60,38,136,18,10,TextAnchor.MiddleLeft,FirstEpisodePart.EpisodeIce);
            var skill = HeroRelicCatalog.Find(selected.skillId);
            string description = skill?.Description(selected.argument) ?? "Описание этого варианта пока недоступно.";
            string sources = skill?.SourceText();
            if (!string.IsNullOrEmpty(sources)) description += "\n\nСезонные источники: " + sources;
            var notes = core.UiWidgets.Scroll(detail,"RelicNotes",5,60,187,noteHeight,70);
            var label = core.FirstEpisodePart.EpisodeModalText(notes.content,"RelicDescription",description,0,0,184,70,10,TextAnchor.UpperLeft);
            label.resizeTextForBestFit=false;
            float height = Mathf.Max(70, label.preferredHeight*label.rectTransform.localScale.y+5);
            label.rectTransform.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,height/label.rectTransform.localScale.y);
            notes.content.SetSizeWithCurrentAnchors(RectTransform.Axis.Vertical,height);
        }

        public void ShowRelicRecipients(HeroRelicStack relic, HeroProgress[] heroes, Func<int,string> name,
            Func<int,Texture2D> portrait, Func<int,int,HeroRelicStack> equipped, Func<int,int,string> issue, Action<int,int> apply, Action close)
        {
            var panel = core.GameWindowsPart.OpenGameWindow("RelicRecipients","UseHeroRelic",460,280,close,"Backpack");
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Надеть",55,4,350,24,14);
            HeroRelicIcon(panel,relic,13,33,38);
            core.FirstEpisodePart.EpisodeModalText(panel,"RelicPrompt",relic.Name+". Выберите героя, чтобы применить",54,40,390,26,11,TextAnchor.MiddleLeft);
            var list = core.UiWidgets.Scroll(panel,"RelicHeroes",8,68,452,205,Mathf.Max(205,((heroes.Length+1)/2)*76));
            if (heroes.Length == 0) core.FirstEpisodePart.EpisodeModalText(list.content,"RelicNoHeroes","Нет героев",10,72,431,35,13);
            var hint=core.FirstEpisodePart.EpisodeModalText(panel,"RelicRecipientHint","",13,42,434,24,11,color:CampaignCanvas.Gold);
            for (int i=0;i<heroes.Length;i++)
            {
                var hero=heroes[i];
                int id=hero.unitId;
                var card=core.GameWindowsPart.WindowArt(list.content,"HeroPlate",i%2*218,i/2*76,214,74);
                var rect=card.rectTransform;
                UiWidgets.Picture(rect,"Portrait",7,6,61,61,portrait(id),true);
                core.FirstEpisodePart.EpisodeArt(rect,"HeroFrame",4,3,67,67);
                core.FirstEpisodePart.EpisodeModalText(rect,"HeroName",name(id),76,2,130,21,11,TextAnchor.MiddleLeft);
                core.FirstEpisodePart.EpisodeModalText(rect,"Level",hero.level.ToString(),6,50,55,14,9,TextAnchor.MiddleRight);
                var main=equipped(id,0);
                if(main!=null) HeroRelicIcon(rect,main,78,24,40);
                else core.GameWindowsPart.WindowArt(rect,"HeroAddGear",86,32,24,24);
                void Choose(int slot)
                {
                    string blocked=issue(id,slot);
                    if(blocked==null){apply(id,slot);return;}
                    panel.Find("RelicPrompt").gameObject.SetActive(false);
                    hint.text=blocked;
                }
                core.FirstEpisodePart.EpisodeClick(rect,"RelicHero"+id,76,22,43,46,()=>Choose(0));
                for(int slot=1;slot<=2;slot++)
                {
                    int socket=slot;
                    int left=123+(slot-1)*45;
                    core.HeroRelicSocketView.DrawRelicSocket(rect,left+2,26,36,hero.HeroProgressHeroRelicProgress.RelicSocketQuality(slot),equipped(id,slot));
                    core.FirstEpisodePart.EpisodeClick(rect,"RelicHero"+id+"Socket"+slot,left,24,40,40,()=>Choose(socket));
                }
            }
        }
    }
}
