#if DEVELOPMENT_BUILD || UNITY_EDITOR
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignDeathEffectCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignDeathEffectCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareDeathEffectCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException("Missing campaign fixture")).Change(p=>
            {
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=110;
                foreach(var entry in new[]{(611,6114),(624,6244),(8,0),(655,6554),(4,0)})
                {
                    p.heroes.RemoveAll(x=>x.unitId==entry.Item1);
                    int level=entry.Item1==4?102:entry.Item1==8?1:41;
                    var hero=new HeroProgress {unitId=entry.Item1,level=level,
                        rank=entry.Item1==4?12:entry.Item1==8?1:7,stars=entry.Item1==4?7:1};
                    if(entry.Item2!=0) hero.trainedSkills.Add(new LearnedSkill{skillId=entry.Item2,level=41});
                    p.heroes.Add(hero);
                }
                foreach(int id in Enumerable.Range(39,68)) p.completedStages.Add(id);
                p.SetTeam(new[]{611,624,8,655,4});
            });
        }

        internal IEnumerator RunDeathEffectCheck()
        {
            Application.runInBackground=true;
            CombatDeathEffectCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            for(int n=0;n<18 && !CampaignPlayerCheck.ButtonNamed("Stage107") && CampaignPlayerCheck.ButtonNamed("NextChapter");n++)
            {CampaignPlayerCheck.Click("NextChapter");yield return null;}
            yield return CampaignPlayerCheck.AwaitButton("Stage107");CampaignPlayerCheck.Click("Stage107");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");CampaignPlayerCheck.Click("StartBattle");
            var b=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(b!=null && core.Saved().attempt?.stageId==107,"Campaign stage 107 did not open");
            var events=new List<string>{"tick\twave\tevent\tskill\tactor\ttarget\tamount"};
            var pending=new List<(BattleEvent impact,int wave,float time)>();
            var visible=new HashSet<int>();
            int committed=0;
            void Observe(BattleEvent e)
            {
                if(e.Kind==BattleEventKind.Death || (e.SkillId==6114 || e.SkillId==6244 || e.SkillId==6554 || e.SkillId==6934))
                    events.Add(FormattableString.Invariant($"{b.ArenaBattle.CurrentTick}\t{b.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Actor?.UnitId??0}\t{e.Target?.UnitId??0}\t{e.Amount}"));
                if(e.Kind==BattleEventKind.Damage && e.SkillId==6554 && e.Amount>0) committed++;
                if(e.Amount>0 && e.Actor!=null && !e.Actor.IsAlive && (e.SkillId==6114 && e.Kind==BattleEventKind.Damage ||
                    e.SkillId==6244 && e.Kind==BattleEventKind.Heal))
                    pending.Add((e,b.WaveNumber,Time.unscaledTime));
            }
            b.EventRaised+=Observe;
            float previous=Time.timeScale;
            try
            {
                Time.timeScale=3;
                float deadline=Time.realtimeSinceStartup+115;
                while(b.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    pending.RemoveAll(x=>x.wave!=b.WaveNumber||Time.unscaledTime-x.time>1.2f||visible.Contains(x.impact.SkillId));
                    if(pending.Count==0) continue;
                    var labels=global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None);
                    foreach(var entry in pending)
                    {
                        var e=entry.impact;
                        if(visible.Contains(e.SkillId)) continue;
                        var roster=e.Target.IsEnemy?b.Enemies:b.Heroes;
                        int index=-1;for(int i=0;i<roster.Count;i++) if(roster[i]==e.Target){index=i;break;}
                        var figure=GameObject.Find((e.Target.IsEnemy?"Enemy":"Ally")+index)?.GetComponent<RectTransform>();
                        if(!figure) continue;
                        float x=figure.anchoredPosition.x+figure.rect.width/2;
                        float y=figure.anchoredPosition.y-45-(figure.rect.height-49)*.48f;
                        string label=(e.Kind==BattleEventKind.Heal?"+":"−")+Mathf.CeilToInt(e.Amount);
                        if(!labels.Any(t=>t.name=="Amount" && t.color.a>.22f && t.text==label &&
                            Mathf.Abs(t.rectTransform.anchoredPosition.x+73-x)<45 && Mathf.Abs(t.rectTransform.anchoredPosition.y-60-y)<80)) continue;
                        visible.Add(e.SkillId);
                        core.Capture("death-effect-"+e.SkillId+".png");
                        Debug.Log($"DEATH_EFFECT_VISIBLE skill={e.SkillId} wave={entry.wave} source={e.Actor.UnitId} target={e.Target.UnitId} label={label}");
                    }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(visible.Count==2 && committed>0 && b.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(107),
                    "Expected post-death damage, healing, death observer and saved victory on 107. Visible="+string.Join(",",visible));
                core.Capture("death-effect-107-result.png");
            }
            finally
            {
                b.EventRaised-=Observe;Time.timeScale=previous;
                File.WriteAllLines(Path.Combine(core.folder,"death-effect-events.tsv"),events);
            }
        }
    }
}
#endif
