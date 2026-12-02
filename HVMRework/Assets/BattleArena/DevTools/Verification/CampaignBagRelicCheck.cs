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
    internal sealed class CampaignBagRelicCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagRelicCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareRelicBag()
        {
            if (core.checkMode.EndsWith("-cold",StringComparison.Ordinal) || File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog = CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder, () => PlayerJourney.Create(catalog,100, BattleArena.Infrastructure.ProfileStores.Now)).Change(p =>
            {
                p.landingMap = LandingMap.City;
                p.introductoryBattleWon = true;
                p.teamLevel = core.checkMode == "bag-relics-empty" ? 45 : core.checkMode == "bag-relics-locked" ? 44 : 1;
                // A controlled inventory specimen. Skill 215 occurs in the published tournament seasons.
                // Its specific variant ID, price and strength are deliberately absent.
                if (core.checkMode == "bag-relics-sockets")
                {
                    p.teamLevel=45;
                    p.Hero(1).relicSocketQualities=new[]{6,5};
                    p.relicSocketCoins=42;
                    p.AddItem(7105,2);
                    p.HeroRelicProgressComponent.CreditHeroRelic(new HeroRelicStack {skillId=215,tag="light",quality=6},2);
                }
                if (core.checkMode == "bag-relics-owned") p.HeroRelicProgressComponent.CreditHeroRelic(new HeroRelicStack { skillId=215, tag="light" },2);
            });
        }

        internal IEnumerator RelicSocketScenario()
        {
            var before=core.Saved();
            if(core.checkMode=="bag-relics-sockets-collection")
            {
                CampaignPlayerCheck.Require(before.HeroRelicProgressComponent.EquippedRelic(1,1)==null && before.Hero(1).HeroProgressHeroRelicProgress.RelicSocketQuality(1)==0 &&
                    before.heroRelics.Single().count==2,"Closed socket did not survive a restart");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityHeroes");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CollectionHero1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroRelicSocket2");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("SocketChoose");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseRelic0");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("CandidateReason").Contains("качества") && CampaignCollectionSkillCheck.SkillDetailText("RelicOwned")=="2",
                    "The hero picker lost the quality restriction or inventory");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("SocketChoose");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HeroPrimaryRelic");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseRelic0");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("socket-candidates.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ApplyCandidate");
                yield return CampaignPlayerCheck.AwaitButton("PrimaryRelicRemove");
                CampaignPlayerCheck.Require(core.Saved().HeroRelicProgressComponent.EquippedRelic(1,0)!=null,"Main slot ignored the hero picker");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PrimaryRelicRemove");
                yield return CampaignPlayerCheck.AwaitButton("HeroRelicSocket1");
                CampaignPlayerCheck.Require(core.Saved().heroRelics.Single().count==2 && core.Saved().heroRelicRevision==before.heroRelicRevision+2,
                    "Primary removal charged a core or duplicated stock");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("CollectionHero1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("CityHeroes");
                yield break;
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRelics");
            if(core.checkMode=="bag-relics-sockets")
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("UseHeroRelic");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RelicHero1Socket2");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RelicRecipientHint").Contains("качества") && core.Saved().heroRelicRevision==before.heroRelicRevision,
                    "An insufficient socket accepted a relic");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("socket-recipients.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RelicHero1Socket1");
                yield return CampaignPlayerCheck.AwaitButton("ConfirmRelicChange");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("RelicHero1Socket1");
                CampaignPlayerCheck.Require(core.Saved().heroRelicRevision==before.heroRelicRevision,"Cancellation consumed a relic");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RelicHero1Socket1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmRelicChange");
                var worn=core.Saved();
                CampaignPlayerCheck.Require(worn.HeroRelicProgressComponent.EquippedRelic(1,1)?.quality==6 && worn.heroRelics.Single(r=>r.heroId==0).count==1 &&
                    worn.heroRelicRevision==before.heroRelicRevision+1,"Socket installation lost or duplicated a relic");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RemoveHeroRelic");
                yield return CampaignPlayerCheck.AwaitButton("SocketRemove");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("socket-equipped.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("HeroRelicSocket1");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("socket-hero.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("RemoveHeroRelic");
            }
            else
            {
                var relic=before.HeroRelicProgressComponent.EquippedRelic(1,1);
                CampaignPlayerCheck.Require(relic!=null && before.Hero(1).HeroProgressHeroRelicProgress.RelicSocketQuality(1)==6,"Cold profile lost socket or relic");
                var model=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                bool rejected=false;
                try {model.HeroRelicProgress.MoveHeroRelic(relic,0,before.heroRelicRevision);}
                catch(InvalidOperationException){rejected=true;}
                CampaignPlayerCheck.Require(rejected && core.Saved().heroRelicRevision==before.heroRelicRevision,"Direct removal bypassed confirmation");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagRelic1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RemoveHeroRelic");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("SocketRemove");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                CampaignPlayerCheck.Require(core.Saved().HeroRelicProgressComponent.EquippedRelic(1,1)!=null,"Cancellation destroyed the core");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("SocketRemove");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("socket-confirm.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmRelicChange");
                var after=core.Saved();
                CampaignPlayerCheck.Require(after.heroRelics.Single().heroId==0 && after.heroRelics.Single().count==2 &&
                    after.Hero(1).HeroProgressHeroRelicProgress.RelicSocketQuality(1)==0 && after.Hero(1).HeroProgressHeroRelicProgress.RelicSocketQuality(2)==5 &&
                    after.relicSocketCoins==42 && after.GetItemCount(7105)==2 &&
                    after.heroRelicRevision==before.heroRelicRevision+1,"Removal changed the wrong core or inventory");
                rejected=false;
                try {model.HeroRelicProgress.RemoveSocketRelic(relic,before.heroRelicRevision);}
                catch(InvalidOperationException){rejected=true;}
                CampaignPlayerCheck.Require(rejected && core.Saved().heroRelics.Single().count==2,"Repeated removal duplicated stock");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("PreviewRelicCore5");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("CorePreview").Contains("Стоимость") && CampaignCollectionSkillCheck.SkillDetailText("CoreCount5")=="×2","Closed core preview");
                yield return new WaitForSecondsRealtime(.4f);
                yield return new WaitForEndOfFrame(); core.Capture("socket-closed.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("HeroRelicSocket1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return CampaignPlayerCheck.AwaitButton("UseHeroRelic");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBag");
        }

        internal IEnumerator RelicBagScenario()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
            if (core.checkMode == "bag-relics-locked")
            {
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("BagTabRelics") && CampaignPlayerCheck.ButtonNamed("BagTabRunes"),"Level 44 exposed empty relics");
            }
            else
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRelics");
                if (core.checkMode == "bag-relics-empty")
                {
                    CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RelicEmpty").Contains("Храме реликвий") && !CampaignPlayerCheck.ButtonNamed("UseHeroRelic"),"Level 45 bag empty state");
                    yield return new WaitForSecondsRealtime(.55f);
                    yield return new WaitForEndOfFrame(); core.Capture("bag-relics-empty.png");
                }
                else
                {
                    CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RelicName")=="Изморозь" && CampaignCollectionSkillCheck.SkillDetailText("RelicDescription").Contains("Турнир") &&
                        GameObject.Find("RelicDetail").GetComponentInChildren<Mask>().GetComponentInChildren<RawImage>().texture,
                        "Published skill name, source or artwork missing");
                    if (core.checkMode == "bag-relics-owned")
                    {
                        CampaignPlayerCheck.Require(core.Saved().teamLevel==1 && CampaignCollectionSkillCheck.SkillDetailText("RelicOwned")=="2","Item gate or initial quantity");
                        var before = core.Saved();
                        var sample = before.heroRelics.Single();
                        var foreign = ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
                        bool denied = false;
                        try { foreign.HeroRelicProgress.MoveHeroRelic(sample,99999,before.heroRelicRevision); }
                        catch (InvalidOperationException) { denied=true; }
                        CampaignPlayerCheck.Require(denied && core.Saved().heroRelics.Single().count==2,"Unowned recipient accepted");
                        yield return new WaitForSecondsRealtime(.55f);
                        yield return new WaitForEndOfFrame(); core.Capture("bag-relics-stock.png");
                        yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("UseHeroRelic");
                        yield return CampaignPlayerCheck.AwaitButton("RelicHero1");
                        CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RelicHero2"),"Wrong tag accepted");
                        yield return new WaitForSecondsRealtime(.55f);
                        yield return new WaitForEndOfFrame(); core.Capture("bag-relics-heroes.png");
                        yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RelicHero1");
                        CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("RemoveHeroRelic") && core.Saved().heroRelics.Count==2 && core.Saved().heroRelics.All(r=>r.count==1),
                            "Wear failed or duplicated a relic");
                        denied=false;
                        try { foreign.HeroRelicProgress.MoveHeroRelic(sample,1,before.heroRelicRevision); }
                        catch (InvalidOperationException) { denied=true; }
                        CampaignPlayerCheck.Require(denied && core.Saved().heroRelicRevision==before.heroRelicRevision+1,"Stale equip reapplied");
                        yield return new WaitForSecondsRealtime(.55f);
                        yield return new WaitForEndOfFrame(); core.Capture("bag-relics-worn.png");
                    }
                    else
                    {
                        CampaignPlayerCheck.Require(core.Saved().heroRelics.Count==2 && core.Saved().heroRelics.Single(r=>r.heroId>0).heroId==1,"Cold profile lost equipment");
                        yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagRelic1");
                        yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RemoveHeroRelic");
                        CampaignPlayerCheck.Require(core.Saved().heroRelics.Single().heroId==0 && core.Saved().heroRelics.Single().count==2 &&
                            CampaignCollectionSkillCheck.SkillDetailText("RelicOwned")=="2","Remove did not restore original tagged stack");
                    }
                }
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRunes");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRelics");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBag");
        }
    }
}
#endif
