#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatPeriodicCheck
    {
        static void Check(bool ok, string message)
        {
            if (!ok) throw new InvalidOperationException("Periodic effects: " + message);
        }

        sealed class Fight
        {
            internal readonly BattleSession Battle;
            internal readonly BattleFighter Source;
            internal readonly List<(long tick, BattleEvent e)> Log = new List<(long, BattleEvent)>();
            readonly int skill;
            internal BattleProjectile Shot;
            internal long Landed;

            internal Fight(int unit, int skill, int level, int immunity = 0, bool twoWaves = false)
            {
                this.skill = skill;
                CampaignWave Wave(int id) => new CampaignWave {
                    Id = id, TrialImmuneDamageType = immunity,
                    Enemies = Enumerable.Range(1, 3).Select(slot => new CampaignEnemy {
                        UnitId = 116, Level = 60, Stars = 5, Slot = slot, HealthMultiplier = 12, DamageMultiplier = 1
                    }).ToArray()
                };
                var stage = new CampaignStage { Id = 909, EnergyGainMultiplier = 1, TimeoutSeconds = 90,
                    Waves = twoWaves ? new[] { Wave(1), Wave(2) } : new[] { Wave(1) } };
                Battle = new BattleSession(FighterCatalog.Load(), CampaignCatalog.Load(), stage, new[] { unit, 1 },
                    _ => 60, null, _ => 7, (id, key) => id == unit && key == skill ? level : 0, _ => 3);
                Source = Battle.Heroes[0];
                Source.PositionX = Source.PositionY = 0;
                Source.Energy = Source.MaxEnergy; Source.UltimateTimer = Source.GlobalTimer = 0;
                Source.AttackTimer = 1000;
                foreach (var a in Source.AutomaticAbilities) a.CooldownRemaining = a.SkillId == skill ? 0 : 1000;
                Battle.Heroes[1].CastTime = 1000;
                PositionTargets();
                Battle.EventRaised += e => {
                    if (e.Actor != Source || e.SkillId != skill) return;
                    Log.Add((Battle.ArenaBattle.CurrentTick, e));
                    if (e.Kind == BattleEventKind.Attack || e.Kind == BattleEventKind.Ultimate) Source.CastTime = 1000;
                    if (e.Kind == BattleEventKind.ProjectileLaunched) Shot = e.Projectile;
                };
            }

            internal void PositionTargets()
            {
                float[] x = { 35, 90, 850 };
                for (int i = 0; i < x.Length; i++)
                {
                    var unit = Battle.Enemies[i];
                    unit.PositionX = x[i]; unit.PositionY = 0; unit.CastTime = 1000;
                }
            }

            internal void Cast()
            {
                Source.CastTime = Source.GlobalTimer = 0;
                if (Source.UltimateSkillId == skill)
                {
                    Source.Energy = Source.MaxEnergy; Source.UltimateTimer = 0;
                    Check(Battle.TryUseUltimate(Source.UnitId), "manual " + skill);
                }
                else
                {
                    var automatic = Source.AutomaticAbilities.Single(a => a.SkillId == skill);
                    automatic.CooldownRemaining = 0;
                }
            }

            internal void Step(int ticks)
            {
                for (int i = 0; i < ticks; i++)
                {
                    bool flying = Shot != null && Shot.IsFlying;
                    Battle.Tick(1f / BattleSession.ArenaTicksPerSecond);
                    if (flying && !Shot.IsFlying) Landed = Battle.ArenaBattle.CurrentTick;
                }
            }

            internal List<(long tick, BattleEvent e)> Events(BattleEventKind kind) => Log.Where(o => o.e.Kind == kind).ToList();
        }

        public static string Run()
        {
            // Amount and duration are pinned separately from the generated runtime catalog.
            CastAndMeasure(7, 72, 3, 65, 6, true, 1, true);
            CastAndMeasure(22, 222, 5, 69, 4, true, 1, true);
            CastAndMeasure(501, 5013, 21, 255, 3, false, 2, true);
            CastAndMeasure(507, 5072, 5, 48, 3, false, 2, true);
            CastAndMeasure(28, 282, 2, 53.5f, 10, false, 1, false);
            CastAndMeasure(37, 370, 1, 60, 5, false, 1, true);
            CastAndMeasure(38, 383, 21, 100, 8, true, 2, true);
            CastAndMeasure(528, 5280, 1, 100, 4, false, 2, false);
            CastAndMeasure(534, 5342, 1, 200, 4, false, 2, false);
            CastAndMeasure(665, 6650, 1, 50, 5, false, 2, false);
            CastAndMeasure(708, 7080, 1, 5, 5, true, 2, false);
            CheckTitan(1);
            CheckTitan(2);
            CheckImmunityAndLife();
            CheckRefreshAndWave();
            CheckDifferentSources();
            CheckArena();
            return "periodic-v9: 12 assignments; flight, direct hits, HP ticks, immunity, refresh, expiry, waves and arena verified";
        }

        static void CastAndMeasure(int unit, int skill, int level, float amount, int duration, bool direct, int targets, bool projectile)
        {
            var f = new Fight(unit, skill, level);
            var hp = f.Battle.Enemies.Select(x => x.Health).ToArray();
            f.Cast(); f.Step((duration + 4) * 30);
            var ticks = f.Events(BattleEventKind.PeriodicDamage);
            var impacts = f.Events(BattleEventKind.Damage).Where(x => !x.e.IsPeriodic).ToArray();
            Check((impacts.Length > 0) == direct && (f.Shot != null) == projectile, "direct impact / flight " + skill);
            Check(ticks.Count == duration * targets && ticks.All(t => t.e.Amount == amount && t.e.IsPeriodic), "tick count / amount " + skill);
            for (int i = 0; i < f.Battle.Enemies.Count; i++)
            {
                var target = f.Battle.Enemies[i];
                var trace = ticks.Where(t => t.e.Target == target).ToArray();
                Check(trace.Length == (i < targets ? duration : 0), "affected slots " + skill);
                if (trace.Length > 0)
                {
                    if (projectile) Check(trace[0].tick == f.Landed + 30, "first tick after contact " + skill);
                    for (int j = 1; j < trace.Length; j++) Check(trace[j].tick == trace[j-1].tick + 30, "interval " + skill);
                }
                var hud = f.Events(BattleEventKind.Damage).Where(t => t.e.Target == target).ToArray();
                Check(hud.Count(t => t.e.IsPeriodic) == trace.Length, "one HUD event per tick " + skill);
                Check(Math.Abs((hp[i] - target.Health) - hud.Sum(t => t.e.Amount)) < .03f, "actual HP " + skill);
            }
        }

        static void CheckImmunityAndLife()
        {
            var magic = new Fight(7, 72, 1, 2);
            magic.Cast(); magic.Step(245);
            Check(magic.Events(BattleEventKind.Damage).Count == 0 &&
                magic.Events(BattleEventKind.Absorb).Count(e => e.e.IsPeriodic) == 6, "magical immunity");
            var physical = new Fight(28, 282, 2, 1);
            physical.Cast(); physical.Step(380);
            Check(physical.Events(BattleEventKind.PeriodicDamage).Count == 0 &&
                physical.Events(BattleEventKind.Absorb).Count(e => e.e.IsPeriodic) == 10, "physical immunity");
            var universal = new Fight(507, 5072, 1, 2);
            universal.Cast(); universal.Step(180);
            Check(universal.Events(BattleEventKind.PeriodicDamage).Count == 6, "universal against magic immunity");
            var shield = new Fight(28, 282, 2);
            var protectedTarget = shield.Battle.Enemies[0];
            protectedTarget.PhysicalShield = 60;
            protectedTarget.ShieldRemaining = 30;
            shield.Cast(); shield.Step(380);
            var lost = shield.Events(BattleEventKind.PeriodicDamage);
            var absorbed = shield.Events(BattleEventKind.Absorb).Where(e => e.e.IsPeriodic).ToArray();
            Check(absorbed.Length == 2 && absorbed[0].e.Amount == 53.5f && absorbed[1].e.Amount == 6.5f &&
                lost.Count == 9 && lost[0].e.Amount == 47, "shield debited before actual HP");

            var f = new Fight(507, 5072, 5);
            f.Cast();
            while (f.Landed == 0 && f.Battle.ArenaBattle.CurrentTick < 120) f.Step(1);
            Check(f.Landed > 0, "projectile landing before deaths");
            f.Source.Health = 0;
            f.Battle.Enemies[0].Health = 7;
            f.Step(120);
            Check(f.Events(BattleEventKind.PeriodicDamage).Count(e => e.e.Target == f.Battle.Enemies[0] && e.e.Amount == 7) == 1 &&
                f.Events(BattleEventKind.Death).Count == 1 && f.Events(BattleEventKind.PeriodicDamage).Count == 4,
                "remaining HP caps lethal tick; another target keeps effect after source death");
        }

        static void CheckDifferentSources()
        {
            var enemy=new CampaignEnemy {UnitId=116, Level=50, Stars=3, Slot=1, HealthMultiplier=15, DamageMultiplier=1};
            var stage=new CampaignStage {Id=907,EnergyGainMultiplier=1,Waves=new[]{new CampaignWave{Id=1,Enemies=new[]{enemy}}}};
            var battle=new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),stage,new[]{7,22},_=>60,null,_=>7,
                (_,skill)=>skill==72 || skill==222 ? 3 : 0,_=>3);
            var victim=battle.Enemies[0]; victim.PositionX=45; victim.PositionY=0; victim.CastTime=1000;
            foreach (var actor in battle.Heroes)
            {
                actor.PositionX=actor.PositionY=actor.GlobalTimer=0; actor.AttackTimer=1000;
                foreach (var a in actor.AutomaticAbilities) a.CooldownRemaining=0;
            }
            var log=new List<(long tick,int skill,float loss)>();
            battle.EventRaised+=e=>{
                if (e.Kind==BattleEventKind.Attack && !e.Actor.IsEnemy) e.Actor.CastTime=1000;
                if (e.Kind==BattleEventKind.PeriodicDamage && e.Target==victim)
                    log.Add((battle.ArenaBattle.CurrentTick,e.SkillId,e.Amount));
            };
            for (int i=0;i<300;i++) battle.Tick(1f/30);
            var first=log.Where(x=>x.skill==72).ToArray(); var second=log.Where(x=>x.skill==222).ToArray();
            Check(first.Length==6 && first.All(x=>x.loss==65) && second.Length==4 && second.All(x=>x.loss==57) &&
                first[0].tick<second[second.Length-1].tick && second[0].tick<first[first.Length-1].tick,
                "two simultaneous effects on the same recipient");
        }

        static void CheckRefreshAndWave()
        {
            var f = new Fight(7, 72, 3, twoWaves: true);
            f.Cast(); f.Step(95);
            long first = f.Events(BattleEventKind.PeriodicDamage).First().tick;
            f.Cast(); f.Step(90);
            var ticks = f.Events(BattleEventKind.PeriodicDamage);
            Check(ticks.Count >= 4 && f.Events(BattleEventKind.ProjectileLaunched).Count == 2, "two contacts");
            for (int i = 0; i < ticks.Count; i++) Check(ticks[i].tick == first + 30 * i, "refresh preserves cadence");
            f.Step(62);
            Check(f.Events(BattleEventKind.PeriodicDamage).Last().tick > first + 5 * 30, "refresh extends original lifetime");
            foreach (var target in f.Battle.Enemies) target.Health = 0;
            f.Step(1); Check(f.Battle.WaveNumber == 2, "enter next wave");
            f.PositionTargets();
            foreach (var hero in f.Battle.Heroes) hero.CastTime = 1000;
            int before = f.Events(BattleEventKind.PeriodicDamage).Count;
            f.Step(90);
            Check(f.Events(BattleEventKind.PeriodicDamage).Count == before && f.Battle.Enemies.All(e => e.Health == e.MaxHealth),
                "wave clears applied effects");
        }

        static void CheckTitan(int skillLevel)
        {
            var enemy = new CampaignEnemy { UnitId=6024, Slot=1, Level=50, Stars=3, IsBoss=true, StartingEnergy=1000,
                HealthMultiplier=2, DamageMultiplier=1, FixedStats = new EnemyStatOverride {AbilityLevel=skillLevel} };
            var wave = new CampaignWave { Id=1, Enemies=new[]{enemy} };
            var battle = new BattleSession(FighterCatalog.Load(),CampaignCatalog.Load(),new CampaignStage {
                Id=906,EnergyGainMultiplier=1,Waves=new[]{wave}},new[]{1},_=>160,null,_=>12,null,_=>10);
            var target=battle.Heroes[0]; var titan=battle.Enemies[0];
            target.CastTime=1000; target.PositionX=35; target.PositionY=0;
            titan.PositionX=titan.PositionY=titan.GlobalTimer=titan.UltimateTimer=0;
            titan.Energy=titan.MaxEnergy;
            int hits=0, ticks=0;
            battle.EventRaised+=e=>{
                if (e.Actor!=titan || e.SkillId!=60240) return;
                if (e.Kind==BattleEventKind.Ultimate) titan.CastTime=1000;
                if (e.Kind==BattleEventKind.Damage && !e.IsPeriodic) hits++;
                if (e.Kind==BattleEventKind.PeriodicDamage) { Check(e.Amount==200,"titan per-level HP"); ticks++; }
            };
            for (int n=0;n<400;n++) battle.Tick(1f/30);
            Check(hits>0 && ticks==(skillLevel==1?0:10), "titan threshold " + skillLevel);
        }

        static void CheckArena()
        {
            var catalog = FighterCatalog.Load();
            var party = new ArenaParty { IsBot = true, Members = new[] {
                new ArenaMember {UnitId=7, Rank=7, Stars=3, Level=60, Skills=new[]{new ArenaSkillLevel {SkillId=72,Level=5}}},
                new ArenaMember {UnitId=22, Rank=7, Stars=3, Level=60, Skills=new[]{new ArenaSkillLevel {SkillId=222,Level=5}}}
            }};
            BattleSession Arena(int version) => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, party, party, 1907u, 90, 5, version);
            var a=Arena(9); var b=Arena(9); var old=Arena(8);
            var left = 0; var right = 0; var legacy = 0;
            a.EventRaised += e => { if (e.Kind==BattleEventKind.PeriodicDamage) { if (e.Actor.IsEnemy) right++; else left++; } };
            old.EventRaised += e => { if (e.Kind==BattleEventKind.PeriodicDamage) legacy++; };
            for (int tick=30; tick<=1800; tick+=30)
            {
                a.ArenaBattle.AdvanceArenaTo(tick);
                b.ArenaBattle.AdvanceArenaTo(tick-15); b.ArenaBattle.AdvanceArenaTo(tick);
                old.ArenaBattle.AdvanceArenaTo(tick);
                Check(a.ArenaBattle.ArenaStateHash()==b.ArenaBattle.ArenaStateHash(), "v9 replay tick " + tick);
            }
            Check(left>0 && right>0 && legacy==0, "both sides / version 8");
        }
    }
}
#endif
