using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class EarlyHomingMatchReplay
{
    internal const string Header = "match_id\trules\tseat\tactor\tskill\tcast_tick\trelease\tmarker_tick\tprojectile_launch_tick\tevent_tick\tflight_ticks\taim_unit\taim_slot\trecipient\trecipient_slot\tevent\tcritical\thp_lost\thp_after\tlaunch_x\tlaunch_y\tend_x\tend_y";
    static readonly int[] Skills = {21,22,31,100,103,121,451,452};
    static readonly int[] Requested = {21,22,100,103,451,452};
    static void Require(bool ok,string why)
    {
        if(!ok) throw new InvalidDataException("Early homing: "+why);
    }
    static string N(float x) => x.ToString("R",CultureInfo.InvariantCulture);
    static float Distance(float x,float y,float tx,float ty)
    {
        float dx=x-tx,dy=y-ty;
        return (float)Math.Sqrt(dx*dx+dy*dy);
    }

    sealed class Fire
    {
        public long Cast;
        public long[] Marks;
        public BattleFighter Aim;
        public float StartX,StartY;
    }

    sealed class Shot
    {
        public Fire Fire;
        public readonly HashSet<BattleFighter> Recipients=new HashSet<BattleFighter>();
    }

    sealed class Trace
    {
        public readonly List<string> Rows=new List<string>();
        public readonly HashSet<(int seat,int skill)> Damage=new HashSet<(int,int)>();
        public readonly Dictionary<int,string> CheckpointHashes=new Dictionary<int,string>();
        public readonly Dictionary<int,string> InFlight=new Dictionary<int,string>();
        public string Final;
        public int SecondReleases;
    }

    static Trace Observe(FighterCatalog catalog,JObject match,ArenaParty[] parties,int rules,int resumeAt=0)
    {
        string id=(string)match["id"];
        var sim=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],
            match.Value<int?>("timeoutSeconds")??90,rulesVersion:rules);
        var trace=new Trace();
        var casts=new Dictionary<(BattleFighter,int),Fire>();
        var launches=new Dictionary<BattleProjectile,Shot>();
        sim.EventRaised+=e=>{
            if(e.Actor==null || !Skills.Contains(e.SkillId) || e.IsPeriodic) return;
            var key=(e.Actor,e.SkillId);
            long now=sim.ArenaBattle.CurrentTick;
            int seat=e.Actor.IsEnemy?1:0;
            if(e.Kind==BattleEventKind.Attack || e.Kind==BattleEventKind.Ultimate)
            {
                var clip=BattleTimings.Find(e.Actor.Rig,e.Actor.AudioAction);
                Require(clip!=null && clip.times.Length==(e.SkillId==103?2:1),"missing published action marks");
                casts[key]=new Fire { Cast=now,Aim=e.Target,StartX=e.Actor.PositionX,StartY=e.Actor.PositionY,
                    Marks=clip.times.Select(s=>now+(long)Math.Ceiling(s/e.Actor.AudioActionSpeed/(1f/30)-.00001)).ToArray() };
                return;
            }
            bool launch=e.Kind==BattleEventKind.ProjectileLaunched;
            if(!launch && e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.Miss) return;
            Require(casts.ContainsKey(key),"missing activation for "+e.SkillId);
            var fire=casts[key]; var p=e.Projectile; int release;
            if(rules>=27)
            {
                Require(p!=null && p.IsEarlyHoming && !p.BattleSessionPiercing.IsPiercing && p.SkillId==e.SkillId &&
                    p.Actor==e.Actor,"wrong projectile class/source");
                release=p.ReleaseNumber;
                if(launch)
                {
                    Require(release>=1 && release<=fire.Marks.Length && fire.Marks[release-1]==now &&
                        now==p.LaunchTick && e.Target==p.Target && p.Target==fire.Aim && !launches.ContainsKey(p),
                        "wrong launch mark or target: "+e.SkillId+" at "+now);
                    launches.Add(p,new Shot{Fire=fire});
                    if(release==2) trace.SecondReleases++;
                }
                else
                {
                    Require(launches.TryGetValue(p,out var shot) && shot.Recipients.Add(e.Target),
                        "unreleased or repeated contact");
                    fire=shot.Fire;
                    int speed=(int)p.Ability.Number("tile_speed_xy");
                    Require(now>p.LaunchTick && !p.IsFlying && p.AgeTicks==now-p.LaunchTick &&
                        p.AgeTicks*speed/30f+.001f>=p.Ability.Number("tile_min_gap"),"contact before flight/minimum distance");
                    Require(p.X==p.Target.PositionX && p.Y==p.Target.PositionY,"target position at arrival");
                    Require(e.SkillId==103 ? Distance(p.X,p.Y,e.Target.PositionX,e.Target.PositionY)<=150.01f :
                        p.Target==e.Target,"wrong recipient or explosion radius");
                }
            }
            else
            {
                Require(!launch && p==null,"v26 unexpectedly created a projectile");
                release=Array.IndexOf(fire.Marks,now)+1;
                Require(release>0,"v26 damage outside the action marker: "+e.SkillId+" at "+now);
                if(release==2) trace.SecondReleases++;
            }
            if(e.Kind==BattleEventKind.Damage && e.Amount>0) trace.Damage.Add((seat,e.SkillId));
            trace.Rows.Add(string.Join("\t",id,rules,seat,e.Actor.UnitId,e.SkillId,fire.Cast,release,fire.Marks[release-1],
                p==null?"":p.LaunchTick.ToString(),now,p==null?0:now-p.LaunchTick,fire.Aim.UnitId,fire.Aim.Slot,
                e.Target.UnitId,e.Target.Slot,e.Kind,e.IsCritical?1:0,N(e.Amount),N(e.Target.Health),
                launch || p!=null?N(p.BattleSessionPiercing.LaunchX):"",launch || p!=null?N(p.BattleSessionPiercing.LaunchY):"",
                p==null?"":N(p.X),p==null?"":N(p.Y)));
        };
        var tape=(JArray)match["turns"];
        void Queue(int i)
        {
            for(int seat=0;seat<2;seat++)
            {
                int unit=(int)tape[i][seat];
                if(unit!=0) sim.ArenaBattle.QueueArenaUltimate(i*30L+1,seat,unit);
            }
        }
        void Sample(int turn)
        {
            var flying=sim.ProjectilesPartComponent.Projectiles.Where(p=>p.IsEarlyHoming && p.IsFlying).Select(p=>
                string.Join("/",p.Actor.IsEnemy?1:0,p.SkillId,p.ReleaseNumber,p.LaunchTick,p.Target.UnitId,
                    p.Target.Slot,p.AgeTicks,N(p.X),N(p.Y))).ToArray();
            if(flying.Length==0) return;
            trace.InFlight.Add(turn,string.Join(";",flying));
            trace.CheckpointHashes.Add(turn,sim.ArenaBattle.ArenaStateHash());
        }
        if(resumeAt>0)
        {
            for(int i=0;i<resumeAt;i++) Queue(i);
            sim.ArenaBattle.AdvanceArenaTo(resumeAt*30L);
            Sample(resumeAt);
        }
        for(int i=resumeAt;i<tape.Count;i++)
        {
            Queue(i);
            sim.ArenaBattle.AdvanceArenaTo((i+1L)*30);
            Sample(i+1);
        }
        trace.Final=sim.ArenaBattle.ArenaStateHash();
        return trace;
    }

    internal static void Check(FighterCatalog catalog,JObject match,ArenaParty[] parties,int rules,List<string> output)
    {
        Require(rules==26 || rules==27,"unexpected ruleset");
        var full=Observe(catalog,match,parties,rules);
        Require(full.Final==(string)match["stateHash"],"terminal hash");
        foreach(int seat in new[]{0,1})
            Require(Requested.All(skill=>full.Damage.Contains((seat,skill))),"missing requested hit on seat "+seat);
        Require(Skills.All(skill=>full.Damage.Any(k=>k.skill==skill)) && full.SecondReleases>0,
            "missing owner or second release");
        if(rules==27)
        {
            Require(full.InFlight.Count>0,"no in-flight projectile on a confirmed turn");
            int turn=match["homingResume"]?.Value<int>("turn")??full.InFlight.Keys.Min();
            Require(full.InFlight.ContainsKey(turn),"recorded checkpoint has no projectile");
            var reopened=Observe(catalog,match,parties,rules,turn);
            Require(reopened.Final==full.Final && reopened.Rows.SequenceEqual(full.Rows) &&
                full.InFlight[turn]==reopened.InFlight[turn] && full.CheckpointHashes[turn]==reopened.CheckpointHashes[turn],
                "checkpoint flight or continuation changed");
            if(match["homingResume"] is JObject native)
                Require((string)native["checkpointHash"]==full.CheckpointHashes[turn] &&
                    (string)native["projectiles"]==full.InFlight[turn],"native checkpoint evidence changed");
            Console.WriteLine($"HOMING_RECONNECT turn={turn} state={full.CheckpointHashes[turn]} flights={full.InFlight[turn]}");
            string checkpointLog=Environment.GetEnvironmentVariable("BA_HOMING_CHECKPOINTS");
            if(!string.IsNullOrEmpty(checkpointLog))
                File.WriteAllLines(checkpointLog,new[]{"turn\tstate_sha256\tprojectiles"}.Concat(
                    full.InFlight.Select(c=>$"{c.Key}\t{full.CheckpointHashes[c.Key]}\t{c.Value}")));
        }
        else Require(full.InFlight.Count==0,"legacy flight at checkpoint");
        output.AddRange(full.Rows);
        Console.WriteLine($"v{rules} {(string)match["id"]}: {full.Rows.Count} release/contact events, {full.Damage.Count} seat/skill pairs.");
    }
}
