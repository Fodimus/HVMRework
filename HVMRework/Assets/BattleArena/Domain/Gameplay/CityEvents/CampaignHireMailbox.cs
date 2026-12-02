using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Online;
using BattleArena.Progression;
namespace BattleArena.CityEvents
{
    public sealed class CityInboxLetter
    {
        public string Key,Title,Body,Status;
        public bool CanTake,RichText;
        public int? Gold;
    }
}
