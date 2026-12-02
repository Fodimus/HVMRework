#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Items;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignHeroEquipmentDialogsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHeroEquipmentDialogsCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareHeroEquipmentDialogs()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.coins=4031; p.teamLevel=7;
                p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=p.teamLevel;
                p.introductoryBattleWon=true; p.introductoryGoldDue=false;
                p.completedStages.AddRange(Enumerable.Range(1,7));
                p.claimedCampaignQuests.Add(40001); p.sideIntroductionLinesRead=2;
                var h=p.Hero(1); h.level=6; h.experience=20; h.rank=1;
                ItemCatalog.Load().TryGetEquipment(1,1,out var required);
                h.equipment=new int[required.ItemIds.Length];
                for(int i=0;i<h.equipment.Length;i++)
                    if(i<2) h.equipment[i]=required.ItemIds[i];
                    else p.AddItem(required.ItemIds[i],1);
            });
        }

        internal IEnumerator HeroEquipmentDialogsScenario()
        {
            yield return CampaignPlayerCheck.AwaitButton("Collection"); CampaignPlayerCheck.Click("Collection"); yield return null;
            CampaignPlayerCheck.Click("CollectionHero1"); yield return null;
            if(core.checkMode=="hero-equipment-dialogs")
            {
                CampaignPlayerCheck.Click("CardEquipAll"); yield return null;
                var window=GameObject.Find("EquipAll/Window").GetComponent<RectTransform>();
                CampaignPlayerCheck.Require(window.rect.size==new Vector2(362,179) &&
                    window.GetComponentsInChildren<RawImage>().Count(i=>i.name=="Icon" && i.texture)==4 &&
                    core.Saved().Hero(1).equipment.Count(i=>i>0)==2, "Quick-equip shell or item quantities differ.");
                yield return new WaitForSecondsRealtime(.36f);
                core.Capture("hero-web-equip-all.png");
                CampaignPlayerCheck.Click("Back"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CardEquipAll") && core.Saved().Hero(1).equipment.Count(i=>i>0)==2,"Cancel equipped gear.");
                CampaignPlayerCheck.Click("CardEquipAll"); yield return null; CampaignPlayerCheck.Click("ConfirmEquipAll"); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CardPromote") && core.Saved().Hero(1).equipment.All(i=>i>0),"Batch did not return to the card.");
                CampaignPlayerCheck.Click("CardPromote"); yield return null;
                var result=GameObject.Find("RankResult/Window").GetComponent<RectTransform>();
                CampaignPlayerCheck.Require(result.rect.size==new Vector2(307,255) && result.Find("Power").GetComponent<Text>().text.Contains("(") &&
                    result.Find("Rank").GetComponent<Text>().text=="Зелёный" &&
                    result.GetComponentsInChildren<RawImage>().Any(i=>i.name.StartsWith("NewSkill") && i.texture) &&
                    result.GetComponentsInChildren<Text>().Any(t=>t.name=="StatValue0" && t.text.Contains("+")) &&
                    core.Saved().Hero(1).rank==2 && core.Saved().coins==4031,"Incomplete promotion receipt or changed wallet.");
                yield return new WaitForSecondsRealtime(.36f);
                core.Capture("hero-web-rank-result.png");
                CampaignPlayerCheck.Click("RankContinue"); yield return null;
            }
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HeroStats") && core.Saved().Hero(1).rank==2 && core.Saved().Hero(1).equipment.All(i=>i==0) &&
                core.Saved().coins==4031 && !CampaignPlayerCheck.ButtonNamed("CardPromote"),"Rank, consumed gear or card return did not persist.");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero1");
        }
    }
}
#endif
