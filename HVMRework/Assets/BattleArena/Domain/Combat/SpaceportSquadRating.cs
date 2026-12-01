using System;
using System.Linq;
using BattleArena.Campaign;

namespace BattleArena.Combat
{
    public static class SpaceportSquadRating
    {
        static readonly (string name,int weight)[] PortWeights={
            ("HP",4),("PHYSICAL_DAMAGE",60),("MAGIC_STRENGTH",30),("PHYSICAL_ARMOR",200),("MAGIC_RESISTANCE",200),
            ("PHYSICAL_CRIT",125),("MAGICAL_CRIT",125),("HP_RECOVERY",6),("ENERGY_RECOVERY",15),("DODGE",100),
            ("HIT",200),("PHYSICAL_ARMOR_PENETRATION",400),("IGNORE_MAGIC_RESISTANCE",400),("VAMPIREV",60),
            ("REDUCE_ENERGY_CONSUMPTION",125),("HEAL",300),("SKILL_LEVEL",2000),("SILENCE_RESISTANCE_RATE",150),
            ("HEAL_MOD",500),("PHYSICAL_IMMUNE",100),("MAGICAL_IMMUNE",100),("ENERGY_SUPPLY",200),("HASTEV",100)};

        internal static System.Collections.Generic.IEnumerable<(string name,int weight)> AttributeWeights
        {
            get { foreach(var row in PortWeights) yield return row; }
        }

        public static double Member(FighterCatalog catalog,ArenaMember member,int rulesVersion)
        {
            if(!catalog.TryGetFighter(member.UnitId,out var definition)) throw new ArgumentException("Unknown port fighter.");
            var skills=member.Skills??Array.Empty<ArenaSkillLevel>();
            var actor=new BattleFighter(catalog,definition,1,member.Level,member.Stars,false,false,0,1,1,member.Equipment,
                default(CampaignRankStats),_=>false,member.Rank,(_,skill)=>skills.FirstOrDefault(s=>s.SkillId==skill)?.Level??-1,
                rulesVersion:rulesVersion,petBond:member.PetBond,enchantmentLevels:member.Enchantments);
            return PortWeights.Sum(w=>w.weight*(double)actor.GetAttribute(w.name))/100d;
        }
        public static int Party(FighterCatalog catalog,ArenaMember[] members,int version) =>
            Math.Max(1,(int)Math.Floor(members.Sum(m=>Member(catalog,m,version))));
    }
}
