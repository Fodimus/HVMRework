namespace BattleArena.Combat
{
    public sealed partial class BattleFighter
    {
        internal int CatSpyFinishes { get; set; }
    }

    public sealed partial class BattleSession
    {
        void ResolveCatSpyTripleShot(Impact impact)
        {
            // The first recipient was selected at cast. Later rounds each aim at a living
            // opponent in range and may choose the same surviving opponent again.
            var recipient=impact.index==0 ? impact.target : SkillTarget(impact.actor,impact.skill,Opponents(impact.actor),true);
            if (recipient!=null && recipient.IsAlive && recipient.CombatEnemySide!=impact.actor.CombatEnemySide)
                ApplyImpact(impact,recipient,false);
        }

        static float CatSpyTripleShotBonus(BattleFighter actor,int skillId)
        {
            return skillId==5500 && actor.CatSpyFinishes>0 && actor.TryGetAbility(5505,out var passive)
                ? actor.CatSpyFinishes*passive.Number("script_args[1]") : 0;
        }

        static void CreditCatSpyFinisher(BattleFighter actor,BattleFighter fallen,int skillId)
        {
            if (skillId==5500 && actor!=null && fallen!=null && actor.CombatEnemySide!=fallen.CombatEnemySide &&
                actor.CatSpyFinishes<3 && actor.TryGetAbility(5505,out _))
                actor.CatSpyFinishes++;
        }
    }
}
