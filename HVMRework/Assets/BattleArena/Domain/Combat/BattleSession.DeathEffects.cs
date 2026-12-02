using System.Collections.Generic;
using System.IO;

namespace BattleArena.Combat
{
    internal sealed class BattleDeathEffect
    {
        internal readonly BattleAbility Ability;
        internal int Used;
        internal float FinalPower { get; private set; }
        // Insertion order is the deterministic order of first contact; a wave has distinct fighter objects.
        readonly List<BattleFighter> attacked;

        internal BattleDeathEffect(BattleAbility ability)
        {
            Ability = ability;
            if (ability.SkillId == 6424) attacked = new List<BattleFighter>();
        }

        internal float Power(BattleFighter owner) => Ability.Number("base_value") +
            Ability.Number("plus_mul") * owner.GetAttribute(Ability.Skill.Fields.Text("plus_attr"));
        internal void CaptureFinalPower(BattleFighter owner) => FinalPower = Power(owner);
        internal void RememberTarget(BattleFighter target)
        {
            if (attacked != null && !attacked.Contains(target)) attacked.Add(target);
        }
        internal bool Attacked(BattleFighter target) => attacked != null && attacked.Contains(target);
        internal void ForgetPreviousTargets() => attacked?.Clear();

        internal void Write(BinaryWriter writer)
        {
            writer.Write("death-effect-v8");
            writer.Write(Ability.SkillId);
            writer.Write(Ability.Level);
            writer.Write(Used);
            writer.Write(attacked?.Count ?? 0);
            if (attacked == null) return;
            foreach (var target in attacked) { writer.Write(target.IsEnemy); writer.Write(target.Slot); }
        }
    }

    internal sealed class DeathEffectsPart
    {

        readonly BattleSession core;
        internal DeathEffectsPart(BattleSession core) => this.core = core;

        public static bool SupportsDeathEffect(FighterSkill skill, SkillAssignment slot, int rulesVersion = BattleSession.CurrentRulesVersion)
        {
            if (rulesVersion < 8) return false;
            var fields = skill.Fields;
            if (skill.Id == 5804)
                return rulesVersion >= 25 && fields.Number("active_type") == 1 && !fields.Flag("manual") &&
                    fields.Text("actions[1]") == "pasv" && fields.Number("damage_type") == 3 &&
                    fields.Number("affected_camp") == 1 && fields.Number("target_camp") == 1 &&
                    fields.Number("target_type") == (int)TargetMode.Random && fields.Number("script_args[1]") == 2 &&
                    slot.Fields.Text("growths[1].field") == "base_value";
            int type;
            switch (skill.Id)
            {
                case 5015: case 5275: case 6244: case 6394: case 6934: case 60332: type = 3; break;
                case 6114: case 6254: case 6404: case 6554: case 6974: type = 4; break;
                case 6424: type = 1; break;
                case 6524: type = 2; break;
                default: return false;
            }
            return fields.Number("active_type") == 1 && !fields.Flag("manual") && fields.Text("actions[1]").Length == 0 &&
                fields.Number("damage_type") == type && !fields.Flag("affect_mp") && fields.Number("buff_id") == 0 &&
                slot.Fields.Text("growths[1].field") == "base_value" && slot.Fields.Text("growths[2].field").Length == 0;
        }

        // A lethal area effect may produce several further deaths. Finish this death's recipients
        // and observers before draining those notifications, in the same simulation tick.
        internal void QueueDeathEffects(BattleFighter fallen, BattleFighter killer)
        {
            if (core.deaths == null) core.deaths = new Queue<(BattleFighter,BattleFighter)>();
            core.deaths.Enqueue((fallen,killer));
            if (core.resolvingDeaths) return;
            core.resolvingDeaths = true;
            try
            {
                while (core.deaths.Count > 0)
                {
                    var next = core.deaths.Dequeue();
                    var own = next.fallen.DeathEffect;
                    if (own != null && own.Ability.SkillId != 6934 && own.Ability.SkillId != 6554 &&
                        own.Ability.SkillId != 60332 && own.Ability.SkillId != 5804)
                        ResolveLastAct(next.fallen, next.killer, own);
                    if (next.fallen.IsSummon) continue;
                    ResolveDeathObservers(core.heroes,next.fallen);
                    ResolveDeathObservers(core.enemies,next.fallen);
                }
            }
            finally { core.resolvingDeaths = false; }
        }

