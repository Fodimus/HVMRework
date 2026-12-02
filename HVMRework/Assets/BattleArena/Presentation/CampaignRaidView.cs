using System;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Presentation.Core;

namespace BattleArena.Presentation
{
    internal sealed class CampaignRaidView
    {

        readonly CampaignCanvas core;
        internal CampaignRaidView(CampaignCanvas core) => this.core = core;
        internal RectTransform raidReceiptLayer;

        internal void DrawRaidButtons(RectTransform panel, int difficulty, int energy, int cost, bool canRaid, string reason, Action raid)
        {
            int preferred = difficulty == 3 ? 3 : difficulty == 2 ? 5 : 10;
            int affordable = cost > 0 ? energy / cost : preferred;
            int count = affordable > 0 ? Math.Min(affordable, preferred) : preferred;
            PriceButton(panel, "StageAutoBattle", "Автобой за " + cost, 13, 266, 80, false,
                canRaid ? raid : () => RaidHelp(panel, reason));
            core.FirstEpisodePart.EpisodeArt(panel, "RaidLess", 110, 266, 28, 28);
            PriceButton(panel, "RaidMultiple", count + "x Автобой за " + (count * cost), 140, 266, 80, true,
                () => RaidHelp(panel, "Массовый автобой недоступен на текущем VIP-уровне."));
            core.FirstEpisodePart.EpisodeArt(panel, "RaidMore", 222, 266, 28, 28);
        }

