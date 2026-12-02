using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;

internal static class UtilityPetAuraChecks
{
    // Fixed expected powers are computed directly from the published rows by source_rows.py:
    // level 65, two stars, six fused ranks; the six current equipment slots are empty.
    sealed class Spec
    {
        internal readonly int Pet, Hero, Skill;
        internal readonly string Tag, Stat;
        internal readonly float At41, At42;
        internal Spec(int pet,string tag,string stat,int hero,int skill,float at41,float at42)
        { Pet=pet; Tag=tag; Stat=stat; Hero=hero; Skill=skill; At41=at41; At42=at42; }
    }

    static readonly Spec[] Cases={
        new Spec(5102,"hunter","HIT",9,91,106.838f,106.938f),
        new Spec(5106,"beast","DODGE",7,11,119.408f,119.508f),
        new Spec(5122,"hunter","HIT",9,91,58.94f,59.04f),
        new Spec(5147,"hunter","VAMPIREV",9,91,60.67f,60.97f),
        new Spec(5152,"unholy","VAMPIREV",4,41,98.62f,99.32f),
        new Spec(5154,"light","HIT",1,11,78.62f,78.82f),
        new Spec(5159,"hunter","PHYSICAL_ARMOR_PENETRATION",9,91,50.56f,50.86f),
        new Spec(5160,"hunter","IGNORE_MAGIC_RESISTANCE",9,90,109.8f,110.8f),
        new Spec(5164,"ordu","PHYSICAL_ARMOR_PENETRATION",8,81,82.62f,82.92f)
    };

