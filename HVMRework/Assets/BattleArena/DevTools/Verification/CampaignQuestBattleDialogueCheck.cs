#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignQuestBattleDialogueCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignQuestBattleDialogueCheck(CampaignPlayerCheck core) => this.core = core;
        internal int StoryStage => core.checkMode.Contains("-raven-") ? 5 : core.checkMode.Contains("-wolf-") ? 9 :
            core.checkMode.Contains("-harpy-") ? 13 : core.checkMode.Contains("-demon-") ? 18 : 3;

        internal bool QuestStoryCheck => core.checkMode.StartsWith("episode-first-map-",StringComparison.Ordinal) &&
            (core.checkMode.Contains("-hunter-") || core.checkMode.Contains("-raven-") || core.checkMode.Contains("-wolf-") ||
             core.checkMode.Contains("-harpy-") || core.checkMode.Contains("-demon-"));

        internal void PrepareQuestBattleStory()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),30, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>
            {
                int stage=StoryStage;
                for(int i=1;i<stage;i++)
                {
                    p.completedStages.Add(i);
                    p.CampaignStageStars.RecordStageStars(i,3);
                }
                p.introductoryBattleWon=true;
                p.sideIntroductionLinesRead=2;
                p.Hero(1).equipment=new[]{102};
                if(stage>=5)
                {
                    p.teamLevel=stage>5 ? 20 : 3;
                    p.teamRewardClaimedThrough=p.teamRewardEarnedThrough=p.teamLevel;
                    p.claimedCampaignQuests.Add(40001);
                    p.heroes.Add(new HeroProgress{unitId=4,stars=1});
                    foreach(var hero in p.heroes) {hero.level=p.teamLevel;if(stage>5) hero.stars=4;}
                    p.SetTeam(new[]{2,45,4,1});
                }
                p.landingMap=LandingMap.Chapter;
            });
        }

        internal IEnumerator QuestBattleDialogueScenario(Func<string,int,Action,IEnumerator> press,Action<string> frame)
        {
            bool resume=core.checkMode.EndsWith("-resume",StringComparison.Ordinal);
            bool replay=core.checkMode.EndsWith("-replay",StringComparison.Ordinal);
            bool automatic=core.checkMode.EndsWith("-auto",StringComparison.Ordinal);
            int stage=StoryStage;
            var (enemyId,enemyName,first,second,prefix)=stage switch
            {
                5 => (4,"Ворон","У меня в глазах двоится? Это же копия Ворона!","Жалкие подделки. Почувствуйте мою силу!","raven"),
                9 => (31,"Оборотень","Эй, вам сюда нельзя! Пошли прочь!",null,"wolf"),
                13 => (37,"Королева гарпий","Мы не желаем зла! Где скрывается Демон?","Этот секрет умрет вместе со мной!","harpy"),
                18 => (524,"Демон","Вперед, герои! Сразим армию тьмы!","Уже слишком поздно! Армия тьмы повсюду! Слуги, атакуйте!","demon"),
                _ => (10,"Охотник за головами","И это вся твоя банда?","Сейчас вам будет немного больно!","hunter")
            };
            string framePrefix=prefix+"-dialogue-";
            int resumePage=second==null ? 0 : 1;
            yield return null;
            var initial=core.Saved();
            string receipt=Path.Combine(core.folder,"hunter-attempt.txt");
            if (resume)
            {
                CampaignPlayerCheck.Require(initial.attempt?.stageId==stage && initial.attempt.questDialogueLinesRead==resumePage &&
                    File.ReadAllText(receipt)==initial.attempt.token+" "+initial.energy,"Wrong recovered campaign attempt.");
            }
            else
            {
                CampaignPlayerCheck.Require(initial.completedStages.Contains(stage-1) && initial.completedStages.Contains(stage)==replay,
                    "Requires the previous stage complete and the correct task status.");
                // A real profile can cold-start on the preceding quest or level receipt.
                // Claim it through its visible control before looking for the next stage.
                float entryTimeout=Time.realtimeSinceStartup+20;
                while (!CampaignPlayerCheck.ButtonNamed("Stage"+stage) && Time.realtimeSinceStartup<entryTimeout)
                {
                    string reward=CampaignPlayerCheck.ButtonNamed("ClaimQuest40001") ? "ClaimQuest40001" :
                        CampaignPlayerCheck.ButtonNamed("AcceptTeamReward") ? "AcceptTeamReward" : null;
                    if (reward!=null)
                    {
                        RevealInParentScroll((RectTransform)CampaignPlayerCheck.ButtonNamed(reward).transform);
                        yield return null;
                        yield return press(reward,0,null);
                    }
                    else if (CampaignPlayerCheck.ButtonNamed("WorldChapter1")) yield return press("WorldChapter1",0,null);
                    else if (CampaignPlayerCheck.ButtonNamed("CityBuilding1")) yield return press("CityBuilding1",0,null);
                    yield return null;
                }
                var stageButton=CampaignPlayerCheck.ButtonNamed("Stage"+stage);
                CampaignPlayerCheck.Require(stageButton,"Could not reach stage "+stage+". "+QuestScreenDescription());
                // A restored map can focus the next objective above or below the replay.
                RevealInParentScroll((RectTransform)stageButton.transform);
                yield return null;
                if(!replay)
                {
                    frame("stage"+stage+"-task");
                    yield return new WaitForEndOfFrame();
                    yield return press("InspectStageBoss"+stage,0,null);
                    yield return new WaitForSecondsRealtime(.35f);
                    CampaignPlayerCheck.Require(GameObject.Find("EnemyName")?.GetComponent<Text>().text==enemyName,
                        "The active campaign task has the wrong boss marker");
                    frame("stage"+stage+"-boss-hint");
                    yield return new WaitForEndOfFrame();
                    yield return press("DismissTooltip",0,null);
                }
                else CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("InspectStageBoss"+stage),"A completed story task still owns the marker");
                yield return press("Stage"+stage,0,null);
                yield return CampaignPlayerCheck.AwaitButton("EpisodeSelectSquad");
                var card=CampaignPlayerCheck.ButtonNamed("EpisodeSelectSquad")?.transform.parent;
                CampaignPlayerCheck.Require(card && card.GetComponentsInChildren<RawImage>().Any(image=>image.name=="Portrait"+enemyId) &&
                    card.GetComponentsInChildren<Text>().Any(label=>label.name=="Difficulty" && label.text=="Норма"),
                    "The campaign card did not show the correct party or difficulty.");
                frame("stage"+stage+"-card");
                yield return null;
                yield return press("InspectEnemy"+enemyId,0,null);
                yield return new WaitForSecondsRealtime(.35f);
                CampaignPlayerCheck.Require(GameObject.Find("EnemyName")?.GetComponent<Text>().text==enemyName,"Incorrect mission enemy tooltip");
                yield return press("DismissTooltip",0,null);
                yield return press("EpisodeSelectSquad",0,null);
                yield return CampaignPlayerCheck.AwaitButton("StartBattle"); yield return press("StartBattle",0,null);
            }
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(battle!=null,"Stage "+stage+" did not start. "+QuestScreenDescription());
            int[] team=initial.team;
            IEnumerator FightUntil(bool stopAtDialogue)
            {
                Time.timeScale=6;
                float deadline=Time.realtimeSinceStartup+100;
                while (battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    if (CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"))
                    {
                        CampaignPlayerCheck.Require(stopAtDialogue,"The hunter conversation repeated after the task was completed.");
                        break;
                    }
                    foreach (int id in team) if (CampaignPlayerCheck.ButtonNamed("Ultimate"+id)) CampaignPlayerCheck.Click("Ultimate"+id);
                    yield return null;
                }
                Time.timeScale=1;
            }
            yield return FightUntil(!replay);
            if (replay)
            {
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && battle.WaveNumber==3,"The completed-stage replay did not finish.");
                yield return CampaignArenaCheck.ArenaWait(()=>!CampaignProgress.Pending(core.Saved()),8);
                CampaignPlayerCheck.Require(!CampaignProgress.Pending(core.Saved()),"Replay closed before its victory was saved.");
                yield break;
            }

            long tick=battle.ArenaBattle.CurrentTick;
            float? clock=battle.RemainingSeconds;
            var combatants=battle.Heroes.Concat(battle.Enemies).ToArray();
            var hp=combatants.Select(f=>f.Health).ToArray();
            bool Paused() => battle.ArenaBattle.CurrentTick==tick && battle.RemainingSeconds==clock
                && combatants.Select(f=>f.Health).SequenceEqual(hp);
            void Page(int page)
            {
                var panel=GameObject.Find("EpisodeDialogue");
                CampaignPlayerCheck.Require(battle.WaveNumber==3 && panel && !GameObject.Find("Ultimates") && Paused(),"Quest scene did not pause.");
                bool allySpeaks=page==0 && second!=null;
                var texts=panel.GetComponentsInChildren<Text>();
                CampaignPlayerCheck.Require(texts.Single(t=>t.name=="Line").text==(page==0 ? first : second)
                    && texts.Single(t=>t.name=="Speaker").text==(allySpeaks ? "Гром" : enemyName),
                    "The wrong fighter or text was displayed.");
                var faces=panel.GetComponentsInChildren<RawImage>();
                int allyId=stage==9 ? battle.Heroes.First(f=>f.IsAlive).UnitId : 1;
                CampaignPlayerCheck.Require(faces.Single(t=>t.name=="Speaker"+allyId).texture &&
                    faces.Single(t=>t.name=="Speaker"+enemyId).texture.name=="Speaker"+enemyId+"Loop","Wrong conversation portraits.");
                var side=allySpeaks?battle.Heroes:battle.Enemies;
                int slot=side.ToList().FindIndex(f=>f.UnitId==(allySpeaks?1:enemyId));
                var bubble=GameObject.Find("SpeechBubble");
                CampaignPlayerCheck.Require(bubble && bubble.transform.IsChildOf(GameObject.Find((allySpeaks?"AllyStatus":"EnemyStatus")+slot).transform)
                    && core.Saved().attempt.questDialogueLinesRead==page,"Wrong highlighted fighter or persisted dialogue page.");
            }
            if (!resume)
            {
                Page(0);
                frame(framePrefix+(second==null?"opponent":"thunder"));
                var face=GameObject.Find("Speaker"+enemyId).GetComponent<RawImage>();
                var uv=face.uvRect;
                yield return new WaitForSecondsRealtime(.25f);
                CampaignPlayerCheck.Require(uv!=face.uvRect && Paused(),"The portrait must animate while combat is paused.");
                if (automatic)
                {
                    yield return new WaitForSecondsRealtime(4f);
                    Page(0);
                    yield return new WaitForSecondsRealtime(1.1f);
                    if(second!=null) Page(1);
                }
                else
                {
                    if(second!=null) yield return press("EpisodeDialogNext",0,()=>Page(1));
                    Page(resumePage);
                    frame(framePrefix+"opponent");
                    var saved=core.Saved();
                    File.WriteAllText(receipt,saved.attempt.token+" "+saved.energy);
                    yield return new WaitForSecondsRealtime(.25f);
                    yield break;
                }
            }
            if(second!=null || resume)
            {
                Page(resumePage);
                frame(framePrefix+"opponent");
                yield return new WaitForSecondsRealtime(.25f);
                if (automatic)
                {
                    yield return new WaitForSecondsRealtime(3.5f); Page(1);
                    yield return new WaitForSecondsRealtime(1.7f);
                }
                else yield return press("EpisodeDialogNext",0,()=>CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext"),"Final campaign reply did not close."));
            }
            CampaignPlayerCheck.Require(!CampaignPlayerCheck.ButtonNamed("EpisodeDialogNext") && GameObject.Find("Ultimates") &&
                core.Saved().attempt.questDialogueLinesRead==(second==null ? 1 : 2),"Dialogue did not release battle controls.");
            yield return FightUntil(false);
            yield return CampaignArenaCheck.ArenaWait(()=>core.Saved().completedStages.Contains(stage),8);
            CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(stage),"The actual stage victory was not settled.");
        }

        internal 
        static void RevealInParentScroll(RectTransform target)
        {
            var scroll=target.GetComponentInParent<ScrollRect>();
            if (!scroll || !scroll.vertical || !scroll.viewport || !scroll.content) return;
            Canvas.ForceUpdateCanvases();
            float overflow=scroll.content.rect.height-scroll.viewport.rect.height;
            if (overflow<=0) return;
            var center=scroll.content.InverseTransformPoint(target.TransformPoint(target.rect.center));
            float distance=scroll.content.rect.yMax-center.y-scroll.viewport.rect.height/2;
            scroll.verticalNormalizedPosition=1f-Mathf.Clamp01(distance/overflow);
            Canvas.ForceUpdateCanvases();
        }

        internal 
        static string QuestScreenDescription()
        {
            var canvas=global::UnityEngine.Object.FindObjectsByType<Canvas>(FindObjectsSortMode.None).FirstOrDefault(c=>c.isRootCanvas);
            string screens=canvas ? string.Join(",",canvas.transform.Cast<Transform>()
                .Where(t=>t.gameObject.activeInHierarchy).Select(t=>t.name)) : "no active Canvas";
            string buttons=string.Join(",",global::UnityEngine.Object.FindObjectsByType<Button>(FindObjectsSortMode.None)
                .Where(b=>b.isActiveAndEnabled && b.IsInteractable()).Select(b=>b.name).Distinct().OrderBy(n=>n).Take(35));
            return "Canvas: "+screens+". Active buttons: "+buttons;
        }
    }
}
#endif
