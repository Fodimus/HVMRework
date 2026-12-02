using System.Runtime.CompilerServices;

// Transitional: the screen components split out of CampaignCanvas and CampaignScene (stage 6) are internal;
// the editor tooling still drives them directly.
[assembly: InternalsVisibleTo("BattleArena.Game.Editor")]
