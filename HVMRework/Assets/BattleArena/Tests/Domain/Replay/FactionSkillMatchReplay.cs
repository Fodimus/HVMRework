using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class FactionSkillMatchReplay
{
    internal const string Header = "match_id\trules\ttick\tseat\tactor\ttarget\tskill\tevent\tamount\tpool_before\tpool_after\tcritical\tallied_critical_rating\tdamage_without_pet\tcritical_without_pet\tcast_tick";
    static bool IsTestSpell(int skill) => skill==52 || skill==212 || skill==333;

    sealed class Contact
    {
        internal long Tick,CastTick;
        internal int Seat, Actor, Target, TargetSeat, Skill;
        internal BattleEventKind Event;
        internal float Amount, After, Aura, Offense, Defense, Penetration;
        internal bool Critical, Survived;
        internal string Key => string.Join("/",Tick,Seat,Actor,TargetSeat,Target,Skill,Event);
        internal string State => string.Join("/",Key,Amount.ToString("R"),After.ToString("R"),Critical,Aura.ToString("R"));
    }

    static List<Contact> Observe(BattleSession session, JArray commands, FighterCatalog catalog)
    {
        var events=new List<Contact>();
        var lastCast=new Dictionary<(int seat,int actor,int skill),long>();
        session.EventRaised+= e => {
            if(e.Actor==null || e.Target==null) return;
            int seat=e.Actor.IsEnemy?1:0;
            var key=(seat,e.Actor.UnitId,e.SkillId);
            if(e.Kind==BattleEventKind.Attack && IsTestSpell(e.SkillId))
                lastCast[key]=session.ArenaBattle.CurrentTick;
            if(e.Amount<=0) return;
            bool energy=e.Kind==BattleEventKind.Energy && e.SkillId==34;
            if(!energy && (e.Kind!=BattleEventKind.Damage || e.IsPeriodic)) return;
            if(!catalog.TryGetSkill(e.SkillId,out var skill)) return;
            bool magic=skill.Fields.Number("damage_type")==2;
            var hit=new Contact {Tick=session.ArenaBattle.CurrentTick,CastTick=lastCast.TryGetValue(key,out long cast)?cast:-1,Seat=seat,Actor=e.Actor.UnitId,
                Target=e.Target.UnitId,TargetSeat=e.Target.IsEnemy?1:0,Event=e.Kind,Skill=e.SkillId,
                Amount=e.Amount,After=energy?e.Target.Energy:e.Target.Health,Critical=e.IsCritical,
                Survived=e.Target.IsAlive,Aura=e.Actor.GetAlliedAuraBonus(magic?"MAGICAL_CRIT":"PHYSICAL_CRIT"),
                Offense=e.Actor.GetAttribute(skill.Fields.Text("plus_attr")),Defense=e.Target.GetAttribute(magic?"MAGIC_RESISTANCE":"PHYSICAL_ARMOR"),
                Penetration=e.Projectile?.Penetration??e.Actor.GetAttribute(magic?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION")};
            if(energy && (e.Actor!=e.Target || e.Actor.UnitId!=3 || !e.Actor.IsAlive))
                throw new InvalidDataException("Flame ritual was applied to someone other than its living owner");
            events.Add(hit);
        };
        for(int turn=0;turn<commands.Count;turn++)
        {
            for(int seat=0;seat<2;seat++)
            {
                int unit=(int)commands[turn][seat];
                if(unit!=0) session.ArenaBattle.QueueArenaUltimate(turn*30L+1,seat,unit);
            }
            session.ArenaBattle.AdvanceArenaTo((turn+1)*30L);
        }
        return events;
    }

    static ArenaParty Control(ArenaParty original, int disabled, bool withoutPet)
    {
        return new ArenaParty{IsBot=original.IsBot,Companion=withoutPet?null:original.Companion,
            Members=original.Members.Select(m=>new ArenaMember{UnitId=m.UnitId,Level=m.Level,Stars=m.Stars,
                Rank=m.Rank,Equipment=m.Equipment,Enchantments=m.Enchantments,PetBond=m.PetBond,
                Skills=m.Skills.Select(s=>new ArenaSkillLevel{SkillId=s.SkillId,
                    Level=(s.SkillId==disabled || disabled==-1 && IsTestSpell(s.SkillId))?0:s.Level}).ToArray()}).ToArray()};
    }

    static string Number(float value) => value.ToString("R",CultureInfo.InvariantCulture);

    internal static void Check(FighterCatalog catalog, JObject match,ArenaParty[] parties,int version,List<string> output)
    {
        string id=(string)match["id"];
        var tape=(JArray)match["turns"];
        List<Contact> Run(int side=-1,int disabled=0,bool withoutPet=false)
        {
            var teams=parties.Select((p,i)=>i==side?Control(p,disabled,withoutPet):p).ToArray();
            var session=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,teams[0],teams[1],(uint)match["seed"],
                match.Value<int?>("timeoutSeconds")??90,rulesVersion:version);
            return Observe(session,tape,catalog);
        }
        var full=Run();
        if(version<22 && full.Any(h=>IsTestSpell(h.Skill) || h.Skill==34))
            throw new InvalidDataException("Legacy replay cast a v22-only effect: "+id);
        var gainedCritical=new HashSet<int>();
        int completeSirenAttacks=full.Where(h=>h.Skill==52 && h.CastTick>=0).GroupBy(h=>(h.Seat,h.CastTick,h.Target))
            .Count(g=>g.Select(h=>h.Tick-h.CastTick).SequenceEqual(new long[]{12,24,42,51}));
        for(int seat=0;seat<2;seat++)
        {
            var baseline=Run(seat,withoutPet:true).ToLookup(h=>h.Key);
            var noRitual=Run(seat,34);
            var noSpells=Run(seat,-1);
            if(noRitual.Any(h=>h.Seat==seat && h.Skill==34) || noSpells.Any(h=>h.Seat==seat && IsTestSpell(h.Skill)))
                throw new InvalidDataException("Explicitly disabled spell still fired: "+id);
            var hits=full.Where(h=>h.Seat==seat).ToArray();
            if(version<22)
            {
                var state=full.Select(h=>h.State).ToArray();
                if(!state.SequenceEqual(noRitual.Select(h=>h.State)) || !state.SequenceEqual(noSpells.Select(h=>h.State))
                    || !state.SequenceEqual(Run(seat,withoutPet:true).Select(h=>h.State)))
                    throw new InvalidDataException("A projected v22 skill or companion changed the legacy event tape: "+id);
            }
            else
            {
                float gain=.5f*parties[seat].Members.Single(h=>h.UnitId==3).Skills.Single(s=>s.SkillId==34).Level;
                var ritual=hits.Where(h=>h.Skill==34).ToArray();
                if(ritual.Length==0 || !ritual.Any(h=>Math.Abs(h.Amount-gain)<.01f) ||
                   ritual.Any(h=>h.Amount>gain+.01f || h.After>1000.01f))
                    throw new InvalidDataException("Flame's own level-scaled energy was missing or outside the cap: "+id);
                foreach(int skill in new[]{52,212})
                    if(!hits.Any(h=>h.Skill==skill && h.Seat!=h.TargetSeat && h.Amount>0))
                        throw new InvalidDataException("Missing positive amount from skill "+skill+" on seat "+seat);
                if(parties[seat].Members.Any(m=>m.UnitId==33) && !hits.Any(h=>h.Skill==333))
                    throw new InvalidDataException("The registered mounted caster did not hit with 333: "+id);
            }
            foreach(var h in hits)
            {
                var plain=baseline[h.Key].FirstOrDefault(p=>h.Survived && p.Survived && p.Offense==h.Offense &&
                    p.Defense==h.Defense && p.Penetration==h.Penetration);
                bool induced=plain!=null && h.Event==BattleEventKind.Damage && h.Critical && !plain.Critical &&
                    h.Aura>plain.Aura && Math.Abs(h.Amount-1.5f*plain.Amount)<=2.1f;
                if(induced) gainedCritical.Add(seat);
                if(h.Skill!=34 && !IsTestSpell(h.Skill) && !induced && version>=22) continue;
                bool energy=h.Event==BattleEventKind.Energy;
                output.Add(string.Join("\t",id,version,h.Tick,h.Seat,h.Actor,h.Target,h.Skill,h.Event,Number(h.Amount),
                    Number(h.After+(energy?-h.Amount:h.Amount)),Number(h.After),h.Critical?1:0,Number(h.Aura),
                    plain==null || energy?"":Number(plain.Amount),plain==null || energy?"":plain.Critical?"1":"0",
                    h.CastTick<0?"":h.CastTick.ToString()));
            }
        }
        if(version>=22 && completeSirenAttacks==0)
            throw new InvalidDataException("No complete four-hit Siren cast against a single opponent: "+id);
        Console.WriteLine($"v{version} {id}: {full.Count(h=>IsTestSpell(h.Skill))} spell contacts, "+
                          $"{completeSirenAttacks} four-hit Siren casts, {full.Count(h=>h.Skill==34)} ritual gains, "+
                          $"{gainedCritical.Count} sides with a matched pet-induced critical.");
    }
}
