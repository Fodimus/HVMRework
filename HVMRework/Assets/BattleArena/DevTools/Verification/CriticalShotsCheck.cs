#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class CriticalShotsCheck
    {
        sealed class Fixture
        {
            public readonly BattleSession Battle;
            public readonly BattleFighter Caster;
            public readonly BattleFighter[] Targets;
            public readonly List<(long Tick, BattleEvent Event)> Trace = new List<(long, BattleEvent)>();

            public Fixture(FighterCatalog catalog, int unit, int rank, int shotLevel, int passiveLevel,
                uint seed = 1, bool mirror = false, int version = 14)
            {
                int skillId = unit == 582 ? 5823 : 5502;
                int passiveId = unit == 582 ? 5824 : 5505;
                var caster = new ArenaParty { Members = new[] { new ArenaMember {
                    UnitId=unit, Level=90, Rank=rank, Stars=2,
                    Skills=new[] { new ArenaSkillLevel { SkillId=skillId, Level=shotLevel },
                                   new ArenaSkillLevel { SkillId=passiveId, Level=passiveLevel } }
                } } };
                var opponents = new ArenaParty { Members = new[] {1,2,4,8,45}.Select(id =>
                    new ArenaMember { UnitId=id, Level=90, Stars=2, Rank=1 }).ToArray() };
                Battle = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, mirror?opponents:caster, mirror?caster:opponents,
                    seed, healthMultiplier:100, rulesVersion:version);
                Caster = (mirror?Battle.Enemies:Battle.Heroes)[0];
                Targets = (mirror?Battle.Heroes:Battle.Enemies).OrderBy(t=>t.MaxHealth).ToArray();
                Caster.PositionX=0; Caster.PositionY=0; Caster.AttackTimer=99; Caster.GlobalTimer=0;
                foreach (var ability in Caster.AutomaticAbilities) ability.CooldownRemaining=ability.SkillId==skillId?0:99;
                for (int i=0;i<Targets.Length;i++)
                {
                    var target=Targets[i];
                    target.PositionX=mirror?-200:200; target.PositionY=0; target.StunRemaining=99;
                    target.Health=20000+i;
                }
                Battle.EventRaised+=e=>{if(e.Actor==Caster) Trace.Add((Battle.ArenaBattle.CurrentTick,e));};
            }

            public (long Tick, BattleEvent Event)[] Events(BattleEventKind kind,int id) =>
                Trace.Where(t=>t.Event.Kind==kind && t.Event.SkillId==id).ToArray();

            public void Ultimate()
            {
                Caster.CastTime=0; Caster.Energy=Caster.MaxEnergy; Caster.UltimateTimer=0;
                Require(Battle.ArenaBattle.QueueArenaUltimate(Battle.ArenaBattle.CurrentTick+1,Caster.IsEnemy?1:0,550),"manual command");
                Battle.ArenaBattle.AdvanceArenaTo(Battle.ArenaBattle.CurrentTick+120);
            }
        }

        static void Require(bool condition,string label)
        {
            if (!condition) throw new InvalidOperationException("Critical shots: "+label);
        }

        static void VerifyShot(FighterCatalog catalog,int id,uint seed,bool mirror,out bool critical)
        {
            bool priest=id==5823;
            int unit=priest?582:550, level=priest?22:2, passive=priest?42:62;
            var run=new Fixture(catalog,unit,12,level,passive,seed,mirror);
            var caster=run.Caster;
            var without=new Fixture(catalog,unit,12,level,0,seed,mirror);
            float passiveBonus=priest?3+50*(passive-1):10+30*(passive-1);
            Require(Math.Abs(caster.Attack-without.Caster.Attack-passiveBonus)<.01f,"personal attack growth "+id);
            var expected=priest?run.Targets.First():run.Targets.Last();
            Require(run.Targets.First().Health/run.Targets.First().MaxHealth >
                    run.Targets.Last().Health/run.Targets.Last().MaxHealth,"absolute versus relative HP fixture");
            // Out-of-range fighters have strictly more attractive HP and must be skipped.
            var outside=run.Targets[2]; outside.PositionX=900; outside.Health=priest?1:outside.MaxHealth;
            run.Battle.ArenaBattle.AdvanceArenaTo(1);
            Require(run.Events(BattleEventKind.Attack,id).Single().Event.Target==expected &&
                    caster.Energy==(priest?290:150),"selection and energy "+id);
            run.Battle.ArenaBattle.AdvanceArenaTo(31);
            Require(run.Events(BattleEventKind.Damage,id).Length==0,"wind-up "+id);
            if (priest)
            {
                var launch=run.Events(BattleEventKind.ProjectileLaunched,id).Single();
                Require(launch.Tick==31 && launch.Event.Projectile.Target==expected,"flight launch at action mark");
                expected.PositionX*=1.25f;
            }
            run.Battle.ArenaBattle.AdvanceArenaTo(80);
            var hit=run.Events(BattleEventKind.Damage,id).Single();
            critical=hit.Event.IsCritical;
            float power=10+(priest?20:30)*(level-1)+caster.Attack;
            float defense=Math.Max(0,expected.Armor-caster.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
            float damage=Mathf.Round(power*(critical?1.5f:1f)*100/(100+defense));
            Require(hit.Event.Target==expected && hit.Event.Amount==damage &&
                    (priest ? hit.Tick>43 && critical && hit.Event.Projectile!=null :
                              hit.Tick==32 && run.Events(BattleEventKind.ProjectileLaunched,id).Length==0),
                    "one correctly timed contact and damage "+id);
        }

        public static void Run(FighterCatalog catalog)
        {
            Require(global::BattleArena.Combat.CriticalPart.CriticalChance(0,100,5823)==1 && global::BattleArena.Combat.CriticalPart.CriticalChance(0,100,5502)==.75f,
                "special critical probabilities");
            foreach(bool mirror in new[]{false,true})
            {
                VerifyShot(catalog,5823,1,mirror,out _);
                var variants=new HashSet<bool>();
                foreach(uint seed in new uint[]{1,12345,0x12345678,0x87654321,0xb16b00b5,0x9e3779b9})
                { VerifyShot(catalog,5502,seed,mirror,out bool critical); variants.Add(critical); }
                Require(variants.Count==2,"ordinary and critical cartridge");
            }
            var cancelled=new Fixture(catalog,582,7,21,41);
            cancelled.Battle.ArenaBattle.AdvanceArenaTo(31);
            cancelled.Targets[0].CharmRemaining=10;
            cancelled.Battle.ArenaBattle.AdvanceArenaTo(90);
            Require(!cancelled.Battle.ProjectilesPartComponent.Projectiles.Any() && !cancelled.Events(BattleEventKind.Damage,5823).Any(),"invalid flight target");
            foreach(var args in new[]{(582,3,21,41),(582,4,20,0),(550,1,1,0)})
            {
                var locked=new Fixture(catalog,args.Item1,args.Item2,args.Item3,args.Item4);
                Require(!locked.Caster.AutomaticAbilities.Any(a=>a.SkillId==(args.Item1==582?5823:5502)),"rank or initial level");
            }
            foreach(int unit in new[]{550,582})
            {
                var prior=new Fixture(catalog,unit,12,unit==582?21:1,unit==582?41:61,version:13);
                Require(!prior.Caster.AutomaticAbilities.Any(a=>a.SkillId==(unit==582?5823:5502)) &&
                        !prior.Caster.TryGetAbility(unit==582?5824:5505,out _),"historical skill routing");
            }
            var unlearned=new Fixture(catalog,550,12,1,60);
            Require(!unlearned.Caster.TryGetAbility(5505,out _),"initial passive level");
            var finisher=new Fixture(catalog,550,12,1,61);
            foreach(var auto in finisher.Caster.AutomaticAbilities) auto.CooldownRemaining=99;
            foreach(var target in finisher.Targets) target.Health=1;
            finisher.Ultimate();
            Require(finisher.Caster.BattleSessionCriticalShots.CatSpyFinishes==3 && finisher.Events(BattleEventKind.Death,5500).Length==3,
                "three manual kills and living retargets");
            foreach(var target in finisher.Targets.Where(t=>t.IsAlive)) target.Health=target.MaxHealth;
            finisher.Ultimate();
            Require(finisher.Caster.TryGetAbility(5500,out var manual),"manual skill");
            float triple=manual.Number("base_value")+finisher.Caster.Attack+3*(20+50*60);
            foreach(var hit in finisher.Events(BattleEventKind.Damage,5500).Skip(3))
            {
                float armor=Math.Max(0,hit.Event.Target.Armor-finisher.Caster.GetAttribute("PHYSICAL_ARMOR_PENETRATION"));
                Require(hit.Event.Amount==Mathf.Round(triple*(hit.Event.IsCritical?1.5f:1f)*100/(100+armor)),"bounded triple bonus");
            }
            Require(finisher.Events(BattleEventKind.Damage,5500).Length==6,"three further contacts");
            foreach(var target in finisher.Targets.Where(t=>t.IsAlive)) target.Health=1;
            finisher.Ultimate();
            Require(finisher.Caster.BattleSessionCriticalShots.CatSpyFinishes==3 && finisher.Events(BattleEventKind.Death,5500).Length==5,"cap after five kills");
            var unrelated=new Fixture(catalog,550,12,1,61);
            foreach(var target in unrelated.Targets) target.Health=1;
            unrelated.Battle.ArenaBattle.AdvanceArenaTo(60);
            Require(unrelated.Events(BattleEventKind.Death,5502).Length==1 && unrelated.Caster.BattleSessionCriticalShots.CatSpyFinishes==0,
                "cartridge kills do not stack triple shot");
        }
    }
}
#endif
