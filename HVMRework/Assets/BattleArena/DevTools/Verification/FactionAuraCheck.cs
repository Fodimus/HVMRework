#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using BattleArena.Combat;
using UnityEngine;

namespace BattleArena.Verification
{
    public static class FactionAuraCheck
    {
        // Independent published values at the unlock level and the next level's increments.
        static readonly (int owner,int skill,int tagged,string tag,string attr,float full,float other,float growth,float otherGrowth)[] Rows =
        {
            (8,85,505,"ordu","MAGIC_RESISTANCE",304,152,5,2.5f),
            (19,196,4,"unholy","MAGIC_RESISTANCE",304,152,5,2.5f),
            (51,515,4,"unholy","MAGIC_STRENGTH",184,92,3,1.5f),
            (56,565,506,"robot","PHYSICAL_ARMOR",170,73,2.8f,1.2f),
            (504,5045,4,"unholy","PHYSICAL_DAMAGE",304,152,5,2.5f),
            (505,5055,8,"ordu","PHYSICAL_ARMOR_PENETRATION",16,8,.2f,.1f),
            (506,5065,56,"robot","PHYSICAL_DAMAGE",304,152,5,2.5f),
            (509,5095,1,"light","MAGIC_STRENGTH",800,302,10,5),
            (516,5165,1,"light","INTELLIGENCE",380,91,3,1.5f),
            (526,5264,5,"sea_guards","AGILITY",130,61,3,1.5f)
        };

        static ArenaMember Hero(int id,int rank=1,int level=90,int skill=0,int trained=0) =>
            new ArenaMember {UnitId=id,Rank=rank,Level=level,
                Skills=skill==0?null:new[]{new ArenaSkillLevel {SkillId=skill,Level=trained}}};
        static ArenaParty Party(params ArenaMember[] members)=>new ArenaParty {Members=members};
        static BattleSession Fight(FighterCatalog catalog,ArenaParty left,ArenaParty right,int version=16) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,left,right,19,healthMultiplier:4,rulesVersion:version);
        static void Require(bool valid,string message)
        {
            if(!valid)throw new InvalidOperationException("Faction auras: "+message);
        }
        static void Near(float actual,float expected,string message) =>
            Require(Math.Abs(actual-expected)<.002f,$"{message}: expected {expected}, got {actual}");

        static void CheckRows(FighterCatalog catalog)
        {
            foreach(var row in Rows)
            {
                int rank=row.skill==5264?7:12, level=row.skill==5264?41:61;
                Require(global::BattleArena.Combat.FactionAurasPart.TryGetFactionAura(row.skill,out var tag,out var attr,out var field) &&
                    tag==row.tag && attr==row.attr && field==(row.skill==5165 || row.skill==5264?"script_args[6]":"script_args[1]"),"metadata "+row.skill);
                ArenaParty Team(int r,int l,int n)=>Party(Hero(row.owner,r,l,row.skill,n),Hero(row.tagged),Hero(2));
                void Bonuses(IReadOnlyList<BattleFighter> team,float full,float other)
                {
                    Near(team[0].GetAlliedAuraBonus(row.attr),full,"self "+row.skill);
                    Near(team[1].GetAlliedAuraBonus(row.attr),full,"matching ally "+row.skill);
                    Near(team[2].GetAlliedAuraBonus(row.attr),other,"other ally "+row.skill);
                }
                foreach(bool mirror in new[]{false,true})
                {
                    var a=Team(rank,level,level);var b=Team(rank,level+1,level+1);
                    var fight=Fight(catalog,mirror?b:a,mirror?a:b);
                    Bonuses(mirror?fight.Enemies:fight.Heroes,row.full,row.other);
                    Bonuses(mirror?fight.Heroes:fight.Enemies,row.full+row.growth,row.other+row.otherGrowth);
                }
                var locked=Fight(catalog,Team(rank-1,level,level),Team(rank,level-1,level-1));
                Bonuses(locked.Heroes,0,0);Bonuses(locked.Enemies,0,0);
                var untrained=Fight(catalog,Team(rank,level,0),Team(rank,level,level-1));
                Bonuses(untrained.Heroes,0,0);Bonuses(untrained.Enemies,0,0);
                var legacy=Fight(catalog,Team(rank,level,level),Team(rank,level+1,level+1),15);
                Bonuses(legacy.Heroes,0,0);Bonuses(legacy.Enemies,0,0);
                Require(!legacy.Heroes[0].TryGetAbility(row.skill,out _) && !legacy.Enemies[0].TryGetAbility(row.skill,out _),"v15 "+row.skill);
            }
        }

