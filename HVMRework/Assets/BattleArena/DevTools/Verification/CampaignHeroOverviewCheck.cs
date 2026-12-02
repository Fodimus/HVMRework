#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        static PetDefinition[] OverviewPets()=>PetCatalog.Load().All.Where(p=>p.CanHaveOwner(2)).Take(3).ToArray();

        void PrepareHeroOverview()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var definitions=OverviewPets();
            Require(definitions.Length==3,"Arrow must have three documented compatible pets");
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                bool rating=checkMode.Contains("-rating-");
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=
                    rating?(checkMode.EndsWith("-1")?1:2):
                    checkMode.EndsWith("-paragon-open")?60:checkMode.EndsWith("-paragon-locked")?59:130;
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.chapterAnnouncementsThrough=1;
                p.Hero(1).equipment=new[]{102};
                p.landingMap=LandingMap.City;
                if(rating)
                {
                    p.AddItem(101,2);
                    return;
                }
                var pets=p.EnsurePetSystem();
                if(p.teamLevel>=130)
                    for(int i=0;i<definitions.Length;i++)
                        pets.roster.Add(new PetProgress {id=definitions[i].Id,level=i==2?20:130,rank=i==2?1:12,stars=2,
                            connectionLevel=i==0?4:1,ownerHeroId=i==0?2:0});
                p.CreditCityPrize(46,0,37);
                p.CreditCityPrize(44,0,86);
                p.CreditCityPrize(54,0,12);
            });
        }

        IEnumerator HeroOverviewScenario()
        {
            bool cold=checkMode.EndsWith("-cold");
            var pets=OverviewPets();
            var initial=Saved();
            yield return PressVisibleWindowButton("CityHeroes");
            yield return PressVisibleWindowButton("CollectionHero2");
            yield return PressVisibleWindowButton("HeroInfoTabButton");
            var scroll=GameObject.Find("HeroInfoList").GetComponent<ScrollRect>();
            var names=new[]{"CommonHeading","PotentialSection","ParagonSection","PetBondSection","TitanPatronage","ParametersHeading","GearHeading"};
            float top=0;
            foreach(string name in names)
            {
                var section=scroll.content.Find(name) as RectTransform;
                Require(section && -section.anchoredPosition.y>=top,"Overview order: "+name);
                top=-section.anchoredPosition.y;
            }
            yield return new WaitForSecondsRealtime(.4f); Capture("hero-overview-arrow.png");
            if(checkMode.Contains("-rating-"))
            {
                string expected=initial.teamLevel==1?"(33%)":"(28%)";
                var panel=GameObject.Find("CollectionHero/Window").transform;
                Require(panel.Find("Power").GetComponent<Text>().text=="129" &&
                    panel.Find("PowerPercent").GetComponent<Text>().text==expected &&
                    ButtonNamed("CardEquipAll") && panel.Find("GearHint0").GetComponent<Text>().text=="Надеть" &&
                    panel.Find("GearHint1").GetComponent<Text>().text=="Надеть" &&
                    panel.Find("GearHint2").GetComponent<Text>().text=="Найти",
                    "Arrow's rating ratio or the two available books differ from the published state.");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("CityHeroes");
                yield break;
            }
            yield return PressVisibleWindowButton("OpenHeroPotential");
            var potential=GameObject.Find("HeroPotential/Window");
            Require(potential && potential.transform.Find("Essence").GetComponent<Text>().text=="37","Wrong essence wallet");
            yield return new WaitForSecondsRealtime(.4f); Capture("hero-overview-potential.png");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("OpenHeroParagon");
            var paragon=GameObject.Find("HeroParagon/Window").transform;
            var ring=paragon.Find("HeroParagonRing").GetComponent<RawImage>();
            var before=ring.uvRect;
            yield return new WaitForSecondsRealtime(.48f);
            Require(ring.texture && ring.uvRect!=before && paragon.Find("AnimatedFigure") &&
                paragon.Find("ManaBalance").GetComponent<Text>().text=="86" &&
                paragon.Find("RareManaBalance").GetComponent<Text>().text=="12","Ring, hero figure or mana wallet missing");
            Capture("hero-overview-paragon.png");
            yield return PressVisibleWindowButton("UpgradeHeroParagon");
            string paragonState=paragon.Find("OverviewTip/Hint").GetComponent<Text>().text;
            bool boundary=checkMode.Contains("-paragon-");
            Require(initial.teamLevel<60?paragonState.Contains("60"):!paragonState.Contains("уровне команды"),
                "Paragon displayed the wrong level gate.");
            yield return PressVisibleWindowButton("DismissOverviewTip");
            yield return PressVisibleWindowButton("Back");
            if(boundary)
            {
                Require(initial.teamLevel==(checkMode.EndsWith("-open")?60:59),"Invalid level boundary fixture");
                yield return RevealOverviewControl("ChooseHeroPet");
                yield return PressVisibleWindowButton("ChooseHeroPet");
                Require(GameObject.Find("NoBondPets"),"No eligible pets should produce the original empty state");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("CityHeroes");
                yield break;
            }
            yield return RevealOverviewControl("ChooseHeroPet");
            yield return PressVisibleWindowButton("ChooseHeroPet");
            Require(ButtonNamed("ChooseBondPet"+pets[1].Id) && !ButtonNamed("ChooseBondPet"+pets[2].Id),
                "Locked bond skill appeared in the hero's picker");
            yield return new WaitForSecondsRealtime(.35f);
            Capture("hero-overview-pets.png");
            if(cold)
            {
                Require(Saved().TryGetPetBond(2,out var linked,out _) && linked.id==pets[1].Id &&
                    linked.connectionLevel==1 && Saved().GetPet(pets[0].Id).ownerHeroId==0,"Bond swap did not survive restart");
                yield return PressVisibleWindowButton("ChooseBondPet0");
                yield return PressVisibleWindowButton("ConfirmBond");
                Require(!Saved().TryGetPetBond(2,out _,out _),"Detaching a pet left its stat bonus active");
            }
            else
            {
                int target=pets[1].Id;
                yield return PressVisibleWindowButton("ChooseBondPet"+target);
                yield return PressVisibleWindowButton("CancelBond");
                Require(Saved().GetPet(pets[0].Id).connectionLevel==4 && Saved().pets.revision==initial.pets.revision,
                    "Cancelling a switch cleared the owner or skill level");
                yield return PressVisibleWindowButton("ChooseBondPet"+target);
                yield return PressVisibleWindowButton("ConfirmBond");
                var after=Saved();
                Require(after.TryGetPetBond(2,out var linked,out _) && linked.id==target && linked.connectionLevel==1 &&
                    after.GetPet(pets[0].Id).ownerHeroId==0 && after.GetPet(pets[0].Id).connectionLevel==1 &&
                    after.pets.revision==initial.pets.revision+1 && after.coins==initial.coins,"Switching failed atomic owner, skill, or wallet checks");
            }
            yield return RevealOverviewControl("OpenParameterDetails");
            yield return PressVisibleWindowButton("OpenParameterDetails");
            yield return PressVisibleWindowButton("HeroSheetClose");
            yield return PressVisibleWindowButton("Back");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityHeroes");
        }

        IEnumerator RevealOverviewControl(string id)
        {
            var scroll=GameObject.Find("HeroInfoList").GetComponent<ScrollRect>();
            var row=ButtonNamed(id).transform as RectTransform;
            Canvas.ForceUpdateCanvases();
            float middle=scroll.content.InverseTransformPoint(row.TransformPoint(row.rect.center)).y;
            float total=scroll.content.rect.height-scroll.viewport.rect.height;
            scroll.StopMovement();
            scroll.verticalNormalizedPosition=1-Mathf.Clamp01((-middle-scroll.viewport.rect.height*.5f)/total);
            yield return null;
        }
    }
}
#endif
