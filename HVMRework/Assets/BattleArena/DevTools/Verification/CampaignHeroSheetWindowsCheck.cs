#if DEVELOPMENT_BUILD || UNITY_EDITOR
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
    internal sealed class CampaignHeroSheetWindowsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHeroSheetWindowsCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareHeroSheetWindows()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var campaign=CampaignCatalog.Load();
            var rules=HeroCollectionRules.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(campaign,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=12;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.chapterAnnouncementsThrough=1;
                p.landingMap=LandingMap.City;
                CampaignPlayerCheck.Require(rules.TryGetEvolution(2,p.Hero(2).stars,out var evolution),"Missing Arrow evolution quote");
                CampaignPlayerCheck.Require(global::BattleArena.Progression.HeroRecruitment.TryGetHeroPurchase(p,4,out var summon),"Missing Raven recruitment quote");
                p.AddItem(evolution.SoulStoneId,evolution.StonesRequired);
                p.AddItem(summon.SoulStoneId,summon.StonesRequired);
                p.coins=evolution.GoldRequired+summon.GoldRequired+321+100;
            });
        }

        internal IEnumerator HeroSheetWindowsScenario()
        {
            bool cold=core.checkMode.EndsWith("-cold");
            // Claiming quest 40001 with ten Raven quanta opens the roster at startup.
            // After recruitment the same saved landing map opens the city as usual.
            if(cold) { yield return CampaignPlayerCheck.AwaitButton("CityHeroes"); CampaignPlayerCheck.Click("CityHeroes"); }
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero1"); CampaignPlayerCheck.Click("CollectionHero1");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            var thunder=GameObject.Find("Attributes").transform;
            void RequirePrimary(int index,int baseline,int bonus)
            {
                string markup=thunder.Find("Current"+index).GetComponent<Text>().text;
                CampaignPlayerCheck.Require(markup.Contains(">"+baseline+"</color>") && markup.Contains(">+"+bonus+"</color>"),
                    "Wrong natural/equipment split for Thunder at "+index+": "+markup);
            }
            RequirePrimary(0,28,3); RequirePrimary(3,56,3); RequirePrimary(9,671,54);
            CampaignPlayerCheck.Require(CampaignEvolutionCheck.EvolutionLabel("Identity","Power").Contains(">111</color>"),"Thunder's starting rating was not 111");
            CampaignPlayerCheck.Require(CampaignEvolutionCheck.EvolutionLabel("Identity","Health").Contains(">724</color>") && CampaignEvolutionCheck.SheetHealth("Before")==725,
                "Raw-HP floor in the header or retained battle HP does not match Thunder's equipped rune");
            yield return new WaitForSecondsRealtime(.4f);
            if(!cold) core.Capture("hero-sheet-thunder-bonuses.png");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null; CampaignPlayerCheck.Click("Back");
            yield return CampaignPlayerCheck.AwaitButton("CollectionHero2"); CampaignPlayerCheck.Click("CollectionHero2");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("HeroSheet/Window/HeroParameters") &&
                CampaignEvolutionCheck.EvolutionLabel("Identity","HeroName")=="Стрела","Missing original hero parameter dialog or wrong identity");
            if(!cold) CampaignPlayerCheck.Require(CampaignEvolutionCheck.EvolutionLabel("Identity","Power").Contains(">129</color>"),"Arrow's starting rating was not 129");
            yield return new WaitForSecondsRealtime(.45f);
            core.Capture(cold?"hero-sheet-cold.png":"hero-sheet-overview.png");
            var scroll=GameObject.Find("AttributeList").GetComponent<ScrollRect>();
            scroll.verticalNormalizedPosition=0;
            yield return null;
            CampaignPlayerCheck.Require(scroll.content.rect.height>scroll.viewport.rect.height && scroll.content.anchoredPosition.y>100 &&
                CampaignEvolutionCheck.SheetHealth("Before")>0,"Parameter list does not reach the comparison and growth rows");
            CampaignPlayerCheck.Click("StatsRecovery"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("Attributes/ResourceStat0/After"),"Recovery values unavailable");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null;
            if(cold)
            {
                CampaignPlayerCheck.Require(core.Saved().Hero(2).stars==2 && core.Saved().heroes.Count(h=>h.unitId==4)==1 &&
                    core.Saved().coins==321 && !CampaignPlayerCheck.ButtonNamed("PurchaseHero"),"Recruitment or evolution payment changed after restart");
                CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero4"); CampaignPlayerCheck.Click("CollectionHero4");
                yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("HeroStats"); yield return null;
                CampaignPlayerCheck.Require(CampaignEvolutionCheck.EvolutionLabel("Identity","HeroName")=="Ворон","Restored Raven does not open");
                CampaignPlayerCheck.Click("HeroSheetClose"); yield return null; CampaignPlayerCheck.Click("Back");
                yield return CampaignPlayerCheck.AwaitButton("CollectionHero4"); CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CityHeroes");
                yield break;
            }
            var beforeTraining=core.Saved();
            yield return CampaignPlayerCheck.AwaitButton("TrainHeroSkill20"); CampaignPlayerCheck.Click("TrainHeroSkill20"); yield return null;
            var afterTraining=core.Saved();
            CampaignPlayerCheck.Require(afterTraining.coins==beforeTraining.coins-100 && afterTraining.skillPoints==beforeTraining.skillPoints-1 &&
                afterTraining.Hero(2).SkillLevelOverride(20)==2 &&
                GameObject.Find("CollectionHero/Window/Power").GetComponent<Text>().text=="134",
                "Arrow upgrade must spend 100 gold and one point and raise the card rating from 129 to 134");
            CampaignPlayerCheck.Click("HeroStats"); yield return null;
            CampaignPlayerCheck.Require(CampaignEvolutionCheck.EvolutionLabel("Identity","Power").Contains(">134</color>"),"The upgraded rating did not reach the parameter window");
            CampaignPlayerCheck.Click("HeroSheetClose"); yield return null;
            CampaignPlayerCheck.Click("QuestSource"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("StoneSources/Window/HeroStoneSources") &&
                CampaignEvolutionCheck.EvolutionLabel("StoneHero","Name")=="Стрела","Wrong quantum source window");
            CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("PurchaseHero"); CampaignPlayerCheck.Click("PurchaseHero"); yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("HeroSheet/Window/HeroEvolutionResult") && core.Saved().Hero(2).stars==2 &&
                CampaignEvolutionCheck.SheetHealth("After")>=CampaignEvolutionCheck.SheetHealth("Before"),"Evolution did not open its result");
            yield return new WaitForSecondsRealtime(.45f);
            core.Capture("hero-sheet-evolved.png"); CampaignPlayerCheck.Click("HeroSheetClose");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats"); CampaignPlayerCheck.Click("Back"); yield return CampaignPlayerCheck.AwaitButton("CollectionHero4"); CampaignPlayerCheck.Click("CollectionHero4");
            yield return null;
            if(CampaignPlayerCheck.ButtonNamed("PurchaseHero")) CampaignPlayerCheck.Click("PurchaseHero");
            yield return CampaignPlayerCheck.AwaitButton("HeroSheetClose");
            var reveal=GameObject.Find("SummonedHero/Reveal");
            CampaignPlayerCheck.Require(reveal && reveal.transform.Find("AnimatedFigure") && reveal.transform.Find("HeroStand_gothic") &&
                reveal.GetComponentsInChildren<RawImage>().Count(image=>image.name.StartsWith("SkillIcon"))==5,
                "New hero reveal omitted Raven, the stand, or the five non-basic skills");
            var stars=reveal.GetComponentsInChildren<RawImage>();
            CampaignPlayerCheck.Require(stars.Count(image=>image.texture && image.texture.name=="HeroStarFilled")==1 &&
                    stars.Count(image=>image.texture && image.texture.name=="HeroStarOutline")==4,
                "A newly recruited Raven must have one filled and four empty stars");
            var effect=reveal.transform.Find("HeroRevealStart").GetComponent<RawImage>();
            yield return new WaitForSecondsRealtime(.4f);
            Rect firstPose=effect.uvRect;
            yield return new WaitForSecondsRealtime(.25f);
            CampaignPlayerCheck.Require(firstPose!=effect.uvRect,"Summon intro is static");
            yield return new WaitForSecondsRealtime(1.1f);
            CampaignPlayerCheck.Require(effect.texture.name=="HeroRevealLoop","Summon effect did not loop");
            core.Capture("hero-sheet-raven-reveal.png"); CampaignPlayerCheck.Click("HeroSheetClose");
            yield return CampaignPlayerCheck.AwaitButton("HeroStats");
            CampaignPlayerCheck.Require(core.Saved().coins==321 && core.Saved().Hero(2).stars==2 && core.Saved().heroes.Count(h=>h.unitId==4)==1,
                "Hero payments changed on closing the result");
        }
    }
}
#endif
