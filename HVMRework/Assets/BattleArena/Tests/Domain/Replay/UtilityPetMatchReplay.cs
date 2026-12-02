using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class UtilityPetMatchReplay
{
    internal const string Header = "match_id\trules\ttick\tseat\tpet_id\tattacker\ttarget\tskill\tdamage_type\tcritical\tmatched_contact\taura_bonus\tdefense\tpenetration\tpenetration_control\tvampirism\tvampirism_control\ttarget_before\ttarget_after\tdamage\tdamage_control\tattacker_before\tattacker_after_heal\theal\theal_control";

    sealed class Contact
    {
        internal string Key;
        internal long Tick;
        internal int Seat,Actor,Target,Skill,DamageType;
        internal bool Critical,Tagged,OnOriginalSide;
        internal float StatBonus, PetPower, Defense, Penetration, LifeSteal, Power, Damage, After,
            ActorBefore, ActorAfterHeal, Heal, HealMultiplier, VampireCoefficient, MaxHealth;
    }

    sealed class Trace
    {
        internal readonly List<Contact> Hits=new List<Contact>();
        internal string Hash;
    }

    static string Num(float value) => value.ToString("R",CultureInfo.InvariantCulture);
    static void Require(bool ok,string context)
    {
        if (!ok) throw new InvalidDataException("Utility pet match: "+context);
    }

    static Trace Observe(BattleSession session,FighterCatalog catalog,JArray tape,IReadOnlyList<int> testPets)
    {
        var trace=new Trace();
        var sequence=new Dictionary<string,int>();
        var lastByActor=new Dictionary<BattleFighter,Contact>();
        session.EventRaised+=e=>{
            if (e.Actor==null || e.Target==null) return;
            if (e.Kind==BattleEventKind.Heal && e.IsLifeSteal)
            {
                if (lastByActor.TryGetValue(e.Actor,out var previous) && previous.Tick==session.ArenaBattle.CurrentTick &&
                    previous.Skill==e.SkillId && e.Target==e.Actor)
                {
                    previous.Heal+=e.Amount;
                    previous.ActorAfterHeal=e.Actor.Health;
                }
                return;
            }
            if (e.Kind!=BattleEventKind.Damage || e.IsPeriodic || e.Amount<=0 || !catalog.TryGetSkill(e.SkillId,out var skill)) return;
            var actor=e.Actor; var target=e.Target;
            int type=(int)skill.Fields.Number("damage_type"),seat=actor.IsEnemy?1:0;
            bool magic=type==2;
            string key=string.Join("/",session.ArenaBattle.CurrentTick,seat,actor.UnitId,target.IsEnemy,target.UnitId,e.SkillId);
            sequence.TryGetValue(key,out int index);
            sequence[key]=index+1;
            float power=actor.GetAttribute(skill.Fields.Text("plus_attr"));
            if (e.Projectile!=null) power=e.Projectile.Power;
            string tag=testPets[seat]==5160?"hunter":"unholy";
            var hit=new Contact{Key=key+"/"+index,Tick=session.ArenaBattle.CurrentTick,Actor=actor.UnitId,Target=target.UnitId,
                Seat=seat,Skill=e.SkillId,DamageType=type,Critical=e.IsCritical,Power=power,Damage=e.Amount,After=target.Health,
                Tagged=actor.Definition.UnitFields.Texts.Any(f=>f.key.StartsWith("tags[",StringComparison.Ordinal) && f.value==tag),
                OnOriginalSide=actor.CombatEnemySide==actor.IsEnemy,
                PetPower=session.CompanionPart.PetAuraStrength(seat==1),
                StatBonus=actor.GetAlliedAuraBonus(testPets[seat]==5160?"IGNORE_MAGIC_RESISTANCE":"VAMPIREV"),
                Defense=target.GetAttribute(magic?"MAGIC_RESISTANCE":"PHYSICAL_ARMOR"),
                Penetration=e.Projectile?.Penetration??actor.GetAttribute(magic?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION"),
                LifeSteal=e.Projectile?.LifeStealRating??actor.GetAttribute("VAMPIREV"),
                MaxHealth=actor.MaxHealth,ActorBefore=actor.Health,ActorAfterHeal=actor.Health,
                HealMultiplier=Math.Max(0,1+actor.GetAttribute("HEAL_MOD")),VampireCoefficient=skill.Fields.Number("vampirev_p")};
            trace.Hits.Add(hit);
            lastByActor[actor]=hit;
        };
        for (int turn=0;turn<tape.Count;turn++)
        {
            for (int seat=0;seat<2;seat++)
            {
                int command=(int)tape[turn][seat];
                if (command!=0) session.ArenaBattle.QueueArenaUltimate(30L*turn+1,seat,command);
            }
            session.ArenaBattle.AdvanceArenaTo(30L*(turn+1));
        }
        trace.Hash=session.ArenaBattle.ArenaStateHash();
        return trace;
    }

    static bool HealingMatches(Contact h)
    {
        if (h.LifeSteal<0 || h.DamageType!=1 && h.DamageType!=2 && h.DamageType!=4) return false;
        float fraction=Math.Min(1,h.LifeSteal/(300+h.LifeSteal)*h.VampireCoefficient/100);
        float allowed=Math.Min(h.MaxHealth-h.ActorBefore,(float)Math.Round(Math.Round(h.Damage*fraction)*h.HealMultiplier));
        return Math.Abs(allowed-h.Heal)<.03f && Math.Abs(h.Heal-(h.ActorAfterHeal-h.ActorBefore))<.03f;
    }

    internal static void Check(FighterCatalog catalog,JObject match,ArenaParty[] parties,int version,List<string> output)
    {
        string id=(string)match["id"];
        int[] pets=parties.Select(p=>p.Companion?.Id??0).ToArray();
        Require(parties.Length==2 && (version==23?pets.OrderBy(x=>x).SequenceEqual(new[]{5152,5160}):
            version==22 && pets.OrderBy(x=>x).SequenceEqual(new[]{0,5103})),"projected active squad "+id);
        Trace Replay(ArenaParty[] sides)
        {
            var sim=global::BattleArena.Combat.ArenaBattle.CreateArena(catalog,sides[0],sides[1],(uint)match["seed"],
                match.Value<int?>("timeoutSeconds")??90,rulesVersion:version);
            return Observe(sim,catalog,(JArray)match["turns"],pets);
        }
        var original=Replay(parties);
        Require(original.Hash==(string)match["stateHash"],"recorded Windows hash "+id);
        int changedTotal=0,matchedTotal=0,neutralTotal=0;
        for(int seat=0;seat<2;seat++)
        {
            int pet=pets[seat];
            var control=(ArenaParty[])parties.Clone();
            if (version==23 || pet==0)
            {
                // At v22 the newer guest had published 5152. Injecting that same
                // snapshot must still reproduce the recorded, projected match.
                var replacement=version==22?new CampaignPetLoadout(5152,7,110,3,0,1,1,21,41):null;
                control[seat]=new ArenaParty{Members=parties[seat].Members,IsBot=parties[seat].IsBot,Companion=replacement};
            }
            var alternate=Replay(control);
            var contacts=alternate.Hits.ToDictionary(h=>h.Key);
            if (version==22)
                Require(alternate.Hash==original.Hash && contacts.Count==original.Hits.Count,"v22 projected replay "+id);
            int changed=0,neutral=0;
            foreach (var h in original.Hits.Where(x=>x.Seat==seat))
            {
                if (!contacts.TryGetValue(h.Key,out var c) || h.Critical!=c.Critical || h.Defense!=c.Defense ||
                    h.Power!=c.Power || h.DamageType!=c.DamageType) continue;
                string reason;
                if (version==22)
                {
                    Require(h.Damage==c.Damage && h.After==c.After && h.ActorAfterHeal==c.ActorAfterHeal && h.Heal==c.Heal &&
                        h.Penetration==c.Penetration && h.LifeSteal==c.LifeSteal,"v22 contact "+h.Key);
                    reason="legacy";
                    neutral++;
                }
                else
                {
                    if (h.After<=0 || c.After<=0 || !h.OnOriginalSide || !c.OnOriginalSide) continue;
                    // A hero aura may start or end at different times in the two fights.
                    // Attribute a contact only if the whole delta is the fourth-slot bonus.
                    bool exactPet=h.Tagged && h.PetPower>0 && Math.Abs(h.StatBonus-c.StatBonus-h.PetPower)<.03f;
                    if (pet==5160 && exactPet && h.DamageType==2 && Math.Abs(h.Penetration-c.Penetration-h.PetPower)<.03f &&
                        h.Damage>c.Damage)
                    {
                        float ratio=(100+Math.Max(0,h.Defense-c.Penetration))/(100+Math.Max(0,h.Defense-h.Penetration));
                        if (Math.Abs(h.Damage-c.Damage*ratio)>(1+ratio)*.51f) continue;
                        reason="magic_penetration";
                        changed++;
                    }
                    else if (pet==5152 && exactPet && Math.Abs(h.LifeSteal-c.LifeSteal-h.PetPower)<.03f &&
                        h.Damage==c.Damage && h.Heal>c.Heal && HealingMatches(h) && HealingMatches(c) &&
                        (h.ActorBefore==c.ActorBefore || h.ActorAfterHeal<h.MaxHealth && c.ActorAfterHeal<c.MaxHealth))
                    {
                        reason="life_steal";
                        changed++;
                    }
                    else if (!h.Tagged && h.Damage==c.Damage && h.Heal==c.Heal && h.StatBonus==c.StatBonus)
                    { reason="untagged"; neutral++; }
                    else continue;
                }
                output.Add(string.Join("\t",id,version,h.Tick,seat,pet,h.Actor,h.Target,h.Skill,h.DamageType,h.Critical?1:0,
                    reason,Num(h.StatBonus-c.StatBonus),Num(h.Defense),Num(h.Penetration),Num(c.Penetration),
                    Num(h.LifeSteal),Num(c.LifeSteal),Num(h.After+h.Damage),Num(h.After),Num(h.Damage),Num(c.Damage),
                    Num(h.ActorBefore),Num(h.ActorAfterHeal),Num(h.Heal),Num(c.Heal)));
                matchedTotal++;
            }
            if (version==23) Require(changed>0 && neutral>0,"no measured outcome and neutral controls for pet "+pet+" "+id);
            changedTotal+=changed; neutralTotal+=neutral;
        }
        Require(version!=22 || matchedTotal==original.Hits.Count,"missing legacy contact rows "+id);
        Console.WriteLine($"v{version} {id}: {matchedTotal} comparable contacts, {changedTotal} changed, {neutralTotal} controls.");
    }
}
