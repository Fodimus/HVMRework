#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Online;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        void PrepareHydraRankingCheck()
        {
            if(File.Exists(Path.Combine(folder,"campaign-v1.json")))return;
            ProfileStores.OpenJourney(folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.teamLevel=p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=50;
                p.claimedCampaignQuests.Add(40001);
                p.completedStages.Add(1);
                p.chapterAnnouncementsThrough=1;
                p.Hero(1).equipment=new[]{102};
                p.landingMap=LandingMap.City;
            });
        }

        void CaptureHydraRanking(string name) => Capture(name,Screen.width,Screen.height);

        IEnumerator RunHydraRankingCheck()
        {
            yield return PressVisibleWindowButton("CityBuilding6");
            yield return PressVisibleWindowButton("GuildHydra");
            yield return PressVisibleWindowButton("HydraRanking");
            using var observer=new LocalGuildClient(folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var fetch=observer.Hydra();
            yield return ArenaWait(()=>fetch.IsCompleted,15);
            var snapshot=fetch.GetAwaiter().GetResult();
            Debug.Log($"HYDRA_RANKING_DISPLAY {Screen.width}x{Screen.height}");
            Require(snapshot.rankings.Length==2 && snapshot.members.Length==2 &&
                snapshot.souls==1 && snapshot.chestStages.SequenceEqual(new[]{1,3,6}),
                "Incorrect service fixture for Hydra rankings");
            var own=snapshot.rankings.Single(r=>r.guildId==snapshot.guildId);
            var peer=snapshot.rankings.Single(r=>r.guildId!=snapshot.guildId);
            var panel=GameObject.Find("HydraRankings/Window").transform;
            var ownRow=panel.GetComponentsInChildren<Text>().Single(t=>t.name=="GuildName" && t.text==own.guildName).transform.parent;
            Require(own.place==1 && peer.place==2 && own.badgeBackground==23 && own.badgeEmblem==9 &&
                ownRow.Find("OwnGuild") && ownRow.Find("RankSouls").GetComponent<Text>().text=="1", "Missing own service standing/badge");
            if(checkMode=="hydra-ranking")
            {
                Require(HydraLabel("HydraChestProgress")=="0 / 2" && snapshot.status=="active", "Wrong stage progress");
                string timer=HydraLabel("HydraCountdown");
                yield return new WaitForSecondsRealtime(1.4f);
                Require(timer!=HydraLabel("HydraCountdown"),"Ranking timer did not advance");
                yield return new WaitForEndOfFrame(); CaptureHydraRanking("hydra-ranking-active.png");
                yield return PressVisibleWindowButton("HydraLeague4");
                Require(HydraLabel("HydraLeagueName")=="Лига 4","League label did not respond");
                yield return PressVisibleWindowButton("HydraRankingRules");
                Require(HydraLabel("HydraRule0").Contains("уровня"),"Rules missing");
                yield return new WaitForSecondsRealtime(.35f); CaptureHydraRanking("hydra-ranking-rules.png");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("HydraRankingMembers");
                Require(GameObject.Find("HydraParticipant1") && HydraLabel("MemberName").Length>0,"Contribution list is empty");
                yield return new WaitForSecondsRealtime(.35f); CaptureHydraRanking("hydra-ranking-members.png");
                yield return PressVisibleWindowButton("HydraMemberInfo0");
                Require(HydraLabel("PlayerName")=="Ирина" && HydraLabel("PlayerRole")=="Глава альянса" &&
                    HydraLabel("Souls").EndsWith("1") && HydraLabel("Attacks").EndsWith("1"),"Wrong contribution detail");
                yield return PressVisibleWindowButton("Back");
                Require(ButtonNamed("HydraMemberInfo0"),"Member detail did not return to its list");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("HydraChestDetails");
                Require(HydraLabel("ChestCount").EndsWith("1"),"Chest detail lost souls");
                yield return PressVisibleWindowButton("Back");
                yield return PressVisibleWindowButton("HydraGuildInfo1");
                yield return ArenaWait(()=>HydraLabel("RosterCount").Length>0,15);
                Require(HydraLabel("HydraGuildName")==peer.guildName && HydraLabel("RosterCount").EndsWith("1"),
                    "Rival details do not match live public directory");
                yield return PressVisibleWindowButton("Back");
            }
            else
            {
                Require(snapshot.status=="finished","Reopen fixture event still active");
                if(!snapshot.chestClaimed)
                {
                    var ready=GameObject.Find("HydraChestReady").GetComponent<RawImage>();
                    var pose=ready.uvRect;
                    yield return new WaitForSecondsRealtime(.2f);
                    Require(ready.uvRect!=pose,"Claimable chest clip stayed still");
                    yield return new WaitForEndOfFrame(); CaptureHydraRanking("hydra-ranking-earned.png");
                    yield return PressVisibleWindowButton("HydraRankingTake");
                    yield return ArenaWait(()=>HydraLabel("HydraChestStatus")=="Получено",15);
                }
                Require(HydraLabel("HydraChestStatus")=="Получено" && !ButtonNamed("HydraRankingTake") &&
                    Saved().hydraChests.Count(c=>c.eventId==snapshot.eventId && c.chestLevel==1)==1,"Repeated or lost ranked chest");
                yield return new WaitForSecondsRealtime(.35f); CaptureHydraRanking("hydra-ranking-claimed.png");
            }
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("HydraRanking");
            Require(ButtonNamed("HydraRanking") && !GameObject.Find("HydraRankings"),"Closing did not return to the Hydra event");
            yield return PressVisibleWindowButton("Back");
            yield return AwaitButton("GuildHydra");
            yield return PressVisibleWindowButton("Back");
            Require(ButtonNamed("CityBuilding6"),"Guild did not return to the city");
        }
    }
}
#endif
