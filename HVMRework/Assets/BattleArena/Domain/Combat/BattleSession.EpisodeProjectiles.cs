using System;

namespace BattleArena.Combat
{
    public sealed partial class BattleProjectile
    {
        public bool IsEpisodeFireArrow { get; private set; }
        public bool EpisodeFireArrowLanded { get; private set; }
        float flightSeconds;

        internal void BeginEpisodeFireArrow()
        {
            IsEpisodeFireArrow=true;
            LaunchX=X;
            LaunchY=Y;
            float dx=Target.PositionX-X,dy=Target.PositionY-Y;
            float distance=(float)Math.Sqrt(dx*dx+dy*dy);
            DirectionX=distance>.001f ? dx/distance : EnemySide?-1:1;
            DirectionY=distance>.001f ? dy/distance : 0;
            // Solve z0 + vz*t + gravity*t*t/2 = 0 once at launch.
            flightSeconds=(verticalSpeed+(float)Math.Sqrt(verticalSpeed*verticalSpeed-2*gravity*initialHeight))/-gravity;
        }

        internal bool AdvanceEpisodeFireArrow(long tick)
        {
            AgeTicks=(int)(tick-LaunchTick);
            float t=Math.Min(flightSeconds,AgeTicks/(float)BattleSession.ArenaTicksPerSecond);
            Travelled=t*speed;
            X=LaunchX+DirectionX*Travelled;
            Y=LaunchY+DirectionY*Travelled;
            Progress=t/flightSeconds;
            EpisodeFireArrowLanded=t>=flightSeconds;
            Height=EpisodeFireArrowLanded?0:Math.Max(0,initialHeight+verticalSpeed*t+.5f*gravity*t*t);
            return EpisodeFireArrowLanded;
        }
    }

    public sealed partial class BattleSession
    {
        bool IsFirstEpisodeBow(Impact impact) => stage?.Id==1 && stage.ChapterId==1 &&
            impact.actor.UnitId==108 && impact.skill.Id==10008;

        void LandEpisodeFireArrow(BattleProjectile shot)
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
                        ApplyImpact(impact,target,false,projectile:shot);
                }
            }
            HitInside(heroes);
            HitInside(enemies);
        }
    }
}
