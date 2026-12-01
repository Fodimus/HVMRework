using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Portals;
using BattleArena.Progression;
using BattleArena.Trials;
using UnityEngine;

namespace BattleArena.Presentation
{
    public sealed partial class CampaignView
    {
        public event Action TrialPortalRequested;
        public event Action<int> TrialStageSelected, TrialFightSelected;

        public void ShowTrialEffect(bool alliedTarget,int index,string label)
        {
            var group=alliedTarget ? allied : hostile;
            if (screenType!="Battle" || !effects || index<0 || index>=group.Count) return;
            var f=group[index];
            StartCoroutine(FloatAmount(effects,new Vector2(f.StartX,f.StartY-20),label,
                alliedTarget ? new Color32(175,229,123,255) : Gold,23));
        }

        public void ShowTrialPortal(string profile,PlayerJourney player,TrialPortalCatalog catalog,TrialIsland selected,CampaignStage stage,long day)
        {
            Open("TrialPortalHub");
            Picture(screen,"Sea",0,0,Width,Height,Art("Interface/Sea"),true);
            Box(screen,"Shade",0,0,Width,Height,new Color32(12,29,38,189));
            TopBar("Портал испытаний",profile,true);
            for (int i=0;i<catalog.Islands.Count;i++)
            {
                var island=catalog.Islands[i];
                var cell=Box(screen,"TrialIsland"+island.NodeId,55+447*i,125,434,200,Panel).rectTransform;
                var image=Art("Trials/"+island.Icon);
                if (image)
                {
                    float h=Mathf.Min(115,234f*image.height/image.width);
                    float w=h*image.width/image.height;
                    Picture(cell,"Island",217-w/2,5+(115-h)/2,w,h,image);
                }
                if (island==selected) Box(cell,"Active",0,0,434,4,Brass);
                ActionButton(cell,"TrialSelect"+island.NodeId,island.Name,18,129,398,53,
                    ()=>TrialStageSelected?.Invoke(island.NodeId),true,island==selected);
            }
            var (rule,tier)=IslandRules.Get(stage.Id);
            var panel=Box(screen,"TrialRules",55,340,1328,423,Panel).rectTransform;
            int remaining=CampaignProgress.IslandAttemptsLeft(player,rule,day);
            Label(panel,"TierHeading",$"Ступень {tier.Tier} из {rule.Stages.Length}",26,12,490,42,28,Paper,bold:true);
            Label(panel,"TrialDays",$"{rule.Schedule}    ·    Попытки {remaining}/{rule.Limit}",540,12,758,42,23,Muted,TextAnchor.MiddleRight);
            int offset=(tier.Tier-1)/8*8;
            ActionButton(panel,"TrialPagePrev","‹",27,65,78,47,()=>TrialStageSelected?.Invoke(rule.Stages[offset-1].Id),offset>0);
            for (int i=offset;i<Math.Min(offset+8,rule.Stages.Length);i++)
            {
                var preview=rule.Stages[i];
                ActionButton(panel,"TrialTier"+preview.Id,preview.Tier.ToString(),120+132*(i-offset),65,116,47,
                    ()=>TrialStageSelected?.Invoke(preview.Id),true,preview.Id==stage.Id);
            }
            ActionButton(panel,"TrialPageNext","›",1200,65,95,47,()=>TrialStageSelected?.Invoke(rule.Stages[offset+8].Id),offset+8<rule.Stages.Length);
            Label(panel,"TrialEffect",selected.Describe(stage),27,126,1252,67,26,Paper,bold:true);
            Label(panel,"TrialPrize",string.Join("    ·    ",tier.Rewards.Select(r=>r.Display)),27,194,1270,91,22,Gold);
            Label(panel,"TrialXp",$"Опыт команды +{tier.TeamXp}    ·    Опыт на отряд +{tier.HeroXp}",27,280,1250,37,20,Muted);
            string requirement=CampaignProgress.IslandEntryRequirement(player,rule,tier,day);
            bool enter=requirement==null;
            Label(panel,"TrialGate",requirement??"Три волны   ·   Вход за одну попытку",27,329,840,59,22,Muted);
            ActionButton(panel,"TrialStart"+stage.Id,enter?"Выбрать отряд":"Закрыто",918,329,365,66,
                ()=>TrialFightSelected?.Invoke(stage.Id),enter,enter);
        }
    }
}
