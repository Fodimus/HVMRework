using System;
using System.Collections.Generic;

namespace BattleArena.Combat
{
    internal sealed class PetModifiersPart
    {

        readonly BattleSession core;
        internal PetModifiersPart(BattleSession core) => this.core = core;
        internal float PetAuraFor(BattleFighter recipient,string attribute,bool hostile)
        {
            var pet=core.CompanionPart.Companion(recipient.CombatEnemySide!=hostile);
            if (pet?.AuraAttribute!=attribute || (pet.Actor.UnitId==5105)!=hostile) return 0;
            if (!string.IsNullOrEmpty(pet.AuraTag) && !TargetingPart.HasUnitTag(recipient,pet.AuraTag)) return 0;
            return pet.AuraPower;
        }

        internal void AdvanceMagneticMine(CompanionState pet,List<BattleFighter> opponents)
        {
            var ability=pet.Magnetic;
            var center=pet.Target;
            int buffId=(int)ability.Number("buff_id");
            if (!PeriodicEffectCatalog.TryGetBuff(buffId,out var buff) || buff.DurationSeconds<=0)
                throw new InvalidOperationException("Missing magnetic mine effect.");
            float radius=ability.Number("aoe_radius");
            float travel=radius/(buff.DurationSeconds*BattleSession.ArenaTicksPerSecond);
            bool pulse=(pet.Explodes-core.stepNumber)%BattleSession.ArenaTicksPerSecond==0;
            float loss=-(buff.BaseHealthSupply+ability.Number("HEALTH_SUPPLY")+ability.Number("plus_mul")*pet.Quickness);
            int damageType=(int)ability.Number("damage_type");
            foreach (var unit in opponents)
            {
                if (!unit.IsAlive || unit.CombatEnemySide==pet.Actor.CombatEnemySide) continue;
                float dx=center.PositionX-unit.PositionX,dy=center.PositionY-unit.PositionY;
                float distance=DomainMath.Sqrt(dx*dx+dy*dy);
                if (distance>radius) continue;
                if (distance>0 && unit.Displacement==null)
                {
                    float scale=Math.Min(1,travel/distance);
                    unit.PositionX+=dx*scale; unit.PositionY+=dy*scale;
                }
                if (pulse && loss>0) core.PeriodicPart.ApplyPeriodicTick(new PeriodicEffect {Source=pet.Actor,Target=unit,SkillId=ability.SkillId,
                    BuffId=buffId,DamageType=damageType,Amount=loss});
            }
        }
    }
}
