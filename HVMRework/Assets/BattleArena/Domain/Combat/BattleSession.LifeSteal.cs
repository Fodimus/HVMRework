
namespace BattleArena.Combat
{
    internal sealed class LifeStealPart
    {

        readonly BattleSession core;
        internal LifeStealPart(BattleSession core) => this.core = core;
        // Port rule. The tables expose a rating and a per-skill coefficient but no rate curve.
        public static float LifeStealFraction(float rating,float coefficient)
        {
            if (rating<=0 || coefficient<=0) return 0;
            return DomainMath.Clamp(rating/(300f+rating)*(coefficient/100f),0,1);
        }

        internal static bool SupportsLifeStealAura(FighterSkill skill,SkillAssignment slot,int version)
        {
            if (version<15) return false;
            switch(skill.Id)
            {
                case 194: case 50194: case 5894: case 5944: case 6104: case 6204:
                case 60033: case 60213: case 60383: case 685: break;
                default: return false;
            }
            var f=skill.Fields;
            bool split=skill.Id==685;
            return f.Number("active_type")==3 && f.Text("passive_attr")=="VAMPIREV" && f.Text("plus_attr")=="VAMPIREV" &&
                f.Number("buff_id")==0 && f.Number("plus_mul")==(split?1:0) && f.Text("aura_tag")==(split?"light":"") &&
                f.Number("aura_coeff")==(split ? .5f : 1f) && slot.Fields.Text("growths[1].field")=="base_value" &&
                slot.Fields.Text("growths[2].field")== (split?"script_arg1":"");
        }

        internal void ApplyLifeSteal(BattleFighter actor,BattleFighter target,FighterSkill skill,int damageType,
            float lost,BattleProjectile shot,bool execute)
        {
            if (core.arena!=null && core.arena.RulesVersion<15 || execute || lost<=0 || !actor.IsAlive || actor.Health>=actor.MaxHealth ||
                skill.Id==180 || (damageType!=1 && damageType!=2 && damageType!=4) ||
                (shot?.EnemySide??actor.CombatEnemySide)==target.CombatEnemySide) return;
            float coefficient=skill.Fields.Number("vampirev_p");
            if (coefficient<=0) return;
            float amount=DomainMath.Round(lost*LifeStealFraction(shot?.LifeStealRating??actor.GetAttribute("VAMPIREV"),coefficient));
            if (amount>0) core.RestoreHealth(actor,actor,amount,skill.Id,isLifeSteal:true);
        }
    }
}
