#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class JokerRuptureCheck
    {
        sealed class Duel
        {
            public readonly BattleSession Battle;
            public readonly BattleFighter Actor, Target;
            public readonly List<(long tick,BattleEvent action)> Trace = new List<(long,BattleEvent)>();

            public Duel(FighterCatalog catalog, bool dodge=false, int rank=12, int support=61,
                        int version=13, int enemy=1, bool mirror=false, uint seed=1)
            {
                ArenaParty Team(int id,int lvl,int r,params ArenaSkillLevel[] skills) =>
                    new ArenaParty {Members=new[]{new ArenaMember {UnitId=id, Level=lvl, Rank=r, Stars=2, Skills=skills}}};
                var caster=Team(578,90,rank,new ArenaSkillLevel {SkillId=5780,Level=2},
                    new ArenaSkillLevel {SkillId=5785,Level=support});
                var defender=dodge ? Team(608,351,7,new ArenaSkillLevel {SkillId=6084,Level=351}) : Team(enemy,90,1);
                Battle=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,mirror?defender:caster,mirror?caster:defender,
                    seed,90,healthMultiplier:40,rulesVersion:version);
                Actor=(mirror?Battle.Enemies:Battle.Heroes)[0];
                Target=(mirror?Battle.Heroes:Battle.Enemies)[0];
                Actor.Energy=Actor.MaxEnergy; Actor.UltimateTimer=0;
                Target.StunRemaining=60;
                Actor.PositionX=mirror?250:-250; Target.PositionX=mirror?-250:250;
                Actor.PositionY=-25; Target.PositionY=32;
                Battle.EventRaised+=e=>{if (e.SkillId==5780 || e.SkillId==5785) Trace.Add((Battle.ArenaBattle.CurrentTick,e));};
                Require(Battle.ArenaBattle.QueueArenaUltimate(1,mirror?1:0,578),"queued ultimate");
            }
            public void Until(long tick) => Battle.ArenaBattle.AdvanceArenaTo(tick);
            public long[] Ticks(BattleEventKind kind,int skill) =>
                Trace.Where(t=>t.action.Kind==kind && t.action.SkillId==skill).Select(t=>t.tick).ToArray();
        }

        static void Require(bool valid,string label)
        {
            if (!valid) throw new InvalidOperationException("Joker rupture: "+label);
        }

        public static void Run(FighterCatalog fighters)
        {
            var contacts=new long[]{66,81,94};
            foreach (bool mirror in new[]{false,true})
            {
                foreach(int targetId in new[]{1,4})
                {
                    var duel=new Duel(fighters,mirror:mirror,enemy:targetId);
                    float origin=duel.Actor.PositionX;
                    duel.Until(35);
                    Require(duel.Actor.PositionX==origin && duel.Target.Health==duel.Target.MaxHealth,"wind-up");
                    duel.Until(36);
                    float spacing=duel.Actor.Definition.UnitFields.Number("collide_radius")+
                                  duel.Target.Definition.UnitFields.Number("collide_radius");
                    Require(Math.Abs(Math.Abs(duel.Actor.PositionX-duel.Target.PositionX)-spacing)<.01f &&
                        duel.Actor.PositionY==duel.Target.PositionY && duel.Target.Health==duel.Target.MaxHealth,"teleport before contact");
                    duel.Until(120);
                    float power=10+30+.5f*duel.Actor.Attack+3+150*60;
                    if (targetId==1) power*=1.3f;
                    float damage=DomainMath.Round(power*100/(100+Math.Max(0,duel.Target.Armor-duel.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"))));
                    Require(duel.Ticks(BattleEventKind.Damage,5780).SequenceEqual(contacts) &&
                        duel.Trace.Where(x=>x.action.Kind==BattleEventKind.Damage).All(x=>x.action.Amount==damage && x.action.Target==duel.Target)
                        && duel.Ticks(BattleEventKind.Damage,5785).Length==0,"three physical contacts, role and support");
                }
                var dodger=new Duel(fighters,dodge:true,mirror:mirror);
                dodger.Until(120);
                var misses=dodger.Ticks(BattleEventKind.Miss,5780);
                var echoes=dodger.Ticks(BattleEventKind.Damage,5785);
                float expected=DomainMath.Round(12004*100/(100+Math.Max(0,dodger.Target.Resistance-dodger.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"))));
                Require(misses.SequenceEqual(new long[]{66,94}) && echoes.SequenceEqual(misses) &&
                    dodger.Ticks(BattleEventKind.Damage,5780).SequenceEqual(new long[]{81}) &&
                    dodger.Trace.Where(t=>t.action.SkillId==5785).All(t=>t.action.Amount==expected),"real dodge and one mitigated spell per miss");
                var replay=new Duel(fighters,dodge:true,mirror:mirror);
                for(int t=1;t<=120;t++) replay.Until(t);
                Require(replay.Battle.ArenaBattle.ArenaStateHash()==dodger.Battle.ArenaBattle.ArenaStateHash(),"deterministic timing and RNG");
            }
            foreach (var restriction in new[]{(11,61),(12,60),(12,0)})
            {
                var gated=new Duel(fighters,dodge:true,rank:restriction.Item1,support:restriction.Item2);
                gated.Until(120);
                Require(gated.Ticks(BattleEventKind.Miss,5780).Length>0 && gated.Ticks(BattleEventKind.Damage,5785).Length==0,"support gate");
                float power=(10+30+.5f*gated.Actor.Attack)*1.3f;
                float damage=DomainMath.Round(power*100/(100+Math.Max(0,gated.Target.Armor-gated.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"))));
                Require(gated.Trace.Where(x=>x.action.SkillId==5780 && x.action.Kind==BattleEventKind.Damage).All(x=>x.action.Amount==damage),"gated physical bonus");
            }
            var higher=new Duel(fighters,dodge:true,support:62);
            higher.Until(120);
            float grown=DomainMath.Round(12204*100/(100+Math.Max(0,higher.Target.Resistance-higher.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"))));
            Require(higher.Trace.Any(t=>t.action.SkillId==5785 && t.action.Amount==grown),"magic growth");
            var invalidated=new Duel(fighters);
            invalidated.Until(66);
            invalidated.Target.CharmRemaining=3;
            invalidated.Until(100);
            Require(invalidated.Ticks(BattleEventKind.Damage,5780).SequenceEqual(new long[]{66}) &&
                    invalidated.Ticks(BattleEventKind.Damage,5785).Length==0,"converted target");
            var old=new Duel(fighters,dodge:true,version:12);
            float oldX=old.Actor.PositionX;
            old.Until(120);
            Require(old.Actor.PositionX==oldX && old.Ticks(BattleEventKind.Damage,5780).Length==5 &&
                old.Ticks(BattleEventKind.Miss,5780).Length==0 && old.Ticks(BattleEventKind.Damage,5785).Length==0,"v12 replay");
        }
    }
}
#endif
