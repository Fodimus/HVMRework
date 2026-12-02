#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator CampaignToArena()
        {
            Application.runInBackground=true;
            yield return AwaitButton("Arena");
            int first=Enumerable.Range(9,8).FirstOrDefault(id=>!Saved().completedStages.Contains(id));
            int losses=0;
            for(int stage=first;stage>0 && stage<=16;stage++)
            {
                Click("Arena");
                yield return null;
                Require((ButtonNamed("ArenaTrain") != null) == (Saved().teamLevel >= BattleArena.Arena.Training.ArenaTrainingCatalog.Load().RequiredTeamLevel),
                    "Training gate differs from the team's level at episode "+stage);
                Click("Back");
                yield return null;
                Click("Skills");
                yield return null;
                for(int round=0;round<3;round++)
                    foreach(int id in new[]{1,45,4,2})
                    {
                        Click("SkillHero"+id);
                        yield return null;
                        if(ButtonNamed("Train0")) { Click("Train0"); yield return null; }
                    }
                Click("Back");
                yield return null;
                Click("Inventory");
                yield return null;
                foreach(int id in Saved().team)
                {
                    Click("EquipHero"+id);
                    yield return null;
                    if(ButtonNamed("EquipAll"))
                    {
                        Click("EquipAll");
                        yield return null;
                        Click("ConfirmEquipAll");
                        yield return null;
                    }
                    if(ButtonNamed("Promote"))
                    {
                        Click("Promote");
                        yield return null;
                        Click("RankContinue");
                        yield return null;
                    }
                }
                Click("Back");
                yield return null;
                int encounter=losses%2==1?stage-1:stage;
                Click("Stage"+encounter);
                yield return null;
                if (encounter == 2)
                {
                    Click("EpisodeSelectSquad");
                    yield return AwaitButton("StartBattle");
                }
                Click("StartBattle");
                yield return null;
                Time.timeScale=7;
                float deadline=Time.realtimeSinceStartup+90f;
                var team=Saved().team;
                while(!ButtonNamed("Campaign") && Time.realtimeSinceStartup<deadline)
                {
                    foreach(int heroId in team)
                        if(ButtonNamed("Ultimate"+heroId)) Click("Ultimate"+heroId);
                    yield return null;
                }
                Time.timeScale=1;
                bool cleared=Saved().completedStages.Contains(stage);
                if(!cleared) Debug.Log("CAMPAIGN_ARENA_PATH retry "+stage+" after "+encounter);
                Click("Campaign");
                yield return null;
                while(ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
                if(!cleared)
                {
                    Require(++losses<=10,"Campaign squad could not clear stage "+stage);
                    stage--;
                }
                else losses=0;
            }
            Click("Arena");
            yield return null;
            Require(ButtonNamed("ArenaTrain"),"Training did not open at the end of stage 16.");
            Capture("arena-campaign-entry.png");
        }
    }
}
#endif
