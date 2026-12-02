using System;
using System.Collections.Generic;
using System.Linq;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;
using BattleArena.Pets;

internal static class PetBondChecks
{
    static readonly HashSet<string> AttributeOnly = new HashSet<string> {
        "MAGICAL_CRIT", "PHYSICAL_CRIT", "HIT", "ENERGY_SUPPLY", "HP_RECOVERY", "VAMPIREV"
    };

    private static ArenaPetBond Bond(int id, int level) =>
        new ArenaPetBond { PetId = id, PetLevel = 130, PetRank = 12, Level = level };

    private static ArenaParty Party(int id, ArenaPetBond bond = null) =>
        new ArenaParty { Members = new[] { new ArenaMember { UnitId = id, Level = 80, Rank = 1, Stars = 3, PetBond = bond } } };

    private static void Near(float actual, float expected, string context)
    {
        if (Math.Abs(actual - expected) > 0.004f)
            throw new InvalidOperationException($"{context}: {actual} differs from {expected}.");
    }

    public static void Run(FighterCatalog fighters)
    {
        var catalog = PetCatalog.Load();
        if (catalog.All.Count != 68) throw new InvalidOperationException("Unexpected pet catalog.");
        int limited = 0;
        foreach (var pet in catalog.All)
        {
            int id = pet.HeroIds.First(h => fighters.TryGetFighter(h, out _));
            var bond = Bond(pet.Id, 3);
            float expected = pet.ConnectionBase + 2f * pet.ConnectionGrowth;
            var plain = Party(id);
            var linked = Party(id, bond);
            var first = global::BattleArena.Combat.ArenaBattle.CreateArena(fighters, linked, plain, 111u, rulesVersion: 10);
            var second = global::BattleArena.Combat.ArenaBattle.CreateArena(fighters, plain, linked, 111u, rulesVersion: 10);
            var noLeft = first.Enemies[0];
            Near(first.Heroes[0].BondAmount, expected, "configured bond " + pet.Id);
            Near(first.Heroes[0].GetAttribute(pet.ConnectionStat) - noLeft.GetAttribute(pet.ConnectionStat),
                expected, "left owner " + pet.Id);
            Near(second.Enemies[0].GetAttribute(pet.ConnectionStat) - second.Heroes[0].GetAttribute(pet.ConnectionStat),
                expected, "right owner " + pet.Id);
            if (noLeft.BondPetId != 0 || second.Heroes[0].BondPetId != 0)
                throw new InvalidOperationException("Bond leaked from the opposing team.");
            var old = global::BattleArena.Combat.ArenaBattle.CreateArena(fighters, linked, plain, 111u, rulesVersion: 9);
            Near(old.Heroes[0].BondAmount, 0, "archived rules " + pet.Id);
            if (AttributeOnly.Contains(pet.ConnectionStat))
            {
                limited++;
                var control = global::BattleArena.Combat.ArenaBattle.CreateArena(fighters, plain, plain, 111u, rulesVersion: 10);
                if (!HealthTrace(control).SequenceEqual(HealthTrace(first)))
                    throw new InvalidOperationException("Recheck documented limits of pet attribute " + pet.ConnectionStat);
            }
        }
        if (limited != 14) throw new InvalidOperationException("Unexpected number of attribute-only bonds.");

        var campaign = CampaignCatalog.Load();
        if (!campaign.TryGetStage(1, out var stage)) throw new InvalidOperationException("Missing campaign stage 1.");
        var members = new[]{2,8,15};
        var plainCampaign = new BattleSession(fighters,campaign,stage,members,id=>80);
        var campaignWithPets = new BattleSession(fighters,campaign,stage,members,id=>80,
            petBondByHero:id => id==2 ? Bond(5113,3) : id==8 ? Bond(5108,3) : Bond(5110,3));
        foreach (var u in campaignWithPets.Heroes)
        {
            var before=plainCampaign.Heroes.Single(h=>h.UnitId==u.UnitId);
            if (u.UnitId==2) Near(u.MaxHealth-before.MaxHealth,301,"campaign current/max HP");
            if (u.UnitId==2) Near(u.Health-before.Health,301,"campaign starting HP");
            if (u.UnitId==8) Near(u.GetAttribute("PHYSICAL_DAMAGE")-before.GetAttribute("PHYSICAL_DAMAGE"),81,"campaign attack");
            if (u.UnitId==15) Near(u.GetAttribute("PHYSICAL_ARMOR")-before.GetAttribute("PHYSICAL_ARMOR"),7,"campaign armor");
        }
        if (campaignWithPets.Enemies.Any(u=>u.BondPetId!=0)) throw new InvalidOperationException("Enemy acquired a campaign bond.");
        float hit = FirstPhysicalHit(fighters,null,null);
        float boosted = FirstPhysicalHit(fighters,Bond(5108,3),null);
        float armored = FirstPhysicalHit(fighters,null,Bond(5110,3));
        if (!(boosted>hit && hit>armored)) throw new InvalidOperationException($"Attack/armor had no effect on HP loss: {boosted}/{hit}/{armored}");
        float normalHeal = FirstHeal(fighters,null);
        float petHeal = FirstHeal(fighters,Bond(5166,3));
        Near(petHeal, (float)Math.Round(normalHeal * 2.0002f), "received healing");
        Console.WriteLine($"68 pet assignments, both sides; campaign HP +301, attack +81, armor +7; first hit {hit}, with attack {boosted}, with armor {armored}; heal {normalHeal}/{petHeal}.");
    }

