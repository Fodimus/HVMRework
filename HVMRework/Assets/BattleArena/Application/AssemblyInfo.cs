using System.Runtime.CompilerServices;

// Transitional: the gameplay use cases moved out of Assembly-CSharp at stage 6 still share internal members
// with the screens left there. Each feature that moves into its own assembly narrows this list.
[assembly: InternalsVisibleTo("Assembly-CSharp")]
[assembly: InternalsVisibleTo("Assembly-CSharp-Editor")]
[assembly: InternalsVisibleTo("BattleArena.Infrastructure")]
