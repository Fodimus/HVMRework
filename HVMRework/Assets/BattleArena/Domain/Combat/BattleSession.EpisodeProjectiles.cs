using System;

namespace BattleArena.Combat
{
    internal sealed class BattleSessionEpisodeProjectiles
    {

        readonly BattleProjectile core;
        internal BattleSessionEpisodeProjectiles(BattleProjectile core) => this.core = core;
        public bool IsEpisodeFireArrow { get; internal set; }
        public bool EpisodeFireArrowLanded { get; internal set; }

        internal void BeginEpisodeFireArrow()
        {
            IsEpisodeFireArrow=true;
            core.BattleSessionPiercing.LaunchX=core.X;
            core.BattleSessionPiercing.LaunchY=core.Y;
            float dx=core.Target.PositionX-core.X,dy=core.Target.PositionY-core.Y;
            float distance=(float)Math.Sqrt(dx*dx+dy*dy);
            core.BattleSessionPiercing.DirectionX=distance>.001f ? dx/distance : core.EnemySide?-1:1;
            core.BattleSessionPiercing.DirectionY=distance>.001f ? dy/distance : 0;
            // Solve z0 + vz*t + gravity*t*t/2 = 0 once at launch.
            core.flightSeconds=(core.verticalSpeed+(float)Math.Sqrt(core.verticalSpeed*core.verticalSpeed-2*core.gravity*core.initialHeight))/-core.gravity;
        }

        internal bool AdvanceEpisodeFireArrow(long tick)
        {
            core.AgeTicks=(int)(tick-core.LaunchTick);
            float t=Math.Min(core.flightSeconds,core.AgeTicks/(float)BattleSession.ArenaTicksPerSecond);
            core.Travelled=t*core.speed;
            core.X=core.BattleSessionPiercing.LaunchX+core.BattleSessionPiercing.DirectionX*core.Travelled;
            core.Y=core.BattleSessionPiercing.LaunchY+core.BattleSessionPiercing.DirectionY*core.Travelled;
            core.Progress=t/core.flightSeconds;
            EpisodeFireArrowLanded=t>=core.flightSeconds;
            core.Height=EpisodeFireArrowLanded?0:Math.Max(0,core.initialHeight+core.verticalSpeed*t+.5f*core.gravity*t*t);
            return EpisodeFireArrowLanded;
        }
    }

    internal sealed class EpisodeProjectilesPart
    {

        readonly BattleSession core;
        internal EpisodeProjectilesPart(BattleSession core) => this.core = core;
        internal bool IsFirstEpisodeBow(Impact impact) => core.stage?.Id==1 && core.stage.ChapterId==1 &&
            impact.actor.UnitId==108 && impact.skill.Id==10008;

        internal void LandEpisodeFireArrow(BattleProjectile shot)
        {
            float radius=shot.Ability.Number("aoe_radius");
            var impact=new Impact {actor=shot.Actor,skill=shot.Ability.Skill};
            void HitInside(System.Collections.Generic.List<BattleFighter> roster)
            {
                foreach(var target in roster)
                {
                    if(!target.IsAlive || target.CombatEnemySide==shot.EnemySide) continue;
                    float dx=target.PositionX-shot.X,dy=target.PositionY-shot.Y;
                    if(dx*dx+dy*dy<=radius*radius)
                        core.ApplyImpact(impact,target,false,projectile:shot);
                }
            }
            HitInside(core.heroes);
            HitInside(core.enemies);
        }
    }
}
