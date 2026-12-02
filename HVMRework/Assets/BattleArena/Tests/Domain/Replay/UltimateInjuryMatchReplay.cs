using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class UltimateInjuryMatchReplay
{
    internal const string Header="match_id\trules\ttick\tseat\tactor\tparent_skill\tmodifier_skill\tmodifier_level\ttarget\ttarget_slot\tevent\tcritical\thp_before\thp_after\thp_lost\texpected_full_tick\tfirst_contact\tlatest_contact\tmatched_direct_without_modifier\tdamage_without_modifier\traw_direct_bonus\teffective_defense\texpected_direct\tcontrol_hp_before\tcontrol_hp_after";
    static string N(float amount) => amount.ToString("R",CultureInfo.InvariantCulture);
    static void Require(bool ok,string message)
    {
        if (!ok) throw new InvalidDataException("Ultimate injury replay: "+message);
    }
    sealed class Hit
    {
        internal long Tick,FirstContact,LatestContact;
        internal int Seat,Actor,Parent,Modifier,Level,Target,Slot;
        internal bool Periodic,Critical,Alive;
        internal float Hp,Lost,Attack,Armor,Magic,Resistance,ArmorPen,MagicPen,Shield,TickLoss,Bonus,Defense,Expected;
        internal string Key => string.Join("/",Tick,Seat,Actor,Target,Slot,Periodic,Critical);
        internal string LegacyContact => string.Join("/",Key,N(Hp),N(Lost));
        internal bool SameCombatStats(Hit other) => Alive && other.Alive && Shield==0 && other.Shield==0 &&
            Attack==other.Attack && Armor==other.Armor && Magic==other.Magic && Resistance==other.Resistance &&
            ArmorPen==other.ArmorPen && MagicPen==other.MagicPen;
    }

    static ArenaParty WithoutModifier(ArenaParty party)
    {
        return new ArenaParty { IsBot=party.IsBot, Companion=party.Companion, Members=party.Members.Select(m=>
            m.UnitId!=9 && m.UnitId!=642 ? m : new ArenaMember {
                UnitId=m.UnitId,Level=m.Level,Rank=m.Rank,Stars=m.Stars,Equipment=m.Equipment,
                Enchantments=m.Enchantments,PetBond=m.PetBond,Skills=m.Skills.Select(s=>s.SkillId==95||s.SkillId==6425
                    ? new ArenaSkillLevel{SkillId=s.SkillId,Level=0}:s).ToArray()
            }).ToArray() };
    }

    static float ExpectedTick(int modifier,int level) => modifier==95 ? 800+(level-1)*15 : 30+(level-1)*120;

    static List<Hit> Observe(FighterCatalog catalog,ArenaParty[] parties,JObject match,int rules,out string hash)
    {
        var sim=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,parties[0],parties[1],(uint)match["seed"],
            match.Value<int?>("timeoutSeconds")??90,rulesVersion:rules);
        var hits=new List<Hit>();
        var windows=new Dictionary<(BattleFighter,BattleFighter),(long first,long last)>();
        var periodicDamage=new Dictionary<(BattleFighter,BattleFighter,int),(long tick,float amount,float hp)>();
        var absorbs=new Dictionary<(BattleFighter,BattleFighter,int,long),float>();
        sim.EventRaised+=e=>{
            if(e.Actor==null || e.Target==null || (e.Actor.UnitId!=9 && e.Actor.UnitId!=642)) return;
            int modifier=e.Actor.UnitId==9?95:6425;
            int parent=e.Actor.UnitId==9?90:6420;
            if(e.SkillId!=parent && e.SkillId!=modifier) return;
            long tick=sim.ArenaBattle.CurrentTick;
            int duration=modifier==95?120:150;
            if(e.Kind==BattleEventKind.Absorb)
            {
                var shieldKey=(e.Actor,e.Target,e.SkillId,tick);
                absorbs.TryGetValue(shieldKey,out var prior); absorbs[shieldKey]=prior+e.Amount;
                return;
            }
            if(e.Kind!=BattleEventKind.Damage && e.Kind!=BattleEventKind.PeriodicDamage) return;
            if(e.SkillId==parent && e.Kind==BattleEventKind.Damage && e.Amount==0) return;
            Require(e.Actor.CombatEnemySide!=e.Target.CombatEnemySide && e.Amount>0,"incorrect recipient or HP delta");
            bool isTick=e.SkillId==modifier;
            int seat=e.Actor.IsEnemy?1:0;
            int level=parties[seat].Members.Single(h=>h.UnitId==e.Actor.UnitId).Skills.Single(s=>s.SkillId==modifier).Level;
            var key=(e.Actor,e.Target);
            var diagnostic=(e.Actor,e.Target,modifier);
            windows.TryGetValue(key,out var window);
            absorbs.TryGetValue((e.Actor,e.Target,e.SkillId,tick),out float shield);
            if(isTick)
            {
                Require(rules>=25 && level>=61 && e.IsPeriodic && !e.IsCritical,"modifier emitted a direct or legacy hit");
                if(e.Kind==BattleEventKind.Damage)
                {
                    Require(!periodicDamage.ContainsKey(diagnostic),"double damage reporting for one tick");
                    periodicDamage.Add(diagnostic,(tick,e.Amount,e.Target.Health));
                    return;
                }
                Require(periodicDamage.TryGetValue(diagnostic,out var hpLoss) && hpLoss.tick==tick &&
                    hpLoss.amount==e.Amount && hpLoss.hp==e.Target.Health,"periodic event differs from the health debit");
                periodicDamage.Remove(diagnostic);
                Require(window.first>0 && tick>window.first && (tick-window.first)%30==0 && tick<=window.last+duration,
                    "tick outside the published duration or off its original one-second cadence");
                float magnitude=ExpectedTick(modifier,level);
                Require(e.Amount<=magnitude+.02f && (!e.Target.IsAlive || Math.Abs(e.Amount+shield-magnitude)<.02f),
                    "unexpected HP loss from "+modifier+" at "+tick);
            }
            else
            {
                Require(e.Kind==BattleEventKind.Damage && !e.IsPeriodic,"parent emitted a periodic marker");
                if(e.Target.IsAlive)
                {
                    if(window.first==0 || tick>window.last+duration) window.first=tick;
                    window.last=tick; windows[key]=window;
                }
            }
            float rawBonus=0,effectiveDefense=0,expected=0;
            if(!isTick)
            {
                // Published 6425: 350 + 280 per level + PHYSICAL_DAMAGE. The 95 text
                // and its sole HEALTH_SUPPLY growth only add an injury to the existing hit.
                if(rules>=25 && modifier==6425 && level>=61)
                    rawBonus=350+(level-1)*280+e.Actor.GetAttribute("PHYSICAL_DAMAGE");
                Require(e.Actor.TryGetAbility(parent,out var attack),"missing parent ability");
                float basePower=attack.Number("base_value")+attack.Number("plus_mul")*
                    e.Actor.GetAttribute(attack.Skill.Fields.Text("plus_attr"));
                bool physical=parent==6420;
                effectiveDefense=Math.Max(0,physical?e.Target.Armor-e.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"):
                    e.Target.Resistance-e.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"));
                float power=(basePower+rawBonus)*(e.IsCritical?1.5f:1f)*(physical?e.Actor.PhysicalDamageMultiplier:1);
                expected=Math.Max(1,(float)Math.Round(power*100/(100+effectiveDefense)));
                if(e.Target.IsAlive)
                    Require(Math.Abs(e.Amount+shield-expected)<.02f,"independent direct damage at "+tick);
            }
            hits.Add(new Hit {Tick=tick,FirstContact=window.first,LatestContact=window.last,Seat=seat,
                Actor=e.Actor.UnitId,Parent=parent,Modifier=modifier,Level=level,Target=e.Target.UnitId,Slot=e.Target.Slot,
                Periodic=isTick,Critical=e.IsCritical,Alive=e.Target.IsAlive,Hp=e.Target.Health,Lost=e.Amount,
                Attack=e.Actor.GetAttribute("PHYSICAL_DAMAGE"),Armor=e.Target.Armor,
                Magic=e.Actor.GetAttribute("MAGIC_STRENGTH"),Resistance=e.Target.Resistance,
                ArmorPen=e.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"),MagicPen=e.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE"),
                Shield=shield,TickLoss=ExpectedTick(modifier,level),Bonus=rawBonus,Defense=effectiveDefense,Expected=expected});
        };
        var tape=(JArray)match["turns"];
        for(int turn=0;turn<tape.Count;turn++)
        {
            for(int seat=0;seat<2;seat++)
            {
                int unit=(int)tape[turn][seat];
                if(unit!=0) sim.ArenaBattle.QueueArenaUltimate((long)turn*30+1,seat,unit);
            }
            sim.ArenaBattle.AdvanceArenaTo((turn+1L)*30);
        }
        Require(periodicDamage.Count==0,"periodic loss has no corresponding diagnostic event");
        hash=sim.ArenaBattle.ArenaStateHash();
        return hits;
    }

    // Use the archived party snapshots and confirmed inputs only. The continuously stepped
    // reference and every reconnect have separate BattleFighters, timers and random streams.
    static void VerifyColdRestarts(FighterCatalog catalog, ArenaParty[] parties, JObject match, Hit[] measured)
    {
        const int step = BattleSession.ArenaTicksPerSecond;
        var tape = (JArray)match["turns"];
        var id = (string)match["id"];
        BattleSession NewSession() => global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, parties[0], parties[1],
            (uint)match["seed"], match.Value<int?>("timeoutSeconds") ?? 90, rulesVersion:25);
        void Input(BattleSession session, int turn)
        {
            for (int seat = 0; seat < 2; seat++)
            {
                int unit = (int)tape[turn][seat];
                if (unit != 0) session.ArenaBattle.QueueArenaUltimate(turn * (long)step + 1, seat, unit);
            }
        }
        void AdvanceOne(BattleSession session, int tick)
        {
            if ((tick - 1) % step == 0) Input(session, (tick - 1) / step);
            session.ArenaBattle.AdvanceArenaTo(tick);
            Require(session.ArenaBattle.CurrentTick == tick, "missing simulation tick " + tick);
        }
        string Fighter(BattleFighter unit) => unit == null ? "-" :
            (unit.IsEnemy ? "1" : "0") + "/" + unit.Slot + "/" + unit.UnitId;
        List<string> ObserveDamage(BattleSession session)
        {
            var events = new List<string>();
            session.EventRaised += e =>
            {
                if (e.Kind == BattleEventKind.Damage || e.Kind == BattleEventKind.PeriodicDamage)
                    events.Add(string.Join("/", session.ArenaBattle.CurrentTick, e.Kind, Fighter(e.Actor), e.SkillId,
                        Fighter(e.Target), N(e.Amount), N(e.Target.Health), e.IsPeriodic, e.IsCritical));
            };
            return events;
        }
        var reference = NewSession();
        var liveEvents = ObserveDamage(reference);
        var hashes = new List<string> { reference.ArenaBattle.ArenaStateHash() };
        var damageByTick = new List<string[]> { Array.Empty<string>() };
        while (reference.ArenaBattle.ArenaResult == ArenaBattleResult.Running && reference.ArenaBattle.CurrentTick < (long)tape.Count * step)
        {
            liveEvents.Clear();
            AdvanceOne(reference, (int)reference.ArenaBattle.CurrentTick + 1);
            hashes.Add(reference.ArenaBattle.ArenaStateHash());
            damageByTick.Add(liveEvents.ToArray());
        }
        int terminal = (int)reference.ArenaBattle.CurrentTick;
        var expectedWinner = match.Value<int>("winnerSeat") == 0 ? ArenaBattleResult.LeftVictory : ArenaBattleResult.RightVictory;
        Require(reference.ArenaBattle.ArenaResult == expectedWinner && hashes[terminal] == (string)match["stateHash"], "reference receipt");
        string knight = Fighter(reference.Heroes.Single(f => f.UnitId == 642 && !f.IsSummon));
        var wounds = measured.Where(h => h.Modifier == 6425 && h.Periodic).ToArray();
        foreach (int checkpoint in new[] {390, 402, 403, 420})
        {
            var restored = NewSession();
            // Rebuild complete turns at once, including the accepted input of the last
            // partial turn when restoring the local display at tick 402 or 403.
            for (int turn = 0; restored.ArenaBattle.CurrentTick < checkpoint; turn++)
            {
                Input(restored, turn);
                restored.ArenaBattle.AdvanceArenaTo(Math.Min(checkpoint, (turn + 1) * step));
            }
            Require(restored.ArenaBattle.CurrentTick == checkpoint && restored.ArenaBattle.ArenaStateHash() == hashes[checkpoint],
                "cold state before resuming at " + checkpoint);
            var later = ObserveDamage(restored);
            int comparedDamage = 0;
            for (int tick = checkpoint + 1; tick <= terminal; tick++)
            {
                later.Clear();
                AdvanceOne(restored, tick);
                Require(later.SequenceEqual(damageByTick[tick]), "damage ordering or HP after reconnect at " + tick);
                Require(restored.ArenaBattle.ArenaStateHash() == hashes[tick], "cold restart hash diverged at " + tick);
                comparedDamage += later.Count;
            }
            Require(restored.ArenaBattle.ArenaResult == expectedWinner && restored.ArenaBattle.ArenaStateHash() == (string)match["stateHash"],
                "cold terminal receipt " + checkpoint);
            long nextPulse = checkpoint < 403 ? 403 : 433;
            var pulse = wounds.Where(h => h.Tick == nextPulse).ToArray();
            Require(pulse.Length == 4 && pulse.Select(h => h.Target).SequenceEqual(new[] {9,12,29,56}) &&
                pulse.All(h => h.Seat == 0 && h.FirstContact == 373 && h.LatestContact == (nextPulse == 403 ? 399 : 424) &&
                    h.Lost == 7350 && h.Alive), "the next phase of the re-applied four-target wound");
            // The marker is a separate diagnostic alongside the Damage event. Each archived
            // amount below must have its own ordered post-reconnect debit for the same seat/slot.
            foreach (var hit in pulse)
            {
                string expected = string.Join("/", nextPulse, BattleEventKind.Damage, knight, 6425,
                    "1/" + hit.Slot + "/" + hit.Target, N(hit.Lost), N(hit.Hp), true, false);
                Require(damageByTick[(int)nextPulse].Count(e => e == expected) == 1, "missing or duplicate witnessed HP debit");
            }
            string figures = string.Join(" | ", pulse.Select(h => h.Target + "#" + h.Slot + ":" + N(h.Hp+h.Lost) + ">" + N(h.Hp)));
            Console.WriteLine(string.Join("\t", "INJURY_RECONNECT", id, checkpoint / step, checkpoint, checkpoint % step,
                hashes[checkpoint], terminal-checkpoint, comparedDamage, nextPulse, figures, N(pulse.Sum(h=>h.Lost)),
                wounds.Count(h=>h.Tick>checkpoint), terminal, (int)match["winnerSeat"], hashes[terminal]));
        }
    }

    internal static void Check(FighterCatalog catalog,JObject match,ArenaParty[] parties,int version,List<string> output)
    {
        string id=(string)match["id"];
        Require(version==24 || version==25,"unexpected version");
        var actual=Observe(catalog,parties,match,version,out string hash);
        Require(hash==(string)match["stateHash"],"terminal state differs from receipt");
        if (version == 25 && id == "8246468a981947c588b5a039b1d5a4ec")
            VerifyColdRestarts(catalog, parties, match, actual.ToArray());
        var carriers=parties.Select(p=>p.Members.Single(m=>m.UnitId==9 || m.UnitId==642)).ToArray();
        Require(carriers.Select(m=>m.UnitId).Distinct().Count()==2,"both injury families are required");
        for(int seat=0;seat<2;seat++)
        {
            var carrier=carriers[seat]; int modifier=carrier.UnitId==9?95:6425;
            Require(carrier.Rank==12 && carrier.Skills.Single(s=>s.SkillId==modifier).Level==(modifier==95?61:62),
                "unexpected learned slot on "+carrier.UnitId);
            var teams=(ArenaParty[])parties.Clone(); teams[seat]=WithoutModifier(teams[seat]);
            var off=Observe(catalog,teams,match,version,out _);
            Require(!off.Any(h=>h.Seat==seat && h.Periodic),"control applied disabled wound");
            if(version==24)
                Require(!actual.Any(h=>h.Periodic) &&
                    actual.Select(h=>h.LegacyContact).SequenceEqual(off.Select(h=>h.LegacyContact)),"legacy contact changed");
            var own=actual.Where(h=>h.Seat==seat).ToArray();
            var controls=off.Where(h=>h.Seat==seat && !h.Periodic).ToLookup(h=>h.Key);
            int matching=0,changed=0;
            foreach(var h in own)
            {
                var control=h.Periodic?null:controls[h.Key].FirstOrDefault(h.SameCombatStats);
                if(control!=null)
                {
                    matching++;
                    if(h.Lost>control.Lost+.01f) changed++;
                    if(modifier==95 || version==24)
                        Require(Math.Abs(h.Lost-control.Lost)<.02f,"unjustified direct change on "+h.Key);
                }
                output.Add(string.Join("\t",id,version,h.Tick,seat,h.Actor,h.Parent,h.Modifier,h.Level,h.Target,h.Slot,
                    h.Periodic?"periodic":"direct",h.Critical?1:0,N(h.Hp+h.Lost),N(h.Hp),N(h.Lost),
                    h.Periodic?N(h.TickLoss):"",h.Periodic?h.FirstContact.ToString():"",
                    h.Periodic?h.LatestContact.ToString():"",control!=null?1:0,
                    control!=null?N(control.Lost):h.Periodic?"0":"",
                    h.Periodic?"":N(h.Bonus),h.Periodic?"":N(h.Defense),h.Periodic?"":N(h.Expected),
                    control==null?"":N(control.Hp+control.Lost),control==null?"":N(control.Hp)));
            }
            Require(matching>0,"no comparable direct hit on "+seat+" in "+id);
            if(version==25)
                Require(own.Any(h=>h.Periodic && h.Tick-h.FirstContact==30 && h.Alive) &&
                    own.Any(h=>h.Periodic && Math.Abs(h.TickLoss-h.Lost)<.02f) && (modifier==95 || changed>0),
                    "missing first/full wound or increased direct hit on "+carrier.UnitId+" in "+id);
            Console.WriteLine($"v{version} {id} seat {seat}: skill {modifier}, {matching} matched direct hits, {changed} increased, {own.Count(h=>h.Periodic)} wound ticks.");
        }
    }
}
