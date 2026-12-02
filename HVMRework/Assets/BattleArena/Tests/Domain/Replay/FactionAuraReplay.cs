using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using BattleArena;
using BattleArena.Combat;
using Newtonsoft.Json.Linq;

internal static class FactionAuraReplay
{
    internal const string Header = "match_id\trules\ttick\tattacker_seat\tattacker\ttarget\tskill\tcritical\tattack_aura\tarmor_aura\thp_lost\thp_without_5045\thp_without_565";

    internal sealed class Hit
    {
        internal long Tick;
        internal int Seat, Attacker, Target, Skill, TargetSeat, AttackerCombatSeat, TargetCombatSeat;
        internal bool Critical;
        internal float AttackAura, ArmorAura, PenetrationAura, Damage, EffectiveDefense, Penetration, Offense;
        internal string Key => string.Join("/", Tick, Seat, Attacker, Target, Skill, Critical);
    }

    internal static Dictionary<string, Hit> Sample(BattleSession battle, JArray turns, FighterCatalog magicSkills=null,
        int? maxTurns=null)
    {
        var hits = new Dictionary<string, Hit>();
        battle.EventRaised += e => {
            if (e.Kind != BattleEventKind.Damage || e.IsPeriodic || e.Amount <= 0 || e.Actor == null ||
                e.Target == null || !e.Target.IsAlive) return;
            bool magic = magicSkills != null;
            if (magic)
            {
                if (!magicSkills.TryGetSkill(e.SkillId,out var skill) || skill.Fields.Number("damage_type")!=2) return;
            }
            else if (e.SkillId!=e.Actor.Definition.BasicSkillId || e.Actor.BasicSkill.Fields.Number("damage_type")!=1) return;
            var h = new Hit {Tick=battle.ArenaBattle.CurrentTick, Seat=e.Actor.IsEnemy?1:0, Attacker=e.Actor.UnitId, Target=e.Target.UnitId,
                Skill=e.SkillId, Critical=e.IsCritical, Damage=e.Amount, AttackAura=e.Actor.GetAlliedAuraBonus(magic?"MAGIC_STRENGTH":"PHYSICAL_DAMAGE"),
                ArmorAura=e.Target.GetAlliedAuraBonus(magic?"MAGIC_RESISTANCE":"PHYSICAL_ARMOR"),
                Offense=e.Actor.GetAttribute(magic?"MAGIC_STRENGTH":"PHYSICAL_DAMAGE"),
                PenetrationAura=magic?e.Actor.GetAlliedAuraBonus("IGNORE_MAGIC_RESISTANCE"):0,
                TargetSeat=e.Target.IsEnemy?1:0, AttackerCombatSeat=e.Actor.CombatEnemySide?1:0,
                TargetCombatSeat=e.Target.CombatEnemySide?1:0,
                EffectiveDefense=e.Target.GetAttribute(magic?"MAGIC_RESISTANCE":"PHYSICAL_ARMOR"),
                Penetration=e.Projectile?.Penetration ?? e.Actor.GetAttribute(magic?"IGNORE_MAGIC_RESISTANCE":"PHYSICAL_ARMOR_PENETRATION")};
            if (!hits.ContainsKey(h.Key)) hits.Add(h.Key, h);
        };
        // The opening isolates ordinary attacks before health-dependent decisions diverge.
        for (int turn=0; turn<Math.Min(maxTurns ?? (magicSkills==null?6:16), turns.Count); turn++)
        {
            for (int seat=0; seat<2; seat++)
            {
                int unitId=(int)turns[turn][seat];
                if (unitId!=0) battle.ArenaBattle.QueueArenaUltimate(turn*30L+1,seat,unitId);
            }
            battle.ArenaBattle.AdvanceArenaTo((turn+1)*30L);
        }
        return hits;
    }

    internal static BattleSession Open(JObject match,FighterCatalog catalog,int version,Func<JToken,ArenaParty> readParty,int disabled)
    {
        var parties = match["players"].Select(readParty).ToArray();
        if (disabled != 0)
            foreach (var hero in parties.SelectMany(p => p.Members))
                foreach (var skill in hero.Skills.Where(s => s.SkillId == disabled)) skill.Level = 0;
        return global::BattleArena.Combat.ArenaBattle.CreateArena(catalog, parties[0], parties[1], (uint)match["seed"], rulesVersion:version);
    }

    internal static void Verify(JObject match, FighterCatalog catalog, int version, Func<JToken, ArenaParty> readParty, List<string> output)
    {
        var actual = Open(match,catalog,version,readParty,0);
        foreach (var side in new[] {actual.Heroes, actual.Enemies})
        {
            foreach (var u in side)
            {
                // Both real rosters contain Vlad and Champion with their 5th slots at level 61.
                float attack = version<16 ? 0 : u.UnitId==504 || u.UnitId==4 ? 304 : 152;
                float armor = version<16 ? 0 : u.UnitId==56 || u.UnitId==14 ? 170 : 73;
                if (Math.Abs(u.GetAlliedAuraBonus("PHYSICAL_DAMAGE")-attack)>.001f ||
                    Math.Abs(u.GetAlliedAuraBonus("PHYSICAL_ARMOR")-armor)>.001f)
                    throw new InvalidDataException("Wrong starting faction bonus on " + u.UnitId);
            }
        }

        var turns=(JArray)match["turns"];
        var main=Sample(actual,turns);
        var noVlad=Sample(Open(match,catalog,version,readParty,5045),turns);
        var noChampion=Sample(Open(match,catalog,version,readParty,565),turns);
        var witnessed=new HashSet<int>();
        foreach (var h in main.Values.OrderBy(h=>h.Tick).ThenBy(h=>h.Seat).ThenBy(h=>h.Attacker))
        {
            if (!noVlad.TryGetValue(h.Key,out var plainAttack) || !noChampion.TryGetValue(h.Key,out var plainArmor)) continue;
            if (version<16 && (h.Damage!=plainAttack.Damage || h.Damage!=plainArmor.Damage))
                throw new InvalidDataException("A corresponding pre-v16 contact changed.");
            if (version>=16 && h.Damage>plainAttack.Damage && h.Damage<plainArmor.Damage || version<16) witnessed.Add(h.Seat);
            output.Add(string.Join("\t",(string)match["id"],version,h.Tick,h.Seat,h.Attacker,h.Target,h.Skill,h.Critical?1:0,
                h.AttackAura.ToString("R"),h.ArmorAura.ToString("R"),h.Damage.ToString("R"),
                plainAttack.Damage.ToString("R"),plainArmor.Damage.ToString("R")));
        }
        if (witnessed.Count!=2) throw new InvalidDataException("The faction effect comparison lacks a contact from one side.");
    }
}
