#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    internal sealed class CampaignChapterCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignChapterCheck(CampaignPlayerCheck core) => this.core = core;
        internal IEnumerator PrepareChapterTeam()
        {
            int[] team=core.Saved().team;
            CampaignPlayerCheck.Click("Equipment");
            yield return null;
            foreach(int id in team)
            {
                CampaignPlayerCheck.Click("EquipHero"+id);
                yield return null;
                if(CampaignPlayerCheck.ButtonNamed("EquipAll"))
                {
                    CampaignPlayerCheck.Click("EquipAll"); yield return null;
                    CampaignPlayerCheck.Click("ConfirmEquipAll"); yield return null;
                }
                if(CampaignPlayerCheck.ButtonNamed("Promote"))
                {
                    CampaignPlayerCheck.Click("Promote"); yield return null;
                    CampaignPlayerCheck.Click("RankContinue"); yield return null;
                }
            }
            CampaignPlayerCheck.Click("Back"); yield return null;
            CampaignPlayerCheck.Click("Skills"); yield return null;
            foreach(int id in team)
            {
                CampaignPlayerCheck.Click("SkillHero"+id);
                yield return null;
                foreach(int slot in new[]{0,1,2})
                    while(CampaignPlayerCheck.ButtonNamed("Train"+slot))
                    {
                        CampaignPlayerCheck.Click("Train"+slot);
                        yield return null;
                    }
            }
            CampaignPlayerCheck.Click("Back"); yield return null;
        }

        internal IEnumerator PlayChapterStage(int id)
        {
            CampaignPlayerCheck.Click("Stage"+id);
            yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
            if(id==18)
            {
                CampaignPlayerCheck.Require(GameObject.Find("Portrait524") && GameObject.Find("Boss"),"Missing Demon at the end of chapter one.");
                core.Capture("chapter-one-demon.png");
            }
            CampaignPlayerCheck.Click("EpisodeSelectSquad"); yield return CampaignPlayerCheck.AwaitButton("StartBattle");
            if(id==18)
            {
                if(core.Saved().team.SequenceEqual(new[]{1,45,2,4}))
                    foreach(int hero in new[]{45,4,45,4})
                    {
                        CampaignPlayerCheck.Click("Hero"+hero);
                        yield return null;
                    }
            }
            CampaignPlayerCheck.Click("StartBattle");
            yield return null;
            CampaignPlayerCheck.Require(GameObject.Find("Enemy0")?.transform.Find("Actor/AnimatedFigure"),"Opponent missing its battle figure.");
            if(id==19) core.Capture("chapter-two-battle.png");
            var team=core.Saved().team;
            Time.timeScale=6;
            float deadline=Time.realtimeSinceStartup+75;
            while(!CampaignPlayerCheck.ButtonNamed("Next") && !CampaignPlayerCheck.ButtonNamed("Retry") && Time.realtimeSinceStartup<deadline)
            {
                if(CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext")) CampaignPlayerCheck.Click("EpisodeDialogNext");
                var session=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
                bool finalWave=id!=18 || session?.WaveNumber==3;
                foreach(int unit in team)
                    if((unit!=2 || finalWave) && CampaignPlayerCheck.ButtonNamed("Ultimate"+unit)) CampaignPlayerCheck.Click("Ultimate"+unit);
                yield return null;
            }
            Time.timeScale=1;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Next") || CampaignPlayerCheck.ButtonNamed("Retry"),"The fight did not conclude on stage "+id);
            CampaignPlayerCheck.Click("Close");
            yield return null;
            while(CampaignPlayerCheck.ButtonNamed("AcceptTeamReward")) { core.CampaignQuestPlayerCheck.AcceptEarnedTeamReward(); yield return null; }
        }

        internal IEnumerator ChapterRestoreScenario()
        {
            Application.runInBackground=true;
            yield return CampaignPlayerCheck.AwaitButton("Inventory");
            var saved=core.Saved();
            CampaignPlayerCheck.Require(Enumerable.Range(1,18).All(id=>saved.completedStages.Contains(id)) &&
                saved.completedStages.Contains(1001),"Chapter one or its hard-mode result did not survive a new Player process.");
            CampaignPlayerCheck.Click("Difficulty2"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage1001"),"The saved hard campaign is unavailable.");
            CampaignPlayerCheck.Click("Difficulty1"); yield return null;
            CampaignPlayerCheck.Click("NextChapter"); yield return null;
            CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage19"),"The new chapter is unavailable after reloading.");
            var fight=PlayChapterStage(19);
            while(fight.MoveNext()) yield return fight.Current;
            saved=core.Saved();
            CampaignPlayerCheck.Require(!BattleArena.Progression.CampaignProgress.Pending(saved) && CampaignPlayerCheck.ButtonNamed("Stage19") &&
                (CampaignPlayerCheck.ButtonNamed("Stage20")!=null)==saved.completedStages.Contains(19),
                "The next-stage access or saved result differs from the completed battle.");
        }

        internal IEnumerator ChapterClearScenario()
        {
            Application.runInBackground=true;
            yield return CampaignPlayerCheck.AwaitButton("Inventory");
            var initial=core.Saved();
            CampaignPlayerCheck.Require(initial.completedStages.Contains(16),"Chapter playthrough requires the genuine stage 16 save.");
            foreach(int id in new[]{17,18,1001,19})
            {
                if(id==1001)
                {
                    CampaignPlayerCheck.Click("Difficulty2");
                    yield return null;
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage1001"),"Hard difficulty did not open after chapter one.");
                }
                if(id==19)
                {
                    CampaignPlayerCheck.Click("Difficulty1");
                    yield return null;
                    CampaignPlayerCheck.Click("NextChapter");
                    yield return null;
                    CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage19"),"Chapter two did not open.");
                    core.Capture("chapter-two-entry.png");
                }
                if(core.Saved().completedStages.Contains(id)) continue;
                for(int attempt=0;attempt<4 && !core.Saved().completedStages.Contains(id);attempt++)
                {
                    var prepare=PrepareChapterTeam();
                    while(prepare.MoveNext()) yield return prepare.Current;
                    if(id==18 && attempt>0)
                    {
                        var replay=PlayChapterStage(17);
                        while(replay.MoveNext()) yield return replay.Current;
                    }
                    var fight=PlayChapterStage(id);
                    while(fight.MoveNext()) yield return fight.Current;
                }
                CampaignPlayerCheck.Require(core.Saved().completedStages.Contains(id),"The squad lost stage "+id);
                CampaignPlayerCheck.Require(CampaignPlayerCheck.ButtonNamed("Stage"+id),"Campaign map lost the selected chapter or difficulty.");
            }
            CampaignPlayerCheck.Require(new[]{17,18,1001,19}.All(id=>core.Saved().completedStages.Contains(id)),"Missing chapter/progression result.");
        }
    }
}
#endif
