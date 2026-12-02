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

        readonly CampaignView core;
        internal TimePortalView(CampaignView core) => this.core = core;
        public  Action TimePortalRequested;
        public event Action<int> PortalIslandSelected;

        public void ShowTimePortal(string profile, int level, int requiredLevel, PortalIslandCard[] islands,Action<int,int> selectTier)
        {
            core.Open("TimePortalMap");
            CampaignView.Picture(core.screen,"Sea",0,0,CampaignView.Width,CampaignView.Height,core.Art("Interface/Sea"),true);
            CampaignView.Box(core.screen,"Shade",0,0,CampaignView.Width,CampaignView.Height,new Color32(10,24,39,155));
            core.TopBar("Портал времени",profile,true);
            bool unlocked = level >= requiredLevel;
            core.Label(core.screen,"PortalAccess",unlocked ? "Острова" : $"Острова откроются на {requiredLevel}-м уровне команды",
                68,112,1310,70,39,CampaignView.Paper,TextAnchor.MiddleLeft,true);
            for (int i = 0; i < islands.Length; i++)
            {
                var card = islands[i];
                var area = CampaignView.Box(core.screen,"Island"+card.NodeId,68+i*660,186,642,527,CampaignView.Panel).rectTransform;
                CampaignView.Box(area,"Edge",0,0,642,4,CampaignView.Brass);
                var art = core.Art("Maps/Portal"+card.NodeId);
                if (art)
                {
                    float height = Mathf.Min(199,223f*art.height/art.width);
                    float width = height*art.width/art.height;
                    CampaignView.Picture(area,"IslandArt",503-width/2,28+(199-height)/2,width,height,art);
                }
                core.Label(area,"Name",card.Name,28,20,357,60,40,CampaignView.Paper,TextAnchor.MiddleLeft,true);
                core.Label(area,"WaveInfo",$"{card.Schedule}   ·   {card.WaveCount} волны",
                    30,81,360,38,21,CampaignView.Muted);
                core.Portrait(area,29,140,86,card.BossPortrait);
                core.Label(area,"Boss","Босс",135,141,239,32,17,CampaignView.Gold);
                core.Label(area,"BossName",card.BossName,134,174,245,48,26,CampaignView.Paper,TextAnchor.MiddleLeft,true);
                core.ActionButton(area,"PortalBack10"+card.NodeId,"−10",29,232,65,42,()=>selectTier(card.NodeId,Math.Max(1,card.Tier-10)),card.Tier>1);
                core.ActionButton(area,"PortalPrev"+card.NodeId,"‹",102,232,57,42,()=>selectTier(card.NodeId,card.Tier-1),card.Tier>1);
                core.Label(area,"Tier",$"Ступень {card.Tier} из {card.TierCount}",171,230,305,43,23,CampaignView.Paper,TextAnchor.MiddleCenter,true);
                core.ActionButton(area,"PortalNext"+card.NodeId,"›",487,232,57,42,()=>selectTier(card.NodeId,card.Tier+1),card.Tier<card.TierCount);
                core.ActionButton(area,"PortalAhead10"+card.NodeId,"+10",551,232,65,42,()=>selectTier(card.NodeId,Math.Min(card.TierCount,card.Tier+10)),card.Tier<card.TierCount);
                CampaignView.Picture(area,"RewardIcon",31,293,63,63,card.RewardIcon);
                core.Label(area,"RewardName",card.RewardName,108,284,509,78,21,CampaignView.Gold,TextAnchor.MiddleLeft,true);
                core.Label(area,"Xp",$"Опыт команды +{card.TeamXp}   ·   Опыт на отряд +{card.HeroXp}",30,361,590,37,19,CampaignView.Muted);
                core.Label(area,"Remaining",$"Попытки {card.Remaining}/{card.DailyLimit}",30,398,590,35,21,CampaignView.Muted);
                core.ActionButton(area,"PortalSquad"+card.Id,card.Gate??"Выбрать отряд",28,449,585,56,
                    () => PortalIslandSelected?.Invoke(card.Id),card.Gate==null,card.Gate==null);
            }
            core.Label(core.screen,"PortalRefresh","Попытки обновляются в 00:00 UTC.",
                70,714,1280,46,21,CampaignView.Paper);
        }
    }
}
