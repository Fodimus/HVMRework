namespace BattleArena.Combat
{
    internal sealed class BattleSessionCriticalShots
    {

        readonly BattleFighter core;
        internal BattleSessionCriticalShots(BattleFighter core) => this.core = core;
        internal int CatSpyFinishes { get; set; }
    }

    internal sealed class CriticalShotsPart
    {

        readonly BattleSession core;
        internal CriticalShotsPart(BattleSession core) => this.core = core;
        internal void ResolveCatSpyTripleShot(Impact impact)
        {
            // The first recipient was selected at cast. Later rounds each aim at a living
            // opponent in range and may choose the same surviving opponent again.
            var recipient=impact.index==0 ? impact.target : core.TargetingPart.SkillTarget(impact.actor,impact.skill,core.Opponents(impact.actor),true);
            if (recipient!=null && recipient.IsAlive && recipient.CombatEnemySide!=impact.actor.CombatEnemySide)
                core.ApplyImpact(impact,recipient,false);
        }

        internal 
        static float CatSpyTripleShotBonus(BattleFighter actor,int skillId)
        {
            return skillId==5500 && actor.BattleSessionCriticalShots.CatSpyFinishes>0 && actor.TryGetAbility(5505,out var passive)
                ? actor.BattleSessionCriticalShots.CatSpyFinishes*passive.Number("script_args[1]") : 0;
        }

        internal 
        static void CreditCatSpyFinisher(BattleFighter actor,BattleFighter fallen,int skillId)
        {
            if (skillId==5500 && actor!=null && fallen!=null && actor.CombatEnemySide!=fallen.CombatEnemySide &&
                actor.BattleSessionCriticalShots.CatSpyFinishes<3 && actor.TryGetAbility(5505,out _))
                actor.BattleSessionCriticalShots.CatSpyFinishes++;
        }
    }
}
