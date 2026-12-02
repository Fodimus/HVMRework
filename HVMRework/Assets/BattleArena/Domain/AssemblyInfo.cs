using System.Runtime.CompilerServices;

// Transitional: combat members marked internal are still shared with the game assembly (BattleArena.Game),
// its editor tooling and tests. Each feature that moves into its own assembly narrows this list.
[assembly: InternalsVisibleTo("BattleArena.Game")]
[assembly: InternalsVisibleTo("BattleArena.Game.Editor")]
[assembly: InternalsVisibleTo("BattleArena.Game.Tests")]
[assembly: InternalsVisibleTo("BattleArena.DevTools")]
[assembly: InternalsVisibleTo("BattleArena.Domain.Tests")]
[assembly: InternalsVisibleTo("BattleArena.Application")]
[assembly: InternalsVisibleTo("BattleArena.Infrastructure")]
