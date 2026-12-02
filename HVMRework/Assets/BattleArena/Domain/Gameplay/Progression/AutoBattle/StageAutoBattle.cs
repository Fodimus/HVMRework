using System;
using BattleArena.Campaign;
namespace BattleArena.Progression
{

    public sealed class StageAutoBattleOffer
    {
        public int StageId, Cost;
        public long Sequence;
        public string Unavailable;
        public bool CanRun => Unavailable == null;
    }
}
