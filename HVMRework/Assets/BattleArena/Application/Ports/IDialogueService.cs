using System.Collections.Generic;
using BattleArena.Campaign;

namespace BattleArena.Ports
{
    // Scripted dialogues: the battle conversation that follows the player's progress.
    public interface IDialogueService
    {
        // The first battle dialogue whose stage the player has not cleared yet, or null.
        CampaignBattleDialogue NextBattleDialogue(ICollection<int> completedStages);
    }
}
