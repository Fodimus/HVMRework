using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class EnchantressVolleyMatchReplay
{
    internal const string Header = "match_id\tseat\tcast_tick\tshot\ttick\ttarget\ttarget_slot\tcritical\thp_before\thp_lost\thp_after\tcheckpoint_turn\tcheckpoint_sha256\tfinal_sha256";
    static readonly int[] Offsets = {33,43,53,63,73};
    sealed class Shot
    {
        public int Seat, Number, Target, Slot;
        public long Cast, Tick;
        public bool Critical;
        public float Before, Damage, After;
        public string Trace => string.Join("\t",Seat,Cast,Number,Tick,Target,Slot,Critical?1:0,
            Before.ToString("R",CultureInfo.InvariantCulture),Damage.ToString("R",CultureInfo.InvariantCulture),
            After.ToString("R",CultureInfo.InvariantCulture));
    }

    static void Check(bool ok,string why)
    {
        if(!ok) throw new InvalidDataException("6970 volley: "+why);
    }

    static List<Shot> Watch(BattleSession sim)
    {
        var hits=new List<Shot>();
        var casts=new long[2];
        sim.EventRaised+=e=>{
            if(e.SkillId!=6970 || e.Actor==null) return;
            int seat=e.Actor.IsEnemy?1:0;
            if(e.Kind==BattleEventKind.Ultimate) casts[seat]=sim.ArenaBattle.CurrentTick;
            if(e.Kind!=BattleEventKind.Damage || e.Amount<=0) return;
            int n=e.VolleyShotNumber;
            Check(e.Actor.UnitId==697 && n>=1 && n<=5 && !e.IsPeriodic && e.Target!=null &&
                e.Target.CombatEnemySide!=e.Actor.CombatEnemySide,"unexpected contact");
            Check(casts[seat]>0 && sim.ArenaBattle.CurrentTick==casts[seat]+Offsets[n-1],"wrong marker or activation");
            Check(n%2!=0 || e.IsCritical,"successful even shot was not critical");
            hits.Add(new Shot {Seat=seat,Number=n,Tick=sim.ArenaBattle.CurrentTick,Cast=casts[seat],Target=e.Target.UnitId,
                Slot=e.Target.Slot,Critical=e.IsCritical,Damage=e.Amount,After=e.Target.Health,Before=e.Target.Health+e.Amount});
        };
        return hits;
    }

    static void Submit(BattleSession sim,JArray tape,int turn)
    {
        for(int seat=0;seat<2;seat++)
        {
            int unit=(int)tape[turn][seat];
            if(unit!=0) sim.ArenaBattle.QueueArenaUltimate(turn*30L+1,seat,unit);
        }
    }

    // Same sequence and encoding as the two live checkpoint observers in CampaignArenaCheck.
    static string InputPrefixHash(JArray tape,int turns)
    {
        var orders=new List<string>();
        for(int i=0;i<turns;i++) for(int seat=0;seat<2;seat++)
        {
            int unit=(int)tape[i][seat];
            orders.Add(string.Join("/",2*i+seat+1,i+1,seat,unit==0?"advance":"ultimate",unit));
        }
        using(var sha=SHA256.Create())
            return BitConverter.ToString(sha.ComputeHash(Encoding.UTF8.GetBytes(string.Join("\n",orders))))
                .Replace("-","").ToLowerInvariant();
    }

    internal static void Verify(FighterCatalog catalog,JObject match,ArenaParty[] parties,List<string> output)
    {
        string id=(string)match["id"];
        int version=match["players"].Min(p=>(int)p["rulesVersion"]);
        Check(version==26 && parties.All(p=>p.Members.Any(m=>m.UnitId==697 && m.Rank==7 &&
            m.Skills.Any(s=>s.SkillId==6970 && s.Level==61) && !m.Skills.Any(s=>s.SkillId==6975 && s.Level>0))),
            "paired rank-seven carriers with the parent at level 61");
        BattleSession Open() => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],
            match.Value<int?>("timeoutSeconds")??90,rulesVersion:version);
        var tape=(JArray)match["turns"];
        var full=Open();
        var observed=Watch(full);
        var hashes=new List<string>{full.ArenaBattle.ArenaStateHash()};
        for(int turn=0;turn<tape.Count;turn++)
        {
            Submit(full,tape,turn);
            full.ArenaBattle.AdvanceArenaTo((turn+1L)*30);
            hashes.Add(full.ArenaBattle.ArenaStateHash());
        }
        string final=(string)match["stateHash"];
        Check(hashes.Last()==final,"terminal consensus hash");
        var checkpoints=new SortedSet<int>();
        foreach(int seat in new[]{0,1})
        {
            var series=observed.Where(s=>s.Seat==seat).GroupBy(s=>s.Cast).Where(g=>
                g.Select(s=>s.Number).SequenceEqual(new[]{1,2,3,4,5}) && g.Select(s=>s.Slot).Distinct().Count()>1).ToList();
            Check(series.Count>0,"no complete five-shot series with a change of target on seat "+seat+"; contacts "+
                string.Join(", ",observed.Select(s=>s.Seat+"/"+s.Cast+"/"+s.Number+"->"+s.Target)));
            foreach(var volley in series)
            {
                var third=volley.Single(s=>s.Number==3);
                var fourth=volley.Single(s=>s.Number==4);
                int turn=(int)((third.Tick+29)/30);
                Check(turn*30L>=third.Tick && turn*30L<fourth.Tick,"no confirmed network boundary after shot three");
                checkpoints.Add(turn);
            }
        }
        foreach(int prefix in checkpoints)
        {
            // RestoreMatch accepts the authoritative input prefix before a single catch-up advance.
            // The continuous control applied the two orders separately for each confirmed turn.
            var reopened=Open();
            var resumed=Watch(reopened);
            for(int i=0;i<prefix;i++) Submit(reopened,tape,i);
            reopened.ArenaBattle.AdvanceArenaTo(prefix*30L);
            Check(reopened.ArenaBattle.ArenaStateHash()==hashes[prefix],"interrupted state at turn "+prefix);
            for(int i=prefix;i<tape.Count;i++)
            {
                Submit(reopened,tape,i);
                reopened.ArenaBattle.AdvanceArenaTo((i+1L)*30);
                Check(reopened.ArenaBattle.ArenaStateHash()==hashes[i+1],"divergence after resume at turn "+(i+1));
            }
            Check(observed.Select(s=>s.Trace).SequenceEqual(resumed.Select(s=>s.Trace)),
                "shot order, target, critical or health changed after catch-up");
        }
        if(match["volleyResume"] is JObject native)
        {
            int turn=(int)native["turn"];
            Check(checkpoints.Contains(turn) && hashes[turn]==(string)native["checkpointHash"] &&
                InputPrefixHash(tape,turn)==(string)native["inputPrefixHash"],
                "recorded live resume does not match the checkpoint or its confirmed commands");
        }
        foreach(var h in observed)
        {
            int turn=(int)((h.Cast+Offsets[2]+29)/30);
            bool tested=checkpoints.Contains(turn);
            output.Add(id+"\t"+h.Trace+"\t"+(tested?turn.ToString():"")+"\t"+(tested?hashes[turn]:"")+"\t"+final);
        }
        Console.WriteLine($"6970 {id}: {observed.Count} positive hits, two owners, confirmed catch-up after third shot on turns {string.Join(",",checkpoints)}.");
    }
}
