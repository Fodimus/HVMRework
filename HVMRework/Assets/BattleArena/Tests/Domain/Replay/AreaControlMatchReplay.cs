using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class AreaControlMatchReplay
{
    internal const string Header="match_id\trules\ttick\tseat\tactor\ttarget\ttarget_seat\tskill\tevent\tamount\thp_before\thp_after\tcritical\tlaunch_tick\tdistinct_victims\tstun_seconds\tstart_x\tstart_y\tend_x\tend_y\tpush_observed\tpush_ticks\tstun_after_one_tick\tstun_release_ticks";
    static readonly int[] Skills={384,5393,5612,502,563};
    static bool Pierce(int id) => id==384 || id==5393 || id==5612;
    static void Require(bool ok,string description)
    {
        if (!ok) throw new InvalidDataException("Area/control replay: "+description);
    }
    static string N(float x) => x.ToString("R",CultureInfo.InvariantCulture);

    sealed class Measurement
    {
        internal long Tick,Launch=-1;
        internal int Seat,Actor,Target,TargetSeat,Skill,Victims,PushTicks,StunRelease;
        internal BattleEventKind Kind;
        internal float Amount,Before,After,Stun,StartX,StartY,EndX,EndY,Push;
        internal float StunNext=-1;
        internal bool Critical,PushComplete;
        internal BattleFighter Moved;
        internal BattleDisplacement Motion;
        internal string HitKey=>string.Join("/",Tick,Seat,Actor,TargetSeat,Target,Skill);
        internal string State=>string.Join("/",HitKey,Kind,N(Amount),N(Before),N(After),Critical,N(StartX),N(StartY));
    }

    sealed class Trace
    {
        internal readonly List<Measurement> Events=new List<Measurement>();
        internal string Hash;
    }

    static Trace Run(FighterCatalog catalog,ArenaParty[] parties,JObject match,int rules)
    {
        var sim=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],
            match.Value<int?>("timeoutSeconds")??90,rulesVersion:rules);
        var result=new Trace();
        var pulls=new List<Measurement>();
        var activeStuns=new Dictionary<BattleFighter,Measurement>();
        var launches=new Dictionary<BattleProjectile,List<Measurement>>();
        var direct=new HashSet<string>();
        sim.EventRaised+=e=>{
            if (e.Actor==null || e.IsPeriodic) return;
            if(e.Kind==BattleEventKind.Stun && e.Target!=null) activeStuns.Remove(e.Target);
            bool special=Skills.Contains(e.SkillId);
            if (!special && (rules>=24 || e.Kind!=BattleEventKind.Damage || e.Amount<=0)) return;
            if (e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.Stun && e.Kind!=BattleEventKind.Knockback &&
                e.Kind!=BattleEventKind.ProjectileLaunched && e.Kind!=BattleEventKind.Miss && e.Kind!=BattleEventKind.Attack) return;
            var actor=e.Actor; var target=e.Target;
            var m=new Measurement{Tick=sim.ArenaBattle.CurrentTick,Seat=actor.IsEnemy?1:0,Actor=actor.UnitId,
                Target=target?.UnitId??0,TargetSeat=target==null?-1:target.IsEnemy?1:0,Skill=e.SkillId,Kind=e.Kind,
                Amount=e.Amount,Before=target?.Health??0,After=target?.Health??0,Critical=e.IsCritical,
                StartX=target?.PositionX??0,StartY=target?.PositionY??0};
            if (m.Kind==BattleEventKind.Damage)
            {
                m.Before+=m.Amount;
                if (m.Amount>0) direct.Add(m.HitKey);
            }
            if (special && m.Kind==BattleEventKind.ProjectileLaunched && Pierce(m.Skill))
            {
                Require(e.Projectile!=null && e.Projectile.BattleSessionPiercing.IsPiercing && !launches.ContainsKey(e.Projectile),
                    "missing or duplicate piercing launch");
                m.Launch=e.Projectile.LaunchTick;
                launches.Add(e.Projectile,new List<Measurement>{m});
            }
            if (special && m.Kind==BattleEventKind.Damage && Pierce(m.Skill))
            {
                Require(e.Projectile!=null && launches.ContainsKey(e.Projectile),"hit has no measured launch");
                var group=launches[e.Projectile];
                Require(!group.Any(x=>x.Kind==BattleEventKind.Damage && x.Target==m.Target && x.TargetSeat==m.TargetSeat),
                    "same projectile damaged one target twice");
                m.Launch=e.Projectile.LaunchTick;
                group.Add(m);
            }
            if (special && m.Kind==BattleEventKind.Stun)
            {
                Require((m.Skill==502 || m.Skill==563) && direct.Contains(m.HitKey) && target!=null &&
                    target.IsAlive && target.StunRemaining>=.999f && Math.Abs(m.Amount-1)<.001f,"stun beyond contact or duration");
                m.Stun=target.StunRemaining;
                if (Math.Abs(m.Stun-1)<.001f) activeStuns[target]=m;
            }
            if (special && m.Kind==BattleEventKind.Knockback)
            {
                Require(m.Skill==563 && direct.Contains(m.HitKey) && target!=null && target.Displacement!=null &&
                    Math.Abs(m.Amount-52)<.001f,"push beyond landed Champion contact");
                m.Moved=target; m.Motion=target.Displacement; pulls.Add(m);
            }
            result.Events.Add(m);
        };
        var tape=(JArray)match["turns"];
        for (int turn=0;turn<tape.Count;turn++)
        {
            for (int seat=0;seat<2;seat++)
            {
                int unit=(int)tape[turn][seat];
                if(unit!=0) sim.ArenaBattle.QueueArenaUltimate(turn*30L+1,seat,unit);
            }
            for(long tick=turn*30L+1;tick<=(turn+1)*30L;tick++)
            {
                sim.ArenaBattle.AdvanceArenaTo(tick);
                foreach(var record in activeStuns.ToArray())
                {
                    var victim=record.Key; var applied=record.Value;
                    int age=(int)(sim.ArenaBattle.CurrentTick-applied.Tick);
                    if (!victim.IsAlive) {activeStuns.Remove(victim);continue;}
                    if (age==1) applied.StunNext=victim.StunRemaining;
                    if (age>0 && victim.StunRemaining<.0001f)
                    {applied.StunRelease=age;activeStuns.Remove(victim);}
                }
                foreach (var m in pulls.ToArray())
                {
                    if (tick<=m.Tick) continue;
                    if (!m.Moved.IsAlive || m.Moved.Displacement!=null && m.Moved.Displacement!=m.Motion)
                    {pulls.Remove(m);continue;}
                    m.EndX=m.Moved.PositionX; m.EndY=m.Moved.PositionY; m.PushTicks=(int)(tick-m.Tick);
                    float dx=m.EndX-m.StartX,dy=m.EndY-m.StartY;
                    m.Push=(float)Math.Sqrt(dx*dx+dy*dy);
                    if(m.Moved.Displacement==null || m.PushTicks>=6)
                    {m.PushComplete=m.PushTicks==6 && Math.Abs(m.Push-52)<.025f;pulls.Remove(m);}
                }
            }
        }
        foreach (var group in launches.Values)
        {
            int affected=group.Count(m=>m.Kind==BattleEventKind.Damage && m.Amount>0);
            foreach (var m in group) m.Victims=affected;
        }
        result.Hash=sim.ArenaBattle.ArenaStateHash();
        return result;
    }

    static ArenaParty Disable(ArenaParty original) => new ArenaParty{
        IsBot=original.IsBot,Companion=original.Companion,
        Members=original.Members.Select(m=>new ArenaMember{UnitId=m.UnitId,Level=m.Level,Stars=m.Stars,Rank=m.Rank,
            Equipment=m.Equipment,Enchantments=m.Enchantments,PetBond=m.PetBond,
            Skills=m.Skills.Select(s=>new ArenaSkillLevel{SkillId=s.SkillId,Level=Skills.Contains(s.SkillId)?0:s.Level}).ToArray()}).ToArray()
    };

    // Confirmed commands are delivered together on reconnect, then the normal
    // client fast-forwards a new battle once before resubscribing to live events.
    static void CheckMidMatchRestore(FighterCatalog catalog,ArenaParty[] parties,JObject match,int checkpoint)
    {
        var tape=(JArray)match["turns"];
        const int ticks=BattleSession.ArenaTicksPerSecond;
        BattleSession Open() => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],
            match.Value<int?>("timeoutSeconds")??90,rulesVersion:24);
        void QueueTurn(BattleSession battle,int turn)
        {
            for(int seat=0;seat<2;seat++)
            {
                int id=(int)tape[turn][seat];
                if(id!=0) battle.ArenaBattle.QueueArenaUltimate((long)turn*ticks+1,seat,id);
            }
        }
        var uninterrupted=Open();
        var restored=Open();
        for(int turn=0;turn<checkpoint;turn++)
        {
            QueueTurn(uninterrupted,turn);
            uninterrupted.ArenaBattle.AdvanceArenaTo((turn+1L)*ticks);
            QueueTurn(restored,turn);
        }
        restored.ArenaBattle.AdvanceArenaTo((long)checkpoint*ticks);
        string checkpointHash=uninterrupted.ArenaBattle.ArenaStateHash();
        Require(checkpointHash==restored.ArenaBattle.ArenaStateHash(),"restored checkpoint "+checkpoint);
        bool piercing=checkpoint==12;
        BattleFighter Pushed(BattleSession sim) => sim.Enemies.Single(f=>f.UnitId==50 && !f.IsSummon);
        BattleProjectile Shot(BattleSession sim) => sim.ProjectilesPartComponent.Projectiles.Single(p=>p.BattleSessionPiercing.IsPiercing && p.Actor.IsEnemy &&
            p.Actor.UnitId==539 && p.SkillId==5393 && p.LaunchTick==324);
        var endpoints=new List<string>();
        if(piercing)
        {
            var a=Shot(uninterrupted); var b=Shot(restored);
            Require(a.AgeTicks==36 && a.AgeTicks==b.AgeTicks && a.X==b.X && a.Y==b.Y && a.IsFlying && b.IsFlying,
                "reconnected piercing projectile");
            endpoints.Add("flight at 360: "+N(a.X)+","+N(a.Y)+"; age "+a.AgeTicks);
        }
        else
        {
            var a=Pushed(uninterrupted); var b=Pushed(restored);
            Require(a.Displacement!=null && b.Displacement!=null && a.PositionX==b.PositionX && a.PositionY==b.PositionY &&
                a.KnockbackLift==b.KnockbackLift && a.KnockbackLift>0,"reconnected moving defender");
            endpoints.Add("position at 900: "+N(a.PositionX)+","+N(a.PositionY));
        }
        List<string> RemainingContacts(BattleSession sim)
        {
            var entries=new List<string>();
            sim.EventRaised+=e=>{
                if(e.Kind==BattleEventKind.Damage && e.Projectile!=null && e.Projectile.BattleSessionPiercing.IsPiercing &&
                    e.Actor.IsEnemy && e.SkillId==5393 && e.Projectile.LaunchTick==324)
                    entries.Add(string.Join("/",sim.ArenaBattle.CurrentTick,e.Target.UnitId,N(e.Target.Health+e.Amount),N(e.Target.Health),N(e.Amount)));
            };
            return entries;
        }
        var observed=RemainingContacts(uninterrupted); var replayed=RemainingContacts(restored);
        int compared=0;
        for(int turn=checkpoint;turn<tape.Count;turn++)
        {
            QueueTurn(uninterrupted,turn); QueueTurn(restored,turn);
            for(long tick=(long)turn*ticks+1;tick<=(turn+1L)*ticks;tick++)
            {
                uninterrupted.ArenaBattle.AdvanceArenaTo(tick); restored.ArenaBattle.AdvanceArenaTo(tick);
                Require(uninterrupted.ArenaBattle.CurrentTick==restored.ArenaBattle.CurrentTick,"reconnected time");
                if(uninterrupted.ArenaBattle.CurrentTick!=tick) continue;
                Require(uninterrupted.ArenaBattle.ArenaStateHash()==restored.ArenaBattle.ArenaStateHash(),"reconnected state at "+tick);
                compared++;
                if(!piercing && tick==905)
                {
                    var a=Pushed(uninterrupted); var b=Pushed(restored);
                    Require(a.Displacement==null && b.Displacement==null && a.PositionX==110 && a.PositionY==28 &&
                        b.PositionX==a.PositionX && b.PositionY==a.PositionY,"sixth push tick on both paths");
                    endpoints.Add("position at 905: "+N(a.PositionX)+","+N(a.PositionY));
                }
            }
        }
        if(piercing)
        {
            Require(observed.SequenceEqual(replayed) && observed.SequenceEqual(new[]{"365/561/15430/13617/1813"}),
                "new target or duplicate victim after resuming the shot");
            endpoints.Add("tick/target/HP before/HP after/loss: "+observed[0]);
        }
        Require(uninterrupted.ArenaBattle.ArenaStateHash()==(string)match["stateHash"] &&
            restored.ArenaBattle.ArenaStateHash()==(string)match["stateHash"] && uninterrupted.ArenaBattle.ArenaResult==restored.ArenaBattle.ArenaResult,
            "restored terminal receipt");
        Console.WriteLine(string.Join("\t","MIDMATCH",(string)match["id"],checkpoint,checkpoint*ticks,
            piercing?"piercing":"knockback",piercing?1:0,piercing?539:56,piercing?5393:563,piercing?561:50,
            checkpointHash,compared,string.Join(" | ",endpoints),(string)match["stateHash"]));
    }

    internal static void Check(FighterCatalog catalog,JObject match,ArenaParty[] parties,int version,List<string> output)
    {
        string id=(string)match["id"];
        Require(version==23 || version==24,"unexpected negotiated version");
        foreach(var party in parties)
            Require(Skills.All(idToFind=>party.Members.Any(h=>h.Skills.Any(s=>s.SkillId==idToFind && s.Level>0))),
                "missing actual learned assignment "+id);
        var observed=Run(catalog,parties,match,version);
        Require(observed.Hash==(string)match["stateHash"],"different recorded state "+id);
        var events=observed.Events;
        for(int seat=0;seat<2;seat++)
        {
            var controls=(ArenaParty[])parties.Clone();
            controls[seat]=Disable(parties[seat]);
            var off=Run(catalog,controls,match,version);
            Require(!off.Events.Any(m=>m.Seat==seat && Skills.Contains(m.Skill)),"disabled skill executed in seat "+seat);
            if(version==23)
            {
                Require(!events.Any(m=>Skills.Contains(m.Skill)) &&
                    events.Select(m=>m.State).SequenceEqual(off.Events.Select(m=>m.State)),"legacy tape changed "+id);
                continue;
            }
            var own=events.Where(m=>m.Seat==seat).ToArray();
            Require(own.Any(m=>Pierce(m.Skill) && m.Kind==BattleEventKind.Damage && m.Amount>0) &&
                own.Any(m=>(m.Skill==502||m.Skill==563) && m.Kind==BattleEventKind.Damage && m.Amount>0),
                "both families must land for each side "+id);
        }
        if(version==24)
        {
            if(id=="221d323606f14bbd8a96fe4cb07acdd6")
            {
                CheckMidMatchRestore(catalog,parties,match,12);
                CheckMidMatchRestore(catalog,parties,match,30);
            }
            foreach(int skill in Skills)
                Require(events.Any(m=>m.Skill==skill && m.Amount>0 && m.Kind==BattleEventKind.Damage),
                    "no positive HP loss from "+skill+" in "+id);
            Require(events.Any(m=>m.Victims>=2) &&
                events.Where(m=>m.Skill==502 && m.Kind==BattleEventKind.Damage).GroupBy(m=>(m.Tick,m.Seat,m.Actor))
                    .Any(g=>g.Select(m=>(m.TargetSeat,m.Target)).Distinct().Count()>=2),"missing observed multi-target route "+id);
            Require(events.Any(m=>m.Skill==502 && m.Kind==BattleEventKind.Stun && m.StunRelease==30 &&
                Math.Abs(m.StunNext-(1f-1f/30))<.001f) &&
                events.Any(m=>m.PushComplete),"missing stun or six-tick 52-unit displacement "+id);
            Require(!events.Any(m=>m.Skill==563 && m.Kind==BattleEventKind.Stun),"unprobed stun on champion's level 70 target");
        }
        foreach(var m in events)
            output.Add(string.Join("\t",id,version,m.Tick,m.Seat,m.Actor,m.Target,m.TargetSeat,m.Skill,m.Kind,N(m.Amount),N(m.Before),
                N(m.After),m.Critical?1:0,m.Launch<0?"":m.Launch.ToString(),m.Victims,N(m.Stun),N(m.StartX),N(m.StartY),
                m.PushTicks>0?N(m.EndX):"",m.PushTicks>0?N(m.EndY):"",m.PushTicks>0?N(m.Push):"",m.PushTicks,
                m.StunNext>=0?N(m.StunNext):"",m.StunRelease>0?m.StunRelease.ToString():""));
        Console.WriteLine($"v{version} {id}: {events.Count(m=>m.Kind==BattleEventKind.Damage)} damage events, "+
            $"{events.Count(m=>m.Kind==BattleEventKind.ProjectileLaunched && m.Victims>=2)} multi-target shots, "+
            $"{events.Count(m=>m.Kind==BattleEventKind.Stun)} stuns, {events.Count(m=>m.PushComplete)} completed pushes.");
    }
}
