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
    internal sealed class CampaignHostileAuraCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignHostileAuraCheck(CampaignPlayerCheck core) => this.core = core;
        internal void PrepareHostileAuraCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            core.CampaignCombatEnergyCheck.PrepareCombatEnergyCheck();
            ProfileStores.OpenJourney(core.folder,()=>throw new InvalidDataException("Missing stage fixture.")).Change(p=>
            {
                foreach(var entry in new[]{(25,254),(558,5584),(614,6144)})
                {
                    p.heroes.RemoveAll(h=>h.unitId==entry.Item1);
                    p.heroes.Add(new HeroProgress {unitId=entry.Item1,level=42,rank=7,stars=1,
                        trainedSkills=new List<LearnedSkill>{new LearnedSkill {skillId=entry.Item2,level=41}}});
                }
                var raven=p.heroes.Single(h=>h.unitId==4);
                raven.level=32; raven.rank=4; raven.stars=1;
                raven.trainedSkills=new List<LearnedSkill>{new LearnedSkill{skillId=42,level=1}};
                foreach(int id in Enumerable.Range(39,16)) p.completedStages.Add(id);
                p.SetTeam(new[]{25,558,614,4,8});
            });
        }

        internal IEnumerator RunHostileAuraCheck()
        {
            Application.runInBackground=true;
            CombatHostileAuraCheck.Run();
            yield return CampaignPlayerCheck.AwaitButton("NextChapter");
            for(int page=0;page<24 && !CampaignPlayerCheck.ButtonNamed("Stage55") && CampaignPlayerCheck.ButtonNamed("NextChapter");page++)
            { CampaignPlayerCheck.Click("NextChapter");yield return null; }
            yield return CampaignPlayerCheck.AwaitButton("Stage55");CampaignPlayerCheck.Click("Stage55");
            yield return CampaignPlayerCheck.AwaitButton("StartBattle");CampaignPlayerCheck.Click("StartBattle");
            var b=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle;
            CampaignPlayerCheck.Require(b!=null && core.Saved().attempt?.stageId==55,"Missing normal campaign battle");
            var catalog=FighterCatalog.Load();
            var impacts=new List<string>{"tick\twave\tkind\tskill\tactor\ttarget\tattackPenalty\tdefensePenalty\twithout\twith\tactual"};
            var checkedKinds=new HashSet<string>();
            var visible=new HashSet<string>();
            var recent=new List<(string kind,int amount,int wave,float time,BattleFighter target)>();
            string failure=null;
            void Observe(BattleEvent e)
            {
                if(e.Kind!=BattleEventKind.Damage || !e.Target.IsAlive || !e.Actor.IsAlive || e.Target.PhysicalShield>0 ||
                    (e.SkillId!=e.Actor.BasicSkill.Id && e.SkillId!=42) || !catalog.TryGetSkill(e.SkillId,out var s)) return;
                var fields=s.Fields;
                bool magic=fields.Number("damage_type")==2;
                if(!magic && fields.Number("damage_type")!=1) return;
                string stat=fields.Text("plus_attr"), defenseStat=magic?"MAGIC_RESISTANCE":"PHYSICAL_ARMOR";
                float attackPenalty=e.Actor.GetHostileAuraPenalty(stat);
                float defensePenalty=e.Target.GetHostileAuraPenalty(defenseStat);
                if(attackPenalty==0 && defensePenalty==0) return;
                e.Actor.TryGetAbility(e.SkillId,out var a);
                float power=(a?.Number("base_value")??fields.Number("base_value"))+
                    (a?.Number("plus_mul")??fields.Number("plus_mul"))*e.Actor.GetAttribute(stat);
                float resistance=e.Target.GetAttribute(defenseStat)-e.Actor.GetAttribute(magic?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION");
                float multiplier=magic?1:e.Actor.PhysicalDamageMultiplier;
                float Damage(float raw,float defense) => Mathf.Max(1,Mathf.Round(raw*multiplier*100/(100+Mathf.Max(0,defense))));
                float current=Damage(power,resistance);
                float old=Damage(power-attackPenalty*(a?.Number("plus_mul")??fields.Number("plus_mul")),resistance-defensePenalty);
                if(old==current) return;
                string kind=e.Actor.IsEnemy?"incoming":magic?"magic":"physical";
                impacts.Add(FormattableString.Invariant($"{b.ArenaBattle.CurrentTick}\t{b.WaveNumber}\t{kind}\t{e.SkillId}\t{e.Actor.UnitId}\t{e.Target.UnitId}\t{attackPenalty:R}\t{defensePenalty:R}\t{old}\t{current}\t{e.Amount}"));
                if(current!=e.Amount) {failure=$"Actual {kind} damage {e.Amount}, expected {current} for {e.SkillId}";return;}
                checkedKinds.Add(kind);
                recent.Add((kind,Mathf.RoundToInt(e.Amount),b.WaveNumber,Time.unscaledTime,e.Target));
            }
            b.EventRaised+=Observe;
            float previous=Time.timeScale;
            try
            {
                Time.timeScale=2;
                float deadline=Time.realtimeSinceStartup+110;
                while(b.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();CampaignPlayerCheck.Require(failure==null,failure);
                    recent.RemoveAll(h=>h.wave!=b.WaveNumber || Time.unscaledTime-h.time>1.2f || visible.Contains(h.kind));
                    if(recent.Count==0) continue;
                    var labels=global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None);
                    foreach(var h in recent)
                    {
                        if(visible.Contains(h.kind)) continue;
                        var side=h.target.IsEnemy?b.Enemies:b.Heroes;
                        int index=-1;for(int i=0;i<side.Count;i++) if(side[i]==h.target) {index=i;break;}
                        var figure=GameObject.Find((h.target.IsEnemy?"Enemy":"Ally")+index)?.GetComponent<RectTransform>();
                        if(!figure) continue;
                        float x=figure.anchoredPosition.x+figure.rect.width/2;
                        float y=figure.anchoredPosition.y-45-(figure.rect.height-49)*.48f;
                        if(!labels.Any(t=>t.name=="Amount" && t.text=="−"+h.amount && t.color.a>.25f &&
                            Mathf.Abs(t.rectTransform.anchoredPosition.x+73-x)<45 && Mathf.Abs(t.rectTransform.anchoredPosition.y-60-y)<80)) continue;
                        core.Capture("hostile-aura-"+h.kind+".png");
                        visible.Add(h.kind);
                        Debug.Log($"HOSTILE_AURA_VISIBLE kind={h.kind} wave={b.WaveNumber} target={h.target.UnitId} amount={h.amount}");
                    }
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(failure==null && checkedKinds.Count==3 && visible.Count==3 && b.Status==BattleStatus.Victory &&
                    core.Saved().completedStages.Contains(55),"Missing physical/magic/incoming damage, HUD number or saved victory: "+
                    string.Join(",",visible)+" "+failure);
                core.Capture("hostile-aura-55-result.png");
            }
            finally
            {
                b.EventRaised-=Observe;Time.timeScale=previous;
                File.WriteAllLines(Path.Combine(core.folder,"hostile-aura-events.tsv"),impacts);
            }
        }
    }
}
#endif
