using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using BattleArena.Combat;
using BattleArena.Progression;
namespace BattleArena.Collection
{
    public sealed class HeroSkillParameter
    {
        public string Label;
        public double? Base, PerLevel, AtLevel, AtNextLevel;
    }
}
