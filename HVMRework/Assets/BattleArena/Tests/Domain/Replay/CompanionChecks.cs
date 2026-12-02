using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena;
using BattleArena.Combat;

internal static class CompanionChecks
{
    static ArenaParty Party(int hero, CampaignPetLoadout pet=null) => new ArenaParty {
        Members=new[]{new ArenaMember{UnitId=hero,Level=150,Stars=7,Rank=7}}, Companion=pet };

    public static void Run(FighterCatalog catalog)
    {
        var mine = new CampaignPetLoadout(5110,2,50,3,5,11,7);
        var left=Party(1,mine);
        var right=Party(8,mine);
        BattleSession Match(int version) => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,left,right,771u,60,20,rulesVersion:version);
        var old = Match(10);
        if (old.CompanionPart.PetActor(false)!=null || old.CompanionPart.PetActor(true)!=null) throw new Exception("Active pet in old rules.");
        var battle=Match(11);
        var arms=new long[2];
        var explosions=new long[2];
        var damage=new float[2];
        var bonus = new float[2];
        battle.EventRaised += e =>
        {
            if (!battle.CompanionPart.IsCampaignPet(e.Actor)) return;
            var side=e.Actor.IsEnemy?1:0;
            if (e.Kind==BattleEventKind.PetMineArmed && arms[side]==0) arms[side]=battle.ArenaBattle.CurrentTick;
            if (e.Kind==BattleEventKind.PetMineExploded && explosions[side]==0) explosions[side]=battle.ArenaBattle.CurrentTick;
            if (e.Kind!=BattleEventKind.Damage) return;
            if (e.Actor.IsEnemy==e.Target.CombatEnemySide) throw new Exception("Friendly mine damage.");
            if (e.SkillId==51101) damage[side]+=e.Amount;
            if (e.SkillId==51102) bonus[side]+=e.Amount;
        };
        battle.ArenaBattle.AdvanceArenaTo(450);
        string pending=battle.ArenaBattle.ArenaStateHash();
        if (battle.CompanionPart.PetTarget(false)!=battle.Enemies[0] || battle.CompanionPart.PetTarget(true)!=battle.Heroes[0] ||
            battle.CompanionPart.PetRemainingSeconds(false)!=3 || battle.Heroes.Count!=1 || battle.Enemies.Count!=1)
            throw new Exception("Pending mine, timer, or roster differs.");
        var restored=Match(11);
        restored.ArenaBattle.AdvanceArenaTo(450);
        if (restored.ArenaBattle.ArenaStateHash()!=pending) throw new Exception("Armed checkpoint changed after replay.");
        battle.ArenaBattle.AdvanceArenaTo(540); restored.ArenaBattle.AdvanceArenaTo(540);
        if (battle.ArenaBattle.ArenaStateHash()!=restored.ArenaBattle.ArenaStateHash()) throw new Exception("Explosion checkpoint differs.");
        for (int i=0;i<2;i++)
            if (arms[i]!=450 || explosions[i]!=540 || damage[i]<=0 || bonus[i]<=0)
                throw new Exception($"Bad mine trace for seat {i}: {arms[i]}, {explosions[i]}, {damage[i]}, {bonus[i]}");

        var noPet=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(1),Party(8),771u,60,20,rulesVersion:10);
        old.ArenaBattle.AdvanceArenaTo(900); noPet.ArenaBattle.AdvanceArenaTo(900);
        if (old.ArenaBattle.ArenaStateHash()!=noPet.ArenaBattle.ArenaStateHash()) throw new Exception("Archived checkpoint includes a pet.");
        var noTank=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(1,mine),Party(2),771u,60,20,rulesVersion:11);
        float basic=0,extra=0;
        noTank.EventRaised+=e=>{
            if(e.Kind!=BattleEventKind.Damage || !noTank.CompanionPart.IsCampaignPet(e.Actor))return;
            if(e.SkillId==51101) basic+=e.Amount;
            if(e.SkillId==51102) extra+=e.Amount;
        };
        noTank.ArenaBattle.AdvanceArenaTo(540);
        if(basic<=0 || extra!=0) throw new Exception("Unexpected tank bonus against an archer.");
        Console.WriteLine($"Bombardier v11: arms 450/450, bursts 540/540, mine HP {damage[0]}/{damage[1]}, tank bonus {bonus[0]}/{bonus[1]}, archer bonus 0.");
        CheckExpandedSquads(catalog);
    }

    static void CheckExpandedSquads(FighterCatalog catalog)
    {
        var screamer=new CampaignPetLoadout(5104,7,110,8,5,11,7,24,43);
        var octopus=new CampaignPetLoadout(5105,7,110,7,9,15,9,26,45);
        var bombardier=new CampaignPetLoadout(5110,7,110,7,9,15,9,26,45);
        var oldBomb=new CampaignPetLoadout(5110,7,110,7,9,15,9);
        BattleSession Match(CampaignPetLoadout left,CampaignPetLoadout right,int version) =>
            global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,Party(8,left),Party(1,right),771u,60,20,rulesVersion:version);

        var projected=Match(screamer,bombardier,11);
        var plain=Match(null,oldBomb,11);
        projected.ArenaBattle.AdvanceArenaTo(700);
        plain.ArenaBattle.AdvanceArenaTo(700);
        if (projected.CompanionPart.PetActor(false)!=null || projected.CompanionPart.PetActor(true)?.UnitId!=5110 ||
            projected.ArenaBattle.ArenaStateHash()!=plain.ArenaBattle.ArenaStateHash()) throw new Exception("Mixed v11 pet projection differs.");

        foreach (bool reverse in new[]{false,true})
        {
            var left=reverse ? octopus : screamer;
            var right=reverse ? screamer : octopus;
            var battle=Match(left,right,12);
            var restored=Match(left,right,12);
            var loss=new Dictionary<int,float>();
            var count=new Dictionary<int,int>();
            battle.EventRaised+=e=>{
                if (!battle.CompanionPart.IsCampaignPet(e.Actor) || e.Kind!=BattleEventKind.Damage) return;
                if (e.Target==null || e.Target.CombatEnemySide==e.Actor.CombatEnemySide || e.Amount<=0)
                    throw new Exception("Invalid companion damage target.");
                loss.TryGetValue(e.SkillId,out float old);
                count.TryGetValue(e.SkillId,out int n);
                loss[e.SkillId]=old+e.Amount; count[e.SkillId]=n+1;
            };
            foreach(int tick in new[]{245,300,390,610})
            {
                battle.ArenaBattle.AdvanceArenaTo(tick);
                restored.ArenaBattle.AdvanceArenaTo(tick);
                if (battle.ArenaBattle.ArenaStateHash()!=restored.ArenaBattle.ArenaStateHash()) throw new Exception("Pet checkpoint drift at "+tick);
            }
            void Expected(int skill,int hits,float removed)
            {
                if (!loss.TryGetValue(skill,out float value) || count[skill]!=hits || Math.Abs(value-removed)>0.01f)
                    throw new Exception($"Companion {skill}: expected {hits} hits removing {removed} HP, got {value}.");
            }
            Expected(51041,2,reverse?7464:7978);
            Expected(51042,2,reverse?5796:6196);
            Expected(51043,4,6849);
            Expected(51051,11,9013.125f);
            Console.WriteLine($"Companions v12 {left.Id}/{right.Id}: " +
                string.Join(", ",new[]{51041,51042,51043,51051}.Select(skill=>$"{skill} {count[skill]} hits/{loss[skill]} HP")));
        }
    }
}
