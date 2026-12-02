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
    internal sealed class CampaignHydraRankingCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHydraRankingCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareHydraRankingCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json")))return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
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

        internal void CaptureHydraRanking(string name) => core.Capture(name,Screen.width,Screen.height);

        internal IEnumerator RunHydraRankingCheck()
        {
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("CityBuilding6");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("GuildHydra");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraRanking");
            using var observer=new LocalGuildClient(core.folder, BattleArena.Infrastructure.ServiceConnections.Local());
            var fetch=observer.HydraClient.Hydra();
            yield return CampaignArenaCheck.ArenaWait(()=>fetch.IsCompleted,15);
            var snapshot=fetch.GetAwaiter().GetResult();
            Debug.Log($"HYDRA_RANKING_DISPLAY {Screen.width}x{Screen.height}");
            CampaignPlayerCheck.Require(snapshot.rankings.Length==2 && snapshot.members.Length==2 &&
                snapshot.souls==1 && snapshot.chestStages.SequenceEqual(new[]{1,3,6}),
                "Incorrect service fixture for Hydra rankings");
            var own=snapshot.rankings.Single(r=>r.guildId==snapshot.guildId);
            var peer=snapshot.rankings.Single(r=>r.guildId!=snapshot.guildId);
            var panel=GameObject.Find("HydraRankings/Window").transform;
            var ownRow=panel.GetComponentsInChildren<Text>().Single(t=>t.name=="GuildName" && t.text==own.guildName).transform.parent;
            CampaignPlayerCheck.Require(own.place==1 && peer.place==2 && own.badgeBackground==23 && own.badgeEmblem==9 &&
                ownRow.Find("OwnGuild") && ownRow.Find("RankSouls").GetComponent<Text>().text=="1", "Missing own service standing/badge");
            if(core.checkMode=="hydra-ranking")
            {
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("HydraChestProgress")=="0 / 2" && snapshot.status=="active", "Wrong stage progress");
                string timer=CampaignHydraCheck.HydraLabel("HydraCountdown");
                yield return new WaitForSecondsRealtime(1.4f);
                CampaignPlayerCheck.Require(timer!=CampaignHydraCheck.HydraLabel("HydraCountdown"),"Ranking timer did not advance");
                yield return new WaitForEndOfFrame(); CaptureHydraRanking("hydra-ranking-active.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraLeague4");
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("HydraLeagueName")=="Лига 4","League label did not respond");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraRankingRules");
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("HydraRule0").Contains("уровня"),"Rules missing");
                yield return new WaitForSecondsRealtime(.35f); CaptureHydraRanking("hydra-ranking-rules.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraRankingMembers");
                CampaignPlayerCheck.Require(GameObject.Find("HydraParticipant1") && CampaignHydraCheck.HydraLabel("MemberName").Length>0,"Contribution list is empty");
                yield return new WaitForSecondsRealtime(.35f); CaptureHydraRanking("hydra-ranking-members.png");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraMemberInfo0");
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("PlayerName")=="Ирина" && CampaignHydraCheck.HydraLabel("PlayerRole")=="Глава альянса" &&
                    CampaignHydraCheck.HydraLabel("Souls").EndsWith("1") && CampaignHydraCheck.HydraLabel("Attacks").EndsWith("1"),"Wrong contribution detail");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HydraMemberInfo0"),"Member detail did not return to its list");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraChestDetails");
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("ChestCount").EndsWith("1"),"Chest detail lost souls");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraGuildInfo1");
                yield return CampaignArenaCheck.ArenaWait(()=>CampaignHydraCheck.HydraLabel("RosterCount").Length>0,15);
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("HydraGuildName")==peer.guildName && CampaignHydraCheck.HydraLabel("RosterCount").EndsWith("1"),
                    "Rival details do not match live public directory");
                yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            }
            else
            {
                CampaignPlayerCheck.Require(snapshot.status=="finished","Reopen fixture event still active");
                if(!snapshot.chestClaimed)
                {
                    var ready=GameObject.Find("HydraChestReady").GetComponent<RawImage>();
                    var pose=ready.uvRect;
                    yield return new WaitForSecondsRealtime(.2f);
                    CampaignPlayerCheck.Require(ready.uvRect!=pose,"Claimable chest clip stayed still");
                    yield return new WaitForEndOfFrame(); CaptureHydraRanking("hydra-ranking-earned.png");
                    yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("HydraRankingTake");
                    yield return CampaignArenaCheck.ArenaWait(()=>CampaignHydraCheck.HydraLabel("HydraChestStatus")=="Получено",15);
                }
                CampaignPlayerCheck.Require(CampaignHydraCheck.HydraLabel("HydraChestStatus")=="Получено" && !CampaignPlayerCheck.ButtonNamed("HydraRankingTake") &&
                    core.Saved().hydraChests.Count(c=>c.eventId==snapshot.eventId && c.chestLevel==1)==1,"Repeated or lost ranked chest");
                yield return new WaitForSecondsRealtime(.35f); CaptureHydraRanking("hydra-ranking-claimed.png");
            }
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("HydraRanking");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("HydraRanking") && !GameObject.Find("HydraRankings"),"Closing did not return to the Hydra event");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            yield return CampaignPlayerCheck.AwaitButton("GuildHydra");
            yield return core.CampaignFeatureWindowCheck.PressVisibleWindowButton("Back");
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("CityBuilding6"),"Guild did not return to the city");
        }
    }
}
#endif
