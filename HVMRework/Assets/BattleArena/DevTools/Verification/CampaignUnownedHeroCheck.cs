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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareUnownedHeroes()
        {
            if (File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var rules=HeroCollectionRules.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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

        IEnumerator UnownedHeroesScenario()
        {
            var rules=HeroCollectionRules.Load();
            yield return AwaitButton("Collection");
            Click("Collection"); yield return null;
            if (checkMode=="unowned-heroes")
            {
                Click("CollectionHero5"); yield return null;
                Require(GameObject.Find("CollectionHero/Window/OpeningStars").GetComponent<Text>().text.Contains("1") &&
                    GameObject.Find("CollectionHero/Window/Quanta").GetComponent<Text>().text=="0/10" &&
                    !ButtonNamed("HeroSlot0") && !ButtonNamed("PurchaseHero") && ButtonNamed("QuestSource"),
                    "Unowned hero must show real opening threshold, no equip slots and no purchase.");
                yield return new WaitForSecondsRealtime(.35f);
                Capture("unowned-hero-skills.png");
                Click("UnownedInfoTab"); yield return null;
                Require(GameObject.Find("HeroSummary").GetComponent<Text>().text.Contains("Ряд"),"Missing read-only hero summary.");
                Click("UnownedRunesTab"); yield return null;
                Require(GameObject.Find("HeroUnownedRuneTree").GetComponent<RawImage>().texture,"Missing original rune tree.");
                Click("QuestSource"); yield return null;
                Require(GameObject.Find("StoneSources"),"Fragment button did not open sources.");
                Click("Back"); yield return null;
                Require(!ButtonNamed("HeroSlot0") && ButtonNamed("UnownedInfoTab"),"Lost selected unowned hero on return.");
                Click("Back"); yield return null;
                foreach(int id in new[]{3,666})
                {
                    Click("CollectionHero"+id); yield return null;
                    Require(GameObject.Find("SummonedHero") && !ButtonNamed("PurchaseHero"),"Roster did not recruit in one tap.");
                    Click("HeroSheetClose"); yield return null;
                    Require(ButtonNamed("HeroStats"),"Summon receipt did not return to the owned card.");
                    Click("Back"); yield return null;
                }
            }
            foreach(int id in new[]{3,666})
            {
                Require(rules.TryGetSummon(id,out var price) && price.GoldRequired==0 && Saved().coins==0 &&
                    Saved().heroes.Count(h=>h.unitId==id)==1 && Saved().Hero(id).stars==price.TargetStars &&
                    Saved().GetItemCount(price.SoulStoneId)==2, "Fragment-only receipt or post-restart wallet mismatch "+id);
                Click("CollectionHero"+id); yield return null;
                Require(ButtonNamed("HeroStats") && !ButtonNamed("PurchaseHero"),"Owned hero offered a duplicate summon.");
                Click("Back"); yield return null;
            }
            Click("Back"); yield return AwaitButton("Collection");
        }
    }
}
#endif
