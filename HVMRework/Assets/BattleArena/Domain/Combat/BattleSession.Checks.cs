namespace BattleArena.Combat
{
    internal sealed class ChecksPart
    {

        readonly BattleSession core;
        internal ChecksPart(BattleSession core) => this.core = core;
        // Lets the combat checks (Tests/Domain/Replay) apply a contact impact directly.
        internal void ApplyInjuryContactForCheck(BattleFighter actor, BattleFighter target, bool heal)
        {
            core.ApplyImpact(new Impact { actor = actor, target = target, skill = actor.ManualSkill }, target, heal);
        }
    }
}
