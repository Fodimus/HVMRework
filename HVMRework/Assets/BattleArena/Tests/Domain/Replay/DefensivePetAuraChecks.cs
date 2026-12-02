using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;

internal static class DefensivePetAuraChecks
{
    const string Armor = "PHYSICAL_ARMOR", Resistance = "MAGIC_RESISTANCE";
    const uint Seed = 41723;

    // Source: защитные-ауры-источники.tsv. The last two columns use a 2★ pet at level
    // 65 with six previous equipment ranks fused and empty current-rank equipment.
    static readonly (int Pet, int Hero, string Tag, string Stat, float At41, float At42)[] Cases = {
        (5113,2,"elf",Resistance,971.40f,991.40f),
        (5115,14,"robot",Armor,130.77f,132.27f),
        (5116,2,"elf",Resistance,568.60f,578.60f),
        (5123,1,"light",Armor,94.52f,95.52f),
        (5125,15,"dwarf",Resistance,854.52f,874.52f),
        (5128,6,"fly",Resistance,1106.24f,1128.24f),
        (5133,14,"robot",Resistance,654.52f,669.52f),
        (5145,5,"sea_guards",Resistance,454.52f,464.52f),
        (5158,1,"light",Resistance,616.468f,631.468f),
        (5166,14,"robot",Resistance,817.308f,837.308f),
    };

