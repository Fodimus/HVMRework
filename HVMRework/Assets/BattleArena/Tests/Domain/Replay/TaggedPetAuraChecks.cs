using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;

internal static class TaggedPetAuraChecks
{
    const string Physical = "PHYSICAL_DAMAGE", Magic = "MAGIC_STRENGTH";
    const uint Seed = 41723;

    // The two 4th-slot source attributes include all 36 previous rank items:
    // Lv110, 2 stars, empty rank 7 / Lv111, 3 stars, rank-7 slots 0 and 2 equipped.
    sealed class Sample
    {
        public readonly int Skill, Hero, InitialAttribute, EquippedAttribute;
        public readonly string Attribute;
        readonly float first, growth, coefficient;
        public Sample(int skill, int eligibleHero, string attribute, float first, float growth,
            float coefficient, int initialAttribute, int equippedAttribute)
        {
            Skill=skill; Hero=eligibleHero; Attribute=attribute;
            this.first=first; this.growth=growth; this.coefficient=coefficient;
            InitialAttribute=initialAttribute; EquippedAttribute=equippedAttribute;
        }
        public int PetId => Skill/10;
        public float Power(int skillLevel, bool equipped) =>
            first + (skillLevel-1)*growth + coefficient*(equipped ? EquippedAttribute : InitialAttribute);
    }

    static readonly Sample[] Cases = {
        new Sample(51094,14,Physical,200,2,.03f,2034,2638),   // robot
        new Sample(51114,2,Physical,100,5,.15f,2144,2749),    // elf
        new Sample(51124,4,Magic,0,2,.03f,2404,3007),         // unholy
        new Sample(51194,1,Magic,10,20,.08f,2263,2874),       // light
        new Sample(51214,9,Physical,30,10,.03f,2034,2638),    // hunter
        new Sample(51244,8,Physical,100,10,.012f,2343,2933),  // ordu
        new Sample(51264,4,Physical,100,12,.03f,2034,2638),   // unholy
        new Sample(51324,2,Physical,10,13,.02f,2319,2918),    // elf
        new Sample(51344,4,Magic,100,10,.08f,2343,2933),      // unholy
        new Sample(51354,529,Physical,30,12,.03f,2123,2712),  // sea_guards (also beast)
        new Sample(51364,529,Magic,100,10,.08f,2343,2933),    // beast (also sea_guards)
        new Sample(51384,5,Magic,100,10,.05f,2404,3007),      // sea_guards
        new Sample(51424,2,Magic,10,10,.02f,2148,2758),       // elf
        new Sample(51434,1,Physical,10,10,.08f,1964,2570),    // light
        new Sample(51464,1,Magic,10,12,.02f,2148,2758),       // light
        new Sample(51484,4,Magic,10,14,.05f,1871,2457),       // unholy
        new Sample(51564,7,Magic,1,.7f,.012f,2034,2638),      // beast
        new Sample(51574,5,Physical,10,15,.05f,1871,2457),    // sea_guards
        new Sample(51614,7,Physical,10,20,.05f,2204,2791),    // beast
        new Sample(51634,8,Physical,10,30,.02f,2148,2758)     // ordu
    };

    static CampaignPetLoadout Pet(int petId, int skillLevel=41, bool equipped=false, int rank=7) =>
        new CampaignPetLoadout(petId,rank,equipped?111:110,equipped?3:2,equipped?5:0,1,1,21,skillLevel);

