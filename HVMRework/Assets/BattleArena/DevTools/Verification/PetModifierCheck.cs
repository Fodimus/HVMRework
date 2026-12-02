#if UNITY_EDITOR || DEVELOPMENT_BUILD
using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena.Combat;

namespace BattleArena.Verification
{
    public static class PetModifierCheck
    {
        static ArenaParty Party(CampaignPetLoadout pet) => new ArenaParty {
            Companion=pet,Members=new[]{15,2,8}.Select(id=>new ArenaMember{UnitId=id,Level=55,Rank=1,Stars=2}).ToArray()
        };
        static void Check(bool passed,string rule)
        {
            if (!passed) throw new InvalidOperationException("Pet modifiers: "+rule);
        }
        static bool Near(float actual,float expected) => Math.Abs(actual-expected)<.025f;

        static void VerifyMine(bool right,bool unlocked)
        {
            var loadout=new CampaignPetLoadout(5110,unlocked ? 7 : 3,55,2,0,2,2,unlocked ? 21 : 0,unlocked ? 41 : 0);
            var petSide=Party(loadout);
            var other=Party(null);
            var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),right?other:petSide,right?petSide:other,712,90,30);
            foreach (var f in battle.Heroes.Concat(battle.Enemies)) { f.StunRemaining=100; f.PositionY=0; }
            var targets=right?battle.Heroes:battle.Enemies;
            var allies=right?battle.Enemies:battle.Heroes;
            float sign=right?-1:1;
            var center=targets[0]; var edge=targets[1]; var outside=targets[2];
            center.PositionX=0; edge.PositionX=300*sign; outside.PositionX=301*sign;
            edge.Health=center.Health*.70f; outside.Health=center.Health*.65f;
            float initial=edge.Health;
            var pulses=new List<long>(); bool hitFromMine=false;
            battle.EventRaised+=e=>{
                if (e.Target!=edge || e.Actor!=battle.CompanionPart.PetActor(right)) return;
                if (e.Kind==BattleEventKind.PeriodicDamage && e.SkillId==51103)
                {
                    Check(Near(e.Amount,699.5f),"magnetic damage per second"); pulses.Add(battle.ArenaBattle.CurrentTick);
                }
                if (e.Kind==BattleEventKind.Damage && e.SkillId==51101) hitFromMine=true;
            };
            Check(Near(allies[0].GetAlliedAuraBonus("MAGIC_RESISTANCE"),unlocked?165.36f:0) &&
                allies.Skip(1).Concat(targets).All(f=>f.GetAlliedAuraBonus("MAGIC_RESISTANCE")==0),"Protectorate tag and camp");
            battle.ArenaBattle.AdvanceArenaTo(480);
            Check(battle.CompanionPart.PetTarget(right)==center && edge.PositionX==300*sign && pulses.Count==0,"arming");
            battle.ArenaBattle.AdvanceArenaTo(509);
            Check(edge.Health==initial && pulses.Count==0,"no HP loss on contact");
            battle.ArenaBattle.AdvanceArenaTo(510);
            Check(Near(edge.PositionX,(unlocked?200:300)*sign) && Near(initial-edge.Health,unlocked?699.5f:0),"one second of movement and HP");
            battle.ArenaBattle.AdvanceArenaTo(570);
            Check(outside.PositionX==301*sign && Near(edge.PositionX,(unlocked?0:300)*sign) && hitFromMine==unlocked,
                "edge at 300 joins blast, 301 stays outside");
            Check(pulses.SequenceEqual(unlocked ? new long[]{510,540,570} : Array.Empty<long>()),"three ticks including detonation");
        }

        public static string Run()
        {
            foreach (bool right in new[]{false,true})
            {
                VerifyMine(right,true); VerifyMine(right,false);
                var trained=Party(new CampaignPetLoadout(5105,7,55,2,0,2,2,21,41));
                var other=Party(null);
                var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(FighterCatalog.Load(),right?other:trained,right?trained:other,712);
                var allies=right?battle.Enemies:battle.Heroes;
                var foes=right?battle.Heroes:battle.Enemies;
                Check(allies.All(f=>Near(f.GetAttribute("HIT"),0)) && foes.All(f=>Near(f.GetAttribute("HIT"),-114.268f)),
                    "hostile accuracy aura on both seats");
            }
            return "Magnetic mine: 3 x 699.5 HP at 510/540/570, pull 100/s, r=300; dwarf resistance +165.36; hostile HIT -114.268";
        }
    }
}
#endif
