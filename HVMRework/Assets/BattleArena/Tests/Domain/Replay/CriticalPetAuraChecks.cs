using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;

internal static class CriticalPetAuraChecks
{
    const string Physical = "PHYSICAL_CRIT", Magic = "MAGICAL_CRIT";

    // The final two values are independently calculated from the published unit,
    // fourth-slot growth and 36 fused items, using a level 65 two-star pet.
    static readonly (int Pet, string Tag, string Stat, int Hero, int Attack, uint Seed, float At41, float At42)[] Cases = {
        (5103,"unholy",Magic,4,40,2654435761u,514.48f,524.48f),
        (5114,"beast",Magic,7,70,2654435761u,119.984f,120.184f),
        (5117,"dwarf",Physical,15,151,3668339987u,567.95f,577.95f),
        (5120,"ordu",Physical,8,81,3668339987u,518.936f,528.936f),
        (5130,"robot",Physical,14,141,3668339987u,536.24f,546.24f),
        (5131,"unholy",Magic,4,40,2654435761u,156.24f,156.74f),
        (5144,"sea_guards",Magic,5,50,1161830751u,89.8f,90.3f),
        (5149,"hunter",Physical,9,91,2654435761u,484.2f,494.2f),
        (5151,"unholy",Magic,4,40,2654435761u,70.77f,71.27f),
        (5153,"light",Magic,3,30,1161830751u,36.468f,36.968f),
        (5155,"hunter",Magic,9,90,1161830751u,44.468f,45.168f),
        (5167,"light",Magic,3,30,1161830751u,44.468f,45.168f)
    };

