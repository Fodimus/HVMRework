#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Collection;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignUnownedHeroCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignUnownedHeroCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareUnownedHeroes()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var rules=HeroCollectionRules.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.coins=0;
                p.introductoryBattleWon=true;
                p.completedStages.Add(1);
                p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=p.teamLevel;
                p.claimedCampaignQuests.Add(40001);
                p.Hero(1).equipment=new[]{102};
                p.sideIntroductionLinesRead=2;
                foreach(int id in new[]{3,666})
                {
                    if (!rules.TryGetSummon(id,out var price)) throw new InvalidDataException("Missing summon fixture "+id);
                    p.AddItem(price.SoulStoneId,price.StonesRequired+2);
                }
            });
        }

        internal IEnumerator UnownedHeroesScenario()
        {
            var rules=HeroCollectionRules.Load();
            yield return CampaignPlayerCheck.AwaitButton("Collection");
            CampaignPlayerCheck.Click("Collection"); yield return null;
            if (core.checkMode=="unowned-heroes")
            {
                CampaignPlayerCheck.Click("CollectionHero5"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("CollectionHero/Window/OpeningStars").GetComponent<Text>().text.Contains("1") &&
                    GameObject.Find("CollectionHero/Window/Quanta").GetComponent<Text>().text=="0/10" &&
                    !CampaignPlayerCheck.ButtonNamed("HeroSlot0") && !CampaignPlayerCheck.ButtonNamed("PurchaseHero") && CampaignPlayerCheck.ButtonNamed("QuestSource"),
                    "Unowned hero must show real opening threshold, no equip slots and no purchase.");
                yield return new WaitForSecondsRealtime(.35f);
                core.Capture("unowned-hero-skills.png");
                CampaignPlayerCheck.Click("UnownedInfoTab"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("HeroSummary").GetComponent<Text>().text.Contains("Ряд"),"Missing read-only hero summary.");
                CampaignPlayerCheck.Click("UnownedRunesTab"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("HeroUnownedRuneTree").GetComponent<RawImage>().texture,"Missing original rune tree.");
                CampaignPlayerCheck.Click("QuestSource"); yield return null;
                CampaignPlayerCheck.Require(GameObject.Find("StoneSources"),"Fragment button did not open sources.");
                CampaignPlayerCheck.Click("Back"); yield return null;
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("HeroSlot0") && CampaignPlayerCheck.ButtonNamed("UnownedInfoTab"),"Lost selected unowned hero on return.");
                CampaignPlayerCheck.Click("Back"); yield return null;
                foreach(int id in new[]{3,666})
                {
                    CampaignPlayerCheck.Click("CollectionHero"+id); yield return null;
                    CampaignPlayerCheck.Require(GameObject.Find("SummonedHero") && !CampaignPlayerCheck.ButtonNamed("PurchaseHero"),"Roster did not recruit in one tap.");
                    CampaignPlayerCheck.Click("HeroSheetClose"); yield return null;
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HeroStats"),"Summon receipt did not return to the owned card.");
                    CampaignPlayerCheck.Click("Back"); yield return null;
                }
            }
            foreach(int id in new[]{3,666})
            {
                CampaignPlayerCheck.Require(rules.TryGetSummon(id,out var price) && price.GoldRequired==0 && core.Saved().coins==0 &&
                    core.Saved().heroes.Count(h=>h.unitId==id)==1 && core.Saved().Hero(id).stars==price.TargetStars &&
                    core.Saved().GetItemCount(price.SoulStoneId)==2, "Fragment-only receipt or post-restart wallet mismatch "+id);
                CampaignPlayerCheck.Click("CollectionHero"+id); yield return null;
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HeroStats") && !CampaignPlayerCheck.ButtonNamed("PurchaseHero"),"Owned hero offered a duplicate summon.");
                CampaignPlayerCheck.Click("Back"); yield return null;
            }
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("Collection");
        }
    }
}
#endif
