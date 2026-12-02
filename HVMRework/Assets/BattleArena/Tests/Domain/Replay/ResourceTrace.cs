using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena.Combat;

// Consume the same result events as the battle view. Record only the owner's actual
// gain after caps and mitigation, with the ID supplied by the simulation.
internal sealed class ResourceTrace
{
    internal const string Header = "match_id\trules\ttick\tkind\tsource_seat\tsource_id\ttarget_seat\ttarget_id\tskill_id\tbond_pet_id\tamount\tbefore\tafter\tmaximum";

    readonly BattleSession battle;
    readonly string id;
    readonly int version;
    readonly List<string> lines;
    readonly HashSet<int> energySeats = new HashSet<int>();
    readonly HashSet<int> lifeStealSeats = new HashSet<int>();

    internal ResourceTrace(BattleSession battle, string id, int version, List<string> lines)
    {
        this.battle = battle;
        this.id = id;
        this.version = version;
        this.lines = lines;
        battle.EventRaised += Record;
    }

    void Record(BattleEvent e)
    {
        if (!e.IsRecovery && !e.IsLifeSteal) return;
        bool energy = e.Kind == BattleEventKind.Energy;
        if (version < 15 || e.IsWaveRecovery || e.SkillId == 51065 || e.Target == null || (!energy && e.Kind != BattleEventKind.Heal) ||
            e.IsLifeSteal && (energy || e.IsRecovery || e.Target != e.Actor) || e.Amount <= 0)
            throw new InvalidDataException("Invalid resource event in " + id);

        var owner = e.Target;
        float after = energy ? owner.Energy : owner.Health;
        float maximum = energy ? owner.MaxEnergy : owner.MaxHealth;
        float before = after - e.Amount;
        if (before < -0.02f || after > maximum + 0.02f || !owner.IsAlive)
            throw new InvalidDataException("Invalid resource bounds in " + id);
        int seat = owner.IsEnemy ? 1 : 0;
        if (e.IsLifeSteal && owner.BondPetId == 5168) lifeStealSeats.Add(seat);
        if (energy && e.IsRecovery && owner.BondPetId == 5101 && e.SkillId == 51015) energySeats.Add(seat);

        lines.Add(string.Join("\t", id, version, battle.ArenaBattle.CurrentTick,
            energy ? "energy" : e.IsLifeSteal ? "life_steal" : "health",
            e.Actor == null ? -1 : e.Actor.IsEnemy ? 1 : 0, e.Actor?.UnitId ?? 0,
            seat, owner.UnitId, e.SkillId, owner.BondPetId, e.Amount.ToString("R"),
            before.ToString("R"), after.ToString("R"), maximum.ToString("R")));
    }

    internal void CheckBondedTeams()
    {
        var roster = battle.Heroes.Concat(battle.Enemies).ToArray();
        foreach (bool right in new[] {false, true})
            if (!roster.Where(h => h.IsEnemy == right).Select(h => h.BondPetId)
                .Where(id => id != 0).ToHashSet().SetEquals(new[] {5101, 5106, 5168}))
                throw new InvalidDataException("Incomplete set of resource bonds in " + id);
        if (battle.WaveCount != 1 || energySeats.Count != 2 || lifeStealSeats.Count != 2)
            throw new InvalidDataException("The two sides did not receive the expected resources in " + id);
    }
}
