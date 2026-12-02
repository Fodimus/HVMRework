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
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareBagRunes()
        {
            var season=CityEventCatalog.Load().seasons.First(s=>s.rewards_config=="runes_1");
            CampaignProgress.CityEventTestTime=DateTimeOffset.FromUnixTimeSeconds(season.start_at+3600);
            if(checkMode!="bag-runes" || File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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
                var journal=p.OpenValor(season);
                journal.points=400;
                journal.collected.Add(11);
            });
        }

        IEnumerator BagRunesScenario()
        {
            var game=ProfileStores.OpenProgress(CampaignCatalog.Load(),folder);
            var now=(CampaignProgress.CityEventTestTime ?? BattleArena.Infrastructure.ProfileStores.SystemClock.Now).ToUnixTimeSeconds();
            var season=CityEventCatalog.Load().Season(Saved().teamLevel,now);
            long coins=Saved().coins;
            if(checkMode=="bag-runes")
            {
                yield return PressVisibleWindowButton("CityBag");
                yield return PressVisibleWindowButton("BagTabRunes");
                Require(SkillDetailText("Empty")=="Руны отсутствуют" && !ButtonNamed("RuneDissolve"),"Ordinary equipment and upgrade sparks appeared as hero runes");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("CityValor");
                var lockedFrame=GameObject.Find("PrizeFrame12").GetComponent<RawImage>();
                Require(lockedFrame.color.r<.8f,"A locked rune node had the active frame");
                yield return PressVisibleWindowButton("ValorPrize12");
                Require(SkillDetailText("RuneChoiceCondition")=="Требуется пропуск" && !ButtonNamed("ConfirmRuneChoice"),"A rune pass was granted to an ordinary save");
                Require(!game.ClaimValorRunes(season.id,12,new[]{1,2,3},now),"The domain ignored a missing pass");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("Back");
                // Isolated restored purchase and split loose balances exercise the production claim and bag.
                ProfileStores.OpenJourney(folder,()=>throw new InvalidOperationException()).Change(p=>
                {
                    p.valorPassPurchases=new List<ValorPassPurchase>{new ValorPassPurchase{donateId=58101,lastPurchasedAt=now-1}};
                    p.AddLooseRune(1,5,1,1);
                    p.heroRunes.Add(new HeroRuneStack{group=1,quality=5,level=1,count=1});
                    p.AddLooseRune(1,5,2,1);
                });
                Require(!game.ClaimValorRunes(season.id,12,new[]{1,1,2},now) &&
                    !game.ClaimValorRunes(season.id,12,new[]{1,2},now),"Wrong number or duplicate rune families accepted");
                yield return PressVisibleWindowButton("CityValor");
                var ownedFrame=GameObject.Find("PrizeFrame12").GetComponent<RawImage>();
                Require(ownedFrame.color.r>.95f,"Restored pass left the reachable rune node grey");
                yield return PressVisibleWindowButton("ValorPrize12");
                yield return PressVisibleWindowButton("ChooseRune1");
                yield return PressVisibleWindowButton("ChooseRune2");
                Require(!ButtonNamed("ConfirmRuneChoice"),"Only two of three families selected");
                yield return PressVisibleWindowButton("ChooseRune3");
                yield return new WaitForSecondsRealtime(.45f);
                yield return new WaitForEndOfFrame(); Capture("valor-rune-choice.png");
                yield return PressVisibleWindowButton("ConfirmRuneChoice");
                Require(Saved().LooseRuneCount(1,5,1)==3 && Saved().valorJourney.points==0 &&
                    !game.ClaimValorRunes(season.id,12,new[]{1,2,3},now),"Reward was skipped or applied twice");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("CityBag");
                yield return PressVisibleWindowButton("BagTabRunes");
                yield return PressVisibleWindowButton("RuneStack1-5-2");
                Require(!ButtonNamed("RuneDissolve") && SkillDetailText("RuneLevel")=="2","An unpriced upgraded copy offered a sale");
                yield return PressVisibleWindowButton("RuneStack1-5-1");
                Require(SkillDetailText("RuneCount")=="3" && SkillDetailText("RuneName")=="Руна здоровья","Split stacks or selected name incorrect");
                yield return new WaitForSecondsRealtime(.45f);
                yield return new WaitForEndOfFrame(); Capture("backpack-runes.png");
                yield return PressVisibleWindowButton("RuneManage");
                yield return PressVisibleWindowButton("RuneToolsTab1");
                Require(SkillDetailText("RuneToolsCondition").Contains("4 максимально") && !ButtonNamed("RuneMerge"),"Unverified rank upgrade charged the player");
                yield return PressVisibleWindowButton("RuneToolsTab2");
                yield return PressVisibleWindowButton("ToolsDissolve");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("RuneToolsTab0");
                yield return PressVisibleWindowButton("Back");
                var shown=game.LooseRunes().Single(r=>r.Matches(1,5,1));
                long revision=game.Profile.runeBagRevision;
                yield return PressVisibleWindowButton("RuneDissolve");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("RuneDissolve");
                yield return PressVisibleWindowButton("RunePlus");
                yield return new WaitForSecondsRealtime(.45f);
                yield return new WaitForEndOfFrame(); Capture("backpack-rune-dissolve.png");
                yield return PressVisibleWindowButton("ConfirmRuneDissolve");
                bool stale=false;
                try{game.DissolveLooseRunes(shown,2,revision);}
                catch(InvalidOperationException){stale=true;}
                Require(stale,"Accepted a second confirmation for the same two copies");
            }
            else
            {
                yield return PressVisibleWindowButton("CityBag");
                yield return PressVisibleWindowButton("BagTabRunes");
            }
            var saved=Saved();
            Require(saved.coins==coins && saved.GetItemCount(4014)==5 && saved.GetItemCount(102)==1 &&
                saved.LooseRuneCount(1,5,1)==1 && saved.LooseRuneCount(1,5,2)==1 && saved.LooseRuneCount(2,5,1)==1 &&
                saved.LooseRuneCount(3,5,1)==1 && saved.valorJourney.collected.Count(n=>n==12)==1,
                "Wrong spark grade, rune level, currency or node receipt");
            yield return PressVisibleWindowButton("BagTabItems");
            yield return PressVisibleWindowButton("BagStack4014");
            var sparks=GameObject.Find("BagDetail").transform.Find("ItemMask/Icon").GetComponent<RawImage>();
            Require(sparks.texture && sparks.texture.name=="1319","The ordinary spark item lost its bag icon");
            yield return PressVisibleWindowButton("BagTabEquipment");
            Require(ButtonNamed("BagStack102"),"Item 102 disappeared from equipment");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("CityBag");
        }
    }
}
#endif
