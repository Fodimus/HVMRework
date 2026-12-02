using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class EnchantmentReplay
{
    internal const string Header="match_id\trules\ttick\tseat\tattacker\ttarget\tskill\tcritical\thp_lost\twithout_attacker_enchantments\twithout_defender_enchantments\twithout_lily_item_310_stars";

    internal static void Verify(JObject match,FighterCatalog catalog,Func<JToken,ArenaParty> read,List<string> output)
    {
        int version=match["players"].Min(p=>(int)p["rulesVersion"]);
        BattleSession Open(int removed,bool singleItem=false)
        {
            var parties=match["players"].Select(read).ToArray();
            if (removed>=0)
                foreach (var member in parties[removed].Members)
                {
                    if (!singleItem) member.Enchantments=null;
                    else if (member.UnitId==35 && member.Enchantments?.Length>0)
                    {
                        if (member.Equipment[0]!=310 || member.Enchantments[0]!=5)
                            throw new InvalidDataException("The audited Lily needs item 310 with five stars in slot one.");
                        member.Enchantments[0]=0;
                    }
                }
            return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],rulesVersion:version);
        }
        var actual=Open(-1);
        var controls=new[]{Open(0),Open(1)};
        for(int seat=0;seat<2;seat++)
        {
            var members=seat==0?actual.Heroes:actual.Enemies;
            var plain=seat==0?controls[seat].Heroes:controls[seat].Enemies;
            float hp=members.Sum(f=>f.MaxHealth)-plain.Sum(f=>f.MaxHealth);
            float attack=members.Sum(f=>f.GetAttribute("PHYSICAL_DAMAGE"))-plain.Sum(f=>f.GetAttribute("PHYSICAL_DAMAGE"));
            if(version>=18 ? hp<=0 || attack<=0 : hp!=0 || attack!=0)
                throw new InvalidDataException("Unexpected initial HP or attack from enchantments in seat "+seat);
            Console.WriteLine($"Enchantment stats {match["id"]} v{version} seat={seat} extraHP={hp:R} extraAttack={attack:R}");
        }
        var turns=(JArray)match["turns"];
        var hits=FactionAuraReplay.Sample(actual,turns,catalog);
        var without=controls.Select(b=>FactionAuraReplay.Sample(b,turns,catalog)).ToArray();
        var lily=new[]{0,1}.Select(seat=>FactionAuraReplay.Sample(Open(seat,true),turns,catalog)).ToArray();
        var seats=new HashSet<int>();
        var singleWitness=new HashSet<int>();
        foreach(var h in hits.Values.OrderBy(h=>h.Tick).ThenBy(h=>h.Seat).ThenBy(h=>h.Attacker))
        {
            if(!without[h.Seat].TryGetValue(h.Key,out var attacker) || !without[1-h.Seat].TryGetValue(h.Key,out var defender)) continue;
            if(version<18 && (attacker.Damage!=h.Damage || defender.Damage!=h.Damage))
                throw new InvalidDataException("An older replay applied an enchantment.");
            if(version<18 || h.Damage>attacker.Damage) seats.Add(h.Seat);
            string oneItem="";
            if(h.Attacker==35 && lily[h.Seat].TryGetValue(h.Key,out var plainItem))
            {
                oneItem=plainItem.Damage.ToString("R");
                if(version<18 && h.Damage!=plainItem.Damage) throw new InvalidDataException("Older rules used a single enchantment.");
                if(version<18 || h.Damage>plainItem.Damage) singleWitness.Add(h.Seat);
            }
            output.Add(string.Join("\t",(string)match["id"],version,h.Tick,h.Seat,h.Attacker,h.Target,h.Skill,
                h.Critical?1:0,h.Damage.ToString("R"),attacker.Damage.ToString("R"),defender.Damage.ToString("R"),oneItem));
        }
        if(seats.Count!=2 || singleWitness.Count!=2) throw new InvalidDataException("Missing comparable spell from each side.");
    }
}
