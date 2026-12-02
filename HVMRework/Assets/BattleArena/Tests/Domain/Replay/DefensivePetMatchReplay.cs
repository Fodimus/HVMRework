using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class DefensivePetMatchReplay
{
    internal const string Header = "match_id\trules\ttick\ttarget_seat\tattacker\ttarget\tskill\tcritical\tdamage_type\tpet_id\texpected_target_bonus\tdefense\tdefense_without_defender_pet\tpenetration\thp_lost\thp_without_defender_pet";

    internal static void Check(FighterCatalog catalog, JObject match, ArenaParty[] parties, int version, List<string> output)
    {
        string id = (string)match["id"];
        int timeout = match.Value<int?>("timeoutSeconds") ?? 90;
        var turns = (JArray)match["turns"];
        bool IsDefensive(int petId) => TaggedCompanionAuras.MinimumVersion(petId) == 20;
        BattleSession Open(int removeFromSeat)
        {
            var teams = parties.Select((p, i) => new ArenaParty {
                IsBot = p.IsBot, Members = p.Members,
                Companion = i == removeFromSeat && p.Companion != null && IsDefensive(p.Companion.Id) ? null : p.Companion
            }).ToArray();
            return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, teams[0], teams[1], (uint)match["seed"], timeout, rulesVersion: version);
        }

        var protectedSeats = new HashSet<int>();
        var neutralSeats = new HashSet<int>();
        int initial = output.Count;
        foreach (bool magic in new[] { false, true })
        {
            var actual = Open(-1);
            var pets = new[] { actual.CompanionPart.PetActor(false)?.UnitId ?? 0, actual.CompanionPart.PetActor(true)?.UnitId ?? 0 };
            var strengths = new[] { actual.CompanionPart.PetAuraStrength(false), actual.CompanionPart.PetAuraStrength(true) };
            var attributes = magic ? "MAGIC_RESISTANCE" : "PHYSICAL_ARMOR";
            Dictionary<string,FactionAuraReplay.Hit> Sample(BattleSession session) =>
                FactionAuraReplay.Sample(session, turns, magic ? catalog : null, 45);
            var controls = new[] { Sample(Open(0)), Sample(Open(1)) };
            foreach (var h in Sample(actual).Values.OrderBy(hit=>hit.Tick).ThenBy(hit=>hit.Seat).ThenBy(hit=>hit.Attacker))
            {
                int seat = h.TargetSeat;
                if (!controls[seat].TryGetValue(h.Key, out var plain) || plain.TargetSeat != seat ||
                    h.AttackerCombatSeat != h.Seat || plain.AttackerCombatSeat != h.Seat || seat == h.Seat ||
                    h.TargetCombatSeat != seat || plain.TargetCombatSeat != seat ||
                    h.Penetration != plain.Penetration || h.AttackAura != plain.AttackAura || h.Offense != plain.Offense ||
                    !catalog.TryGetFighter(h.Target, out var target) || target.UnitType != 1) continue;
                int source = pets[seat];
                float expected = 0;
                if (version >= 20 && IsDefensive(source) && catalog.TryGetSkill(source*10+4, out var skill) &&
                    skill.Fields.Text("passive_attr") == attributes && target.UnitFields.Texts.Any(
                        t=>t.key.StartsWith("tags[", StringComparison.Ordinal) && t.value == skill.Fields.Text("aura_tag")))
                    expected = strengths[seat];
                if (Math.Abs(h.ArmorAura - plain.ArmorAura - expected) > .003f ||
                    Math.Abs(h.EffectiveDefense - plain.EffectiveDefense - expected) > .003f)
                    continue; // Another status changed after an earlier death or targeting decision.
                if (version < 20 && (IsDefensive(source) || h.Damage != plain.Damage))
                    throw new InvalidDataException("A defensive companion altered legacy match "+id);
                if (expected > 0 && h.Damage < plain.Damage) protectedSeats.Add(seat);
                if (expected == 0 && h.Damage == plain.Damage) neutralSeats.Add(seat);
                output.Add(string.Join("\t", id,version,h.Tick,seat,h.Attacker,h.Target,h.Skill,h.Critical?1:0,magic?2:1,
                    source,expected.ToString("R"),h.EffectiveDefense.ToString("R"),plain.EffectiveDefense.ToString("R"),
                    h.Penetration.ToString("R"),h.Damage.ToString("R"),plain.Damage.ToString("R")));
            }
        }
        if (neutralSeats.Count != 2 || version >= 20 && protectedSeats.Count != 2)
            throw new InvalidDataException($"Missing neutral or defended contacts for {id}: {neutralSeats.Count}/{protectedSeats.Count} seats.");
        Console.WriteLine($"v{version} defense comparison {id}: {output.Count-initial} matching nonlethal contacts, {protectedSeats.Count} seats with reduced damage.");
    }
}