    // Compare chronological battle output, independently of the roster identity in the state hash.
    private static List<string> HealthTrace(BattleSession battle)
    {
        var events = new List<string>();
        battle.EventRaised += e => {
            if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.Heal || e.Kind == BattleEventKind.Energy)
                events.Add(string.Join("|", battle.ArenaBattle.CurrentTick, e.Kind, e.Actor?.UnitId, e.Target.IsEnemy, e.SkillId, e.Amount.ToString("R")));
        };
        battle.ArenaBattle.AdvanceArenaTo(900);
        if (events.Count == 0) throw new InvalidOperationException("The control battle had no health or energy events.");
        return events;
    }

    private static float FirstPhysicalHit(FighterCatalog fighters, ArenaPetBond attacker, ArenaPetBond defender)
    {
        var b = global::BattleArena.Combat.ArenaBattle.CreateArena(fighters,Party(8,attacker),Party(15,defender),125u, rulesVersion:10);
        float loss = 0;
        b.EventRaised += e => {
            if (loss==0 && e.Kind==BattleEventKind.Damage && e.Actor==b.Heroes[0] && e.Target==b.Enemies[0]
                && e.SkillId==e.Actor.Definition.BasicSkillId) loss=e.Amount;
        };
        b.ArenaBattle.AdvanceArenaTo(640);
        if (loss==0) throw new InvalidOperationException("Failed to observe the owner's regular hit.");
        return loss;
    }

    private static float FirstHeal(FighterCatalog catalog, ArenaPetBond bond)
    {
        var healer = Party(523,bond);
        healer.Members[0].Rank = 7;
        healer.Members[0].Skills = new[]{new ArenaSkillLevel { SkillId = 5233, Level = 21 }};
        var opponent = Party(8);
        opponent.Members[0].Level = 275;
        opponent.Members[0].Stars = 10;
        var battle = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,healer,opponent,167u,rulesVersion:10);
        float restored = 0;
        battle.EventRaised += e =>
        {
            if (restored == 0 && e.Kind == BattleEventKind.Heal && e.SkillId == 5233 && e.Target == battle.Heroes[0])
                restored = e.Amount;
        };
        battle.ArenaBattle.AdvanceArenaTo(1100);
        if (restored <= 0) throw new InvalidOperationException("The healer never recovered HP.");
        return restored;
    }
}
