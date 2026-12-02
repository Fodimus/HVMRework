using System.Runtime.CompilerServices;

// Transitional: combat members marked internal were shared with the game while everything compiled into
// Assembly-CSharp. Each later stage that moves a caller into its own assembly narrows this list.
[assembly: InternalsVisibleTo("Assembly-CSharp")]
[assembly: InternalsVisibleTo("Assembly-CSharp-Editor")]
[assembly: InternalsVisibleTo("BattleArena.Domain.Tests")]
[assembly: InternalsVisibleTo("BattleArena.Application")]
[assembly: InternalsVisibleTo("BattleArena.Infrastructure")]
