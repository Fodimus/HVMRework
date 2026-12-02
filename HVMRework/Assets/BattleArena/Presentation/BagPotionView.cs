using System;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Presentation
{
    public sealed class PotionRecipient
    {
        public int Id,Level,Needed;
        public long Experience;
        public bool ShowMaximum;
        public string Name,Reason;
        public Texture2D Portrait;
    }

    internal sealed class BagPotionView
    {

        readonly CampaignCanvas core;
        internal BagPotionView(CampaignCanvas core) => this.core = core;
        public void ShowBagPotion(string profile,string potion,Texture2D icon,bool pets,int[] recipients,
            Func<long> stock,Func<int,PotionRecipient> read,Func<int,long,string> use,Action<bool> changeTab)
        {
            var panel = core.GameWindowsPart.OpenGameWindow("BagPotion", "UsePotion", 460, 280, () => core.BackRequested?.Invoke());
            core.GameWindowsPart.WindowButton(panel,"BagPotionHeroes","Герои",pets ? "Tab" : "TabActive",8,5,66,27,()=>changeTab(false));
            core.GameWindowsPart.WindowButton(panel,"BagPotionPets","Питомцы",pets ? "TabActive" : "Tab",74,5,70,27,()=>changeTab(true));
            core.FirstEpisodePart.EpisodeModalText(panel,"Title","Использование предмета",170,6,250,20,13);
            UiWidgets.Picture(panel,"Icon",17,41,29,26,icon);
            long remaining=stock();
            core.FirstEpisodePart.EpisodeModalText(panel,"Name",potion,51,42,214,24,11,TextAnchor.MiddleLeft);
            var count=core.FirstEpisodePart.EpisodeModalText(panel,"Stock","В наличии   "+remaining,271,42,166,24,11,TextAnchor.MiddleRight);
            var scroll=core.UiWidgets.Scroll(panel,"Recipients",8,68,446,205,Mathf.CeilToInt(recipients.Length/2f)*76);
            var notice=core.FirstEpisodePart.EpisodeModalText(panel,"PotionNotice","",20,252,420,18,9,TextAnchor.MiddleCenter,CampaignCanvas.Gold);
            if (recipients.Length==0)
                core.FirstEpisodePart.EpisodeModalText(scroll.content,"Empty",pets ? "В коллекции пока нет питомцев." : "В коллекции пока нет героев.",
                    10,25,420,55,13);
            var buttons=new List<Button>();
            for (int i=0;i<recipients.Length;i++)
            {
                int id=recipients[i];
                var row=read(id);
                var tile=UiWidgets.Box(scroll.content,"PotionRecipient"+id,i%2*216,i/2*76,214,76,Color.clear);
                var root=tile.rectTransform;
                core.GameWindowsPart.WindowArt(root, "HeroPlate", 8, 9, 206, 64);
                UiWidgets.Picture(root, "Portrait", 5, 13, 54, 56, row.Portrait, true);
                core.FirstEpisodePart.EpisodeArt(root, "HeroFrame", 2, 10, 60, 61);
                core.FirstEpisodePart.EpisodeModalText(root, "Name", row.Name, 66, 2, 142, 16, 11);
                core.GameWindowsPart.WindowArt(root, "Price", 67, 34, 103, 26);
                var progressBar=UiWidgets.Box(root, "Experience", 71, 40, 94, 14, new Color32(14, 164, 210, 255));
                var level=core.FirstEpisodePart.EpisodeModalText(root,"Level","",66,35,106,23,9);
                void SetLevel(PotionRecipient value)
                {
                    progressBar.rectTransform.SetSizeWithCurrentAnchors(RectTransform.Axis.Horizontal,
                        94*(value.ShowMaximum ? 1 : value.Needed > 0 ? Mathf.Clamp01((float)value.Experience/value.Needed) : 0));
                    level.text=value.ShowMaximum ? $"Ур. {value.Level}   ·   Максимум" :
                        $"Ур. {value.Level}   ·   {value.Experience} / {value.Needed}";
                }
                SetLevel(row);
                bool enabled=remaining>0 && string.IsNullOrEmpty(row.Reason);
                var button=core.GameWindowsPart.WindowButton(root,"Dose"+id,"+1","Green",176,33,28,28,null,enabled);
                var face=UiWidgets.ActionOn(tile,null,enabled);
                buttons.Add(button);
                buttons.Add(face);
                void Dose()
                {
                    string failure=use(id,remaining);
                    remaining=stock();
                    count.text="В наличии   "+remaining;
                    var now=read(id);
                    SetLevel(now);
                    button.interactable=face.interactable=remaining>0 && string.IsNullOrEmpty(now.Reason);
                    notice.text=failure ?? (remaining==0 ? "Зелья закончились." : now.Reason);
                    if (remaining==0) foreach (var other in buttons) other.interactable=false;
                }
                BagPotionHold.Bind(button,Dose);
                BagPotionHold.Bind(face,Dose);
            }
        }
    }
}
