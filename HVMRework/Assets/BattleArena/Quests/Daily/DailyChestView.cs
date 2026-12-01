using System;
using BattleArena.Progression;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        static string JournalChestName(int id) => id switch
        {
            1 => "Железный сундук", 2 => "Бронзовый сундук", 3 => "Серебряный сундук", 4 => "Золотой сундук",
            5 => "Королевский сундук", 47 => "Золотой сундук обликов",
            45 => "Легендарный сундук",
            _ => throw new ArgumentOutOfRangeException(nameof(id))
        };

        Texture2D JournalChestIcon(int id) => id == 2 ? Art("Interface/DailyChestBronze")
            : LeagueChestIcon(id == 1 ? 0 : id == 47 ? 2 : id == 45 ? 5 : id - 2);

        void DailyChestTrack(RectTransform parent,DailyChestBoard board,Action<int> select)
        {
            var milestones = board.Milestones;
            var track = Box(parent,"DailyChestTrack",19,136,1230,110,Panel).rectTransform;
            int last = milestones[milestones.Length - 1].Target;
            int points = Math.Min(last,board.Points);
            Label(track,"DailyChestHeading","Ход выполнения",14,8,214,31,20,Muted);
            Label(track,"DailyChestProgress",$"{points}/{last}",14,37,212,37,30,Paper,bold:true);
            Box(track,"Track",15,77,204,7,Navy);
            if (points > 0) Box(track,"Progress",15,77,204f*points/last,7,Gold);

            float width = 975f / milestones.Length;
            for (int i=0;i<milestones.Length;i++)
            {
                var milestone = milestones[i];
                var tile = Box(track,"DailyChestSlot"+milestone.Slot,244+i*width,10,width-7,90,
                    milestone.Claimable ? Brass : PanelLight);
                var face = Box(tile.rectTransform,"Face",2,2,width-11,86,milestone.Claimable ? Teal : Navy);
                Picture(face.rectTransform,"ChestIcon",8,13,58,59,JournalChestIcon(milestone.ChestId));
                if (milestone.ChestId == 47)
                    Picture(face.rectTransform,"SkinCoins",40,48,28,28,Art("Interface/ChestSkinCoins"));
                Label(face.rectTransform,"ChestName",JournalChestName(milestone.ChestId),73,4,width-93,43,20,Paper,bold:true);
                string target = milestone.Target <= 4 ? " задания" : " заданий";
                string state = milestone.Claimed ? "Получено" : milestone.Claimable ? "Открыть" : "За " + milestone.Target + target;
                Label(face.rectTransform,"DailyChestState",state,73,46,width-93,36,18,
                    milestone.Claimable ? Gold : milestone.Claimed ? HealthGreen : Muted);
                ActionOn(face,()=>select(milestone.Slot),milestone.Claimable || milestone.Claimed);
            }
        }
    }
}