        internal void PriceButton(RectTransform parent, string id, string caption, float x, float y, float width, bool gray, Action click)
        {
            RawImage face = gray ? core.FirstEpisodePart.EpisodeArt(parent, "RaidCount", x, y, width, 28)
                                 : core.GameWindowsPart.WindowArt(parent, "Green", x, y, width, 28);
            core.FirstEpisodePart.EpisodeModalText(parent, id + "Caption", caption, x+1, y+2, width-18, 23, gray?8:10, TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(parent, "Energy", x+width-17, y+7, 12, 14);
            core.FirstEpisodePart.EpisodeClick(parent, id, x, y, width, 28, click, face:face);
        }

        internal void RaidHelp(RectTransform panel, string message)
        {
            if (core.FirstEpisodePart.episodeTooltip) global::UnityEngine.Object.Destroy(core.FirstEpisodePart.episodeTooltip.gameObject);
            core.FirstEpisodePart.episodeTooltip = UiWidgets.Area(panel, "RaidHelp", 37, 167, 200, 100);
            core.FirstEpisodePart.EpisodeArt(core.FirstEpisodePart.episodeTooltip, "Hint", 0, 0, 200, 100);
            core.FirstEpisodePart.EpisodeModalText(core.FirstEpisodePart.episodeTooltip, "RaidHelpText", message, 10, 8, 180, 78, 11);
            core.FirstEpisodePart.EpisodeClick(core.FirstEpisodePart.episodeTooltip, "DismissRaidHelp", 0, 0, 200, 100, () => global::UnityEngine.Object.Destroy(core.FirstEpisodePart.episodeTooltip.gameObject));
        }

        internal 
        static bool DismissEpisodeOverlay(ref RectTransform layer)
        {
            if (!layer) return false;
            layer.gameObject.SetActive(false);
            global::UnityEngine.Object.Destroy(layer.gameObject);
            layer = null;
            return true;
        }

        public void CloseRaidReceipt() => DismissEpisodeOverlay(ref raidReceiptLayer);

        internal RectTransform OpenEpisodeOverlay(ref RectTransform layer, string name, string frame, int width, int height, Action close)
        {
            DismissEpisodeOverlay(ref layer);
            float display = core.FirstEpisodePart.EpisodeViewportWidth;
            layer = UiWidgets.Area(core.screen, name, 0, 0, CampaignCanvas.Width, CampaignCanvas.Height);
            var shade = UiWidgets.Box(layer,"OverlayShade",(CampaignCanvas.Width-display)/2,0,display,CampaignCanvas.Height,new Color(0,0,0,.64f));
            UiWidgets.ActionOn(shade,close,true);
            var panel = UiWidgets.Area(layer,name+"Window",(CampaignCanvas.Width-width*FirstEpisodePart.EpisodeScale)/2,(CampaignCanvas.Height-height*FirstEpisodePart.EpisodeScale)/2,width,height);
            panel.localScale = new Vector3(FirstEpisodePart.EpisodeScale,FirstEpisodePart.EpisodeScale,1);
            core.FirstEpisodePart.EpisodeArt(panel,frame,0,0,width,height).raycastTarget = true;
            WindowTransitions.Reveal(panel.gameObject.AddComponent<CanvasGroup>(),shade);
            return panel;
        }

        public void ShowRaidReceipt(string energy, int cost, int gold, int experience, EpisodeTrophy[] trophies,
            EpisodeTrophy[] bonus, bool canRepeat, Action repeat, Action close)
        {
            var panel = OpenEpisodeOverlay(ref raidReceiptLayer,"RaidReceipt","RaidReceiptWindow",362,266,close);
            core.FirstEpisodePart.EpisodeModalText(panel,"RaidTitle","Результаты",75,2,212,25,15);
            core.FirstEpisodePart.EpisodeModalText(panel,"ReceiptEnergy",energy,8,4,44,23,11,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(panel,"Energy",54,6,13,18);
            var cross=core.FirstEpisodePart.EpisodeArt(panel,"CloseButton",331,4,25,26);
            core.FirstEpisodePart.EpisodeArt(panel,"Cross",336,8,15,16);
            core.FirstEpisodePart.EpisodeClick(panel,"CloseRaidReceipt",331,4,25,26,close,face:cross);
            core.FirstEpisodePart.EpisodeModalText(panel,"RaidNumber","Автобой 1",14,32,334,17,12);
            core.FirstEpisodePart.EpisodeModalText(panel,"RaidCost","-"+cost,17,53,23,19,10,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(panel,"Energy",42,54,15,17);
            core.FirstEpisodePart.EpisodeModalText(panel,"Received","Получено:",96,53,68,20,12);
            core.FirstEpisodePart.EpisodeModalText(panel,"RaidGold","+"+gold,161,53,35,20,10,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(panel,"Coin",198,54,16,16);
            core.FirstEpisodePart.EpisodeModalText(panel,"RaidTeamXP","+"+experience,218,53,22,20,10,TextAnchor.MiddleRight);
            core.FirstEpisodePart.EpisodeArt(panel,"Experience",241,54,18,17);
            RaidLootRow(panel,trophies,75,0);
            core.FirstEpisodePart.EpisodeModalText(panel,"RaidBonus","Бонус",20,131,322,19,12);
            RaidLootRow(panel,bonus,157,100);
            PriceButton(panel,"RepeatRaid","Автобой за "+cost,88,214,90,!canRepeat,
                canRepeat ? repeat : () => RaidHelp(panel,"Недостаточно энергии"));
            var accept=core.FirstEpisodePart.EpisodeArt(panel,"GoldButton",185,214,90,28);
            core.FirstEpisodePart.EpisodeModalText(panel,"Take","Забрать",187,216,86,23,11);
            core.FirstEpisodePart.EpisodeClick(panel,"CollectRaid",185,214,90,28,close,face:accept);
        }

        internal void RaidLootRow(RectTransform panel, EpisodeTrophy[] rewards, float y, int firstIndex)
        {
            if (rewards.Length == 0)
                core.FirstEpisodePart.EpisodeModalText(panel,"NoRaidLoot","Предметы не найдены",18,y,326,45,11,TextAnchor.MiddleCenter,FirstEpisodePart.EpisodeIce);
            float step = Mathf.Min(54,324f / Mathf.Max(1,rewards.Length));
            float size = Mathf.Min(51,step-2);
            for(int i=0;i<rewards.Length;i++)
                core.FirstEpisodePart.EpisodeLoot(panel,rewards[i],firstIndex+i,(362-step*rewards.Length)/2+i*step+(step-size)/2,y,size,true);
        }
    }
}
