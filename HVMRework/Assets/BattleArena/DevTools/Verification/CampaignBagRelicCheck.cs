#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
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
        void PrepareRelicBag()
        {
            if (checkMode.EndsWith("-cold",StringComparison.Ordinal) || File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(folder, () => PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.landingMap = LandingMap.City;
                p.introductoryBattleWon = true;
                p.teamLevel = checkMode == "bag-relics-empty" ? 45 : checkMode == "bag-relics-locked" ? 44 : 1;
                // A controlled inventory specimen. Skill 215 occurs in the published tournament seasons.
                // Its specific variant ID, price and strength are deliberately absent.
                if (checkMode == "bag-relics-sockets")
                {
                    p.teamLevel=45;
                    p.Hero(1).relicSocketQualities=new[]{6,5};
                    p.relicSocketCoins=42;
                    p.AddItem(7105,2);
                    p.CreditHeroRelic(new HeroRelicStack {skillId=215,tag="light",quality=6},2);
                }
                if (checkMode == "bag-relics-owned") p.CreditHeroRelic(new HeroRelicStack { skillId=215, tag="light" },2);
            });
        }

        IEnumerator RelicSocketScenario()
        {
            var before=Saved();
            if(checkMode=="bag-relics-sockets-collection")
            {
                Require(before.EquippedRelic(1,1)==null && before.Hero(1).RelicSocketQuality(1)==0 &&
                    before.heroRelics.Single().count==2,"Closed socket did not survive a restart");
                yield return PressVisibleWindowButton("CityHeroes");
                yield return PressVisibleWindowButton("CollectionHero1");
                yield return PressVisibleWindowButton("HeroRelicSocket2");
                yield return PressVisibleWindowButton("SocketChoose");
                yield return PressVisibleWindowButton("ChooseRelic0");
                Require(SkillDetailText("CandidateReason").Contains("качества") && SkillDetailText("RelicOwned")=="2",
                    "The hero picker lost the quality restriction or inventory");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("SocketChoose");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("HeroPrimaryRelic");
                yield return PressVisibleWindowButton("ChooseRelic0");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("socket-candidates.png");
                yield return PressVisibleWindowButton("ApplyCandidate");
                yield return AwaitButton("PrimaryRelicRemove");
                Require(Saved().EquippedRelic(1,0)!=null,"Main slot ignored the hero picker");
                yield return PressVisibleWindowButton("PrimaryRelicRemove");
                yield return AwaitButton("HeroRelicSocket1");
                Require(Saved().heroRelics.Single().count==2 && Saved().heroRelicRevision==before.heroRelicRevision+2,
                    "Primary removal charged a core or duplicated stock");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("CollectionHero1");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("CityHeroes");
                yield break;
            }
            yield return PressVisibleWindowButton("CityBag");
            yield return PressVisibleWindowButton("BagTabRelics");
            if(checkMode=="bag-relics-sockets")
            {
                yield return PressVisibleWindowButton("UseHeroRelic");
                yield return PressVisibleWindowButton("RelicHero1Socket2");
                Require(SkillDetailText("RelicRecipientHint").Contains("качества") && Saved().heroRelicRevision==before.heroRelicRevision,
                    "An insufficient socket accepted a relic");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("socket-recipients.png");
                yield return PressVisibleWindowButton("RelicHero1Socket1");
                yield return AwaitButton("ConfirmRelicChange");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("RelicHero1Socket1");
                Require(Saved().heroRelicRevision==before.heroRelicRevision,"Cancellation consumed a relic");
                yield return PressVisibleWindowButton("RelicHero1Socket1");
                yield return PressVisibleWindowButton("ConfirmRelicChange");
                var worn=Saved();
                Require(worn.EquippedRelic(1,1)?.quality==6 && worn.heroRelics.Single(r=>r.heroId==0).count==1 &&
                    worn.heroRelicRevision==before.heroRelicRevision+1,"Socket installation lost or duplicated a relic");
                yield return PressVisibleWindowButton("RemoveHeroRelic");
                yield return AwaitButton("SocketRemove");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("socket-equipped.png");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("HeroRelicSocket1");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("socket-hero.png");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("RemoveHeroRelic");
            }
            else
            {
                var relic=before.EquippedRelic(1,1);
                Require(relic!=null && before.Hero(1).RelicSocketQuality(1)==6,"Cold profile lost socket or relic");
                var model=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                bool rejected=false;
                try {model.MoveHeroRelic(relic,0,before.heroRelicRevision);}
                catch(InvalidOperationException){rejected=true;}
                Require(rejected && Saved().heroRelicRevision==before.heroRelicRevision,"Direct removal bypassed confirmation");
                yield return PressVisibleWindowButton("BagRelic1");
                yield return PressVisibleWindowButton("RemoveHeroRelic");
                yield return PressVisibleWindowButton("SocketRemove");
                yield return PressVisibleWindowButton("Back");
                Require(Saved().EquippedRelic(1,1)!=null,"Cancellation destroyed the core");
                yield return PressVisibleWindowButton("SocketRemove");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("socket-confirm.png");
                yield return PressVisibleWindowButton("ConfirmRelicChange");
                var after=Saved();
                Require(after.heroRelics.Single().heroId==0 && after.heroRelics.Single().count==2 &&
                    after.Hero(1).RelicSocketQuality(1)==0 && after.Hero(1).RelicSocketQuality(2)==5 &&
                    after.relicSocketCoins==42 && after.GetItemCount(7105)==2 &&
                    after.heroRelicRevision==before.heroRelicRevision+1,"Removal changed the wrong core or inventory");
                rejected=false;
                try {model.RemoveSocketRelic(relic,before.heroRelicRevision);}
                catch(InvalidOperationException){rejected=true;}
                Require(rejected && Saved().heroRelics.Single().count==2,"Repeated removal duplicated stock");
                yield return PressVisibleWindowButton("PreviewRelicCore5");
                Require(SkillDetailText("CorePreview").Contains("Стоимость") && SkillDetailText("CoreCount5")=="×2","Closed core preview");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); Capture("socket-closed.png");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("HeroRelicSocket1");
                yield return PressVisibleWindowButton("Back");
                yield return AwaitButton("UseHeroRelic");
            }
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityBag");
        }

        IEnumerator RelicBagScenario()
        {
            yield return PressVisibleWindowButton("CityBag");
            if (checkMode == "bag-relics-locked")
            {
                Require(!ButtonNamed("BagTabRelics") && ButtonNamed("BagTabRunes"),"Level 44 exposed empty relics");
            }
            else
            {
                yield return PressVisibleWindowButton("BagTabRelics");
                if (checkMode == "bag-relics-empty")
                {
                    Require(SkillDetailText("RelicEmpty").Contains("Храме реликвий") && !ButtonNamed("UseHeroRelic"),"Level 45 bag empty state");
                    yield return new WaitForSecondsRealtime(.55f);
                    yield return new WaitForEndOfFrame(); Capture("bag-relics-empty.png");
                }
                else
                {
                    Require(SkillDetailText("RelicName")=="Изморозь" && SkillDetailText("RelicDescription").Contains("Турнир") &&
                        GameObject.Find("RelicDetail").GetComponentInChildren<Mask>().GetComponentInChildren<RawImage>().texture,
                        "Published skill name, source or artwork missing");
                    if (checkMode == "bag-relics-owned")
                    {
                        Require(Saved().teamLevel==1 && SkillDetailText("RelicOwned")=="2","Item gate or initial quantity");
                        var before = Saved();
                        var sample = before.heroRelics.Single();
                        var foreign = ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
                        bool denied = false;
                        try { foreign.MoveHeroRelic(sample,99999,before.heroRelicRevision); }
                        catch (InvalidOperationException) { denied=true; }
                        Require(denied && Saved().heroRelics.Single().count==2,"Unowned recipient accepted");
                        yield return new WaitForSecondsRealtime(.55f);
                        yield return new WaitForEndOfFrame(); Capture("bag-relics-stock.png");
                        yield return PressVisibleWindowButton("UseHeroRelic");
                        yield return AwaitButton("RelicHero1");
                        Require(!ButtonNamed("RelicHero2"),"Wrong tag accepted");
                        yield return new WaitForSecondsRealtime(.55f);
                        yield return new WaitForEndOfFrame(); Capture("bag-relics-heroes.png");
                        yield return PressVisibleWindowButton("RelicHero1");
                        Require(ButtonNamed("RemoveHeroRelic") && Saved().heroRelics.Count==2 && Saved().heroRelics.All(r=>r.count==1),
                            "Wear failed or duplicated a relic");
                        denied=false;
                        try { foreign.MoveHeroRelic(sample,1,before.heroRelicRevision); }
                        catch (InvalidOperationException) { denied=true; }
                        Require(denied && Saved().heroRelicRevision==before.heroRelicRevision+1,"Stale equip reapplied");
                        yield return new WaitForSecondsRealtime(.55f);
                        yield return new WaitForEndOfFrame(); Capture("bag-relics-worn.png");
                    }
                    else
                    {
                        Require(Saved().heroRelics.Count==2 && Saved().heroRelics.Single(r=>r.heroId>0).heroId==1,"Cold profile lost equipment");
                        yield return PressVisibleWindowButton("BagRelic1");
                        yield return PressVisibleWindowButton("RemoveHeroRelic");
                        Require(Saved().heroRelics.Single().heroId==0 && Saved().heroRelics.Single().count==2 &&
                            SkillDetailText("RelicOwned")=="2","Remove did not restore original tagged stack");
                    }
                }
                yield return PressVisibleWindowButton("BagTabRunes");
                yield return PressVisibleWindowButton("BagTabRelics");
            }
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityBag");
        }
    }
}
#endif
