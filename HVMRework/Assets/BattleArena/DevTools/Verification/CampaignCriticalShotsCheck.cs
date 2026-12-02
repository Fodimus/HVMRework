#if UNITY_EDITOR || DEVELOPMENT_BUILD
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
    internal sealed class CampaignCriticalShotsCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignCriticalShotsCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareCriticalShotsCheck()
        {
            if(File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true;
                p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=90;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.CriticalShotsStage-1).ToList();
                int[] ids={582,550,1,2,45};
                p.heroes=ids.Select(id=>new HeroProgress {
                    unitId=id,level=90,rank=id==550?12:id==582?7:10,stars=2
                }).ToList();
                p.heroes[0].trainedSkills.Add(new LearnedSkill{skillId=5824,level=41});
                p.heroes[1].trainedSkills.Add(new LearnedSkill{skillId=5505,level=61});
                p.claimedCampaignQuests.Add(40001); p.SetTeam(ids);
            });
        }

        internal IEnumerator CriticalShotsScenario()
        {
            CriticalShotsCheck.Run(FighterCatalog.Load());
            for(int page=0;page<24 && !CampaignPlayerCheck.ButtonNamed("Stage"+CampaignPlayerCheck.CriticalShotsStage) && CampaignPlayerCheck.ButtonNamed("NextChapter");page++)
            { CampaignPlayerCheck.Click("NextChapter"); yield return null; }
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.CriticalShotsStage); CampaignPlayerCheck.Click("Stage"+CampaignPlayerCheck.CriticalShotsStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var battle=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            string failure=null;
            int fires=0,cartridges=0;
            var critAmounts=new HashSet<int>();
            var trace=new List<string>{"tick\twave\tevent\tskill\ttarget\tamount\tcritical\tHP_before\tHP_after\teligible_HP_min\teligible_HP_max"};
            void Observe(BattleEvent e)
            {
                if(e.Actor==null || e.Actor.IsEnemy || e.Target==null || (e.SkillId!=5502 && e.SkillId!=5823)) return;
                if(e.Kind!=BattleEventKind.Attack && e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.ProjectileLaunched
                    && e.Kind!=BattleEventKind.Miss && e.Kind!=BattleEventKind.Death) return;
                bool fire=e.SkillId==5823;
                float low=0,high=0;
                if(e.Kind==BattleEventKind.Attack)
                {
                    float range=fire?600:300;
                    var hp=battle.Heroes.Concat(battle.Enemies).Where(t=>t.IsAlive && t.CombatEnemySide!=e.Actor.CombatEnemySide &&
                        Mathf.Pow(t.PositionX-e.Actor.PositionX,2)+Mathf.Pow(t.PositionY-e.Actor.PositionY,2)<=(range+.01f)*(range+.01f))
                        .Select(t=>t.Health).ToList();
                    if(hp.Count==0) failure="No eligible target at cast.";
                    else
                    {
                        low=hp.Min(); high=hp.Max();
                        if(e.Target.Health!=(fire?low:high)) failure="Target HP is not the selected extreme.";
                    }
                }
                if(e.Kind==BattleEventKind.Damage)
                {
                    if(fire) { fires++; if(!e.IsCritical) failure="Noncritical Ignition hit."; } else cartridges++;
                    if(e.IsCritical) critAmounts.Add(Mathf.CeilToInt(e.Amount));
                }
                float before=e.Target.Health+(e.Kind==BattleEventKind.Damage?e.Amount:0);
                trace.Add(FormattableString.Invariant($"{battle.ArenaBattle.CurrentTick}\t{battle.WaveNumber}\t{e.Kind}\t{e.SkillId}\t{e.Target.UnitId}\t{e.Amount:R}\t{e.IsCritical}\t{before:R}\t{e.Target.Health:R}\t{low:R}\t{high:R}"));
            }
            bool fireArt=false,catArt=false,flight=false,criticalText=false;
            var fireFrames=new HashSet<Rect>(); var catFrames=new HashSet<Rect>();
            battle.EventRaised+=Observe;
            float previous=Time.timeScale;
            try
            {
                Time.timeScale=1.5f;
                float deadline=Time.realtimeSinceStartup+155;
                while(battle.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    var images=global::UnityEngine.Object.FindObjectsByType<RawImage>(FindObjectsSortMode.None);
                    foreach(var image in images)
                    {
                        if(!image.texture) continue;
                        if(image.name=="AnimatedFigure" && image.texture.name=="5502") catFrames.Add(image.uvRect);
                        if(image.name=="AnimatedFigure" && image.texture.name=="5823") fireFrames.Add(image.uvRect);
                        if(!flight && image.name=="Projectile5823" && image.texture.name=="Projectile5072")
                        { flight=true; core.Capture("critical-shots-fireball.png"); }
                    }
                    if(!catArt && catFrames.Count>=7){catArt=true;core.Capture("critical-shots-cartridge.png");}
                    if(!fireArt && fireFrames.Count>=7){fireArt=true;core.Capture("critical-shots-priest.png");}
                    if(!criticalText)
                    {
                        bool visible=global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None).Any(t=>
                            t.name=="CriticalDamage" && t.color.a>.25f && critAmounts.Any(value=>t.text=="Крит! −"+value));
                        if(visible){criticalText=true;core.Capture("critical-shots-contact.png");}
                    }
                    CampaignPlayerCheck.Require(failure==null,failure);
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(battle.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(CampaignPlayerCheck.CriticalShotsStage) &&
                    fires>0 && cartridges>0 && flight && catArt && fireArt && criticalText && failure==null,
                    $"Critical shots {battle.Status}: fire={fires}, cartridge={cartridges}, flight={flight}, visual frames={fireFrames.Count}/{catFrames.Count}, visible critical={criticalText}. {failure}");
                core.Capture("critical-shots-victory.png");
            }
            finally
            {
                battle.EventRaised-=Observe; Time.timeScale=previous;
                File.WriteAllLines(Path.Combine(core.folder,"critical-shots-stage113.tsv"),trace);
            }
        }
    }
}
#endif
