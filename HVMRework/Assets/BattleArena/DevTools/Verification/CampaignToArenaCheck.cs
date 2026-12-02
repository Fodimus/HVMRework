#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;

namespace BattleArena.Verification
{
    internal sealed class CampaignToArenaCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignToArenaCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator CampaignToArena()
        {
            Application.runInBackground=true;
            yield return CampaignPlayerCheck.AwaitButton("Arena");
            int first=Enumerable.Range(9,8).FirstOrDefault(id=>!core.Saved().completedStages.Contains(id));
            int losses=0;
            for(int stage=first;stage>0 && stage<=16;stage++)
            {
                CampaignPlayerCheck.Click("Arena");
                yield return null;
                CampaignPlayerCheck.Require((CampaignPlayerCheck.ButtonNamed("ArenaTrain") != null) == (core.Saved().teamLevel >= BattleArena.Arena.Training.ArenaTrainingCatalog.Load().RequiredTeamLevel),
                    "Training gate differs from the team's level at episode "+stage);
                CampaignPlayerCheck.Click("Back");
                yield return null;
                CampaignPlayerCheck.Click("Skills");
                yield return null;
                for(int round=0;round<3;round++)
                    foreach(int id in new[]{1,45,4,2})
                    {
                        CampaignPlayerCheck.Click("SkillHero"+id);
                        yield return null;
                        if(CampaignPlayerCheck.ButtonNamed("Train0")) { CampaignPlayerCheck.Click("Train0"); yield return null; }
                    }
                CampaignPlayerCheck.Click("Back");
                yield return null;
                CampaignPlayerCheck.Click("Inventory");
                yield return null;
                foreach(int id in core.Saved().team)
                {
                    CampaignPlayerCheck.Click("EquipHero"+id);
                    yield return null;
                    if(CampaignPlayerCheck.ButtonNamed("EquipAll"))
                    {
                        CampaignPlayerCheck.Click("EquipAll");
                        yield return null;
                        CampaignPlayerCheck.Click("ConfirmEquipAll");
                        yield return null;
                    }
                    if(CampaignPlayerCheck.ButtonNamed("Promote"))
                    {
                        CampaignPlayerCheck.Click("Promote");
                        yield return null;
                        CampaignPlayerCheck.Click("RankContinue");
                        yield return null;
                    }
                }
                CampaignPlayerCheck.Click("Back");
                yield return null;
                int encounter=losses%2==1?stage-1:stage;
                CampaignPlayerCheck.Click("Stage"+encounter);
                yield return null;
                if (encounter == 2)
                {
                    CampaignPlayerCheck.Click("EpisodeSelectSquad");
                    yield return CampaignPlayerCheck.AwaitButton("StartBattle");
                }
                CampaignPlayerCheck.Click("StartBattle");
                yield return null;
                Time.timeScale=7;
                float deadline=Time.realtimeSinceStartup+90f;
                var team=core.Saved().team;
                while(!CampaignPlayerCheck.ButtonNamed("Campaign") && Time.realtimeSinceStartup<deadline)
                {
                    foreach(int heroId in team)
                        if(CampaignPlayerCheck.ButtonNamed("Ultimate"+heroId)) CampaignPlayerCheck.Click("Ultimate"+heroId);
                    yield return null;
                }
                Time.timeScale=1;
                bool cleared=core.Saved().completedStages.Contains(stage);
                if(!cleared) Debug.Log("CAMPAIGN_ARENA_PATH retry "+stage+" after "+encounter);
                CampaignPlayerCheck.Click("Campaign");
                yield return null;
                while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null; }
                if(!cleared)
                {
                    CampaignPlayerCheck.Require(++losses<=10,"Campaign squad could not clear stage "+stage);
                    stage--;
                }
                else losses=0;
            }
            CampaignPlayerCheck.Click("Arena");
            yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("ArenaTrain"),"Training did not open at the end of stage 16.");
            core.Capture("arena-campaign-entry.png");
        }
    }
}
#endif
