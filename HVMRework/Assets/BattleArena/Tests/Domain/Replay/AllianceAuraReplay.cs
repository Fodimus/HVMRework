using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class AllianceAuraReplay
{
    internal const string Header = "match_id\trules\ttick\tattacker_seat\tattacker\ttarget\tskill\tcritical\tmagic_power_aura\tpenetration_aura\tresistance_aura\thp_lost\thp_without_394\thp_without_354\thp_without_6414\thp_without_6454";

    internal static void Verify(JObject match, FighterCatalog catalog, int version, Func<JToken,ArenaParty> readParty, List<string> output)
    {
        BattleSession Open(int disabled) => FactionAuraReplay.Open(match,catalog,version,readParty,disabled);
        var actual = Open(0);
        foreach (var member in actual.Heroes.Concat(actual.Enemies))
        {
            float strength = version<17 ? 0 : member.UnitId==1 || member.UnitId==645 ? 656 : 246;
            float resistance = version<17 ? 0 : 190;
            float penetration = version<17 ? 0 : 32.8f;
            if (Math.Abs(member.GetAlliedAuraBonus("MAGIC_STRENGTH")-strength)>.005f ||
                Math.Abs(member.GetAlliedAuraBonus("IGNORE_MAGIC_RESISTANCE")-penetration)>.005f ||
                Math.Abs(member.GetAlliedAuraBonus("MAGIC_RESISTANCE")-resistance)>.005f)
                throw new InvalidDataException("Wrong starting alliance magic bonus on " + member.UnitId);
        }
        var turns=(JArray)match["turns"];
        var main=FactionAuraReplay.Sample(actual,turns,catalog);
        var disabledIds=new[]{394,354,6414,6454};
        var controls=disabledIds.ToDictionary(i=>i,i=>FactionAuraReplay.Sample(Open(i),turns,catalog));
        var witness=new HashSet<int>();
        var lightWitness=new HashSet<int>();
        foreach (var h in main.Values.OrderBy(h=>h.Tick).ThenBy(h=>h.Seat).ThenBy(h=>h.Attacker))
        {
            if (!controls.Values.All(group=>group.ContainsKey(h.Key))) continue;
            float power=controls[394][h.Key].Damage, pierce=controls[354][h.Key].Damage;
            float resistance=controls[6414][h.Key].Damage, light=controls[6454][h.Key].Damage;
            if (version<17)
            {
                if (new[]{power,pierce,resistance,light}.Any(d=>d!=h.Damage))
                    throw new InvalidDataException("A magical contact changed in pre-v17 rules.");
                witness.Add(h.Seat);
            }
            else
            {
                if (power<h.Damage && pierce<h.Damage && resistance>h.Damage) witness.Add(h.Seat);
                if ((h.Attacker==1 || h.Attacker==645) && light<h.Damage) lightWitness.Add(h.Seat);
            }
            output.Add(string.Join("\t",(string)match["id"],version,h.Tick,h.Seat,h.Attacker,h.Target,h.Skill,h.Critical?1:0,
                h.AttackAura.ToString("R"),h.PenetrationAura.ToString("R"),h.ArmorAura.ToString("R"),h.Damage.ToString("R"),
                power.ToString("R"),pierce.ToString("R"),resistance.ToString("R"),light.ToString("R")));
        }
        if (witness.Count!=2 || version>=17 && lightWitness.Count!=2)
            throw new InvalidDataException("Missing comparable magical contact on one or both sides of " + (string)match["id"]);
    }
}
