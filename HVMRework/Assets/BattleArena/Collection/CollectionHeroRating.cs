using System;
using System.Collections.Generic;
using BattleArena.Combat;
using BattleArena.Items;
using BattleArena.Progression;

namespace BattleArena.Collection
{
    internal static class CollectionHeroRating
    {
        // This presentation score does not affect combat or service matchmaking.
        internal static int Read(FighterCatalog catalog, HeroProgress hero, BattleFighter actor)
            => (int)Math.Floor(Exact(catalog,actor,hero.SkillLevelOverride));

        internal static (int power,int? percent) ForCard(FighterCatalog catalog,HeroProgress hero,
            BattleFighter actor,int teamLevel,int maxHeroLevel)
        {
            var rating=Measure(catalog,hero,actor,teamLevel,maxHeroLevel);
            return ((int)Math.Floor(rating.power),rating.maximum>0?(int)Math.Floor(100*rating.power/rating.maximum.Value):null);
        }

        internal static (double power,double? maximum) Measure(FighterCatalog catalog,HeroProgress hero,
            BattleFighter actor,int teamLevel,int maxHeroLevel)
        {
            double power=Exact(catalog,actor,hero.SkillLevelOverride);
            if(!VerifiedKit(hero.unitId,hero.rank) || maxHeroLevel<=0) return (power,null);
            var items=ItemCatalog.Load();
            if(!items.TryGetEquipment(hero.unitId,1,out var rank)) return (power,null);
            while(rank.RequiredHeroLevel<=maxHeroLevel && items.TryGetEquipment(hero.unitId,rank.Rank+1,out var next))
                rank=next;
            if(!VerifiedKit(hero.unitId,rank.Rank)) return (power,null);
            var equipment=new int[rank.ItemIds.Length];
            var enchants=new int[equipment.Length];
            var enchantment=EquipmentEnchantmentCatalog.Load();
            for(int i=0;i<equipment.Length;i++)
            {
                if(!items.TryGetItem(rank.ItemIds[i],out var item) || item.RequiredHeroLevel>maxHeroLevel) continue;
                equipment[i]=item.Id;
                if(teamLevel>=enchantment.OpenLevel && item.Quality>1)
                    enchants[i]=enchantment.Grade(item.Quality)?.Points.Length??0;
            }
            var ideal=new BattleFighter(catalog,actor.Definition,1,maxHeroLevel,HeroCollectionRules.Load().IdealStars(teamLevel),
                false,false,0,1,1,equipment,default,_=>false,rank.Rank,(_,_)=>maxHeroLevel,
                enchantmentLevels:enchants);
            double maximum=Exact(catalog,ideal,_=>maxHeroLevel);
            return (power,maximum);
        }

        // Raven's rank-one card reads 124 (24%). His first two ranks of skills
        // use the single-event ultimate and the three-jump flock (skill 42).
        static bool VerifiedKit(int id,int rank) => id is 1 or 2 or 45 || id==4 && rank<=3;

        static double Exact(FighterCatalog catalog,BattleFighter actor,Func<int,int> skillLevel)
        {
            bool verified=VerifiedKit(actor.UnitId,actor.Rank);
            double attributes=0;
            foreach(var (key,weight) in SpaceportSquadRating.AttributeWeights)
            {
                double value=verified && key=="HP" ? actor.RawMaxHealth : actor.GetAttribute(key);
                attributes+=verified ? Round(value*weight) : value*weight;
            }
            if(!verified) return attributes/100;

            var learned=new List<BattleAbility>();
            var definition=actor.Definition;
            foreach(var slot in definition.AssignedSkills)
            {
                if(actor.Rank<slot.Fields.Number("unlock",1) || !catalog.TryGetSkill(slot.SkillId,out var skill)) continue;
                int level=skillLevel(skill.Id);
                if(level<0) level=(int)slot.Fields.Number("init_level",1);
                if(skill.Id==definition.BasicSkillId) level=1;
                else
                {
                    level+=(int)actor.GetAttribute("SKILL_LEVEL");
                    if(level<=0) continue;
                }
                learned.Add(new BattleAbility(skill,slot,0,level));
            }
            double energyPerSecond=0, auras=0;
            foreach(var ability in learned)
            {
                if(ability.Number("active_type")==1 && ability.Number("cost_mp")==0)
                    energyPerSecond+=ability.Number("gain_mp")/Cooldown(ability,15);
                // These are the two allied auras among the three recovered kits.
                if(ability.SkillId==15) auras+=3*100*ability.Number("base_value");
                if(ability.SkillId==24) auras+=3*60*ability.Number("base_value");
            }
            double total=Round((attributes+auras)/100);
            foreach(var ability in learned)
            {
                if(ability.SkillId==definition.BasicSkillId || ability.Number("active_type")!=1) continue;
                double cost=ability.Number("cost_mp");
                double frequency=cost>0 ? energyPerSecond/cost : 1/Cooldown(ability,12);
                double cadence=.18+Math.Max(.02,frequency);
                total+=ActivePoints(ability)*cadence/100;
            }
            return total;
        }

        static double Round(double value) => Math.Round(value,3,MidpointRounding.AwayFromZero);

        static double Cooldown(BattleAbility ability,double fallback)
        {
            double seconds=Math.Max(ability.Number("cd"),ability.Number("global_cd"));
            return seconds<=0 || seconds>=999 ? fallback : seconds;
        }

        static double ActivePoints(BattleAbility ability)
        {
            double damage=ability.Number("damage_type") switch {1 or 2 or 4=>40,3=>30,_=>0};
            double basePoints=damage*ability.Number("base_value")+50*Math.Max(0,ability.Number("knock_back"));
            // Source buff rows 6/3/21/32/258. Buff 32 applies both charm and silence.
            (int weight,double seconds) = (int)ability.Number("buff_id") switch
            {
                6 => (100,3d), 3 => (100,.8d), 21 => (70,4d), 32 => (220,3d), 258 => (100,6d), _ => (0,0d)
            };
            basePoints+=ability.Level*weight*(.96+.4*seconds);
            double radius=ability.Number("aoe_radius");
            double area=radius>0 ? 1+(radius-50)/200 : 1;
            if(ability.SkillId==450) area*=.4; // HeroForestPriestess scales her ultimate's area rating.
            // HeroArrow overrides the rating event count. The priestess has four
            // timeline hits. All other nonbasic starter active skills have one.
            int events=ability.SkillId switch {20=>9,450=>4,_=>1};
            double targets=ability.SkillId==42 ? ability.Number("chain_jumps") : 1;
            return basePoints*events*area*targets;
        }
    }
}
