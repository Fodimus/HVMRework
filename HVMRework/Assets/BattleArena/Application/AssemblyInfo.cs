using System.Runtime.CompilerServices;

// Transitional: the gameplay use cases moved out of the game assembly at stage 6 still share internal members
// with the screens left there. Each feature that moves into its own assembly narrows this list.
[assembly: InternalsVisibleTo("BattleArena.Game")]
[assembly: InternalsVisibleTo("BattleArena.Game.Editor")]
[assembly: InternalsVisibleTo("BattleArena.Game.Tests")]
[assembly: InternalsVisibleTo("BattleArena.DevTools")]
[assembly: InternalsVisibleTo("BattleArena.Infrastructure")]
