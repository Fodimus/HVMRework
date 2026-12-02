#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignDungeonLeadersCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDungeonLeadersCheck(CampaignPlayerCheck core) => this.core = core;

        internal 
        static void RequireDungeonStanding(int rank,string name,int floor,bool mine)
        {
            var row=GameObject.Find("DungeonRank"+rank);
            CampaignPlayerCheck.Require(row,"Missing dungeon ranking row "+rank);
            string Cell(string key) => row.transform.Find(key).GetComponent<Text>().text;
            CampaignPlayerCheck.Require(Cell("Place")==rank.ToString() && Cell("Player")==name && Cell("Floor")==floor.ToString() &&
                Cell("Alliance")=="—" && int.TryParse(Cell("Level"),out var level) && level>=11 &&
                (row.transform.Find("Mine")!=null)==mine,"Incorrect player, floor, alliance or highlight in row "+rank);
        }

        internal IEnumerator DungeonLeadersScenario()
        {
            bool first=core.checkMode=="dungeon-leaders-first", fresh=core.checkMode=="dungeon-leaders-new";
            bool guide=first || core.checkMode=="dungeon-leaders-compare";
            int expectedRank=guide?1:fresh?0:2;
            string ownName=guide?CampaignPlayerCheck.ExpeditionLeaderName:CampaignPlayerCheck.DungeonChallengerName;
            var profile=core.Saved();
            CampaignPlayerCheck.Require(profile.DungeonProgressComponent.DungeonClearedThrough==(guide?10:fresh?0:1),"Wrong profile for "+core.checkMode);
            yield return core.CampaignDungeonCheck.DungeonPress("CityBuilding19");
            yield return core.CampaignDungeonCheck.DungeonPress("DungeonLeaders");
            if (first || fresh)
            {
                yield return CampaignPlayerCheck.AwaitButton("DungeonGuestLogin");
                CampaignPlayerCheck.EnterText("DungeonGuestName",ownName);
                yield return core.CampaignDungeonCheck.DungeonPress("DungeonGuestLogin");
            }
            yield return CampaignArenaCheck.ArenaWait(()=>CampaignPlayerCheck.ButtonNamed("DungeonRefreshLeaders") && GameObject.Find("DungeonRank1"),25);
            if (!first && !fresh)
            {
                // Requests are sent by the actual refresh button. The second client's completion may still be in flight.
                float deadline=Time.realtimeSinceStartup+20;
                do
                {
                    yield return core.CampaignDungeonCheck.DungeonPress("DungeonRefreshLeaders");
                    yield return CampaignArenaCheck.ArenaWait(()=>CampaignPlayerCheck.ButtonNamed("DungeonRefreshLeaders"),15);
                    if (GameObject.Find("DungeonRank2")) break;
                    yield return new WaitForSecondsRealtime(.25f);
                }
                while(Time.realtimeSinceStartup<deadline);
                RequireDungeonStanding(2,CampaignPlayerCheck.DungeonChallengerName,2,!guide);
                CampaignPlayerCheck.Require(!GameObject.Find("DungeonRank3"),"Unexpected extra or duplicate dungeon participant");
            }
            else CampaignPlayerCheck.Require(!GameObject.Find("DungeonRank2"),"An unplayed profile was ranked or the service was shared");
            RequireDungeonStanding(1,CampaignPlayerCheck.ExpeditionLeaderName,11,guide);
            string Label(string id) => GameObject.Find(id).GetComponent<Text>().text;
            if (expectedRank>0) CampaignPlayerCheck.Require(GameObject.Find("DungeonRank"+expectedRank).transform.Find("Level").GetComponent<Text>().text==profile.teamLevel.ToString(),
                "Wrong displayed level for "+ownName);
            CampaignPlayerCheck.Require(Label("DungeonOwnRank")=="Ваше место · "+(expectedRank==0?"—":expectedRank.ToString()),
                "Wrong personal rank for "+ownName);
            yield return core.CampaignDungeonCheck.DungeonPress("DungeonFindSelf");
            string status=fresh?"Вы не входите в число лучших игроков.":ownName+" · место "+expectedRank+" · этаж "+(guide?11:2);
            CampaignPlayerCheck.Require(Label("DungeonLeaderStatus")==status,"Find self returned a different standing for "+ownName);
            yield return new WaitForEndOfFrame();
            if (core.checkMode=="dungeon-leaders-second" || core.checkMode=="dungeon-leaders-compare") core.Capture("dungeon-leaders.png");
            Debug.Log("DUNGEON_LEADERS_OK "+core.checkMode+" "+status);
            yield return core.CampaignDungeonCheck.DungeonPress("Back");
            yield return CampaignPlayerCheck.AwaitButton("DungeonLeaders");
        }
    }
}
#endif
