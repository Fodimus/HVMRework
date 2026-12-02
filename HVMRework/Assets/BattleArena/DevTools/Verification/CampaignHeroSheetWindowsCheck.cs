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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareHeroSheetWindows()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var campaign=CampaignCatalog.Load();
            var rules=HeroCollectionRules.Load();
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(campaign,30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=12;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.chapterAnnouncementsThrough=1;
                p.landingMap=LandingMap.City;
                Require(rules.TryGetEvolution(2,p.Hero(2).stars,out var evolution),"Missing Arrow evolution quote");
                Require(CampaignProgress.TryGetHeroPurchase(p,4,out var summon),"Missing Raven recruitment quote");
                p.AddItem(evolution.SoulStoneId,evolution.StonesRequired);
                p.AddItem(summon.SoulStoneId,summon.StonesRequired);
                p.coins=evolution.GoldRequired+summon.GoldRequired+321+100;
            });
        }

        IEnumerator HeroSheetWindowsScenario()
        {
            bool cold=checkMode.EndsWith("-cold");
            // Claiming quest 40001 with ten Raven quanta opens the roster at startup.
            // After recruitment the same saved landing map opens the city as usual.
            if(cold) { yield return AwaitButton("CityHeroes"); Click("CityHeroes"); }
            yield return AwaitButton("CollectionHero1"); Click("CollectionHero1");
            yield return AwaitButton("HeroStats"); Click("HeroStats"); yield return null;
            var thunder=GameObject.Find("Attributes").transform;
            void RequirePrimary(int index,int baseline,int bonus)
            {
                string markup=thunder.Find("Current"+index).GetComponent<Text>().text;
                Require(markup.Contains(">"+baseline+"</color>") && markup.Contains(">+"+bonus+"</color>"),
                    "Wrong natural/equipment split for Thunder at "+index+": "+markup);
            }
            RequirePrimary(0,28,3); RequirePrimary(3,56,3); RequirePrimary(9,671,54);
            Require(EvolutionLabel("Identity","Power").Contains(">111</color>"),"Thunder's starting rating was not 111");
            Require(EvolutionLabel("Identity","Health").Contains(">724</color>") && SheetHealth("Before")==725,
                "Raw-HP floor in the header or retained battle HP does not match Thunder's equipped rune");
            yield return new WaitForSecondsRealtime(.4f);
            if(!cold) Capture("hero-sheet-thunder-bonuses.png");
            Click("HeroSheetClose"); yield return null; Click("Back");
            yield return AwaitButton("CollectionHero2"); Click("CollectionHero2");
            yield return AwaitButton("HeroStats"); Click("HeroStats"); yield return null;
            Require(GameObject.Find("HeroSheet/Window/HeroParameters") &&
                EvolutionLabel("Identity","HeroName")=="Стрела","Missing original hero parameter dialog or wrong identity");
            if(!cold) Require(EvolutionLabel("Identity","Power").Contains(">129</color>"),"Arrow's starting rating was not 129");
            yield return new WaitForSecondsRealtime(.45f);
            Capture(cold?"hero-sheet-cold.png":"hero-sheet-overview.png");
            var scroll=GameObject.Find("AttributeList").GetComponent<ScrollRect>();
            scroll.verticalNormalizedPosition=0;
            yield return null;
            Require(scroll.content.rect.height>scroll.viewport.rect.height && scroll.content.anchoredPosition.y>100 &&
                SheetHealth("Before")>0,"Parameter list does not reach the comparison and growth rows");
            Click("StatsRecovery"); yield return null;
            Require(GameObject.Find("Attributes/ResourceStat0/After"),"Recovery values unavailable");
            Click("HeroSheetClose"); yield return null;
            if(cold)
            {
                Require(Saved().Hero(2).stars==2 && Saved().heroes.Count(h=>h.unitId==4)==1 &&
                    Saved().coins==321 && !ButtonNamed("PurchaseHero"),"Recruitment or evolution payment changed after restart");
                Click("Back"); yield return AwaitButton("CollectionHero4"); Click("CollectionHero4");
                yield return AwaitButton("HeroStats"); Click("HeroStats"); yield return null;
                Require(EvolutionLabel("Identity","HeroName")=="Ворон","Restored Raven does not open");
                Click("HeroSheetClose"); yield return null; Click("Back");
                yield return AwaitButton("CollectionHero4"); Click("Back"); yield return AwaitButton("CityHeroes");
                yield break;
            }
            var beforeTraining=Saved();
            yield return AwaitButton("TrainHeroSkill20"); Click("TrainHeroSkill20"); yield return null;
            var afterTraining=Saved();
            Require(afterTraining.coins==beforeTraining.coins-100 && afterTraining.skillPoints==beforeTraining.skillPoints-1 &&
                afterTraining.Hero(2).SkillLevelOverride(20)==2 &&
                GameObject.Find("CollectionHero/Window/Power").GetComponent<Text>().text=="134",
                "Arrow upgrade must spend 100 gold and one point and raise the card rating from 129 to 134");
            Click("HeroStats"); yield return null;
            Require(EvolutionLabel("Identity","Power").Contains(">134</color>"),"The upgraded rating did not reach the parameter window");
            Click("HeroSheetClose"); yield return null;
            Click("QuestSource"); yield return null;
            Require(GameObject.Find("StoneSources/Window/HeroStoneSources") &&
                EvolutionLabel("StoneHero","Name")=="Стрела","Wrong quantum source window");
            Click("Back"); yield return AwaitButton("PurchaseHero"); Click("PurchaseHero"); yield return null;
            Require(GameObject.Find("HeroSheet/Window/HeroEvolutionResult") && Saved().Hero(2).stars==2 &&
                SheetHealth("After")>=SheetHealth("Before"),"Evolution did not open its result");
            yield return new WaitForSecondsRealtime(.45f);
            Capture("hero-sheet-evolved.png"); Click("HeroSheetClose");
            yield return AwaitButton("HeroStats"); Click("Back"); yield return AwaitButton("CollectionHero4"); Click("CollectionHero4");
            yield return null;
            if(ButtonNamed("PurchaseHero")) Click("PurchaseHero");
            yield return AwaitButton("HeroSheetClose");
            var reveal=GameObject.Find("SummonedHero/Reveal");
            Require(reveal && reveal.transform.Find("AnimatedFigure") && reveal.transform.Find("HeroStand_gothic") &&
                reveal.GetComponentsInChildren<RawImage>().Count(image=>image.name.StartsWith("SkillIcon"))==5,
                "New hero reveal omitted Raven, the stand, or the five non-basic skills");
            var stars=reveal.GetComponentsInChildren<RawImage>();
            Require(stars.Count(image=>image.texture && image.texture.name=="HeroStarFilled")==1 &&
                    stars.Count(image=>image.texture && image.texture.name=="HeroStarOutline")==4,
                "A newly recruited Raven must have one filled and four empty stars");
            var effect=reveal.transform.Find("HeroRevealStart").GetComponent<RawImage>();
            yield return new WaitForSecondsRealtime(.4f);
            Rect firstPose=effect.uvRect;
            yield return new WaitForSecondsRealtime(.25f);
            Require(firstPose!=effect.uvRect,"Summon intro is static");
            yield return new WaitForSecondsRealtime(1.1f);
            Require(effect.texture.name=="HeroRevealLoop","Summon effect did not loop");
            Capture("hero-sheet-raven-reveal.png"); Click("HeroSheetClose");
            yield return AwaitButton("HeroStats");
            Require(Saved().coins==321 && Saved().Hero(2).stars==2 && Saved().heroes.Count(h=>h.unitId==4)==1,
                "Hero payments changed on closing the result");
        }
    }
}
#endif
