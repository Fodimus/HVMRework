namespace BattleArena.Combat
{
    public sealed partial class BattleSession
    {
        // Lets the combat checks (Tests/Domain/Replay) apply a contact impact directly.
        internal void ApplyInjuryContactForCheck(BattleFighter actor, BattleFighter target, bool heal)
        {
            ApplyImpact(new Impact { actor = actor, target = target, skill = actor.ManualSkill }, target, heal);
        }
    }
}
