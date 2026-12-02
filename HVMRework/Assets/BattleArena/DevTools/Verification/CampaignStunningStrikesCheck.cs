#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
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
    internal sealed class CampaignStunningStrikesCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignStunningStrikesCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareStunningStrikesCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var catalog=CampaignCatalog.Load();
            ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(catalog,70, BattleArena.Infrastructure.ProfileStores.Now)).Change(p=>{
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=30;
                p.introductoryBattleWon=true;
                p.completedStages=Enumerable.Range(1,13).ToList();
                p.heroes=new List<HeroProgress>();
                foreach(int id in new[]{50,56,45})
                {
                    var hero=new HeroProgress{unitId=id,level=30,rank=id==56?4:2,stars=1};
                    if(id!=45) hero.trainedSkills=new List<LearnedSkill>{new LearnedSkill{skillId=id==50?502:563,level=30}};
                    p.heroes.Add(hero);
                }
                p.SetTeam(new[]{50,56,45});
                p.landingMap=LandingMap.Chapter;
                p.mapChapter=p.mapDifficulty=1;
            });
            var progress=ProfileStores.OpenProgress(catalog,core.folder);
            progress.CampaignQuestProgress.ClaimCampaignQuest(40001);
            progress.HeroRecruitment.PurchaseHero(4,0);
        }

        internal IEnumerator StunningStrikesScenario()
        {
            Debug.Log("STUNNING_ARENA "+CombatStunningStrikesCheck.Run());
            yield return CampaignPlayerCheck.AwaitButton("Stage14"); CampaignPlayerCheck.Click("Stage14");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(battle!=null && core.Saved().attempt?.stageId==14,"Missing ordinary campaign stage 14.");
            var rows=new List<string>{"tick\twave\tevent\tskill\tactor\ttarget\tslot\ttargetLevel\thpBefore\thpAfter\tamount\tx\ty\tstunRemaining"};
            int stunned=0,pushed=0;
            bool seenStun=false,seenPush=false;
            long lastArea=-1;
            var areaSeen=new HashSet<BattleFighter>();
            BattleFighter moving=null;
            float moveX=0,moveY=0;
            void Observe(BattleEvent e)
            {
                if(e.Actor==null || e.Actor.IsEnemy || e.Target==null || (e.SkillId!=502 && e.SkillId!=563)) return;
                var t=e.Target;
                if(e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.Stun && e.Kind!=BattleEventKind.Knockback) return;
                float before=t.Health+(e.Kind==BattleEventKind.Damage?e.Amount:0);
                rows.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Actor.UnitId}\t{t.UnitId}\t{t.Slot}\t{t.Level}\t{before}\t{t.Health}\t{e.Amount}\t{t.PositionX}\t{t.PositionY}\t{t.StunRemaining}"));
                if(e.SkillId==502 && e.Kind==BattleEventKind.Stun)
                {
                    CampaignPlayerCheck.Require(e.Amount==1 && t.Level<=30 && t.StunRemaining>=1,"Wrong campaign stun.");
                    if(lastArea!=battle.ArenaBattle.CurrentTick) areaSeen.Clear();
                    lastArea=battle.ArenaBattle.CurrentTick; areaSeen.Add(t); stunned++;
                }
                if(e.SkillId==563 && e.Kind==BattleEventKind.Knockback)
                {
                    CampaignPlayerCheck.Require(e.Amount==52 && t.IsAlive,"Wrong campaign displacement.");
                    moving=t; moveX=t.PositionX; moveY=t.PositionY; pushed++;
                }
            }
            battle.EventRaised+=Observe;
            float previousSpeed=Time.timeScale;
            try
            {
                Time.timeScale=.7f;
                float deadline=Time.realtimeSinceStartup+170;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if(!seenStun && areaSeen.Count>=2 && battle.ArenaBattle.CurrentTick-lastArea<15 && areaSeen.Any(t=>t.StunRemaining>.4f))
                    {
                        int marked=0;
                        for(int i=0;i<battle.Enemies.Count;i++)
                        {
                            if(!areaSeen.Contains(battle.Enemies[i]) || battle.Enemies[i].StunRemaining<=0) continue;
                            var plate=GameObject.Find("EnemyStatus"+i);
                            if(plate && plate.GetComponentsInChildren<Text>().Any(t=>t.name=="StunStatus" &&
                                t.enabled && t.text=="Оглушение")) marked++;
                        }
                        if(marked>=2) {core.Capture("stunning-502-circle.png"); seenStun=true;}
                    }
                    if(!seenPush && moving!=null && moving.KnockbackLift>.2f &&
                        Vector2.Distance(new Vector2(moveX,moveY),new Vector2(moving.PositionX,moving.PositionY))>2)
                    {
                        core.Capture("stunning-563-push.png"); seenPush=true;
                    }
                    if(seenStun && seenPush) Time.timeScale=3;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(seenStun && seenPush && battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(14),
                    "Missing on-screen stun, push or saved campaign victory.");
                core.Capture("stunning-14-victory.png");
                Debug.Log($"STUNNING_CAMPAIGN tick={battle.ArenaBattle.CurrentTick} stuns502={stunned} pushes563={pushed}");
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=previousSpeed;
                File.WriteAllLines(Path.Combine(core.folder,"stunning-14.tsv"),rows);
            }
        }
    }
}
#endif
