#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Campaign;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class ScreamerEncounterCheck
    {
        sealed class Encounter
        {
            public readonly BattleSession Battle;
            public readonly List<(long tick, BattleEvent e)> Events = new List<(long, BattleEvent)>();

            public Encounter(FighterCatalog fighters, CampaignCatalog campaign, int rank = 4, int immunity = 0,
                int enemyCount = 3, bool twoWaves = false)
            {
                CampaignWave Wave(int index) => new CampaignWave {
                    Id=index, TrialImmuneDamageType=immunity,
                    Enemies=Enumerable.Range(1,enemyCount).Select(slot => new CampaignEnemy {
                        UnitId=108, Slot=slot, Level=30, Stars=2, HealthMultiplier=1, DamageMultiplier=1,
                        FixedStats=new EnemyStatOverride { Health=40000, Resistance=0 }
                    }).ToArray()
                };
                var stage = new CampaignStage {Id=5104, TimeoutSeconds=120, EnergyGainMultiplier=1,
                    Waves=twoWaves ? new[] {Wave(1),Wave(2)} : new[] {Wave(1)} };
                var loadout = new CampaignPetLoadout(5104,rank,25,2,0,2,rank>=2 ? 2 : 0,rank>=4 ? 21 : 0);
                Battle = new BattleSession(fighters,campaign,stage,new[]{2},companion:loadout);
                Freeze();
                Battle.EventRaised += e => {
                    if (e.Actor == Battle.CompanionPart.PetActor(false)) Events.Add((Battle.ArenaBattle.CurrentTick,e));
                };
            }

            public void Freeze()
            {
                foreach (var fighter in Battle.Heroes.Concat(Battle.Enemies)) fighter.StunRemaining=100f;
            }

            public void Until(long tick)
            {
                while (Battle.ArenaBattle.CurrentTick<tick && Battle.Status==BattleStatus.Running) Battle.Tick(1f/30);
                Check(Battle.ArenaBattle.CurrentTick==tick,"encounter ended early");
            }

            public BattleEvent[] Shots() => Events.Where(x=>x.e.Kind==BattleEventKind.PetVolleyLaunched).Select(x=>x.e).ToArray();
        }

        public static void Run(FighterCatalog fighters, CampaignCatalog campaign)
        {
            var run=new Encounter(fighters,campaign);
            var source=run.Battle.CompanionPart.PetActor(false);
            Check(source!=null && run.Battle.Heroes.Count==1 && !run.Battle.Heroes.Contains(source),"outside hero slots");
            run.Until(449);
            Check(run.Shots().Length==0,"no early cast");
            run.Until(450);
            var shots=run.Shots();
            Check(shots.Length==2 && shots[0].Target!=shots[1].Target && shots.All(e=>e.Projectile.IsFlying),"two different targets");
            var first=shots[0].Target; var second=shots[1].Target;
            var edge=run.Battle.Enemies.Single(v=>v!=first && v!=second);
            first.PositionX=source.PositionX+200; first.PositionY=source.PositionY;
            second.PositionX=source.PositionX+400; second.PositionY=source.PositionY;
            edge.PositionX=first.PositionX; edge.PositionY=first.PositionY+200;
            run.Until(459);
            Check(Math.Abs(shots[0].Projectile.X-source.PositionX-180)<.01 && run.Events.All(e=>e.e.Kind!=BattleEventKind.Damage),
                "600 units per second and no early hit");
            run.Until(460);
            Check(!shots[0].Projectile.IsFlying && shots[1].Projectile.IsFlying && first.PetRootUntil==520 &&
                edge.PetRootUntil==475 && second.PetRootUntil==475, "60-tick primary and 15-tick splash immobility");
            Check(run.Events.Count(e=>e.tick==460 && e.e.Kind==BattleEventKind.Damage && e.e.SkillId==51041 && e.e.Amount==1810)==1 &&
                run.Events.Count(e=>e.tick==460 && e.e.Kind==BattleEventKind.Damage && e.e.SkillId==51042 && e.e.Amount==829)==3,
                "original pet stats and level growth; radius includes its center and the boundary");
            run.Until(470);
            Check(second.PetRootUntil==530 && first.PetRootUntil==520 && edge.PetRootUntil==475, "new root cannot shorten old root");
            Check(run.Events.Count(e=>e.tick==470 && e.e.Kind==BattleEventKind.Damage && e.e.SkillId==51042)==2,
                "overlap damages independently; the diagonal target lies outside splash two");
            run.Until(560);
            var fires=run.Events.Where(x=>x.e.Kind==BattleEventKind.PeriodicDamage).ToArray();
            Check(fires.Length==9 && fires.All(x=>x.e.SkillId==51043 && x.e.Amount==447 && x.e.IsPeriodic) &&
                fires.GroupBy(x=>x.e.Target).All(group=>group.Select(x=>x.tick).SequenceEqual(new long[]{490,520,550})),
                "three ticks per live target, no double application or deferred first tick on refresh");

            var alone=new Encounter(fighters,campaign,rank:1,enemyCount:1);
            alone.Until(450);
            var single=alone.Shots().Single();
            single.Target.PositionX=single.Actor.PositionX+20; single.Target.PositionY=single.Actor.PositionY;
            alone.Until(550);
            Check(alone.Events.Count(x=>x.e.Kind==BattleEventKind.Damage && x.e.SkillId==51041)==1 &&
                alone.Events.All(x=>x.e.SkillId!=51042 && x.e.SkillId!=51043),"one target and rank gates");
            CheckRootMovement(fighters,campaign);

            var immune=new Encounter(fighters,campaign,immunity:2);
            immune.Until(609);
            Check(immune.Events.Any(x=>x.e.Kind==BattleEventKind.Absorb && x.e.SkillId==51042) &&
                immune.Events.All(x=>x.e.Kind!=BattleEventKind.Damage) &&
                immune.Battle.Enemies.All(f=>f.Health==f.MaxHealth && f.PetRootUntil==0),"magical immunity gates blast follow-ups");
            var cancelled=new Encounter(fighters,campaign);
            cancelled.Until(450);
            var lost=cancelled.Shots();
            lost[0].Target.Health=0; lost[1].Target.CharmRemaining=5;
            cancelled.Until(451);
            Check(lost.All(e=>!e.Projectile.IsFlying) && cancelled.Events.All(x=>x.e.Kind!=BattleEventKind.PetVolleyImpact),
                "in-flight targets die or change side");
            var cleared=new Encounter(fighters,campaign,twoWaves:true);
            cleared.Until(450);
            var old=cleared.Shots();
            foreach (var enemy in cleared.Battle.Enemies) enemy.Health=0;
            cleared.Until(451); cleared.Freeze(); cleared.Until(560);
            Check(cleared.Battle.WaveNumber==2 && old.All(e=>!e.Projectile.IsFlying) &&
                cleared.Events.All(e=>e.e.Kind!=BattleEventKind.Damage), "old wave cannot damage new enemies");
            CheckReplay(fighters);
        }

        static void CheckRootMovement(FighterCatalog fighters, CampaignCatalog campaign)
        {
            var run=new Encounter(fighters,campaign,rank:1,enemyCount:1);
            run.Until(450);
            var shot=run.Shots().Single();
            var target=shot.Target; var hero=run.Battle.Heroes[0];
            target.PositionX=shot.Actor.PositionX+20; target.PositionY=shot.Actor.PositionY;
            run.Until(451);
            float fixedX=target.PositionX;
            target.StunRemaining=target.CastTime=target.GlobalTimer=target.AttackTimer=0;
            hero.PositionX=fixedX+3; hero.PositionY=target.PositionY;
            bool acted=false;
            run.Battle.EventRaised+=e=> {
                if (e.Actor==target && (e.Kind==BattleEventKind.Attack || e.Kind==BattleEventKind.Ultimate)) acted=true;
            };
            run.Until(452);
            Check(acted && target.PetRootUntil==511,"immobility allows an in-range attack");
            hero.PositionX=fixedX+2000;
            target.CastTime=0; target.AttackTimer=target.GlobalTimer=100;
            run.Until(510);
            Check(target.PositionX==fixedX,"normal movement remains blocked through tick 510");
            run.Until(511);
            Check(target.PositionX>fixedX,"normal movement resumes on the expiry tick");
        }

        static void CheckReplay(FighterCatalog fighters)
        {
            ArenaParty Party(bool equipped) => new ArenaParty {
                Members=new[]{1,2,8}.Select(id=>new ArenaMember{UnitId=id,Level=60,Rank=1,Stars=2}).ToArray(),
                Companion=equipped ? new CampaignPetLoadout(5104,4,25,2,0,2,2,21) : null
            };
            BattleSession Duel(int rules,bool equipped=true)
            {
                var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(fighters,Party(equipped),Party(equipped),104,healthMultiplier:50,rulesVersion:rules);
                foreach (var unit in fight.Heroes.Concat(fight.Enemies)) unit.StunRemaining=90;
                return fight;
            }
            var live=Duel(12); var replay=Duel(12);
            var launched=new List<BattleEvent>(); var impacts=new List<BattleEvent>(); var fires=new List<BattleEvent>();
            live.EventRaised+=e=> {
                if (e.Kind==BattleEventKind.PetVolleyLaunched) launched.Add(e);
                if (e.Kind==BattleEventKind.PetVolleyImpact) impacts.Add(e);
                if (e.Kind==BattleEventKind.PeriodicDamage && e.SkillId==51043) fires.Add(e);
            };
            foreach (int end in new[]{450,455,492,525,612})
            {
                live.ArenaBattle.AdvanceArenaTo(end);
                while(replay.ArenaBattle.CurrentTick<end) replay.ArenaBattle.AdvanceArenaTo(replay.ArenaBattle.CurrentTick+1);
                Check(live.ArenaBattle.ArenaStateHash()==replay.ArenaBattle.ArenaStateHash(),"two-client checkpoint at "+end);
            }
            Check(launched.Count==4 && impacts.Count==4 && launched.All(e=>e.Actor.IsEnemy!=e.Target.IsEnemy)
                && firedByBoth(launched) && firedByBoth(fires),"both arena sides launch, impact and burn independently");
            bool firedByBoth(List<BattleEvent> list) => list.Any(e=>e.Actor.IsEnemy) && list.Any(e=>!e.Actor.IsEnemy);
            var old=Duel(11); var noPet=Duel(11,false);
            old.ArenaBattle.AdvanceArenaTo(612); noPet.ArenaBattle.AdvanceArenaTo(612);
            Check(old.CompanionPart.PetActor(false)==null && old.ArenaBattle.ArenaStateHash()==noPet.ArenaBattle.ArenaStateHash(),"v11 retains its preceding roster rules");

            var selected=Party(true);
            selected.Companion=new CampaignPetLoadout(5104,7,55,2,0,2,2,21,41);
            foreach (bool right in new[]{false,true})
            {
                var aura=global::BattleArena.Combat.ArenaBattle.CreateArena(fighters,right ? Party(false) : selected,right ? selected : Party(false),104);
                var allies=right ? aura.Enemies : aura.Heroes;
                var foes=right ? aura.Heroes : aura.Enemies;
                Check(Math.Abs(allies.Single(f=>f.UnitId==8).GetAlliedAuraBonus("MAGIC_STRENGTH")-766.86f)<.01f &&
                    allies.Where(f=>f.UnitId!=8).Concat(foes).All(f=>f.GetAlliedAuraBonus("MAGIC_STRENGTH")==0),
                    "rank-seven Horde-only magic aura, both sides");
            }
        }

        static void Check(bool pass, string message)
        {
            if (!pass) throw new InvalidOperationException("Screamer: "+message);
        }
    }
}
#endif
