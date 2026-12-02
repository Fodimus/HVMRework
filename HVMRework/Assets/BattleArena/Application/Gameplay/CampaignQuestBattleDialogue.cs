using System.Linq;
using System.Collections.Generic;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Progression;
using UnityEngine;
namespace BattleArena.Progression
{
    public sealed partial class CampaignProgress
    {
        internal void ReadQuestBattleLine(string token,int stageId,int expectedPage)
        {
            Profile=store.Change(p=>
            {
                var ticket=p.attempt;
                if (ticket?.Kind==StageAttemptKind.Campaign && ticket.stageId==stageId && ticket.token==token
                    && ticket.questDialogueLinesRead==expectedPage) ticket.questDialogueLinesRead++;
            });
        }
    }
}