    static ArenaMember Hero(int id) => new ArenaMember { UnitId=id, Rank=1, Stars=7, Level=110 };
    static ArenaParty Party(CampaignPetLoadout pet, params int[] ids) =>
        new ArenaParty { Companion=pet, Members=ids.Select(Hero).ToArray() };
    static BattleSession Open(FighterCatalog catalog, ArenaParty left, ArenaParty right, int version) =>
        global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,left,right,Seed,90,20,rulesVersion:version);
    static void Equal(float actual, float expected, string label)
    {
        if (float.IsNaN(actual) || Math.Abs(actual-expected)>.002f)
            throw new InvalidDataException($"{label}: expected {expected:R}, observed {actual:R}.");
    }

    public static void Run(FighterCatalog catalog, string evidencePath)
    {
        var ids = Cases.Select(c=>c.PetId).ToHashSet();
        for (int id=5101;id<=5168;id++)
            if (CampaignPetLoadout.SupportsTaggedAura(id,19)!=ids.Contains(id))
                throw new InvalidDataException("Unexpected v19 tagged pet support for "+id);
        foreach (var c in Cases)
        {
            int neutral=c.Hero==1?4:1;
            foreach (bool right in new[]{false,true})
            {
                var other=Party(null,c.Hero,neutral);
                foreach (var point in new[]{(level:41,equipped:false),(level:42,equipped:false),(level:65,equipped:true)})
                {
                    var team=Party(Pet(c.PetId,point.level,point.equipped),c.Hero,neutral);
                    var battle=Open(catalog,right?other:team,right?team:other,19);
                    var own=right?battle.Enemies:battle.Heroes;
                    var enemy=right?battle.Heroes:battle.Enemies;
                    float power=c.Power(point.level,point.equipped);
                    string label=$"slot {c.Skill}, L{point.level}, seat {(right?1:0)}";
                    Equal(battle.CompanionPart.PetAuraSkillId(right),c.Skill,label+" id");
                    Equal(battle.CompanionPart.PetAuraStrength(right),power,label+" source");
                    Equal(own[0].GetAlliedAuraBonus(c.Attribute),power,label+" tagged ally");
                    Equal(own[0].GetAttribute(c.Attribute)-enemy[0].GetAttribute(c.Attribute),power,label+" combat attribute");
                    Equal(own[0].GetAlliedAuraBonus(c.Attribute==Physical?Magic:Physical),0,label+" other stat");
                    Equal(own[1].GetAlliedAuraBonus(c.Attribute),0,label+" untagged ally");
                    Equal(enemy[0].GetAlliedAuraBonus(c.Attribute),0,label+" tagged enemy");
                    own[0].CharmRemaining=1;
                    enemy[0].CharmRemaining=1;
                    Equal(own[0].GetAlliedAuraBonus(c.Attribute),0,label+" charmed former ally");
                    Equal(enemy[0].GetAlliedAuraBonus(c.Attribute),power,label+" charmed former enemy");
                    enemy[0].Health=0;
                    Equal(enemy[0].GetAlliedAuraBonus(c.Attribute),0,label+" defeated recipient");
                }
            }
            var locked=Open(catalog,Party(Pet(c.PetId,0,false,6),c.Hero),Party(null,c.Hero),19);
            Equal(locked.CompanionPart.PetAuraSkillId(false),0,"Locked rank-6 slot "+c.Skill);
            Equal(locked.Heroes[0].GetAlliedAuraBonus(c.Attribute),0,"Locked aura bonus "+c.Skill);
            var old=Open(catalog,Party(Pet(c.PetId),c.Hero),Party(null,c.Hero),18);
            var absent=Open(catalog,Party(null,c.Hero),Party(null,c.Hero),18);
            old.ArenaBattle.AdvanceArenaTo(180); absent.ArenaBattle.AdvanceArenaTo(180);
            if(old.CompanionPart.PetActor(false)!=null || old.ArenaBattle.ArenaStateHash()!=absent.ArenaBattle.ArenaStateHash())
                throw new InvalidDataException("Changed v18 replay for pet "+c.PetId);
        }
        CheckStacking(catalog);
        var rows=new List<string> {
            "seed\trules\tseat\tpet_id\taura_level\tbonus\thero\tskill\ttarget\ttick\tcritical\thp_lost\thp_after"
        };
        CheckHit(catalog,5132,2,21,88,418,575,rows);
        CheckHit(catalog,5134,4,40,1116,1163,1440,rows);
        if(!string.IsNullOrEmpty(evidencePath)) File.WriteAllLines(evidencePath,rows);
        Console.WriteLine("20 pet auras: 120 mirrored stat fixtures, rank-6 locks and v18 projections passed.");
    }

    static void CheckStacking(FighterCatalog catalog)
    {
        var left=Party(Pet(5134),4,39);
        left.Members[1].Rank=7;
        left.Members[1].Skills=new[]{new ArenaSkillLevel{SkillId=394,Level=41}};
        var right=Party(Pet(5134,42),4);
        var battle=Open(catalog,left,right,19);
        var raven=battle.Heroes[0];
        var alchemist=battle.Heroes[1];
        Equal(raven.GetAlliedAuraBonus(Magic),246+687.44f,"Raven receives Alchemist and matching pet");
        Equal(alchemist.GetAlliedAuraBonus(Magic),246,"No faction bonus for the Alchemist");
        Equal(battle.Enemies[0].GetAlliedAuraBonus(Magic),697.44f,"No opposing hero rune");
        alchemist.Health=0;
        Equal(raven.GetAlliedAuraBonus(Magic),687.44f,"Dead hero emitter removed separately");
        raven.CharmRemaining=1;
        Equal(raven.GetAlliedAuraBonus(Magic),697.44f,"Control transfers between two different aura levels");
    }

    static void CheckHit(FighterCatalog catalog, int petId, int heroId, int skillId, int expectedTick,
        int baselineLoss, int enhancedLoss, List<string> rows)
    {
        foreach (bool right in new[]{false,true})
        {
            (long tick, float amount, bool crit) First(int version, int level)
            {
                var owner=Party(level==0?null:Pet(petId,level),heroId);
                var target=Party(null,1);
                var battle=Open(catalog,right?target:owner,right?owner:target,version);
                var hero=(right?battle.Enemies:battle.Heroes)[0];
                var victim=(right?battle.Heroes:battle.Enemies)[0];
                (long tick,float amount,bool crit) first=default;
                float healthAfter=0;
                battle.EventRaised+=e=>
                {
                    if (battle.CompanionPart.IsCampaignPet(e.Actor) && e.Kind==BattleEventKind.Damage)
                        throw new InvalidDataException($"Aura-only pet {petId} dealt direct damage.");
                    if (first.tick==0 && e.Kind==BattleEventKind.Damage && !e.IsPeriodic && e.Actor==hero &&
                        e.Target==victim && e.SkillId==skillId)
                    {
                        first=(battle.ArenaBattle.CurrentTick,e.Amount,e.IsCritical);
                        healthAfter=victim.Health;
                    }
                };
                for(int tick=1; tick<=2500 && first.tick==0 && battle.ArenaBattle.ArenaResult==ArenaBattleResult.Running; tick++)
                {
                    if (skillId!=hero.Definition.BasicSkillId && hero.CanUseUltimate)
                        battle.ArenaBattle.QueueArenaUltimate(tick,right?1:0,heroId);
                    battle.ArenaBattle.AdvanceArenaTo(tick);
                }
                if(first.tick==0 || first.amount<=0) throw new InvalidDataException("No landed contact for "+skillId);
                rows.Add(string.Join("\t",Seed,version,right?1:0,level==0?0:petId,level,battle.CompanionPart.PetAuraStrength(right).ToString("R"),
                    heroId,skillId,victim.UnitId,first.tick,first.crit?1:0,first.amount.ToString("R"),healthAfter.ToString("R")));
                return first;
            }
            var old=First(18,41); var off=First(19,0); var active=First(19,41);
            if(old!=off || off.tick!=expectedTick || active.tick!=expectedTick || active.crit || off.crit ||
                off.amount!=baselineLoss || active.amount!=enhancedLoss)
                throw new InvalidDataException($"Pet {petId} skill {skillId}, incomparable hits: v18={old} v19-off={off} v19-on={active}.");
            Console.WriteLine($"v19 pet {petId}, seat {(right?1:0)}, hero {heroId} skill {skillId}: tick {active.tick}, " +
                $"crit={active.crit}, v18/v19-off {old.amount} HP, v19-on {active.amount} HP.");
        }
    }
}
