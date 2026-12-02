using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class RavenWoundsMatchReplay
{
    internal const string Header = "match_id\trules\ttick\tseat\traven_rank\twounds_level\ttarget\tcritical\tmagic_strength\tmagic_resistance\tpenetration\thp_lost\ttarget_hp_after\tmatched\thp_without_45\tenergy_after_hit\tenergy_burned\tenergy_after_burn";

    private sealed class Hit
    {
        internal long Tick;
        internal int Seat, TargetSeat, Target, Slot;
        internal bool Critical, Alive;
        internal float Magic, Resistance, Penetration, Damage, RemainingHp, Energy, Burn;
        internal float? AfterBurn;
    }

    private static ArenaParty WithoutWounds(ArenaParty party)
    {
        return new ArenaParty { IsBot=party.IsBot, Companion=party.Companion,
            Members=party.Members.Select(h => h.UnitId!=4 ? h : new ArenaMember {
                UnitId=h.UnitId, Level=h.Level, Stars=h.Stars, Rank=h.Rank, Equipment=h.Equipment,
                Enchantments=h.Enchantments, PetBond=h.PetBond,
                Skills=h.Skills.Where(s=>s.SkillId!=45).Concat(new[]{new ArenaSkillLevel{SkillId=45,Level=0}}).ToArray()
            }).ToArray() };
    }

    private static List<Hit> Observe(BattleSession session, JArray turns)
    {
        var hits=new List<Hit>();
        session.EventRaised+=e => {
            if (e.Actor?.UnitId!=4 || e.Target==null) return;
            int seat=e.Actor.IsEnemy?1:0;
            if(e.Kind==BattleEventKind.Damage && e.SkillId==40 && !e.IsPeriodic && e.Amount>0)
            {
                hits.Add(new Hit {Tick=session.ArenaBattle.CurrentTick, Seat=seat, TargetSeat=e.Target.IsEnemy?1:0,
                    Target=e.Target.UnitId, Slot=e.Target.Slot, Critical=e.IsCritical, Alive=e.Target.IsAlive,
                    Magic=e.Actor.GetAttribute("MAGIC_STRENGTH"), Resistance=e.Target.GetAttribute("MAGIC_RESISTANCE"),
                    Penetration=e.Projectile?.Penetration??e.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"),
                    Damage=e.Amount, RemainingHp=e.Target.Health, Energy=e.Target.Energy});
            }
            if(e.Kind!=BattleEventKind.Energy || e.SkillId!=45) return;
            var hit=hits.LastOrDefault(h=>h.Tick==session.ArenaBattle.CurrentTick && h.Seat==seat && h.Target==e.Target.UnitId &&
                h.TargetSeat==(e.Target.IsEnemy?1:0) && h.Slot==e.Target.Slot);
            if(hit==null || !hit.Alive || hit.AfterBurn.HasValue || e.Amount>=0 || e.Target.Energy<0 ||
                Math.Abs(hit.Energy+e.Amount-e.Target.Energy)>.001f ||
                Math.Abs(-e.Amount-Math.Min(200f,hit.Energy))>.001f)
                throw new InvalidDataException("Raven energy loss without a corresponding live impact or incorrect resource delta.");
            hit.Burn=-e.Amount;
            hit.AfterBurn=e.Target.Energy;
        };
        for(int t=0;t<turns.Count;t++)
        {
            for(int seat=0;seat<2;seat++)
            {
                int command=(int)turns[t][seat];
                if(command!=0) session.ArenaBattle.QueueArenaUltimate(t*30L+1,seat,command);
            }
            session.ArenaBattle.AdvanceArenaTo((t+1)*30L);
        }
        return hits;
    }

    internal static void Check(FighterCatalog catalog,JObject match,ArenaParty[] parties,int version,List<string> output)
    {
        string id=(string)match["id"];
        var turns=(JArray)match["turns"];
        List<Hit> Run(int disabledSeat)
        {
            var teams=parties.Select((p,i)=>i==disabledSeat?WithoutWounds(p):p).ToArray();
            var fight=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,teams[0],teams[1],(uint)match["seed"],
                match.Value<int?>("timeoutSeconds")??90,rulesVersion:version);
            return Observe(fight,turns);
        }
        var observed=Run(-1);
        var controls=new[]{Run(0),Run(1)};
        for(int seat=0;seat<2;seat++)
        {
            var raven=parties[seat].Members.Single(h=>h.UnitId==4);
            int level=raven.Skills.Single(s=>s.SkillId==45).Level;
            var own=observed.Where(h=>h.Seat==seat && h.TargetSeat==1-seat).ToList();
            var plain=controls[seat].Where(h=>h.Seat==seat && h.TargetSeat==1-seat).ToList();
            if(raven.Rank!=12 || (level!=61 && level!=62) || plain.Any(h=>h.AfterBurn.HasValue) ||
                !own.GroupBy(h=>h.Tick).Any(g=>g.Select(h=>h.Target).Distinct().Count()>=2))
                throw new InvalidDataException("The comparison requires a trained rank-12 Raven and a multi-target cast on both sides.");
            int changed=0;
            foreach(var h in own)
            {
                var comparison=plain.FirstOrDefault(p=>p.Tick==h.Tick && p.Target==h.Target && p.Slot==h.Slot &&
                    p.Critical==h.Critical && p.Alive && h.Alive && p.Magic==h.Magic && p.Resistance==h.Resistance &&
                    p.Penetration==h.Penetration);
                if(comparison!=null && h.Damage>comparison.Damage) changed++;
                output.Add(string.Join("\t",id,version,h.Tick,seat,raven.Rank,level,h.Target,h.Critical?1:0,
                    h.Magic,h.Resistance,h.Penetration,h.Damage,h.RemainingHp,comparison==null?0:1,
                    comparison?.Damage.ToString("R")??"",h.Energy,h.Burn,h.AfterBurn?.ToString("R")??""));
            }
            if(version>=21 && changed==0)
                throw new InvalidDataException("No greater corresponding nonlethal Raven contact for seat "+seat+" in "+id);
            if(version<21 && (own.Count!=plain.Count || own.Any(h=>h.AfterBurn.HasValue) ||
                !own.Select(h=>(h.Tick,h.Target,h.Critical,h.Damage,h.Energy,h.RemainingHp))
                    .SequenceEqual(plain.Select(h=>(h.Tick,h.Target,h.Critical,h.Damage,h.Energy,h.RemainingHp)))))
                throw new InvalidDataException("Changed Raven damage or energy in legacy match "+id);
            Console.WriteLine($"v{version} {id} Raven seat={seat}, L{level}, area contacts={own.Count}, increased={changed}, energy burns={own.Count(h=>h.AfterBurn.HasValue)}.");
        }
        if(version>=21 && !observed.Any(h=>h.AfterBurn.HasValue))
            throw new InvalidDataException("No Raven Energy Wounds event in "+id);
    }
}
