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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareHeroEquipmentDialogs()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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

        IEnumerator HeroEquipmentDialogsScenario()
        {
            yield return AwaitButton("Collection"); Click("Collection"); yield return null;
            Click("CollectionHero1"); yield return null;
            if(checkMode=="hero-equipment-dialogs")
            {
                Click("CardEquipAll"); yield return null;
                var window=GameObject.Find("EquipAll/Window").GetComponent<RectTransform>();
                Require(window.rect.size==new Vector2(362,179) &&
                    window.GetComponentsInChildren<RawImage>().Count(i=>i.name=="Icon" && i.texture)==4 &&
                    Saved().Hero(1).equipment.Count(i=>i>0)==2, "Quick-equip shell or item quantities differ.");
                yield return new WaitForSecondsRealtime(.36f);
                Capture("hero-web-equip-all.png");
                Click("Back"); yield return null;
                Require(ButtonNamed("CardEquipAll") && Saved().Hero(1).equipment.Count(i=>i>0)==2,"Cancel equipped gear.");
                Click("CardEquipAll"); yield return null; Click("ConfirmEquipAll"); yield return null;
                Require(ButtonNamed("CardPromote") && Saved().Hero(1).equipment.All(i=>i>0),"Batch did not return to the card.");
                Click("CardPromote"); yield return null;
                var result=GameObject.Find("RankResult/Window").GetComponent<RectTransform>();
                Require(result.rect.size==new Vector2(307,255) && result.Find("Power").GetComponent<Text>().text.Contains("(") &&
                    result.Find("Rank").GetComponent<Text>().text=="Зелёный" &&
                    result.GetComponentsInChildren<RawImage>().Any(i=>i.name.StartsWith("NewSkill") && i.texture) &&
                    result.GetComponentsInChildren<Text>().Any(t=>t.name=="StatValue0" && t.text.Contains("+")) &&
                    Saved().Hero(1).rank==2 && Saved().coins==4031,"Incomplete promotion receipt or changed wallet.");
                yield return new WaitForSecondsRealtime(.36f);
                Capture("hero-web-rank-result.png");
                Click("RankContinue"); yield return null;
            }
            Require(ButtonNamed("HeroStats") && Saved().Hero(1).rank==2 && Saved().Hero(1).equipment.All(i=>i==0) &&
                Saved().coins==4031 && !ButtonNamed("CardPromote"),"Rank, consumed gear or card return did not persist.");
            Click("Back"); yield return AwaitButton("CollectionHero1");
        }
    }
}
#endif
