using System;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using BattleArena.Pets;

internal static class CriticalBondChecks
{
    public static void Run(FighterCatalog catalog)
    {
        // Fixed paired trials demonstrate one changed contact per bond, without estimating frequencies.
        var seeds=new System.Collections.Generic.Dictionary<int,uint>{
            {5112,1161830751u},{5118,1013904226u},{5119,2654435761u},{5122,1422762592u},
            {5138,1605610326u},{5148,1161830751u},{5154,387276917u},{5163,3041712678u}
        };
        var pets=PetCatalog.Load().All.Where(p=>p.ConnectionStat=="PHYSICAL_CRIT" || p.ConnectionStat=="MAGICAL_CRIT").ToArray();
        if(pets.Length!=8) throw new Exception("Unexpected CRIT bond count.");
        foreach(var pet in pets)
        {
            int hero=pet.HeroIds.First(id=>catalog.TryGetFighter(id,out var f) && f.UnitType==1);
            bool magic=pet.ConnectionStat=="MAGICAL_CRIT";
            catalog.TryGetFighter(hero,out var fighter);
            int skill=magic ? fighter.AssignedSkills[0].SkillId : fighter.BasicSkillId;
            (bool crit,float hp,float rating) Hit(bool linked, uint seed)
            {
                var owner=new ArenaMember{UnitId=hero,Level=130,Rank=7,Stars=7,
                    Skills=magic ? new[]{new ArenaSkillLevel{SkillId=skill,Level=41}} : Array.Empty<ArenaSkillLevel>(),
                    PetBond=linked ? new ArenaPetBond{PetId=pet.Id,PetLevel=130,PetRank=12,Level=100} : null};
                var target=new ArenaMember{UnitId=1,Level=130,Rank=7,Stars=7};
                var battle=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,new ArenaParty{Members=new[]{owner}},
                    new ArenaParty{Members=new[]{target}},seed,60,40,rulesVersion:14);
                var actor=battle.Heroes[0];
                actor.PositionX=-10; actor.PositionY=0;
                battle.Enemies[0].PositionX=10; battle.Enemies[0].PositionY=0;
                battle.Enemies[0].StunRemaining=60;
                if(magic)
                {
                    actor.Energy=actor.MaxEnergy;
                    actor.UltimateTimer=0;
                    battle.ArenaBattle.QueueArenaUltimate(1,0,hero);
                }
                bool critical=false;
                float removed=0;
                battle.EventRaised+=e=>{
                    if(removed==0 && e.Kind==BattleEventKind.Damage && !e.IsPeriodic && e.Actor==actor && e.SkillId==skill)
                    { removed=e.Amount; critical=e.IsCritical; }
                };
                for(int turn=1;turn<=20 && removed==0;turn++) battle.ArenaBattle.AdvanceArenaTo(turn*30);
                if(removed==0) throw new Exception("Missing known direct contact for CRIT bond "+pet.Id);
                return (critical,removed,actor.GetAttribute(pet.ConnectionStat));
            }
            uint seed=seeds[pet.Id];
            var baseline=Hit(false,seed);
            var bonded=Hit(true,seed);
            float increase=pet.ConnectionBase+99*pet.ConnectionGrowth;
            if(Math.Abs(bonded.rating-baseline.rating-increase)>.01f) throw new Exception("Unexpected CRIT bond amount.");
            bool changed=!baseline.crit && bonded.crit && Math.Abs(bonded.hp-1.5f*baseline.hp)<=1;
            if(changed) Console.WriteLine($"CRIT bond {pet.Id}/{hero} skill {skill} seed {seed}: {baseline.rating} -> {bonded.rating}, {baseline.hp} -> {bonded.hp} HP.");
            if(!changed) throw new Exception("No changed critical hit for CRIT bond "+pet.Id);
        }
    }
}
