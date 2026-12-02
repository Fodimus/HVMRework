using System;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed class PortalIslandCard
    {
        public int Id, NodeId, Tier, TierCount, WaveCount, EnemyLevel, Remaining, DailyLimit, TeamXp, HeroXp;
        public string Name, BossName, RewardName, Schedule, Gate;
        public Texture2D BossPortrait, RewardIcon;
    }

    internal sealed class TimePortalView
    {

        readonly CampaignCanvas core;
        internal TimePortalView(CampaignCanvas core) => this.core = core;
        public  Action TimePortalRequested;
        public event Action<int> PortalIslandSelected;

        public void ShowTimePortal(string profile, int level, int requiredLevel, PortalIslandCard[] islands,Action<int,int> selectTier)
        {
            core.Open("TimePortalMap");
            UiWidgets.Picture(core.screen,"Sea",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/Sea"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(10,24,39,155));
            core.UiWidgets.TopBar("Портал времени",profile,true);
            bool unlocked = level >= requiredLevel;
            core.UiWidgets.Label(core.screen,"PortalAccess",unlocked ? "Острова" : $"Острова откроются на {requiredLevel}-м уровне команды",
                68,112,1310,70,39,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
            for (int i = 0; i < islands.Length; i++)
            {
                var card = islands[i];
                var area = UiWidgets.Box(core.screen,"Island"+card.NodeId,68+i*660,186,642,527,CampaignCanvas.Panel).rectTransform;
                UiWidgets.Box(area,"Edge",0,0,642,4,CampaignCanvas.Brass);
                var art = core.Art("Maps/Portal"+card.NodeId);
                if (art)
                {
                    float height = Mathf.Min(199,223f*art.height/art.width);
                    float width = height*art.width/art.height;
                    UiWidgets.Picture(area,"IslandArt",503-width/2,28+(199-height)/2,width,height,art);
                }
                core.UiWidgets.Label(area,"Name",card.Name,28,20,357,60,40,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
                core.UiWidgets.Label(area,"WaveInfo",$"{card.Schedule}   ·   {card.WaveCount} волны",
                    30,81,360,38,21,CampaignCanvas.Muted);
                core.UiWidgets.Portrait(area,29,140,86,card.BossPortrait);
                core.UiWidgets.Label(area,"Boss","Босс",135,141,239,32,17,CampaignCanvas.Gold);
                core.UiWidgets.Label(area,"BossName",card.BossName,134,174,245,48,26,CampaignCanvas.Paper,TextAnchor.MiddleLeft,true);
                core.UiWidgets.ActionButton(area,"PortalBack10"+card.NodeId,"−10",29,232,65,42,()=>selectTier(card.NodeId,Math.Max(1,card.Tier-10)),card.Tier>1);
                core.UiWidgets.ActionButton(area,"PortalPrev"+card.NodeId,"‹",102,232,57,42,()=>selectTier(card.NodeId,card.Tier-1),card.Tier>1);
                core.UiWidgets.Label(area,"Tier",$"Ступень {card.Tier} из {card.TierCount}",171,230,305,43,23,CampaignCanvas.Paper,TextAnchor.MiddleCenter,true);
                core.UiWidgets.ActionButton(area,"PortalNext"+card.NodeId,"›",487,232,57,42,()=>selectTier(card.NodeId,card.Tier+1),card.Tier<card.TierCount);
                core.UiWidgets.ActionButton(area,"PortalAhead10"+card.NodeId,"+10",551,232,65,42,()=>selectTier(card.NodeId,Math.Min(card.TierCount,card.Tier+10)),card.Tier<card.TierCount);
                UiWidgets.Picture(area,"RewardIcon",31,293,63,63,card.RewardIcon);
                core.UiWidgets.Label(area,"RewardName",card.RewardName,108,284,509,78,21,CampaignCanvas.Gold,TextAnchor.MiddleLeft,true);
                core.UiWidgets.Label(area,"Xp",$"Опыт команды +{card.TeamXp}   ·   Опыт на отряд +{card.HeroXp}",30,361,590,37,19,CampaignCanvas.Muted);
                core.UiWidgets.Label(area,"Remaining",$"Попытки {card.Remaining}/{card.DailyLimit}",30,398,590,35,21,CampaignCanvas.Muted);
                core.UiWidgets.ActionButton(area,"PortalSquad"+card.Id,card.Gate??"Выбрать отряд",28,449,585,56,
                    () => PortalIslandSelected?.Invoke(card.Id),card.Gate==null,card.Gate==null);
            }
            core.UiWidgets.Label(core.screen,"PortalRefresh","Попытки обновляются в 00:00 UTC.",
                70,714,1280,46,21,CampaignCanvas.Paper);
        }
    }
}
