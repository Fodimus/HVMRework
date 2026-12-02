#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Pets;
using BattleArena.Progression;
using UnityEngine;
using UnityEngine.UI;
using BattleArena.Infrastructure;

namespace BattleArena.Verification
{
    internal sealed class CampaignRecoveryPlayerCheck
    {

        readonly CampaignPlayerCheck core;
        internal CampaignRecoveryPlayerCheck(CampaignPlayerCheck core) => this.core = core;

        internal void PrepareRecoveryCheck()
        {
            if (File.Exists(Path.Combine(core.folder,"campaign-v1.json"))) return;
            var store=ProfileStores.OpenJourney(core.folder,()=>PlayerJourney.Create(CampaignCatalog.Load(),100, BattleArena.Infrastructure.ProfileStores.Now));
            store.Change(p=>{
                p.introductoryBattleWon=true; p.teamLevel=p.teamRewardEarnedThrough=p.teamRewardClaimedThrough=130;
                p.energy=100; p.energyUpdatedAt=DateTimeOffset.UtcNow.ToUnixTimeSeconds();
                p.completedStages=Enumerable.Range(1,CampaignPlayerCheck.RecoveryStage-1).ToList();
                int[] ids={13,12,536,555,7};
                p.heroes=ids.Select(id=>new HeroProgress{unitId=id,level=130,rank=id==536?12:id==555||id==12?7:1,stars=3}).ToList();
                p.heroes.Single(f=>f.unitId==7).equipment=new[]{0,0,0,0,0,107};
                var pets=p.PlayerJourneyPetProgress.EnsurePetSystem();
                foreach(var pair in new[]{(5101,12),(5106,13)})
                    pets.roster.Add(new PetProgress{id=pair.Item1,level=130,rank=12,stars=2,ownerHeroId=pair.Item2,connectionLevel=100});
                p.claimedCampaignQuests.Add(40001); p.SetTeam(ids);
            });
        }

        internal IEnumerator RecoveryScenario()
        {
            CombatRecoveryCheck.Run(FighterCatalog.Load());
            for(int page=0;page<24 && !CampaignPlayerCheck.ButtonNamed("Stage"+CampaignPlayerCheck.RecoveryStage) && CampaignPlayerCheck.ButtonNamed("NextChapter");page++)
            { CampaignPlayerCheck.Click("NextChapter"); yield return null; }
            yield return CampaignPlayerCheck.AwaitButton("Stage"+CampaignPlayerCheck.RecoveryStage); CampaignPlayerCheck.Click("Stage"+CampaignPlayerCheck.RecoveryStage);
            yield return CampaignPlayerCheck.AwaitButton("StartBattle"); CampaignPlayerCheck.Click("StartBattle");
            yield return CampaignArenaCheck.ArenaWait(()=>global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>()?.battle!=null,12);
            var b=global::UnityEngine.Object.FindFirstObjectByType<CampaignScene>().battle;
            CampaignPlayerCheck.Require(b.Heroes.Single(h=>h.UnitId==12).BondPetId==5101 && b.Heroes.Single(h=>h.UnitId==13).BondPetId==5106,
                "Two profile bonds missing from battle");
            var counts=new Dictionary<int,int>();
            var trace=new List<string>{"tick\twave\tevent\tsource\ttarget\tskill\tbetween_waves\tamount\tbefore\tafter\tmax"};
            bool shownEnergy=false,shownHealth=false,shownTransition=false;
            long transition=-1000;
            void Observe(BattleEvent e)
            {
                if (!e.IsRecovery || e.Target==null || e.Target.IsEnemy) return;
                bool hp=e.Kind==BattleEventKind.Heal;
                float after=hp?e.Target.Health:e.Target.Energy;
                float cap=hp?e.Target.MaxHealth:e.Target.MaxEnergy;
                int key=e.SkillId;
                if(e.IsWaveRecovery)
                {
                    transition=b.ArenaBattle.CurrentTick;
                    if(key==0 && e.Kind==BattleEventKind.Energy && e.Target.UnitId==7) key=-107;
                }
                counts.TryGetValue(key,out var old); counts[key]=old+1;
                trace.Add(FormattableString.Invariant($"{b.ArenaBattle.CurrentTick}\t{b.WaveNumber}\t{e.Kind}\t{e.Actor?.UnitId??0}\t{e.Target.UnitId}\t{e.SkillId}\t{e.IsWaveRecovery}\t{e.Amount:R}\t{after-e.Amount:R}\t{after:R}\t{cap:R}"));
            }
            b.EventRaised+=Observe;float speed=Time.timeScale;
            try
            {
                Time.timeScale=1.75f;float deadline=Time.realtimeSinceStartup+150;
                while(b.Status==BattleStatus.Running && Time.realtimeSinceStartup<deadline)
                {
                    yield return new WaitForEndOfFrame();
                    if(CampaignPlayerCheck.ButtonNamed("Ultimate555")) CampaignPlayerCheck.Click("Ultimate555");
                    if(shownEnergy && shownHealth && shownTransition) continue;
                    var labels=global::UnityEngine.Object.FindObjectsByType<Text>(FindObjectsSortMode.None);
                    bool Has(string name,string text) => labels.Any(t=>t.name==name && t.color.a>.25f && t.text==text);
                    if(!shownEnergy && Has("RecoveryEnergy","+60,4 эн."))
                    {shownEnergy=true; core.Capture("recovery-energy.png");}
                    if(!shownHealth && Has("RecoveryHealth","+123 HP"))
                    {shownHealth=true; core.Capture("recovery-health.png");}
                    if(!shownTransition && b.WaveNumber>1 && b.ArenaBattle.CurrentTick-transition<28 &&
                       labels.Any(t=>t.name=="RecoveryEnergy" && t.color.a>.25f) && labels.Any(t=>t.name=="RecoveryHealth" && t.color.a>.25f))
                    {shownTransition=true;core.Capture("recovery-wave.png");}
                }
                yield return CampaignPlayerCheck.AwaitButton("Campaign");
                CampaignPlayerCheck.Require(b.Status==BattleStatus.Victory && core.Saved().completedStages.Contains(CampaignPlayerCheck.RecoveryStage) &&
                        new[]{124,5365,5554,51015,51065,-107}.All(counts.ContainsKey) && shownEnergy && shownHealth && shownTransition,
                    $"Recovery {b.Status}, events {string.Join(",",counts.Select(kv=>$"{kv.Key}={kv.Value}"))}, labels energy={shownEnergy}, HP={shownHealth}, transition={shownTransition}");
                core.Capture("recovery-victory.png");
            }
            finally
            {
                Time.timeScale=speed; b.EventRaised-=Observe;
                File.WriteAllLines(Path.Combine(core.folder,"recovery-stage111.tsv"),trace);
            }
        }
    }
}
#endif
