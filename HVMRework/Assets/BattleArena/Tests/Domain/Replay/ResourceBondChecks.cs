using System;
using BattleArena;
using BattleArena.Campaign;
using BattleArena.Combat;

internal static class ResourceBondChecks
{
    const int PetLevel = 130;
    const int BondLevel = 100;

    static ArenaPetBond Bond(int id) => new ArenaPetBond { PetId = id, PetLevel = PetLevel, PetRank = 12, Level = BondLevel };

    static ArenaParty Party(int owner, int petId) => new ArenaParty { Members = new[] {
        new ArenaMember { UnitId = owner, Level = 130, Rank = 1, Stars = 7, PetBond = petId == 0 ? null : Bond(petId) }
    }};

    public static void Run(FighterCatalog catalog)
    {
        foreach (var side in new[] {false, true})
        {
            CheckArena(catalog, 7, 5101, side);
            CheckArena(catalog, 19, 5168, side);
        }
        CheckWaves(catalog);
    }

    static void CheckArena(FighterCatalog catalog, int owner, int petId, bool right)
    {
        float firstDamaged = 0;
        float First(int bond, int version)
        {
            var team = Party(owner, bond);
            var enemy = Party(1, 0);
            var battle = global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, right ? enemy : team, right ? team : enemy, 212u, rulesVersion: version);
            var receiver = (right ? battle.Enemies : battle.Heroes)[0];
            float first = 0;
            float damage = 0;
            int damageSkill = 0;
            battle.EventRaised += e => {
                if (first == 0 && e.Actor == receiver && e.Kind == BattleEventKind.Damage && !e.IsPeriodic)
                {
                    damage = e.Amount;
                    damageSkill = e.SkillId;
                }
                if (e.Target != receiver || first != 0) return;
                if (petId == 5101 && e.Kind == BattleEventKind.Energy && e.IsRecovery && e.SkillId == 51015)
                {
                    if (battle.ArenaBattle.CurrentTick != BattleSession.ArenaTicksPerSecond)
                        throw new InvalidOperationException("The first energy recovery did not occur on the first second.");
                    first = e.Amount;
                }
                if (petId == 5168 && e.Kind == BattleEventKind.Heal && e.IsLifeSteal)
                {
                    first = e.Amount;
                    if (e.SkillId != 191 || damageSkill != e.SkillId || damage <= 0)
                        throw new InvalidOperationException("Life steal has no matching landed basic strike.");
                    firstDamaged = damage;
                    float expected = Math.Min((float)Math.Round(damage * .25f), receiver.MaxHealth - (receiver.Health - first));
                    if (Math.Abs(expected - first) > .02f)
                        throw new InvalidOperationException($"Wrong owner healing on {e.SkillId}: {damage}/{first}.");
                }
            };
            battle.ArenaBattle.AdvanceArenaTo(1200);
            return first;
        }
        var baseline = First(0, 15);
        var linked = First(petId, 15);
        var previous = First(petId, 14);
        if (baseline != 0 || previous != 0 || linked <= 0 || petId == 5101 && Math.Abs(linked - 60.4f) > .02f)
            throw new InvalidOperationException($"Resource bond {petId} seat {(right ? 1 : 0)}: {baseline}/{linked}/legacy {previous}.");
        Console.WriteLine($"resource bond={petId} owner={owner} seat={(right ? 1 : 0)} baseline={baseline} actual={linked} previous={previous} damage={firstDamaged}");
    }

    static void CheckWaves(FighterCatalog catalog)
    {
        var campaign = CampaignCatalog.Load();
        if (!campaign.TryGetStage(1, out var stage)) throw new InvalidOperationException("Missing stage 1.");
        BattleSession Run(bool bonded, out float firstAmount, out float firstAfter, out long firstTick)
        {
            var battle = new BattleSession(catalog, campaign, stage, new[]{12}, id => 35,
                heroStarsById: id => 3, heroRankById: id => 1, encounterSeed: 212u,
                petBondByHero: id => bonded ? Bond(5106) : null);
            float amount = 0, after = 0;
            long tick = 0;
            battle.EventRaised += e => {
                if (e.Target != battle.Heroes[0] || e.Kind != BattleEventKind.Heal || !e.IsWaveRecovery || e.SkillId != 51065 || amount != 0) return;
                amount = e.Amount;
                after = e.Target.Health;
                tick = battle.ArenaBattle.CurrentTick;
            };
            for (int i = 0; i < stage.TimeoutSeconds * 30 && battle.Status == BattleStatus.Running && battle.WaveNumber == 1; i++)
                battle.Tick(1f/30f);
            firstAmount = amount;
            firstAfter = after;
            firstTick = tick;
            return battle;
        }
        var control = Run(false, out var controlGain, out _, out _);
        var linked = Run(true, out var gain, out var hp, out var tick);
        float expected = Math.Min(199, control.Heroes[0].MaxHealth - control.Heroes[0].Health);
        if (control.WaveNumber != 2 || linked.WaveNumber != 2 || control.ArenaBattle.CurrentTick != linked.ArenaBattle.CurrentTick ||
            gain <= 0 || controlGain != 0 || Math.Abs(gain - expected) > .02f || Math.Abs(hp - control.Heroes[0].Health - gain) > .02f)
            throw new InvalidOperationException($"Pet 5106 wave recovery: {control.WaveNumber}/{linked.WaveNumber}, {controlGain}/{gain}, expected {expected}.");
        Console.WriteLine($"resource bond=5106 owner=12 campaign=1 wave=1->2 tick={tick} baselineHP={control.Heroes[0].Health} afterHP={hp} gained={gain}");
    }
}