    static CampaignPetLoadout Pet(int id,int auraLevel=41,int rank=7) =>
        new CampaignPetLoadout(id,rank,65,2,0,1,1,21,auraLevel);
    static ArenaParty Team(CampaignPetLoadout pet,params int[] heroes) => new ArenaParty {
        Companion=pet, Members=heroes.Select(id=>new ArenaMember { UnitId=id, Level=110, Rank=1, Stars=7 }).ToArray()
    };
    static BattleSession Open(FighterCatalog catalog,ArenaParty defender,ArenaParty attacker,bool right,int version) =>
        global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,right?attacker:defender,right?defender:attacker,Seed,90,8,rulesVersion:version);
    static void Equal(float actual,float expected,string context)
    {
        if (float.IsNaN(actual) || Math.Abs(actual-expected)>.002f)
            throw new InvalidDataException($"{context}: expected {expected:R}, got {actual:R}.");
    }

    public static void Run(FighterCatalog catalog,string logPath)
    {
        var expected=Cases.Select(c=>c.Pet).ToHashSet();
        for (int id=5101;id<=5168;id++)
            if ((TaggedCompanionAuras.MinimumVersion(id)==20)!=expected.Contains(id))
                throw new InvalidDataException("Incorrect version assignment for " + id);
        var rows=new List<string> {"rules\tseed\tdefender_seat\tpet_id\taura_level\tsource_bonus\tattacker\ttarget\tskill\ttick\tcritical\tpower\tdefense\tpenetration\thp_lost\thp_without_pet"};
        foreach (var c in Cases)
        {
            int neutral=c.Tag=="fly"?15:4; // 5128's own faction is dwarf; 5133's localized growth mentions unholy.
            if (!catalog.TryGetSkill(c.Pet*10+4,out var skill) || skill.Fields.Text("aura_tag")!=c.Tag ||
                skill.Fields.Text("passive_attr")!=c.Stat) throw new InvalidDataException("Invalid source " + c.Pet);
            foreach (bool right in new[]{false,true})
            {
                foreach (int level in new[]{41,42})
                {
                    float power=level==41?c.At41:c.At42;
                    var sim=Open(catalog,Team(Pet(c.Pet,level),c.Hero,neutral),Team(null,c.Hero,neutral),right,20);
                    var own=right?sim.Enemies:sim.Heroes;
                    var opposite=right?sim.Heroes:sim.Enemies;
                    string label=$"{c.Pet} seat {(right?1:0)} level {level}";
                    Equal(sim.CompanionPart.PetAuraSkillId(right),c.Pet*10+4,label+" slot");
                    Equal(sim.CompanionPart.PetAuraStrength(right),power,label+" growth");
                    Equal(own[0].GetAttribute(c.Stat)-opposite[0].GetAttribute(c.Stat),power,label+" defense");
                    Equal(own[0].GetAlliedAuraBonus(c.Stat==Armor?Resistance:Armor),0,label+" other defense");
                    Equal(own[1].GetAlliedAuraBonus(c.Stat),0,label+" untagged ally");
                    Equal(opposite[0].GetAlliedAuraBonus(c.Stat),0,label+" tagged opponent");
                    own[0].CharmRemaining=1;
                    opposite[0].CharmRemaining=1;
                    Equal(own[0].GetAlliedAuraBonus(c.Stat),0,label+" former ally");
                    Equal(opposite[0].GetAlliedAuraBonus(c.Stat),power,label+" new ally");
                    opposite[0].Health=0;
                    Equal(opposite[0].GetAlliedAuraBonus(c.Stat),0,label+" defeated");
                }
                foreach (bool magical in new[]{false,true})
                {
                    var regular=FirstHit(catalog,c.Hero,null,right,magical);
                    foreach (int level in new[]{41,42})
                    {
                        float strength=level==41?c.At41:c.At42;
                        var buffed=FirstHit(catalog,c.Hero,Pet(c.Pet,level),right,magical);
                        float bonus=magical==(c.Stat==Resistance)?strength:0;
                        if (regular.Tick!=buffed.Tick || regular.Critical!=buffed.Critical ||
                            regular.Power!=buffed.Power || regular.Penetration!=buffed.Penetration ||
                            (bonus>0 ? buffed.Damage>=regular.Damage : buffed.Damage!=regular.Damage))
                            throw new InvalidDataException($"Nonmatching attack or wrong mitigation: {c.Pet}, {buffed.Skill}, {regular.Damage}/{buffed.Damage}.");
                        Equal(buffed.Defense-regular.Defense,bonus,"Defense before mitigation");
                        rows.Add(string.Join("\t",20,Seed,right?1:0,c.Pet,level,strength,buffed.Attacker,c.Hero,buffed.Skill,
                            buffed.Tick,buffed.Critical?1:0,buffed.Power,buffed.Defense,buffed.Penetration,buffed.Damage,regular.Damage));
                    }
                }
            }
            var locked=Open(catalog,Team(Pet(c.Pet,0,6),c.Hero),Team(null,4),false,20);
            Equal(locked.CompanionPart.PetAuraSkillId(false),0,"Rank 6 "+c.Pet);
            Equal(locked.Heroes[0].GetAlliedAuraBonus(c.Stat),0,"Rank 6 mitigation "+c.Pet);
            var old=Open(catalog,Team(Pet(c.Pet),c.Hero),Team(Pet(5134),4),false,19);
            var empty=Open(catalog,Team(null,c.Hero),Team(Pet(5134),4),false,19);
            foreach (int tick in new[]{0,90,240})
            {
                old.ArenaBattle.AdvanceArenaTo(tick); empty.ArenaBattle.AdvanceArenaTo(tick);
                if (old.CompanionPart.PetActor(false)!=null || old.CompanionPart.PetActor(true)?.UnitId!=5134 || old.ArenaBattle.ArenaStateHash()!=empty.ArenaBattle.ArenaStateHash())
                    throw new InvalidDataException("Changed negotiated v19 state for "+c.Pet+" at "+tick);
            }
        }
        CheckPenetrationAndProjectile(catalog,rows);
        CheckCampaignWaves(catalog);
        if (!string.IsNullOrEmpty(logPath)) File.WriteAllLines(logPath,rows);
        Console.WriteLine("10 defensive pet auras: 80 paired incoming attacks, 2 penetrating projectiles, 40 mirrored growth/target checks, 10 v19 projections and campaign waves passed.");
    }

    sealed class Contact
    {
        public int Attacker,Skill;
        public long Tick,Launch;
        public bool Critical;
        public float Power,Defense,Penetration,Damage;
    }

    static Contact FirstHit(FighterCatalog catalog,int hero,CampaignPetLoadout pet,bool right,bool magical,
        bool withPenetration=false,bool projectile=false)
    {
        int attacker=projectile?547:magical?35:2,skill=projectile?5472:magical?352:21;
        var enemy=withPenetration && projectile ? Team(null,attacker,35) : Team(null,attacker);
        if (magical)
        {
            enemy.Members[0].Rank=2;
            enemy.Members[0].Skills=new[]{new ArenaSkillLevel {SkillId=skill,Level=1}};
        }
        if (withPenetration)
        {
            var lily=enemy.Members.Single(h=>h.UnitId==35);
            lily.Rank=7;
            lily.Skills=new[]{new ArenaSkillLevel {SkillId=352,Level=1},new ArenaSkillLevel {SkillId=354,Level=42}};
        }
        var sim=Open(catalog,Team(pet,hero),enemy,right,20);
        var source=(right?sim.Heroes:sim.Enemies)[0];
        var target=(right?sim.Enemies:sim.Heroes)[0];
        Contact result=null;
        sim.EventRaised+=e=>{
            if (sim.CompanionPart.IsCampaignPet(e.Actor) && e.Kind==BattleEventKind.Damage)
                throw new InvalidDataException("A fourth-slot defensive pet dealt a direct hit.");
            if (result!=null || e.Kind!=BattleEventKind.Damage || e.IsPeriodic || e.Amount<=0 ||
                e.Actor!=source || e.Target!=target || e.SkillId!=skill || !target.IsAlive) return;
            if (!source.TryGetAbility(skill,out var action)) throw new InvalidDataException("Missing skill " + skill);
            float power=e.Projectile?.Power ?? action.Number("base_value") +
                action.Number("plus_mul")*source.GetAttribute(action.Skill.Fields.Text("plus_attr"));
            float defense=target.GetAttribute(magical?Resistance:Armor);
            float penetration=e.Projectile?.Penetration ?? source.GetAttribute(magical?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION");
            float expected=(float)Math.Max(1,Math.Round(power*(e.IsCritical?1.5f:1f)*100/(100+Math.Max(0,defense-penetration))));
            Equal(e.Amount,expected,"Incoming "+skill+" on "+hero);
            result=new Contact {Attacker=attacker,Skill=skill,Tick=sim.ArenaBattle.CurrentTick,Launch=e.Projectile?.LaunchTick??0,Critical=e.IsCritical,
                Power=power,Defense=defense,Penetration=penetration,Damage=e.Amount};
        };
        sim.ArenaBattle.AdvanceArenaTo(projectile?550:270);
        return result ?? throw new InvalidDataException("Missing ordinary contact "+skill+" for "+hero);
    }

    static void CheckPenetrationAndProjectile(FighterCatalog catalog,List<string> rows)
    {
        // The cast retains the caster's penetration through its flight. The pet increases the
        // recipient's defense before subtraction, while Lily's independent +33.6 still applies.
        foreach (bool right in new[]{false,true})
        {
            var plain=FirstHit(catalog,2,null,right,true,true,true);
            var protectedHit=FirstHit(catalog,2,Pet(5113,42),right,true,true,true);
            if (plain.Launch<=0 || plain.Launch>=plain.Tick || plain.Launch!=protectedHit.Launch ||
                plain.Tick!=protectedHit.Tick || plain.Critical!=protectedHit.Critical || plain.Power!=protectedHit.Power ||
                plain.Damage<=protectedHit.Damage)
                throw new InvalidDataException("Incomparable projectile contacts with target defense.");
            Equal(plain.Penetration,33.6f,"Unprotected target penetration");
            Equal(protectedHit.Penetration,plain.Penetration,"Protected target penetration");
            Equal(protectedHit.Defense-plain.Defense,991.4f,"Recipient magic resistance at projectile impact");
            rows.Add(string.Join("\t",20,Seed,right?1:0,5113,42,991.4f,547,2,5472,plain.Tick,plain.Critical?1:0,
                plain.Power,protectedHit.Defense,plain.Penetration,protectedHit.Damage,plain.Damage));
        }
    }

    static void CheckCampaignWaves(FighterCatalog catalog)
    {
        var campaign=CampaignCatalog.Load();
        if (!campaign.TryGetStage(1,out var stage)) throw new InvalidDataException("Missing stage 1.");
        var sim=new BattleSession(catalog,campaign,stage,new[]{2,1},_=>110,heroStarsById:_=>7,companion:Pet(5113));
        var waves=new HashSet<int>();
        while (sim.Status==BattleStatus.Running && sim.ArenaBattle.CurrentTick<3600)
        {
            if (waves.Add(sim.WaveNumber))
            {
                Equal(sim.Heroes[0].GetAlliedAuraBonus(Resistance),971.4f,"Stage 1 elf, wave "+sim.WaveNumber);
                Equal(sim.Heroes[1].GetAlliedAuraBonus(Resistance),0,"Stage 1 untagged ally");
            }
            sim.Tick(1f/BattleSession.ArenaTicksPerSecond);
        }
        if (sim.Status!=BattleStatus.Victory || waves.Count!=stage.Waves.Length)
            throw new InvalidDataException("Campaign pet did not complete every wave.");
    }
}
