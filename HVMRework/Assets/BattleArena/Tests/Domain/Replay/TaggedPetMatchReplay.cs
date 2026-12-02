using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class TaggedPetMatchReplay
{
    public const string Header="match_id\trules\ttick\tseat\tattacker\ttarget\tskill\tcritical\tdamage_type\tpet_id\tattacker_bonus_from_pet\thp_lost\thp_without_own_pet";

    public static void Verify(JObject match,FighterCatalog catalog,Func<JToken,ArenaParty> read,List<string> rows)
    {
        var turns=(JArray)match["turns"];
        int version=match["players"].Min(p=>(int)p["rulesVersion"]);
        string id=(string)match["id"];
        BattleSession Open(int removed)
        {
            var parties=match["players"].Select(read).ToArray();
            if(removed>=0 && parties[removed].Companion!=null &&
                CampaignPetLoadout.SupportsTaggedAura(parties[removed].Companion.Id))
                parties[removed].Companion=null;
            return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],
                match.Value<int?>("timeoutSeconds") ?? 90,rulesVersion:version);
        }
        var boosted=new HashSet<int>();
        var neutral=new HashSet<int>();
        int initialCount=rows.Count;
        foreach(bool magic in new[]{false,true})
        {
            var actual=Open(-1);
            var sourceIds=new[]{actual.CompanionPart.PetActor(false)?.UnitId??0,actual.CompanionPart.PetActor(true)?.UnitId??0};
            var expectedPower=new[]{actual.CompanionPart.PetAuraStrength(false),actual.CompanionPart.PetAuraStrength(true)};
            Dictionary<string,FactionAuraReplay.Hit> Sample(BattleSession battle) =>
                FactionAuraReplay.Sample(battle,turns,magic?catalog:null,45);
            var hits=Sample(actual);
            var controls=new[]{Sample(Open(0)),Sample(Open(1))};
            foreach(var h in hits.Values.OrderBy(hit=>hit.Tick).ThenBy(hit=>hit.Seat).ThenBy(hit=>hit.Attacker))
            {
                if(!controls[h.Seat].TryGetValue(h.Key,out var plain) || h.TargetSeat!=plain.TargetSeat ||
                    h.AttackerCombatSeat!=h.Seat || plain.AttackerCombatSeat!=h.Seat ||
                    h.TargetCombatSeat!=1-h.Seat || plain.TargetCombatSeat!=1-h.Seat ||
                    h.EffectiveDefense!=plain.EffectiveDefense || h.Penetration!=plain.Penetration ||
                    !catalog.TryGetFighter(h.Attacker,out var attacker) || attacker.UnitType!=1) continue;
                int source=sourceIds[h.Seat];
                float ownContribution=0;
                if(version>=19 && CampaignPetLoadout.SupportsTaggedAura(source) &&
                    catalog.TryGetSkill(source*10+4,out var effect) &&
                    effect.Fields.Text("passive_attr")==(magic?"MAGIC_STRENGTH":"PHYSICAL_DAMAGE") &&
                    attacker.UnitFields.Texts.Any(t=>t.key.StartsWith("tags[",StringComparison.Ordinal) &&
                        t.value==effect.Fields.Text("aura_tag")))
                    ownContribution=expectedPower[h.Seat];
                float received=h.AttackAura-plain.AttackAura;
                // Ignore later counterparts where separate hero auras changed after a different fatal hit.
                if(Math.Abs(received-ownContribution)>.002f) continue;
                if(version<19)
                {
                    if(received!=0 || h.Damage!=plain.Damage || CampaignPetLoadout.SupportsTaggedAura(sourceIds[h.Seat]))
                        throw new InvalidDataException("Pet altered a corresponding v18 contact in "+id);
                }
                else if(received>0 && Math.Abs(received-expectedPower[h.Seat])<.002f && h.Damage>plain.Damage)
                    boosted.Add(h.Seat);
                if(received==0 && h.Damage==plain.Damage) neutral.Add(h.Seat);
                rows.Add(string.Join("\t",id,version,h.Tick,h.Seat,h.Attacker,h.Target,h.Skill,h.Critical?1:0,
                    magic?2:1,sourceIds[h.Seat],received.ToString("R"),h.Damage.ToString("R"),plain.Damage.ToString("R")));
            }
        }
        if(neutral.Count!=2 || version>=19 && boosted.Count!=2)
            throw new InvalidDataException($"Missing matching neutral/boosted contacts for {id}: {neutral.Count}/{boosted.Count} seats.");
        Console.WriteLine($"v{version} pet comparison {id}: {rows.Count-initialCount} matching nonlethal contacts, {boosted.Count} seats with increased damage.");
    }
}
