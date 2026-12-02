#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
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
        void PrepareCityEvents()
        {
            CampaignProgress.CityEventTestTime=new DateTimeOffset(2026,11,29,13,0,0,TimeSpan.Zero);
            if(File.Exists(Path.Combine(folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.teamLevel=checkMode.EndsWith("-locked",StringComparison.Ordinal)?9:30;
                p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=p.teamLevel;
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                if(checkMode.Contains("-practice-") || checkMode.Contains("-netport-")) foreach(var h in p.heroes) {h.level=30;h.stars=3;}
                if(checkMode.EndsWith("-practice-last",StringComparison.Ordinal))
                {
                    var flight=CityEventCatalog.Load().flights[0];
                    p.spaceportExpedition=flight.id;p.spaceportLaunchedAt=1;p.spaceportSeed=211;
                    p.spaceportPracticeWins=Enumerable.Range(1,flight.opponents.Length-1).ToList();
                }
                if(checkMode.Contains("-valor-legend"))
                {
                    var catalog=CityEventCatalog.Load();
                    var season=catalog.Season(p.teamLevel,(CampaignProgress.CityEventTestTime ?? BattleArena.Infrastructure.ProfileStores.SystemClock.Now).ToUnixTimeSeconds());
                    var node=catalog.Prizes(season).First(r=>r.type==0 && r.tag=="legend");
                    var journal=p.OpenValor(season);journal.points=node.points;
                    journal.collected.Add(node.prev_rewards[0]);
                }
                p.completedStages.Add(1);
                p.claimedCampaignQuests.Add(40001);
                p.landingMap=LandingMap.City;
            });
        }

        IEnumerator CityEventsScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            IEnumerator Hit(string id)
            {
                yield return AwaitButton(id);
                var b=ButtonNamed(id);
                Require(b,"Missing control "+id+". "+QuestScreenDescription());
                var scroll=b.GetComponentInParent<ScrollRect>();
                if(scroll && scroll.horizontal)
                {
                    Canvas.ForceUpdateCanvases();
                    var rect=(RectTransform)b.transform;
                    float x=scroll.content.InverseTransformPoint(rect.TransformPoint(rect.rect.center)).x;
                    scroll.horizontalNormalizedPosition=Mathf.Clamp01((x-scroll.viewport.rect.width/2)/
                        Mathf.Max(1,scroll.content.rect.width-scroll.viewport.rect.width));
                }
                yield return null;
                yield return press(id,0,null);
                yield return null;
            }
            if(checkMode.Contains("-netport-")){yield return NetworkPortScenario(Hit,frame);yield break;}
            if(checkMode.EndsWith("-practice-finish",StringComparison.Ordinal))
            {
                yield return ArenaWait(HasArenaHud,20);
                var ticket=Saved().attempt;
                Require(HasArenaHud() && ticket?.Kind==StageAttemptKind.SpaceportPractice,"Port duel was not restored.");
                frame("city-port-duel");yield return null;
                var before=Saved();
                Time.timeScale=6;
                float deadline=Time.realtimeSinceStartup+95f;
                while(!ButtonNamed("PortResultClose") && Time.realtimeSinceStartup<deadline)
                {
                    TryArenaUltimate(ticket.team);
                    yield return null;
                }
                Time.timeScale=1;
                var after=Saved();
                int xp=CityEventCatalog.Load().spaceportPracticeXp[0];
                Require(ButtonNamed("PortResultClose") && !CampaignProgress.Pending(after) && after.lastSpaceportPractice?.token==ticket.token &&
                    after.lastSpaceportPractice.victory && after.lastSpaceportPractice.experience==xp && after.teamExperience==before.teamExperience+xp
                    && after.energy==before.energy && after.spaceportPracticeWins.SequenceEqual(new[]{ticket.portSector}),"Invalid port settlement.");
                frame("city-port-result");yield return null;
                yield return Hit("PortResultClose");yield return Hit("PortOpponent"+ticket.portSector);
                Require(!ButtonNamed("PortPracticeSquad"),"Won sector still offers another prize.");yield break;
            }
            yield return AwaitButton("CityMail");
            if(checkMode.Contains("-valor-legend"))
            {
                var starting=Saved();
                yield return Hit("CityValor");yield return Hit("ValorPrize11");
                if(!checkMode.EndsWith("-reopen",StringComparison.Ordinal)) yield return Hit("TakeValorReward");
                yield return AwaitButton("CloseValorChest");
                var after=Saved();
                Require(after.valorJourney.chests?.Count==1 && after.valorJourney.chests[0].rewards.Count>0 &&
                    after.valorJourney.points==0 && after.valorJourney.collected.Count(x=>x==11)==1,"Legend chest settlement.");
                if(checkMode.EndsWith("-reopen",StringComparison.Ordinal))
                    Require(after.gems==starting.gems && JsonUtility.ToJson(after.valorJourney)==JsonUtility.ToJson(starting.valorJourney),"Reopened chest changed the award.");
                yield return Hit("CloseValorChest");yield break;
            }
            if(checkMode.EndsWith("-practice-last",StringComparison.Ordinal))
            {
                var before=Saved();
                var flight=CityEventCatalog.Load().flights[0];
                yield return Hit("CityBuilding3");yield return Hit("PortOpponent"+flight.opponents.Length);
                yield return Hit("PortPracticeSquad");yield return Hit("StartBattle");yield return ArenaWait(HasArenaHud,15);
                Time.timeScale=6;
                float deadline=Time.realtimeSinceStartup+95f;
                while(!ButtonNamed("PortResultClose") && Time.realtimeSinceStartup<deadline) {TryArenaUltimate(before.team);yield return null;}
                Time.timeScale=1;
                var after=Saved();
                Require(ButtonNamed("PortResultClose") && after.lastSpaceportPractice?.bonusGold==flight.bonus_gold &&
                    after.coins==before.coins+flight.bonus_gold && after.spaceportMaxLevel==2,"Expedition closure failed.");
                yield return Hit("PortResultClose");yield return Hit("PortRouteLevels");yield return Hit("ShowFlight2");yield return Hit("StartFlight");
                Require(Saved().spaceportExpedition==2 && Saved().spaceportPracticeWins.Count==0,"Next expedition did not start.");yield break;
            }
            if(checkMode.EndsWith("-practice-start",StringComparison.Ordinal))
            {
                yield return Hit("CityBuilding3");yield return Hit("ShowFlight1");yield return Hit("StartFlight");yield return Hit("PortOpponent1");
                frame("city-port-opponent");yield return null;
                yield return Hit("PortPracticeSquad");yield return Hit("StartBattle");yield return ArenaWait(HasArenaHud,12);
                Require(HasArenaHud() && Saved().attempt?.Kind==StageAttemptKind.SpaceportPractice,"Port button did not start a saved battle.");yield break;
            }
            if(checkMode.EndsWith("-practice-persist",StringComparison.Ordinal))
            {
                var persisted=Saved();
                Require(persisted.lastSpaceportPractice?.victory==true && persisted.spaceportPracticeWins?.Count==1,"Port victory did not survive a restart.");
                yield return Hit("CityBuilding3");yield return Hit("PortOpponent"+persisted.lastSpaceportPractice.sector);
                Require(!ButtonNamed("PortPracticeSquad"),"Won sector reopened after restart.");yield return Hit("CloseOpponent");
                var flight=CityEventCatalog.Load().flights.Single(f=>f.id==persisted.spaceportExpedition);
                var map=new SpaceportTerritories(flight.map_size,flight.opponents.Length,persisted.spaceportSeed,persisted.spaceportPracticeWins);
                int next=Enumerable.Range(1,flight.opponents.Length).First(i=>map.Reachable[i] && !map.Cleared[i]);
                yield return Hit("PortOpponent"+next);yield return Hit("PortPracticeSquad");yield return Hit("StartBattle");
                yield return Hit("ArenaForfeit");yield return Hit("ArenaForfeit");yield return Hit("PortResultClose");
                Require(Saved().lastSpaceportPractice?.victory==false && persisted.teamExperience==Saved().teamExperience &&
                    Saved().spaceportPracticeWins.Count==1,"Defeat altered the victory ledger.");yield break;
            }
            if(checkMode.EndsWith("-locked",StringComparison.Ordinal))
            {
                Require(!ButtonNamed("CityValor"),"Valor appeared under level ten.");
                yield return Hit("CityBuilding3");
                Require(GameObject.Find("RequiredLevel").GetComponent<Text>().text.Contains("30"),"The spaceport level gate is wrong.");
                yield return Hit("ClosePortGate");yield return AwaitButton("CityMail");yield break;
            }
            if(checkMode.EndsWith("-reopen",StringComparison.Ordinal))
            {
                long energy=Saved().energy;
                yield return Hit("CityMail");yield return Hit("MailTab");
                Require(!ButtonNamed("SelectLetter1"),"A collected energy letter reappeared after a restart.");
                yield return Hit("Back");yield return Hit("CityValor");yield return Hit("ValorPrize1");
                Require(!ButtonNamed("TakeValorReward") && Saved().energy==energy,"A collected valor prize is claimable.");
                yield return Hit("CloseValorReward");yield return Hit("Back");yield return Hit("CityBuilding3");
                Require(ButtonNamed("PortOpponent1") && Saved().spaceportExpedition==1,"The expedition did not survive restart.");
                yield return Hit("Back");yield break;
            }
            int initial=Saved().energy;
            yield return Hit("CityMail");yield return Hit("MailTab");yield return Hit("SelectLetter1");
            frame("city-mail-energy");yield return null;
            yield return Hit("TakeLetter1");
            Require(Saved().energy==initial+30 && !ButtonNamed("SelectLetter1"),"Energy mail was not settled exactly once.");
            yield return Hit("EventsTab");yield return Hit("MailValor");
            frame("city-valor");yield return null;
            Require(Saved().valorJourney.points==20,"Opening points should equal the first prize price.");
            yield return Hit("ValorPrize1");yield return Hit("TakeValorReward");
            var saved=Saved();
            Require(saved.valorJourney.collected.SequenceEqual(new[]{1}) && saved.valorJourney.points==0 &&
                saved.energy==initial+330,"The 300 energy reward and its cost were not saved together.");
            yield return Hit("Back");yield return AwaitButton("EventsTab");yield return Hit("Back");
            yield return Hit("CityBuilding3");frame("city-port-levels");yield return null;
            yield return Hit("ShowFlight2");Require(!ButtonNamed("StartFlight"),"The next flight opened early.");
            yield return Hit("CancelFlight");yield return Hit("ShowFlight1");yield return Hit("StartFlight");
            frame("city-port-map");yield return null;
            yield return Hit("PortOpponent1");yield return Hit("CloseOpponent");yield return Hit("Back");
            Require(Saved().spaceportExpedition==1 && Saved().spaceportLaunchedAt>0,"The expedition was not persisted.");
            var season=CityEventCatalog.Load().seasons.Last();
            CampaignProgress.CityEventTestTime=DateTimeOffset.FromUnixTimeSeconds(season.start_at+season.length+62);
            yield return new WaitForSecondsRealtime(1.2f);
            Require(!ButtonNamed("CityValor"),"The city shortcut remained after the original event expired.");
        }
    }
}
#endif
