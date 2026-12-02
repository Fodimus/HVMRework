using System;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using BattleArena.Pets;

internal static class AccuracyBondChecks
{
    public static void Run(FighterCatalog catalog)
    {
        foreach (int petId in new[]{5135,5143,5161})
        {
            var pet=PetCatalog.Load().Get(petId);
            int hero=pet.HeroIds.First(id=>catalog.TryGetFighter(id,out var owner) &&
                catalog.TryGetSkill(owner.BasicSkillId,out var basic) && basic.Fields.Number("damage_type")==1);
            const uint seed=2654435761u;
            (BattleEventKind result,float hp,float hit) First(bool linked)
            {
                var owner=new ArenaMember {UnitId=hero,Level=130,Stars=7,Rank=7,
                    PetBond=linked ? new ArenaPetBond {PetId=petId,PetLevel=130,PetRank=12,Level=100} : null};
                var left=new ArenaParty {Members=new[]{owner}};
                var right=new ArenaParty {Members=new[]{new ArenaMember {UnitId=1,Level=130,Stars=7,Rank=7}},
                    Companion=new CampaignPetLoadout(5105,7,110,2,0,1,1,21,41)};
                var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,left,right,seed,60,20,rulesVersion:13);
                var fighter=fight.Heroes[0];
                BattleEventKind? outcome=null;
                float removed=0;
                fight.EventRaised+=e=>{
                    if(outcome!=null || e.Actor!=fighter || e.SkillId!=fighter.Definition.BasicSkillId ||
                        (e.Kind!=BattleEventKind.Miss && e.Kind!=BattleEventKind.Damage)) return;
                    outcome=e.Kind; removed=e.Amount;
                };
                for(int turn=1;turn<=25 && outcome==null;turn++) fight.ArenaBattle.AdvanceArenaTo(turn*30);
                if(outcome==null) throw new Exception("No physical contact for pet bond "+petId);
                return (outcome.Value,removed,fighter.GetAttribute("HIT"));
            }
            var before=First(false);
            var after=First(true);
            float increase=pet.ConnectionBase+99*pet.ConnectionGrowth;
            if(Math.Abs(after.hit-before.hit-increase)>0.005f) throw new Exception("Incorrect owner HIT increase.");
            bool changed=before.result==BattleEventKind.Miss && before.hp==0 && after.result==BattleEventKind.Damage && after.hp>0;
            if(changed) Console.WriteLine($"HIT bond {petId}/{hero} seed {seed}: {before.hit} -> {after.hit}, miss -> {after.hp} HP.");
            if(!changed) throw new Exception("HIT link never changed the first physical contact: "+petId);
        }
    }
}
