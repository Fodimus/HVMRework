using System;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    internal sealed class DailyChestView
    {

        readonly CampaignCanvas core;
        internal DailyChestView(CampaignCanvas core) => this.core = core;
        internal         static string JournalChestName(int id) => id switch
        {
            1 => "Железный сундук", 2 => "Бронзовый сундук", 3 => "Серебряный сундук", 4 => "Золотой сундук",
            5 => "Королевский сундук", 47 => "Золотой сундук обликов",
            45 => "Легендарный сундук",
            _ => throw new ArgumentOutOfRangeException(nameof(id))
        };

        internal Texture2D JournalChestIcon(int id) => id == 2 ? core.Art("Interface/DailyChestBronze")
            : ArenaChestView.LeagueChestIcon(id == 1 ? 0 : id == 47 ? 2 : id == 45 ? 5 : id - 2);

        internal void DailyChestTrack(RectTransform parent,DailyChestBoard board,Action<int> select)
        {
            var milestones = board.Milestones;
            var track = UiWidgets.Box(parent,"DailyChestTrack",19,136,1230,110,CampaignCanvas.Panel).rectTransform;
            int last = milestones[milestones.Length - 1].Target;
            int points = Math.Min(last,board.Points);
            core.UiWidgets.Label(track,"DailyChestHeading","Ход выполнения",14,8,214,31,20,CampaignCanvas.Muted);
            core.UiWidgets.Label(track,"DailyChestProgress",$"{points}/{last}",14,37,212,37,30,CampaignCanvas.Paper,bold:true);
            UiWidgets.Box(track,"Track",15,77,204,7,CampaignCanvas.Navy);
            if (points > 0) UiWidgets.Box(track,"Progress",15,77,204f*points/last,7,CampaignCanvas.Gold);

            float width = 975f / milestones.Length;
            for (int i=0;i<milestones.Length;i++)
            {
                var milestone = milestones[i];
                var tile = UiWidgets.Box(track,"DailyChestSlot"+milestone.Slot,244+i*width,10,width-7,90,
                    milestone.Claimable ? CampaignCanvas.Brass : CampaignCanvas.PanelLight);
                var face = UiWidgets.Box(tile.rectTransform,"Face",2,2,width-11,86,milestone.Claimable ? CampaignCanvas.Teal : CampaignCanvas.Navy);
                UiWidgets.Picture(face.rectTransform,"ChestIcon",8,13,58,59,JournalChestIcon(milestone.ChestId));
                if (milestone.ChestId == 47)
                    UiWidgets.Picture(face.rectTransform,"SkinCoins",40,48,28,28,core.Art("Interface/ChestSkinCoins"));
                core.UiWidgets.Label(face.rectTransform,"ChestName",JournalChestName(milestone.ChestId),73,4,width-93,43,20,CampaignCanvas.Paper,bold:true);
                string target = milestone.Target <= 4 ? " задания" : " заданий";
                string state = milestone.Claimed ? "Получено" : milestone.Claimable ? "Открыть" : "За " + milestone.Target + target;
                core.UiWidgets.Label(face.rectTransform,"DailyChestState",state,73,46,width-93,36,18,
                    milestone.Claimable ? CampaignCanvas.Gold : milestone.Claimed ? CampaignCanvas.HealthGreen : CampaignCanvas.Muted);
                UiWidgets.ActionOn(face,()=>select(milestone.Slot),milestone.Claimable || milestone.Claimed);
            }
        }
    }
}
