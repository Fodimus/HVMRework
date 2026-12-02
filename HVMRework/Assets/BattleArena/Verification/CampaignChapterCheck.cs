#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System.Collections;
using System.Linq;
using UnityEngine;
using UnityEngine.UI;

namespace BattleArena.Verification
{
    public sealed partial class CampaignPlayerCheck
    {
        IEnumerator PrepareChapterTeam()
        {
            int[] team=Saved().team;
            Click("Equipment");
            yield return null;
            foreach(int id in team)
            {
                Click("EquipHero"+id);
                yield return null;
                if(ButtonNamed("EquipAll"))
                {
                    Click("EquipAll"); yield return null;
                    Click("ConfirmEquipAll"); yield return null;
                }
                if(ButtonNamed("Promote"))
                {
                    Click("Promote"); yield return null;
                    Click("RankContinue"); yield return null;
                }
            }
            Click("Back"); yield return null;
            Click("Skills"); yield return null;
            foreach(int id in team)
            {
                Click("SkillHero"+id);
                yield return null;
                foreach(int slot in new[]{0,1,2})
                    while(ButtonNamed("Train"+slot))
                    {
                        Click("Train"+slot);
                        yield return null;
                    }
            }
            Click("Back"); yield return null;
        }

        IEnumerator PlayChapterStage(int id)
        {
            Click("Stage"+id);
            yield return AwaitButton("EpisodeSelectSquad");
            if(id==18)
            {
                Require(GameObject.Find("Portrait524") && GameObject.Find("Boss"),"Missing Demon at the end of chapter one.");
                Capture("chapter-one-demon.png");
            }
            Click("EpisodeSelectSquad"); yield return AwaitButton("StartBattle");
            if(id==18)
            {
                if(Saved().team.SequenceEqual(new[]{1,45,2,4}))
                    foreach(int hero in new[]{45,4,45,4})
                    {
                        Click("Hero"+hero);
                        yield return null;
                    }
            }
            Click("StartBattle");
            yield return null;
            Require(GameObject.Find("Enemy0")?.transform.Find("Actor/AnimatedFigure"),"Opponent missing its battle figure.");
            if(id==19) Capture("chapter-two-battle.png");
            var team=Saved().team;
            Time.timeScale=6;
            float deadline=Time.realtimeSinceStartup+75;
            while(!ButtonNamed("Next") && !ButtonNamed("Retry") && Time.realtimeSinceStartup<deadline)
            {
                if(ButtonNamed("EpisodeDialogNext")) Click("EpisodeDialogNext");
                var session=FindFirstObjectByType<CampaignGame>().CampaignCombatEnergyCheck.CombatCheckBattle;
                bool finalWave=id!=18 || session?.WaveNumber==3;
                foreach(int unit in team)
                    if((unit!=2 || finalWave) && ButtonNamed("Ultimate"+unit)) Click("Ultimate"+unit);
                yield return null;
            }
            Time.timeScale=1;
            Require(ButtonNamed("Next") || ButtonNamed("Retry"),"The fight did not conclude on stage "+id);
            Click("Close");
            yield return null;
            while(ButtonNamed("AcceptTeamReward")) { AcceptEarnedTeamReward(); yield return null; }
        }

        IEnumerator ChapterRestoreScenario()
        {
            Application.runInBackground=true;
            yield return AwaitButton("Inventory");
            var saved=Saved();
            Require(Enumerable.Range(1,18).All(id=>saved.completedStages.Contains(id)) &&
                saved.completedStages.Contains(1001),"Chapter one or its hard-mode result did not survive a new Player process.");
            Click("Difficulty2"); yield return null;
            Require(ButtonNamed("Stage1001"),"The saved hard campaign is unavailable.");
            Click("Difficulty1"); yield return null;
            Click("NextChapter"); yield return null;
            Require(ButtonNamed("Stage19"),"The new chapter is unavailable after reloading.");
            var fight=PlayChapterStage(19);
            while(fight.MoveNext()) yield return fight.Current;
            saved=Saved();
            Require(!BattleArena.Progression.CampaignProgress.Pending(saved) && ButtonNamed("Stage19") &&
                (ButtonNamed("Stage20")!=null)==saved.completedStages.Contains(19),
                "The next-stage access or saved result differs from the completed battle.");
        }

        IEnumerator ChapterClearScenario()
        {
            Application.runInBackground=true;
            yield return AwaitButton("Inventory");
            var initial=Saved();
            Require(initial.completedStages.Contains(16),"Chapter playthrough requires the genuine stage 16 save.");
            foreach(int id in new[]{17,18,1001,19})
            {
                if(id==1001)
                {
                    Click("Difficulty2");
                    yield return null;
                    Require(ButtonNamed("Stage1001"),"Hard difficulty did not open after chapter one.");
                }
                if(id==19)
                {
                    Click("Difficulty1");
                    yield return null;
                    Click("NextChapter");
                    yield return null;
                    Require(ButtonNamed("Stage19"),"Chapter two did not open.");
                    Capture("chapter-two-entry.png");
                }
                if(Saved().completedStages.Contains(id)) continue;
                for(int attempt=0;attempt<4 && !Saved().completedStages.Contains(id);attempt++)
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
                Require(Saved().completedStages.Contains(id),"The squad lost stage "+id);
                Require(ButtonNamed("Stage"+id),"Campaign map lost the selected chapter or difficulty.");
            }
            Require(new[]{17,18,1001,19}.All(id=>Saved().completedStages.Contains(id)),"Missing chapter/progression result.");
        }
    }
}
#endif
