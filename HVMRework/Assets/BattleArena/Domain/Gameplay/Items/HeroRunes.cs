using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.CityEvents;
namespace BattleArena.Progression
{
    [Serializable]
    public sealed class HeroRuneStack
    {
        public int group, quality, level;
        public long count;
        public bool Matches(int family,int grade,int rank) => group==family && quality==grade && level==rank;
        public bool Valid => group>=1 && group<=7 && quality>=1 && quality<=8 && level>=1 && count>0;
        public int SparkId => 4009+quality;
        public string Name => Names[group-1];
        public string Description => "Примените на героя, чтобы повысить его " + Attributes[group-1] + ".";
        static readonly string[] Names={"Руна здоровья","Руна силы","Руна магии","Руна физической защиты",
            "Руна магической защиты","Руна магического пробития","Руна физического пробития"};
        static readonly string[] Attributes={"здоровье","физическую атаку","магическую атаку","физическую защиту",
            "магическую защиту","магический критический удар","физический критический удар"};
        public static string FamilyName(int group) => Names[group-1];
    }

    [Serializable]
    public sealed class ValorPassPurchase
    {
        public int donateId;
        public long lastPurchasedAt;
    }
}
