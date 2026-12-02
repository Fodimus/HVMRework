#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignKnockbackCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignKnockbackCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareKnockbackCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException("Missing knockback fixture.")).Change(p=>
            {
                void AddFighter(int id,int level,int stars) => p.heroes.Add(new HeroProgress
                {
                    unitId=id, level=level, rank=2, stars=stars,
                    trainedSkills=new List<LearnedSkill>{new LearnedSkill {skillId=id*10+2,level=5}}
                });
                AddFighter(34,26,1);
                // Survive until wave three so a living target can display the full second kind of arc.
                AddFighter(663,42,3);
                for (int id=39;id<55;id++) p.completedStages.Add(id);
                p.SetTeam(new[] {34,663,687,8});
            });
        }

        internal IEnumerator RunKnockbackCheck()
        {
            Application.runInBackground=true;
            CombatKnockbackCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            for(int page=0;page<24 && !CampaignPlayerCheck.ButtonNamed("Stage55") && CampaignPlayerCheck.ButtonNamed("NextChapter");page++)
            { CampaignPlayerCheck.Click("NextChapter"); yield return null; }
            yield return CampaignPlayerCheck.AwaitButton("Stage55"); CampaignPlayerCheck.Click("Stage55");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            var b=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(b!=null && core.Saved().attempt?.stageId==55, "Missing stage 55 encounter");
            var rows = new List<string>{"tick\twave\tskill\tevent\ttarget\tslot\tx\ty\tvalue"};
            var last=new Dictionary<BattleFighter,(int skill,float x,float y)>();
            var screenHits=new HashSet<int>();
            void Observe(BattleEvent e)
            {
                if(e.Actor==null || e.Actor.IsEnemy || (e.SkillId!=342 && e.SkillId!=6632)) return;
                if(e.Kind!=BattleEventKind.Knockback && e.Kind!=BattleEventKind.Damage) return;
                if(e.Kind==BattleEventKind.Knockback) last[e.Target]=(e.SkillId,e.Target.PositionX,e.Target.PositionY);
                rows.Add(FormattableString.Invariant($"{b.ArenaBattle.CurrentTick}\t{b.WaveNumber}\t{e.SkillId}\t{e.Kind}\t{e.Target.UnitId}\t{e.Target.Slot}\t{e.Target.PositionX}\t{e.Target.PositionY}\t{e.Amount}"));
            }
            b.EventRaised+=Observe;
            float prev=Time.timeScale;
            try
            {
                Time.timeScale=.7f;
                float end=Time.realtimeSinceStartup+140;
                while(b.Status==BattleStatus.Running && Time.realtimeSinceStartup<end)
                {
                    yield return new WaitForEndOfFrame();
                    for(int i=0;i<b.Enemies.Count;i++)
                    {
                        var f=b.Enemies[i];
                        if(f.KnockbackLift<.20f || !last.TryGetValue(f,out var contact) || screenHits.Contains(contact.skill)) continue;
                        var r=GameObject.Find("Enemy"+i)?.GetComponent<RectTransform>();
                        if(!r) continue;
                        float body=r.rect.height-49;
                        float floor=Mathf.Clamp(455-f.PositionY*1.8f+19*(i/2),260,608);
                        float drawnHeight=r.anchoredPosition.y-(body+45-floor);
                        float moved=Vector2.Distance(new Vector2(contact.x,contact.y),new Vector2(f.PositionX,f.PositionY));
                        if(drawnHeight<body*.06f || moved<3) continue;
                        core.Capture("knockback-"+contact.skill+"-airborne.png");
                        screenHits.Add(contact.skill);
                        rows.Add(FormattableString.Invariant($"{b.ArenaBattle.CurrentTick}\t{b.WaveNumber}\t{contact.skill}\tAirbornePixels\t{f.UnitId}\t{f.Slot}\t{f.PositionX}\t{f.PositionY}\t{drawnHeight}"));
                        Debug.Log(FormattableString.Invariant($"KNOCKBACK_VISIBLE skill={contact.skill} wave={b.WaveNumber} tick={b.ArenaBattle.CurrentTick} target={f.UnitId}/{f.Slot} moved={moved:F2} screenLift={drawnHeight:F2}"));
                    }
                    if(screenHits.Count==2) Time.timeScale=4;
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(screenHits.Count==2 && b.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(55),
                    "Missing on-screen displacement or saved campaign victory");
                core.Capture("knockback-55-result.png");
            }
            finally
            {
                b.EventRaised-=Observe; Time.timeScale=prev;
                File.WriteAllLines(Path.Combine(core.folder,"knockback-events.tsv"),rows);
            }
        }
    }
}
#endif