        internal void ResolveLastAct(BattleFighter actor, BattleFighter killer, BattleDeathEffect effect)
        {
            var ability = effect.Ability;
            var fields = ability.Skill.Fields;
            bool hostileKiller = killer != null && !core.CompanionPart.IsCampaignPet(killer) && killer.IsAlive && killer.CombatEnemySide != actor.CombatEnemySide;
            if (ability.SkillId == 6404)
            {
                if (hostileKiller) ApplyDeathImpact(actor,killer,effect.FinalPower,ability);
                return;
            }
            bool heal = fields.Number("damage_type") == 3;
            var targets = DeathRecipients(actor, heal);
            float radius = fields.Number("aoe_radius", fields.Number("max_range"));
            var origin = actor;
            if (fields.Text("aoe_origin") == "target" && targets.Count != 0)
                origin = core.TargetingPart.SelectRecipient(actor,targets,ability.SkillId,TargetMode.NearestUnit,0,float.PositiveInfinity,false);
            foreach (var target in targets)
            {
                if (!target.IsAlive || (radius > 0 && BattleSession.Distance(origin,target) > radius + .01f)) continue;
                if (ability.SkillId == 6424 && !effect.Attacked(target)) continue;
                ApplyDeathImpact(actor,target,effect.FinalPower,ability);
            }
            if (ability.SkillId == 6524 && hostileKiller && killer.IsAlive &&
                killer.Health < killer.MaxHealth * ability.Number("script_args[1]"))
                ApplyDeathImpact(actor,killer,effect.FinalPower,ability,true);
        }

        internal void ResolveDeathObservers(List<BattleFighter> party, BattleFighter fallen)
        {
            foreach (var actor in party)
            {
                var effect = actor.DeathEffect;
                if (effect == null || (!actor.IsAlive && actor != fallen)) continue;
                var ability = effect.Ability;
                bool heroFell = fallen.Definition.UnitType == 1;
                if (ability.SkillId == 5804 && actor.IsAlive && heroFell && actor.CombatEnemySide != fallen.CombatEnemySide)
                {
                    // target_type=2 is random. Draw without replacement because the text names two allies.
                    var allies = DeathRecipients(actor, true);
                    int count = (int)ability.Number("script_args[1]");
                    float power = effect.Power(actor);
                    for (int i = 0; i < count && allies.Count > 0; i++)
                    {
                        var ally = core.TargetingPart.SelectRecipient(actor, allies, ability.SkillId, TargetMode.Random, 0, float.PositiveInfinity, true);
                        allies.Remove(ally);
                        ApplyDeathImpact(actor, ally, power, ability);
                    }
                }
                if (ability.SkillId == 6554 && heroFell && effect.Used < (int)ability.Number("script_args[1]"))
                {
                    var target = core.TargetingPart.SelectRecipient(actor,DeathRecipients(actor,false),ability.SkillId,TargetMode.Random,
                        0,ability.Number("max_range"),true);
                    if (target == null) continue;
                    effect.Used++;
                    ApplyDeathImpact(actor,target,actor.IsAlive ? effect.Power(actor) : effect.FinalPower,ability);
                }
                bool alliedHero = ability.SkillId == 6934 && heroFell && actor.CombatEnemySide == fallen.CombatEnemySide;
                bool anyTitan = ability.SkillId == 60332 && fallen.Definition.UnitType == 5;
                if ((alliedHero || anyTitan) && actor.IsAlive)
                {
                    float power = effect.Power(actor);
                    foreach (var ally in DeathRecipients(actor,true))
                    {
                        if (anyTitan && BattleSession.Distance(actor,ally) > ability.Number("aoe_radius") + .01f) continue;
                        ApplyDeathImpact(actor,ally,power,ability);
                        if (alliedHero) core.ChangeEnergy(actor,ally,ability.Number("script_args[1]"),ability.SkillId);
                    }
                }
            }
        }

        internal List<BattleFighter> DeathRecipients(BattleFighter actor, bool friendly)
        {
            var recipients = new List<BattleFighter>();
            void Add(List<BattleFighter> roster)
            {
                foreach (var fighter in roster)
                    if (fighter.IsAlive && (actor.CombatEnemySide == fighter.CombatEnemySide) == friendly)
                        recipients.Add(fighter);
            }
            Add(core.heroes);
            Add(core.enemies);
            return recipients;
        }

        internal void ApplyDeathImpact(BattleFighter actor, BattleFighter target, float power, BattleAbility ability, bool execute = false)
        {
            var impact = new Impact { actor = actor, target = target, skill = ability.Skill };
            core.ApplyImpact(impact, target, ability.Skill.Fields.Number("damage_type") == 3, triggeredPower: power, execute: execute);
        }
    }
}