        static void CheckAllegiance(FighterCatalog catalog)
        {
            var battle=Fight(catalog,Party(Hero(19,12),Hero(8,12),Hero(4),Hero(505)),Party(Hero(4),Hero(505)));
            var lord=battle.Heroes[0];var orc=battle.Heroes[1];
            var raven=battle.Heroes[2];var partner=battle.Heroes[3];var foe=battle.Enemies[0];
            void AssertBoth(float leftUnholy,float leftOrc,float rightUnholy,float leftSteal,float rightSteal)
            {
                Near(raven.GetAlliedAuraBonus("MAGIC_RESISTANCE"),leftUnholy,"summed unholy");
                Near(partner.GetAlliedAuraBonus("MAGIC_RESISTANCE"),leftOrc,"summed ordu");
                Near(foe.GetAlliedAuraBonus("MAGIC_RESISTANCE"),rightUnholy,"opposing sum");
                Near(raven.GetAlliedAuraBonus("VAMPIREV"),leftSteal,"194 on allied team");
                Near(foe.GetAlliedAuraBonus("VAMPIREV"),rightSteal,"194 on opposite team");
            }
            AssertBoth(456,456,0,6.3f,0);
            lord.CharmRemaining=1;AssertBoth(152,304,304,0,6.3f);
            lord.CharmRemaining=0;AssertBoth(456,456,0,6.3f,0);
            orc.Health=0;AssertBoth(304,152,0,6.3f,0);
            lord.Health=0;AssertBoth(0,0,0,0,0);
        }

        static void CheckDerived(FighterCatalog catalog)
        {
            var a=Party(Hero(516,12),Hero(526,7),Hero(5),Hero(1),Hero(4));var b=Party(Hero(5));
            var fight=Fight(catalog,a,b);var reference=Fight(catalog,a,b,15);
            void Compare(BattleFighter unit,BattleFighter baseline,float agi,float intel)
            {
                float difference(string key)=>unit.GetAttribute(key)-baseline.GetAttribute(key);
                float main=unit.Definition.UnitFields.Text("main_attrib") switch {"AGILITY"=>agi,"INTELLIGENCE"=>intel,_=>0};
                Near(difference("AGILITY"),agi,"AGI");
                Near(difference("INTELLIGENCE"),intel,"INT");
                Near(difference("PHYSICAL_DAMAGE"),main+.4f*agi,"main and agility damage");
                Near(difference("MAGIC_STRENGTH"),2.4f*intel,"derived magic");
                Near(difference("PHYSICAL_ARMOR"),.08f*agi,"derived armor");
                Near(difference("MAGIC_RESISTANCE"),.1f*intel,"derived resistance");
                Near(difference("PHYSICAL_CRIT"),.4f*agi,"derived crit");
                Near(difference("HP"),0,"max HP"); Near(difference("MAGICAL_CRIT"),0,"magic crit");
            }
            Compare(fight.Heroes[0],reference.Heroes[0],61,380);
            Compare(fight.Heroes[2],reference.Heroes[2],130,91);
            Compare(fight.Heroes[3],reference.Heroes[3],61,380);
            Compare(fight.Heroes[4],reference.Heroes[4],61,91);
            fight.Heroes[0].CharmRemaining=1;
            Compare(fight.Heroes[2],reference.Heroes[2],130,0);
            Compare(fight.Enemies[0],reference.Enemies[0],0,91);
            fight.Heroes[0].CharmRemaining=0;
            Compare(fight.Heroes[2],reference.Heroes[2],130,91);
            fight.Heroes[0].Health=0;fight.Heroes[1].Health=0;
            Compare(fight.Heroes[2],reference.Heroes[2],0,0);
        }

        static int MerlinContact(FighterCatalog catalog,bool mirror)
        {
            var a=Party(Hero(516,12),Hero(509,12));var b=Party(Hero(1),Hero(19,12));
            var fight=Fight(catalog,mirror?b:a,mirror?a:b);var legacy=Fight(catalog,mirror?b:a,mirror?a:b,15);
            var actor=(mirror?fight.Enemies:fight.Heroes)[0];var target=(mirror?fight.Heroes:fight.Enemies)[0];
            var baseline=(mirror?legacy.Enemies:legacy.Heroes)[0];var victim=(mirror?legacy.Heroes:legacy.Enemies)[0];
            Require(actor.TryGetAbility(5163,out var beam),"Merlin beam");
            float power=beam.Number("base_value")+beam.Number("plus_mul")*(baseline.GetAttribute("MAGIC_STRENGTH")+800+2.4f*380);
            float resistance=victim.GetAttribute("MAGIC_RESISTANCE")+152-actor.GetAttribute("IGNORE_MAGIC_RESISTANCE");
            bool critical=false;
            fight.EventRaised+=e=>{if(e.SkillId==5163 && e.Kind==BattleEventKind.Damage && e.Target==target)critical=e.IsCritical;};
            float start=target.Health;
            float actual=CombatAlliedAuraCheck.FirstEffect(fight,actor,target,5163,false);
            Near(actual,Mathf.Round(power*(critical?1.5f:1f)*100/(100+Math.Max(0,resistance))),"physical HP loss by magic beam");
            Near(start-target.Health,actual,"beam HP");
            return (int)actual;
        }

        public static string Run()
        {
            var catalog=FighterCatalog.Load();
            CheckRows(catalog);CheckAllegiance(catalog);CheckDerived(catalog);
            int left=MerlinContact(catalog,false), right=MerlinContact(catalog,true);
            return $"FACTION_AURAS_OK ten assignments, both levels and sides, rank/level, faction and fallback, stacked sources, 194+196, primary stats, charm/death/v15; Merlin hit {left}/{right}";
        }
    }
}
#endif