    static CampaignPetLoadout Pet(int id,int level,int rank=7) =>
        new CampaignPetLoadout(id,rank,65,2,0,1,1,21,level);
    static ArenaParty Party(CampaignPetLoadout pet,params int[] ids) => new ArenaParty {
        Companion=pet, Members=ids.Select(id=>new ArenaMember {UnitId=id,Rank=1,Level=65,Stars=2}).ToArray()
    };
    static BattleSession Match(FighterCatalog catalog,ArenaParty own,ArenaParty opponents,bool right,uint seed,int rules=22) =>
        global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?opponents:own,right?own:opponents,seed,90,8,rules);
    static void Require(bool success,string context)
    {
        if (!success) throw new InvalidDataException("Critical pet aura: "+context);
    }
    static void Close(float actual,float expected,string context)
    {
        Require(Math.Abs(actual-expected)<.002f,$"{context} expected {expected:R}, got {actual:R}");
    }
    static string Num(float value) => value.ToString("0.###",CultureInfo.InvariantCulture);

    sealed class Hit
    {
        public bool Critical;
        public long Tick;
        public float Rating, HpBefore, HpAfter, Damage, Power, Defense;
    }

    static Hit FirstHit(FighterCatalog catalog, int pet,int level,int hero,int skillId,string stat,bool right,uint seed)
    {
        var battle=Match(catalog,Party(level==0 ? null : Pet(pet,level),hero),Party(null,1),right,seed);
        var caster=(right?battle.Enemies:battle.Heroes)[0];
        var target=(right?battle.Heroes:battle.Enemies)[0];
        target.CastTime=90; // Isolate one cast, with range and target order equal in the paired battle.
        caster.PositionY=target.PositionY=0;
        caster.PositionX=right?40:-40;
        target.PositionX=-caster.PositionX;
        caster.CastTime=caster.AttackTimer=caster.GlobalTimer=0;
        foreach (var action in caster.AutomaticAbilities) action.CooldownRemaining=90;
        if (skillId==caster.UltimateSkillId)
        {
            caster.Energy=caster.MaxEnergy;
            Require(battle.ArenaBattle.QueueArenaUltimate(1,right?1:0,hero),"ultimate "+skillId);
        }
        Require(caster.TryGetAbility(skillId,out var skill),"attacker skill "+skillId);
        bool physical=skill.Skill.Fields.Number("damage_type")==1;
        Require(physical==(stat==Physical),"wrong damage type "+skillId);
        float defense=Math.Max(0,target.GetAttribute(physical?"PHYSICAL_ARMOR":"MAGIC_RESISTANCE")-
            caster.GetAttribute(physical?"PHYSICAL_ARMOR_PENETRATION":"IGNORE_MAGIC_RESISTANCE"));
        float power=skill.Number("base_value")+skill.Number("plus_mul")*caster.GetAttribute(skill.Skill.Fields.Text("plus_attr"));
        float initialHp=target.Health;
        Hit result=null;
        battle.EventRaised+=e=>{
            if (e.Kind!=BattleEventKind.Damage || e.IsPeriodic) return;
            Require(!battle.CompanionPart.IsCampaignPet(e.Actor),"fourth-slot pet delivered an attack");
            if (result!=null || e.Actor!=caster || e.Target!=target || e.SkillId!=skillId) return;
            float loss=initialHp-target.Health;
            Close(e.Amount,loss,"HP debited");
            Close(loss,(float)Math.Max(1,Math.Round(power*(e.IsCritical?1.5f:1f)*100f/(100f+defense))),"rounded damage");
            result=new Hit {Critical=e.IsCritical,Tick=battle.ArenaBattle.CurrentTick,Rating=caster.GetAttribute(stat),
                HpBefore=initialHp,HpAfter=target.Health,Damage=loss,Power=power,Defense=defense};
        };
        for (int tick=1;tick<=100 && result==null;tick++) battle.ArenaBattle.AdvanceArenaTo(tick);
        Require(result!=null,"no hit "+skillId+" for "+pet);
        return result;
    }

    public static void Run(FighterCatalog catalog,string path)
    {
        var ids=Cases.Select(c=>c.Pet).ToHashSet();
        for (int id=5101;id<=5168;id++)
            Require((TaggedCompanionAuras.MinimumVersion(id)==22)==ids.Contains(id),"rules registration "+id);
        var lines=new List<string> { "pet_id\taura_skill\ttag\tattribute\tseat\taura_level\taura_bonus\tseed\tattacker\ttarget\tattack_skill\ttick\trating_without\trating_with\tcritical_without\tcritical_with\thp_before\tdamage_without\tdamage_with\thp_after_without\thp_after_with" };
        foreach (var c in Cases)
        {
            Require(catalog.TryGetSkill(c.Pet*10+4,out var aura) && aura.Fields.Text("aura_tag")==c.Tag &&
                aura.Fields.Text("passive_attr")==c.Stat,"published skill "+c.Pet);
            int neutral=c.Tag=="light"?4:1;
            foreach (bool right in new[]{false,true})
            {
                ArenaParty Opposition() => Party(null,c.Hero,neutral);
                var locked=Match(catalog,Party(Pet(c.Pet,0,6),c.Hero,neutral),Opposition(),right,73);
                Close(locked.CompanionPart.PetAuraSkillId(right),0,"rank 6 "+c.Pet);
                Close((right?locked.Enemies:locked.Heroes)[0].GetAlliedAuraBonus(c.Stat),0,"rank 6 rating");
                var old=Match(catalog,Party(Pet(c.Pet,42),c.Hero,neutral),Opposition(),right,73,21);
                var empty=Match(catalog,Party(null,c.Hero,neutral),Opposition(),right,73,21);
                foreach (int tick in new[]{0,120})
                {
                    old.ArenaBattle.AdvanceArenaTo(tick);
                    empty.ArenaBattle.AdvanceArenaTo(tick);
                    Require(old.CompanionPart.PetActor(right)==null && old.ArenaBattle.ArenaStateHash()==empty.ArenaBattle.ArenaStateHash(),"v21 projection "+c.Pet);
                }
                foreach (int level in new[]{41,42})
                {
                    float power=level==41?c.At41:c.At42;
                    var sim=Match(catalog,Party(Pet(c.Pet,level),c.Hero,neutral),Opposition(),right,73);
                    var allies=right?sim.Enemies:sim.Heroes;
                    var foes=right?sim.Heroes:sim.Enemies;
                    Close(sim.CompanionPart.PetAuraSkillId(right),c.Pet*10+4,"slot 4");
                    Close(sim.CompanionPart.PetAuraStrength(right),power,"source strength "+c.Pet);
                    Close(allies[0].GetAttribute(c.Stat)-foes[0].GetAttribute(c.Stat),power,"matching ally");
                    Close(allies[0].GetAlliedAuraBonus(c.Stat==Magic?Physical:Magic),0,"other crit rating");
                    Close(allies[1].GetAlliedAuraBonus(c.Stat),0,"untagged ally");
                    Close(foes[0].GetAlliedAuraBonus(c.Stat),0,"matching enemy");
                    foes[0].CharmRemaining=1;
                    Close(foes[0].GetAlliedAuraBonus(c.Stat),power,"new ally");
                    foes[0].Health=0;
                    Close(foes[0].GetAlliedAuraBonus(c.Stat),0,"dead recipient");

                    var ordinary=FirstHit(catalog,c.Pet,0,c.Hero,c.Attack,c.Stat,right,c.Seed);
                    var enhanced=FirstHit(catalog,c.Pet,level,c.Hero,c.Attack,c.Stat,right,c.Seed);
                    Require(ordinary.Tick==enhanced.Tick && ordinary.HpBefore==enhanced.HpBefore &&
                        ordinary.Power==enhanced.Power && ordinary.Defense==enhanced.Defense,"changed control conditions");
                    Close(enhanced.Rating-ordinary.Rating,power,"rating at contact");
                    Require(!ordinary.Critical && enhanced.Critical && enhanced.Damage>ordinary.Damage &&
                        enhanced.HpAfter<ordinary.HpAfter,"paired critical HP for "+c.Pet);
                    lines.Add(string.Join("\t",c.Pet,c.Pet*10+4,c.Tag,c.Stat,right?1:0,level,Num(power),c.Seed,c.Hero,1,
                        c.Attack,ordinary.Tick,Num(ordinary.Rating),Num(enhanced.Rating),0,1,Num(enhanced.HpBefore),
                        Num(ordinary.Damage),Num(enhanced.Damage),Num(ordinary.HpAfter),Num(enhanced.HpAfter)));
                }
            }
        }
        if (!string.IsNullOrEmpty(path)) File.WriteAllLines(path,lines);
        Console.WriteLine("12 critical pet auras: 48 paired HP/critical contacts at levels 41/42, both seats, ranks 6/7 and v21 replay controls passed.");
    }
}
