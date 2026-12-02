#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        const string ExpeditionLeaderName="Проводник";
        const string DungeonChallengerName="Следопыт";

        static void RequireDungeonStanding(int rank,string name,int floor,bool mine)
        {
            var row=GameObject.Find("DungeonRank"+rank);
            Require(row,"Missing dungeon ranking row "+rank);
            string Cell(string key) => row.transform.Find(key).GetComponent<Text>().text;
            Require(Cell("Place")==rank.ToString() && Cell("Player")==name && Cell("Floor")==floor.ToString() &&
                Cell("Alliance")=="—" && int.TryParse(Cell("Level"),out var level) && level>=11 &&
                (row.transform.Find("Mine")!=null)==mine,"Incorrect player, floor, alliance or highlight in row "+rank);
        }

        IEnumerator DungeonLeadersScenario()
        {
            bool first=checkMode=="dungeon-leaders-first", fresh=checkMode=="dungeon-leaders-new";
            bool guide=first || checkMode=="dungeon-leaders-compare";
            int expectedRank=guide?1:fresh?0:2;
            string ownName=guide?ExpeditionLeaderName:DungeonChallengerName;
            var profile=Saved();
            Require(profile.DungeonClearedThrough==(guide?10:fresh?0:1),"Wrong profile for "+checkMode);
            yield return DungeonPress("CityBuilding19");
            yield return DungeonPress("DungeonLeaders");
            if (first || fresh)
            {
                yield return AwaitButton("DungeonGuestLogin");
                EnterText("DungeonGuestName",ownName);
                yield return DungeonPress("DungeonGuestLogin");
            }
            yield return ArenaWait(()=>ButtonNamed("DungeonRefreshLeaders") && GameObject.Find("DungeonRank1"),25);
            if (!first && !fresh)
            {
                // Requests are sent by the actual refresh button. The second client's completion may still be in flight.
                float deadline=Time.realtimeSinceStartup+20;
                do
                {
                    yield return DungeonPress("DungeonRefreshLeaders");
                    yield return ArenaWait(()=>ButtonNamed("DungeonRefreshLeaders"),15);
                    if (GameObject.Find("DungeonRank2")) break;
                    yield return new WaitForSecondsRealtime(.25f);
                }
                while(Time.realtimeSinceStartup<deadline);
                RequireDungeonStanding(2,DungeonChallengerName,2,!guide);
                Require(!GameObject.Find("DungeonRank3"),"Unexpected extra or duplicate dungeon participant");
            }
            else Require(!GameObject.Find("DungeonRank2"),"An unplayed profile was ranked or the service was shared");
            RequireDungeonStanding(1,ExpeditionLeaderName,11,guide);
            string Label(string id) => GameObject.Find(id).GetComponent<Text>().text;
            if (expectedRank>0) Require(GameObject.Find("DungeonRank"+expectedRank).transform.Find("Level").GetComponent<Text>().text==profile.teamLevel.ToString(),
                "Wrong displayed level for "+ownName);
            Require(Label("DungeonOwnRank")=="Ваше место · "+(expectedRank==0?"—":expectedRank.ToString()),
                "Wrong personal rank for "+ownName);
            yield return DungeonPress("DungeonFindSelf");
            string status=fresh?"Вы не входите в число лучших игроков.":ownName+" · место "+expectedRank+" · этаж "+(guide?11:2);
            Require(Label("DungeonLeaderStatus")==status,"Find self returned a different standing for "+ownName);
            yield return new WaitForEndOfFrame();
            if (checkMode=="dungeon-leaders-second" || checkMode=="dungeon-leaders-compare") Capture("dungeon-leaders.png");
            Debug.Log("DUNGEON_LEADERS_OK "+checkMode+" "+status);
            yield return DungeonPress("Back");
            yield return AwaitButton("DungeonLeaders");
        }
    }
}
#endif
