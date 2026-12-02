using System.Runtime.CompilerServices;

// Transitional: the screen components split out of CampaignCanvas and CampaignScene (stage 6) are internal;
// the editor verifications, the development checks (DevTools) and the game tests still drive them directly.
[assembly: InternalsVisibleTo("BattleArena.Game.Editor")]
[assembly: InternalsVisibleTo("BattleArena.Game.Tests")]
[assembly: InternalsVisibleTo("BattleArena.DevTools")]
[assembly: InternalsVisibleTo("BattleArena.PlayMode.Tests")]
