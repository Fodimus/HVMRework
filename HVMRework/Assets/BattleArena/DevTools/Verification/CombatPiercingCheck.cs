#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class CombatPiercingCheck
    {
        static readonly (int unit,int id,int rank,int level,int mark,int speed,int range,float basis,float growth,float scale)[] Spells =
        {
            (38,384,7,41,18,600,255,7.04f,7.04f,.32f),
            (539,5393,4,21,20,350,600,30,30,1),
            (561,5612,2,1,3,600,600,10,40,1)
        };

        static void Check(bool ok,string message)
        {
            if (!ok) throw new InvalidOperationException("Piercing spells: "+message);
        }

        public static void Run() => Run(FighterCatalog.Load());

        public static void Run(FighterCatalog catalog)
        {
            foreach (var s in Spells)
            {
                catalog.TryGetSkill(s.id,out var skill);
                for(int version=0;version<=23;version++)
                    Check(!BattleAbility.SupportsAutomatic(skill,version),"legacy registration "+s.id+" v"+version);
                Check(BattleAbility.SupportsAutomatic(skill,24),"v24 registration "+s.id);
                foreach (bool right in new[]{false,true})
                foreach (int layout in new[]{0,1,2,3,4,5})
                {
                    var caster = new ArenaMember {UnitId=s.unit,Level=65,Stars=2,Rank=s.rank,
                        Skills=new[]{new ArenaSkillLevel{SkillId=s.id,Level=s.level}}};
                    ArenaMember Member(int id) => new ArenaMember{UnitId=id,Level=60,Stars=1,Rank=1};
                    var own = new ArenaParty {Members=new[]{caster,Member(9)}};
                    var other = new ArenaParty {Members=new[]{Member(1),Member(2),Member(45)}};
                    var fight = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?other:own,right?own:other,1357,healthMultiplier:30,rulesVersion:24);
                    var allies = right?fight.Enemies:fight.Heroes;
                    var enemies = right?fight.Heroes:fight.Enemies;
                    var actor=allies[0]; int sign=right?-1:1;
                    foreach (var u in allies.Concat(enemies))
                    {
                        u.CastTime=u.GlobalTimer=120;
                        u.PositionY=0;
                    }
                    actor.PositionX=sign*5;
                    allies[1].PositionX=actor.PositionX+sign*50; // An ally on the ray takes no hit.
                    float x0=layout>=3?s.range:90, x1=layout>=3?s.range:185;
                    enemies[0].PositionX=actor.PositionX+sign*x0;
                    enemies[1].PositionX=actor.PositionX+sign*x1;
                    enemies[2].PositionX=actor.PositionX+sign*140; enemies[2].PositionY=60;
                    if(layout>=3) { enemies[1].Health=0; enemies[2].Health=0; }
                    actor.CastTime=actor.GlobalTimer=0; actor.AttackTimer=120;
                    foreach(var a in actor.AutomaticAbilities)a.CooldownRemaining=a.SkillId==s.id?0:120;
                    long cast=-1, release=-1;
                    BattleProjectile shot=null;
                    var contacts=new List<(long tick,BattleFighter recipient)>();
                    float raw=s.basis+s.growth*(s.level-1)+s.scale*actor.GetAttribute("MAGIC_STRENGTH");
                    float penetration=actor.GetAttribute("IGNORE_MAGIC_RESISTANCE");
                    fight.EventRaised+=e=>
                    {
                        if(e.SkillId!=s.id || e.Actor!=actor)return;
                        if(e.Kind==BattleEventKind.Attack) cast=fight.ArenaBattle.CurrentTick;
                        if(e.Kind==BattleEventKind.ProjectileLaunched)
                        {
                            shot=e.Projectile; release=fight.ArenaBattle.CurrentTick;
                            Check(shot!=null && shot.BattleSessionPiercing.IsPiercing && shot.BattleSessionPiercing.DirectionX*sign>.9999f && Math.Abs(shot.BattleSessionPiercing.DirectionY)<.001f &&
                                release-cast==s.mark && shot.BattleSessionPiercing.FlightRange==s.range && shot.BattleSessionPiercing.LaunchX==actor.PositionX,"launch "+s.id);
                            // The separate ally keeps the session running when the caster dies.
                            if(layout==1) {shot.Target.Health=0; actor.Health=0;}
                            // A living target can leave the ray; a different one can enter it before arrival.
                            if(layout==2) {shot.Target.PositionY=150; enemies[2].PositionY=0;}
                            // At the range boundary the near edge of a retreating body
                            // remains reachable. Its centre can legitimately leave the ray.
                            if(layout>=4) shot.Target.PositionX+=sign*(enemies[0].Definition.UnitFields.Number("collide_radius")+
                                (layout==4?-2:2));
                        }
                        if(e.Kind!=BattleEventKind.Damage) return;
                        Check(shot!=null && e.Projectile==shot && e.Target.CombatEnemySide!=shot.EnemySide,"flight/side "+s.id);
                        Check(contacts.All(h=>h.recipient!=e.Target),"repeat contact "+s.id);
                        float expected=DomainMath.Round(raw*(e.IsCritical?1.5f:1)*100/
                            (100+Math.Max(0,e.Target.GetAttribute("MAGIC_RESISTANCE")-penetration)));
                        Check(Math.Abs(expected-e.Amount)<.01f,"damage "+s.id+" expected "+expected+" actual "+e.Amount);
                        contacts.Add((fight.ArenaBattle.CurrentTick,e.Target));
                    };
                    fight.ArenaBattle.AdvanceArenaTo(100);
                    Check(release>=0 && shot!=null && !shot.IsFlying,"completed travel "+s.id+" layout "+layout);
                    var recipients = layout==0 ? new[]{enemies[0],enemies[1]} : layout==1 ?
                        new[]{shot.Target==enemies[0]?enemies[1]:enemies[0]} : layout==2 ?
                        (shot.Target==enemies[0]? new[]{enemies[2],enemies[1]}:new[]{enemies[0],enemies[2]}) :
                        layout==5 ? Array.Empty<BattleFighter>() : new[]{enemies[0]};
                    Check(contacts.Select(h=>h.recipient).SequenceEqual(recipients),"intersections "+s.id+" layout "+layout);
                    foreach(var h in contacts)
                    {
                        float forward=(h.recipient.PositionX-shot.BattleSessionPiercing.LaunchX)*sign;
                        float first=forward-h.recipient.Definition.UnitFields.Number("collide_radius");
                        int steps=(int)Math.Ceiling(first*30/s.speed-.00001f);
                        Check(h.tick-release==steps,"crossing tick "+s.id+" expected "+steps+" actual "+(h.tick-release));
                    }
                }
            }
        }
    }
}
#endif
