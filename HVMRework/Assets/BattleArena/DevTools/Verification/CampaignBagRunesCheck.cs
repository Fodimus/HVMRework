#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.CityEvents;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignBagRunesCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignBagRunesCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareBagRunes()
        {
            var season=CityEventCatalog.Load().seasons.First(s=>s.rewards_config=="runes_1");
            CampaignProgress.CityEventTestTime=DateTimeOffset.FromUnixTimeSeconds(season.start_at+3600);
            if(core.checkMode!="bag-runes" || File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=30;
                p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=p.teamLevel;
                p.introductoryBattleWon=true;
                p.landingMap=LandingMap.City;
                p.sideIntroductionLinesRead=2;
                p.completedStages.Add(1);
                p.claimedCampaignQuests.Add(40001);
                p.Hero(1).equipment=new[]{102};
                p.AddItem(102,1);
                p.AddItem(4014,3);
                var journal=p.CityEventProgressComponent.OpenValor(season);
                journal.points=400;
                journal.collected.Add(11);
            });
        }

        internal IEnumerator BagRunesScenario()
        {
            var game=ProfileStores.OpenProgress(CampaignCatalog.Load(),core.folder);
            var now=(CampaignProgress.CityEventTestTime ?? BattleArena.Infrastructure.ProfileStores.SystemClock.Now).ToUnixTimeSeconds();
            var season=CityEventCatalog.Load().Season(core.Saved().teamLevel,now);
            long coins=core.Saved().coins;
            if(core.checkMode=="bag-runes")
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRunes");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("Empty")=="Руны отсутствуют" && !CampaignPlayerCheck.ButtonNamed("RuneDissolve"),"Ordinary equipment and upgrade sparks appeared as hero runes");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityValor");
                var lockedFrame=GameObject.Find("PrizeFrame12").GetComponent<RawImage>();
                CampaignPlayerCheck.Require(lockedFrame.color.r<.8f,"A locked rune node had the active frame");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ValorPrize12");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RuneChoiceCondition")=="Требуется пропуск" && !CampaignPlayerCheck.ButtonNamed("ConfirmRuneChoice"),"A rune pass was granted to an ordinary save");
                CampaignPlayerCheck.Require(!game.HeroRunes.ClaimValorRunes(season.id,12,new[]{1,2,3},now),"The domain ignored a missing pass");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                // Isolated restored purchase and split loose balances exercise the production claim and bag.
                ProfileStores.OpenJourney(core.folder,()=>throw new InvalidOperationException()).Change(p=>
                {
                    p.valorPassPurchases=new List<ValorPassPurchase>{new ValorPassPurchase{donateId=58101,lastPurchasedAt=now-1}};
                    p.HeroRunesComponent.AddLooseRune(1,5,1,1);
                    p.heroRunes.Add(new HeroRuneStack{group=1,quality=5,level=1,count=1});
                    p.HeroRunesComponent.AddLooseRune(1,5,2,1);
                });
                CampaignPlayerCheck.Require(!game.HeroRunes.ClaimValorRunes(season.id,12,new[]{1,1,2},now) &&
                    !game.HeroRunes.ClaimValorRunes(season.id,12,new[]{1,2},now),"Wrong number or duplicate rune families accepted");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityValor");
                var ownedFrame=GameObject.Find("PrizeFrame12").GetComponent<RawImage>();
                CampaignPlayerCheck.Require(ownedFrame.color.r>.95f,"Restored pass left the reachable rune node grey");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ValorPrize12");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseRune1");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseRune2");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("ConfirmRuneChoice"),"Only two of three families selected");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ChooseRune3");
                yield return new WaitForSecondsRealtime(.45f);
                yield return new WaitForEndOfFrame(); core.Capture("valor-rune-choice.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmRuneChoice");
                CampaignPlayerCheck.Require(core.Saved().HeroRunesComponent.LooseRuneCount(1,5,1)==3 && core.Saved().valorJourney.points==0 &&
                    !game.HeroRunes.ClaimValorRunes(season.id,12,new[]{1,2,3},now),"Reward was skipped or applied twice");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRunes");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneStack1-5-2");
                CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("RuneDissolve") && CampaignCollectionSkillCheck.SkillDetailText("RuneLevel")=="2","An unpriced upgraded copy offered a sale");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneStack1-5-1");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RuneCount")=="3" && CampaignCollectionSkillCheck.SkillDetailText("RuneName")=="Руна здоровья","Split stacks or selected name incorrect");
                yield return new WaitForSecondsRealtime(.45f);
                yield return new WaitForEndOfFrame(); core.Capture("backpack-runes.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneManage");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneToolsTab1");
                CampaignPlayerCheck.Require(CampaignCollectionSkillCheck.SkillDetailText("RuneToolsCondition").Contains("4 максимально") && !CampaignPlayerCheck.ButtonNamed("RuneMerge"),"Unverified rank upgrade charged the player");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneToolsTab2");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ToolsDissolve");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneToolsTab0");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                var shown=game.HeroRunes.LooseRunes().Single(r=>r.Matches(1,5,1));
                long revision=game.Profile.runeBagRevision;
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneDissolve");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RuneDissolve");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("RunePlus");
                yield return new WaitForSecondsRealtime(.45f);
                yield return new WaitForEndOfFrame(); core.Capture("backpack-rune-dissolve.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("ConfirmRuneDissolve");
                bool stale=false;
                try{game.HeroRunes.DissolveLooseRunes(shown,2,revision);}
                catch(InvalidOperationException){stale=true;}
                CampaignPlayerCheck.Require(stale,"Accepted a second confirmation for the same two copies");
            }
            else
            {
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBag");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabRunes");
            }
            var saved=core.Saved();
            CampaignPlayerCheck.Require(saved.coins==coins && saved.GetItemCount(4014)==5 && saved.GetItemCount(102)==1 &&
                saved.HeroRunesComponent.LooseRuneCount(1,5,1)==1 && saved.HeroRunesComponent.LooseRuneCount(1,5,2)==1 && saved.HeroRunesComponent.LooseRuneCount(2,5,1)==1 &&
                saved.HeroRunesComponent.LooseRuneCount(3,5,1)==1 && saved.valorJourney.collected.Count(n=>n==12)==1,
                "Wrong spark grade, rune level, currency or node receipt");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabItems");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagStack4014");
            var sparks=GameObject.Find("BagDetail").transform.Find("ItemMask/Icon").GetComponent<RawImage>();
            CampaignPlayerCheck.Require(sparks.texture && sparks.texture.name=="1319","The ordinary spark item lost its bag icon");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("BagTabEquipment");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("BagStack102"),"Item 102 disappeared from equipment");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("CityBag");
        }
    }
}
#endif
