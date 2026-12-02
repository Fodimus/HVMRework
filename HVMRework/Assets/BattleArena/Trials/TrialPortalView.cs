using System;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Portals;
using BattleArena.Progression;
using BattleArena.Trials;
using UnityEngine;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace BattleArena.Presentation
{
    internal sealed class TrialPortalView
    {

        readonly CampaignCanvas core;
        internal TrialPortalView(CampaignCanvas core) => this.core = core;
        public  Action TrialPortalRequested;
        public event Action<int> TrialStageSelected, TrialFightSelected;

        public void ShowTrialEffect(bool alliedTarget,int index,string label)
        {
            var group=alliedTarget ? core.CampaignBattleView.allied : core.CampaignBattleView.hostile;
            if (core.screenType!="Battle" || !core.CampaignBattleView.effects || index<0 || index>=group.Count) return;
            var f=group[index];
            core.CampaignBattleView.FloatAmount(core.CampaignBattleView.effects,new Vector2(f.StartX,f.StartY-20),label,
                alliedTarget ? new Color32(175,229,123,255) : CampaignCanvas.Gold,23, cancel: core.destroyCancellationToken).Forget();
        }

        public void ShowTrialPortal(string profile,PlayerJourney player,TrialPortalCatalog catalog,TrialIsland selected,CampaignStage stage,long day)
        {
            core.Open("TrialPortalHub");
            UiWidgets.Picture(core.screen,"Sea",0,0,CampaignCanvas.Width,CampaignCanvas.Height,core.Art("Interface/Sea"),true);
            UiWidgets.Box(core.screen,"Shade",0,0,CampaignCanvas.Width,CampaignCanvas.Height,new Color32(12,29,38,189));
            core.UiWidgets.TopBar("Портал испытаний",profile,true);
            for (int i=0;i<catalog.Islands.Count;i++)
            {
                var island=catalog.Islands[i];
                var cell=UiWidgets.Box(core.screen,"TrialIsland"+island.NodeId,55+447*i,125,434,200,CampaignCanvas.Panel).rectTransform;
                var image=core.Art("Trials/"+island.Icon);
                if (image)
                {
                    float h=Mathf.Min(115,234f*image.height/image.width);
                    float w=h*image.width/image.height;
                    UiWidgets.Picture(cell,"Island",217-w/2,5+(115-h)/2,w,h,image);
                }
                if (island==selected) UiWidgets.Box(cell,"Active",0,0,434,4,CampaignCanvas.Brass);
                core.UiWidgets.ActionButton(cell,"TrialSelect"+island.NodeId,island.Name,18,129,398,53,
                    ()=>TrialStageSelected?.Invoke(island.NodeId),true,island==selected);
            }
            var (rule,tier)=IslandRules.Get(stage.Id);
            var panel=UiWidgets.Box(core.screen,"TrialRules",55,340,1328,423,CampaignCanvas.Panel).rectTransform;
            int remaining=global::BattleArena.Progression.IslandJourney.IslandAttemptsLeft(player,rule,day);
            core.UiWidgets.Label(panel,"TierHeading",$"Ступень {tier.Tier} из {rule.Stages.Length}",26,12,490,42,28,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.Label(panel,"TrialDays",$"{rule.Schedule}    ·    Попытки {remaining}/{rule.Limit}",540,12,758,42,23,CampaignCanvas.Muted,TextAnchor.MiddleRight);
            int offset=(tier.Tier-1)/8*8;
            core.UiWidgets.ActionButton(panel,"TrialPagePrev","‹",27,65,78,47,()=>TrialStageSelected?.Invoke(rule.Stages[offset-1].Id),offset>0);
            for (int i=offset;i<Math.Min(offset+8,rule.Stages.Length);i++)
            {
                var preview=rule.Stages[i];
                core.UiWidgets.ActionButton(panel,"TrialTier"+preview.Id,preview.Tier.ToString(),120+132*(i-offset),65,116,47,
                    ()=>TrialStageSelected?.Invoke(preview.Id),true,preview.Id==stage.Id);
            }
            core.UiWidgets.ActionButton(panel,"TrialPageNext","›",1200,65,95,47,()=>TrialStageSelected?.Invoke(rule.Stages[offset+8].Id),offset+8<rule.Stages.Length);
            core.UiWidgets.Label(panel,"TrialEffect",selected.Describe(stage),27,126,1252,67,26,CampaignCanvas.Paper,bold:true);
            core.UiWidgets.Label(panel,"TrialPrize",string.Join("    ·    ",tier.Rewards.Select(r=>r.Display)),27,194,1270,91,22,CampaignCanvas.Gold);
            core.UiWidgets.Label(panel,"TrialXp",$"Опыт команды +{tier.TeamXp}    ·    Опыт на отряд +{tier.HeroXp}",27,280,1250,37,20,CampaignCanvas.Muted);
            string requirement=global::BattleArena.Progression.IslandJourney.IslandEntryRequirement(player,rule,tier,day);
            bool enter=requirement==null;
            core.UiWidgets.Label(panel,"TrialGate",requirement??"Три волны   ·   Вход за одну попытку",27,329,840,59,22,CampaignCanvas.Muted);
            core.UiWidgets.ActionButton(panel,"TrialStart"+stage.Id,enter?"Выбрать отряд":"Закрыто",918,329,365,66,
                ()=>TrialFightSelected?.Invoke(stage.Id),enter,enter);
        }
    }
}
