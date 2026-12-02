using System.Runtime.CompilerServices;

// Transitional: combat members marked internal are still shared with the game assembly (BattleArena.Game),
// and its editor tooling. Each feature that moves into its own assembly narrows this list.
[assembly: InternalsVisibleTo("BattleArena.Game")]
[assembly: InternalsVisibleTo("BattleArena.Game.Editor")]
[assembly: InternalsVisibleTo("BattleArena.Application")]
[assembly: InternalsVisibleTo("BattleArena.Infrastructure")]