    static void Require(bool ok,string description)
    { if (!ok) throw new InvalidDataException("Utility pet aura: "+description); }
    static void Close(float actual,float expected,string description)
    { Require(Math.Abs(actual-expected)<.006f,description+$" expected {expected:R}, got {actual:R}"); }
    static string N(float x) => x.ToString("0.#####",CultureInfo.InvariantCulture);
    static CampaignPetLoadout Pet(int id,int aura,int rank=7) =>
        new CampaignPetLoadout(id,rank,65,2,0,1,1,21,aura);
    static ArenaMember Member(int unit,int level=65,int rank=1) =>
        new ArenaMember {UnitId=unit,Rank=rank,Level=level,Stars=2};
    static ArenaParty Party(CampaignPetLoadout pet,params ArenaMember[] team) =>
        new ArenaParty { Members=team,Companion=pet };
    static BattleSession Open(FighterCatalog catalog,ArenaParty own,ArenaParty enemy,bool right,uint seed,int rules) =>
        global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?enemy:own,right?own:enemy,seed,90,8,rules);

    static void CheckRecipients(FighterCatalog catalog,Spec spec,bool right)
    {
        int neutral=spec.Tag=="light"?4:1;
        ArenaParty Side(CampaignPetLoadout pet) => Party(pet,Member(spec.Hero),Member(neutral));
        var legacy=Open(catalog,Side(Pet(spec.Pet,42)),Side(null),right,73,22);
        var legacyEmpty=Open(catalog,Side(null),Side(null),right,73,22);
        foreach (int tick in new[]{0,120})
        {
            legacy.ArenaBattle.AdvanceArenaTo(tick);
            legacyEmpty.ArenaBattle.AdvanceArenaTo(tick);
            Require(legacy.CompanionPart.PetActor(right)==null && legacy.ArenaBattle.ArenaStateHash()==legacyEmpty.ArenaBattle.ArenaStateHash(),"legacy projection "+spec.Pet);
        }
        var locked=Open(catalog,Side(Pet(spec.Pet,0,6)),Side(null),right,73,23);
        Require(locked.CompanionPart.PetAuraSkillId(right)==0,"rank six unlock");
        Close((right?locked.Enemies:locked.Heroes)[0].GetAlliedAuraBonus(spec.Stat),0,"rank six recipient");
        foreach (int level in new[]{41,42})
        {
            var fight=Open(catalog,Side(Pet(spec.Pet,level)),Side(null),right,73,23);
            var allies=right?fight.Enemies:fight.Heroes;
            var foes=right?fight.Heroes:fight.Enemies;
            float expected=level==41?spec.At41:spec.At42;
            Require(fight.CompanionPart.PetAuraSkillId(right)==spec.Pet*10+4,"published fourth slot");
            Close(fight.CompanionPart.PetAuraStrength(right),expected,"pet coefficient");
            Close(allies[0].GetAttribute(spec.Stat)-foes[0].GetAttribute(spec.Stat),expected,"living eligible ally");
            Close(allies[1].GetAlliedAuraBonus(spec.Stat),0,"other tag");
            Close(foes[0].GetAlliedAuraBonus(spec.Stat),0,"matching enemy");
            foes[0].CharmRemaining=1;
            Close(foes[0].GetAlliedAuraBonus(spec.Stat),expected,"eligible charmed opponent");
            allies[0].CharmRemaining=1;
            Close(allies[0].GetAlliedAuraBonus(spec.Stat),0,"departed side");
            foes[0].Health=0;
            Close(foes[0].GetAlliedAuraBonus(spec.Stat),0,"dead eligible recipient");
        }
    }

    sealed class Contact
    {
        internal int Attacker,Target;
        internal long Tick;
        internal bool Miss,Critical;
        internal float Rating,Hit,Dodge,Penetration,Defense,Power,VampCoefficient,HealMultiplier,
            OwnBefore,OwnAfter,TargetBefore,TargetAfter,Damage,Heal;
    }

    static Contact First(FighterCatalog catalog,Spec spec,bool right,uint seed,int auraLevel)
    {
        bool defend=spec.Stat=="DODGE";
        var companion=auraLevel==0?null:Pet(spec.Pet,auraLevel);
        // An enemy Octopus supplies a genuine negative HIT rating. Keeping it on both
        // sides of the comparison allows positive HIT to prevent an actual miss.
        var enemyPet=spec.Stat=="HIT"?new CampaignPetLoadout(5105,7,110,2,0,1,1,21,41):null;
        var own=Party(companion,Member(spec.Hero));
        var enemy=Party(enemyPet,Member(1,defend?65:130,defend?1:7));
        var fight=Open(catalog,own,enemy,right,seed,23);
        var recipient=(right?fight.Enemies:fight.Heroes)[0];
        var opponent=(right?fight.Heroes:fight.Enemies)[0];
        var actor=defend?opponent:recipient;
        var target=defend?recipient:opponent;
        target.CastTime=90;
        actor.PositionY=target.PositionY=0;
        actor.PositionX=actor.IsEnemy?40:-40;
        target.PositionX=-actor.PositionX;
        actor.CastTime=actor.AttackTimer=actor.GlobalTimer=0;
        foreach (var action in actor.AutomaticAbilities) action.CooldownRemaining=90;
        Require(actor.TryGetAbility(spec.Skill,out var attack),"missing selected attack "+spec.Skill);
        if (spec.Skill==actor.UltimateSkillId)
        {
            actor.Energy=actor.MaxEnergy;
            Require(fight.ArenaBattle.QueueArenaUltimate(1,actor.IsEnemy?1:0,actor.UnitId),"ultimate not queued");
        }
        if (spec.Stat=="VAMPIREV") actor.Health=(float)Math.Floor(actor.MaxHealth*.5f);
        bool magic=attack.Number("damage_type")==2;
        var hit=new Contact {Attacker=actor.UnitId,Target=target.UnitId,OwnBefore=actor.Health,TargetBefore=target.Health,
            Rating=recipient.GetAttribute(spec.Stat), Hit=actor.GetAttribute("HIT"),Dodge=target.GetAttribute("DODGE"),
            Power=attack.Number("base_value")+attack.Number("plus_mul")*actor.GetAttribute(attack.Skill.Fields.Text("plus_attr")),
            VampCoefficient=attack.Number("vampirev_p"),HealMultiplier=1+actor.GetAttribute("HEAL_MOD"),
            Penetration=actor.GetAttribute(magic?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION"),
            Defense=target.GetAttribute(magic?"MAGIC_RESISTANCE":"PHYSICAL_ARMOR")};
        fight.EventRaised+=e=>{
            if (fight.CompanionPart.IsCampaignPet(e.Actor) && e.Kind==BattleEventKind.Damage)
                throw new InvalidDataException("Companion attack interfered with diagnostic contact");
            if (e.Actor!=actor || e.SkillId!=spec.Skill) return;
            if (e.Kind==BattleEventKind.Heal && e.IsLifeSteal && e.Target==actor) hit.Heal+=e.Amount;
            if (hit.Tick!=0 || e.Target!=target || e.IsPeriodic) return;
            if (e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.Miss) return;
            hit.Tick=fight.ArenaBattle.CurrentTick; hit.Damage=e.Amount; hit.Miss=e.Kind==BattleEventKind.Miss; hit.Critical=e.IsCritical;
        };
        for(int tick=1;tick<=110 && hit.Tick==0;tick++) fight.ArenaBattle.AdvanceArenaTo(tick);
        Require(hit.Tick!=0,"missing combat contact "+spec.Pet);
        hit.OwnAfter=actor.Health;
        hit.TargetAfter=target.Health;
        Close(hit.Damage,hit.TargetBefore-hit.TargetAfter,"target HP");
        Close(hit.Heal,hit.OwnAfter-hit.OwnBefore,"attacker HP");
        if(!hit.Miss)
        {
            float effectiveDefense=Math.Max(0,hit.Defense-hit.Penetration);
            float expected=(float)Math.Round(hit.Power*(hit.Critical?1.5f:1f)*100f/(100f+effectiveDefense));
            Close(hit.Damage,Math.Min(hit.TargetBefore,Math.Max(1,expected)),"measured physical/magic loss");
        }
        if(spec.Stat=="VAMPIREV")
        {
            float fraction=Math.Min(1,hit.Rating/(300f+hit.Rating)*hit.VampCoefficient/100f);
            Close(hit.Heal,(float)Math.Round((float)Math.Round(hit.Damage*fraction)*hit.HealMultiplier),"life stolen");
        }
        return hit;
    }

    static bool ImpactChanged(Spec spec,Contact without,Contact withAura)
    {
        if (spec.Stat=="HIT") return without.Miss && !withAura.Miss && withAura.Damage>0;
        if (spec.Stat=="DODGE") return !without.Miss && without.Damage>0 && withAura.Miss;
        if (spec.Stat=="VAMPIREV") return without.Damage==withAura.Damage && withAura.Damage>0 && withAura.Heal>without.Heal;
        return without.Critical==withAura.Critical && withAura.Damage>without.Damage;
    }

    public static void Run(FighterCatalog catalog,string logPath)
    {
        var lines=new List<string>{"pet_id\tskill_id\tfaction\tstat\tseat\taura_level\tbonus\tseed\tattacker\ttarget\tcontact_skill\ttick\tmiss_without\tmiss_with\ttarget_before\tdamage_without\tdamage_with\ttarget_after_without\ttarget_after_with\tattacker_before\theal_without\theal_with\tattacker_after_without\tattacker_after_with\thit_without\thit_with\tdodge_without\tdodge_with\tpenetration_without\tpenetration_with\tdefense\tcritical_without\tcritical_with"};
        var wanted=Cases.Select(c=>c.Pet).ToHashSet();
        for (int id=5101;id<=5168;id++)
            Require((TaggedCompanionAuras.MinimumVersion(id)==23)==wanted.Contains(id),"v23 registration "+id);
        foreach (var spec in Cases)
        {
            Require(catalog.TryGetSkill(spec.Pet*10+4,out var aura) && aura.Fields.Text("aura_tag")==spec.Tag &&
                aura.Fields.Text("passive_attr")==spec.Stat,"declarative skill "+spec.Pet);
            foreach (bool right in new[]{false,true})
            {
                CheckRecipients(catalog,spec,right);
                foreach (int level in new[]{41,42})
                {
                    float strength=level==41?spec.At41:spec.At42;
                    const uint seed=2654435761u;
                    var before=First(catalog,spec,right,seed,0);
                    var after=First(catalog,spec,right,seed,level);
                    Require(ImpactChanged(spec,before,after),"no changed live outcome for "+spec.Pet);
                    Require(before.Tick==after.Tick && before.TargetBefore==after.TargetBefore && before.OwnBefore==after.OwnBefore &&
                        before.Power==after.Power && before.Defense==after.Defense,"paired contact conditions "+spec.Pet);
                    Close(after.Rating-before.Rating,strength,"actual recipient rating");
                    lines.Add(string.Join("\t",spec.Pet,spec.Pet*10+4,spec.Tag,spec.Stat,right?1:0,level,N(strength),seed,before.Attacker,before.Target,spec.Skill,
                        before.Tick,before.Miss?1:0,after.Miss?1:0,N(before.TargetBefore),N(before.Damage),N(after.Damage),N(before.TargetAfter),N(after.TargetAfter),
                        N(before.OwnBefore),N(before.Heal),N(after.Heal),N(before.OwnAfter),N(after.OwnAfter),N(before.Hit),N(after.Hit),N(before.Dodge),N(after.Dodge),
                        N(before.Penetration),N(after.Penetration),N(before.Defense),before.Critical?1:0,after.Critical?1:0));
                }
            }
        }
        if (!string.IsNullOrEmpty(logPath)) File.WriteAllLines(logPath,lines);
        Console.WriteLine("9 utility pet auras: 36 matched physical/magic contacts with HP, miss and healing controls at levels 41/42, both sides, rank and v22 projection passed.");
    }
}
