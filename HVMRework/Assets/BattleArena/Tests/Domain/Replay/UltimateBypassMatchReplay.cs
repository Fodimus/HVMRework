using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class UltimateBypassMatchReplay
{
    internal const string Header="match_id\trules\ttick\tseat\tactor\tparent_skill\tmodifier_skill\tmodifier_level\ttarget\ttarget_slot\tcritical\tparent_raw\tordinary_raw_bonus\tdefense\tordinary_after_defense\tbypass_raw\tbypass_after_defense\tshield_spent\thp_before\thp_after\thp_lost\tmatched_control\tcontrol_hp_before\tcontrol_hp_after\tdamage_without_modifier";
    static string N(float x) => x.ToString("R",CultureInfo.InvariantCulture);
    static void Require(bool valid,string description)
    {
        if(!valid) throw new InvalidDataException("Ultimate bypass replay: "+description);
    }
    sealed class Contact
    {
        internal long Tick;
        internal int Seat,Actor,Parent,Level,Target,Slot;
        internal bool Critical,Alive;
        internal float ParentPower,OrdinaryBonus,Bypass,EffectiveDefense,OrdinaryAfter,BypassAfter,Shield,HpBefore,HpAfter,Lost;
        internal string Key => string.Join("/",Tick,Seat,Parent,Target,Slot,Critical);
        internal string Full => string.Join("/",Key,N(ParentPower),N(EffectiveDefense),N(Shield),N(HpBefore),N(HpAfter),N(Lost));
        internal bool Comparable(Contact c) => Alive && c.Alive && ParentPower==c.ParentPower &&
            EffectiveDefense==c.EffectiveDefense && Shield==0 && c.Shield==0;
    }

    static ArenaParty WithoutBonus(ArenaParty party)
    {
        return new ArenaParty{IsBot=party.IsBot,Companion=party.Companion,Members=party.Members.Select(m=>
            m.UnitId!=649 && m.UnitId!=653?m:new ArenaMember{UnitId=m.UnitId,Level=m.Level,Rank=m.Rank,Stars=m.Stars,
                Equipment=m.Equipment,Enchantments=m.Enchantments,PetBond=m.PetBond,
                Skills=m.Skills.Select(s=>s.SkillId==6495 || s.SkillId==6535
                    ?new ArenaSkillLevel{SkillId=s.SkillId,Level=0}:s).ToArray()}).ToArray()};
    }

    static List<Contact> Observe(FighterCatalog catalog,ArenaParty[] teams,JObject match,int version,out string hash)
    {
        var sim=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,teams[0],teams[1],(uint)match["seed"],
            match.Value<int?>("timeoutSeconds")??90,rulesVersion:version);
        var hits=new List<Contact>();
        var absorbs=new Dictionary<(BattleFighter,BattleFighter,int,long),float>();
        sim.EventRaised+=e=>{
            if(e.Actor==null || e.Target==null || e.Actor.UnitId!=649 && e.Actor.UnitId!=653) return;
            int parent=e.Actor.UnitId*10,modifier=parent+5;
            if(e.SkillId==modifier && (e.Kind==BattleEventKind.Damage || e.Kind==BattleEventKind.PeriodicDamage))
                throw new InvalidDataException("Separate HP subtraction by the modifier: "+modifier);
            if(e.SkillId!=parent) return;
            var key=(e.Actor,e.Target,parent,sim.ArenaBattle.CurrentTick);
            if(e.Kind==BattleEventKind.Absorb)
            {
                absorbs.TryGetValue(key,out float spent); absorbs[key]=spent+e.Amount; return;
            }
            if(e.Kind!=BattleEventKind.Damage) return;
            int seat=e.Actor.IsEnemy?1:0;
            int level=teams[seat].Members.Single(m=>m.UnitId==e.Actor.UnitId).Skills.Single(s=>s.SkillId==modifier).Level;
            bool active=version==26 && level>=61;
            bool physical=parent==6490;
            Require(!e.IsPeriodic && e.Actor.CombatEnemySide!=e.Target.CombatEnemySide,"bad target or damage type");
            Require(e.Actor.TryGetAbility(parent,out var ability),"unlearned parent");
            float parentPower=ability.Number("base_value")+ability.Number("plus_mul")*
                e.Actor.GetAttribute(ability.Skill.Fields.Text("plus_attr"));
            float ordinary=0,bypass=0;
            if(active)
            {
                // 6495 uses base_value for the ordinary increase. The roles of the
                // two published growth fields are reversed on 6535.
                ordinary=10+(level-1)*(physical?350:370);
                bypass=physical?100+(level-1)*300:(level-1)*270;
            }
            float defense=physical?e.Target.Armor-e.Actor.GetAttribute("PHYSICAL_ARMOR_PENETRATION"):
                e.Target.Resistance-e.Actor.GetAttribute("IGNORE_MAGIC_RESISTANCE");
            defense=Math.Max(0,defense);
            float strength=(e.IsCritical?1.5f:1f)*(physical?e.Actor.PhysicalDamageMultiplier:1f);
            float ordinaryAfter=(parentPower+ordinary)*strength*100/(100+defense);
            float bypassAfter=bypass*strength;
            var parts=e.UltimateModifier;
            Require((parts!=null)==active,"diagnostic presence doesn't match learned slot/version");
            if(active)
                Require(parts.ModifierSkillId==modifier && parts.BypassEligible &&
                    Math.Abs(parts.ParentPower-parentPower)<.02f && Math.Abs(parts.OrdinaryBonus-ordinary)<.02f &&
                    Math.Abs(parts.BypassBonus-bypass)<.02f && Math.Abs(parts.EffectiveDefense-defense)<.02f &&
                    Math.Abs(parts.OrdinaryAfterDefense-ordinaryAfter)<.03f &&
                    Math.Abs(parts.BypassAfterDefense-bypassAfter)<.03f,"wrong split at tick "+sim.ArenaBattle.CurrentTick);
            absorbs.TryGetValue(key,out float shield);
            float expected=Math.Max(1,(float)Math.Round(ordinaryAfter+bypassAfter));
            float prior=e.Target.Health+e.Amount;
            Require(Math.Abs(Math.Min(prior,Math.Max(0,expected-shield))-e.Amount)<.02f,"unexpected HP delta at "+sim.ArenaBattle.CurrentTick);
            hits.Add(new Contact{Tick=sim.ArenaBattle.CurrentTick,Seat=seat,Actor=e.Actor.UnitId,Parent=parent,Level=level,
                Target=e.Target.UnitId,Slot=e.Target.Slot,Critical=e.IsCritical,Alive=e.Target.IsAlive,ParentPower=parentPower,
                OrdinaryBonus=ordinary,Bypass=bypass,EffectiveDefense=defense,OrdinaryAfter=ordinaryAfter,BypassAfter=bypassAfter,
                Shield=shield,HpBefore=prior,HpAfter=e.Target.Health,Lost=e.Amount});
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
        hash=sim.ArenaBattle.ArenaStateHash(); return hits;
    }

    internal static void Check(FighterCatalog catalog,JObject match,ArenaParty[] parties,int version,List<string> output)
    {
        string id=(string)match["id"];
        Require(version==25 || version==26,"unexpected rules");
        var carriers=parties.Select(p=>p.Members.Single(m=>m.UnitId==649 || m.UnitId==653)).ToArray();
        Require(carriers[0].UnitId!=carriers[1].UnitId,"two different modifiers are required");
        var observed=Observe(catalog,parties,match,version,out var hash);
        Require(hash==(string)match["stateHash"],"recorded terminal hash");
        for(int seat=0;seat<2;seat++)
        {
            var carrier=carriers[seat]; int modifier=carrier.UnitId*10+5;
            Require(carrier.Rank==12 && carrier.Skills.Single(s=>s.SkillId==modifier).Level==(modifier==6495?61:62),
                "actual learned slot at rank 12");
            var teams=(ArenaParty[])parties.Clone(); teams[seat]=WithoutBonus(teams[seat]);
            var control=Observe(catalog,teams,match,version,out _);
            if(version==25) Require(observed.Select(h=>h.Full).SequenceEqual(control.Select(h=>h.Full)),
                "historical contact changed in "+id);
            var off=control.Where(c=>c.Seat==seat).ToLookup(c=>c.Key);
            int matched=0,changed=0,sharedHp=0;
            foreach(var hit in observed.Where(h=>h.Seat==seat))
            {
                var peer=off[hit.Key].FirstOrDefault(hit.Comparable);
                if(peer!=null)
                {
                    matched++;
                    if(hit.Lost>peer.Lost && hit.BypassAfter>0) changed++;
                    if(hit.HpBefore==peer.HpBefore) sharedHp++;
                }
                output.Add(string.Join("\t",id,version,hit.Tick,seat,hit.Actor,hit.Parent,modifier,hit.Level,hit.Target,hit.Slot,
                    hit.Critical?1:0,N(hit.ParentPower),N(hit.OrdinaryBonus),N(hit.EffectiveDefense),N(hit.OrdinaryAfter),
                    N(hit.Bypass),N(hit.BypassAfter),N(hit.Shield),N(hit.HpBefore),N(hit.HpAfter),N(hit.Lost),peer!=null?1:0,
                    peer==null?"":N(peer.HpBefore),peer==null?"":N(peer.HpAfter),peer==null?"":N(peer.Lost)));
            }
            Require(matched>0 && sharedHp>0 && (version==25 || changed>0),"missing matched contact for "+modifier+" in "+id);
            Console.WriteLine($"v{version} {id} seat {seat}: {modifier}, {matched} comparable impacts, {changed} increased, {sharedHp} from identical HP.");
        }
    }
}
