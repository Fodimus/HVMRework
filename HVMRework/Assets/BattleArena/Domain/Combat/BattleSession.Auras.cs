using System.Collections.Generic;

namespace BattleArena.Combat
{
    internal sealed class BattleRecipientAura
    {
        private readonly string attribute, tag;
        private readonly float taggedValue, otherValue;

        internal BattleRecipientAura(BattleAbility ability)
        {
            if (ability.SkillId==6964)
            {
                attribute="VAMPIREV";
                tag="light";
                taggedValue=ability.Number("script_args[2]");
                return;
            }
            attribute = ability.Skill.Fields.Text("passive_attr");
            tag = ability.Skill.Fields.Text("aura_tag");
            taggedValue = ability.Number("base_value");
            if (BattleSession.TryGetFactionAura(ability.SkillId, out _, out _, out string fallback))
                otherValue = ability.Number(fallback);
            else if (ability.SkillId == 15 || ability.SkillId == 5085 || ability.SkillId == 685)
                otherValue = ability.Number("script_args[1]");
        }

        internal float For(BattleFighter recipient, string key)
        {
            if (attribute != key) return 0;
            return tag.Length == 0 || BattleSession.HasUnitTag(recipient, tag) ? taggedValue : otherValue;
        }
    }

    public sealed partial class BattleSession
    {
        private const int MechanicalHeart = 6874;
        internal const int MoonlightDodge = 6035;
        private bool hasAlliedAuras;
        internal bool HasAlliedPrimaryAura { get; private set; }

        private static bool IsOriginalPhysicalAttackAura(int skillId) =>
            skillId == 24 || skillId == 314 || skillId == 324 || skillId == 344 || skillId == 1000044;

        private static string AlliedAttribute(int id)
        {
            if (IsOriginalPhysicalAttackAura(id)) return "PHYSICAL_DAMAGE";
            switch (id)
            {
                case 5934: case 6044: case 6364: return "PHYSICAL_DAMAGE";
                case 5844: case 5924: case 6154: case 6334: return "MAGIC_STRENGTH";
                case 184: case 6234: case 6514: case 1000054: return "MAGIC_RESISTANCE";
                case 5714: return "PHYSICAL_ARMOR";
                case 224: return "PHYSICAL_ARMOR_PENETRATION";
                case 5004: case 5864: case 6124: case 60393: return "PHYSICAL_CRIT";
                case 5544: case 6054: case 6594: case 60163: case 60203: return "MAGICAL_CRIT";
                case 5454: return "HEAL";
                case 60153: case 60303: case 60333: return "HEAL_MOD";
                default: return null;
            }
        }

        private static string AccuracyAuraAttribute(int id)
        {
            switch (id)
            {
                case 15: case 265: case 5914: case MoonlightDodge: case 60083: case 60353: return "DODGE";
                case 485: case 5085: case 5464: case 5564: case 5604: case 6064:
                case 6214: case 6354: case 6474: case 6624: return "HIT";
                default: return null;
            }
        }

        internal static bool SupportsEncounterAura(FighterSkill skill, SkillAssignment slot, int rulesVersion = CurrentRulesVersion)
        {
            var fields = skill.Fields;
            if (rulesVersion >= 17 && SupportsAllianceAura(skill,slot)) return true;
            if (rulesVersion >= 16 && SupportsFactionAura(skill,slot)) return true;
            if (SupportsLifeStealAura(skill,slot,rulesVersion)) return true;
            if (rulesVersion >= 15 && (skill.Id == 124 || skill.Id == 5365))
            {
                string supply = skill.Id == 124 ? "ENERGY_SUPPLY" : "HEALTH_SUPPLY";
                return fields.Number("active_type") == 3 && fields.Text("passive_attr") == supply &&
                    fields.Text("plus_attr") == supply && fields.Number("plus_mul") == 0 &&
                    fields.Number("aura_coeff") == 1 && fields.Text("aura_tag").Length == 0 &&
                    fields.Number("buff_id") == 0 && slot.Fields.Text("growths[1].field") == "base_value" &&
                    slot.Fields.Text("growths[2].field").Length == 0;
            }
            string accuracy = rulesVersion >= 13 ? AccuracyAuraAttribute(skill.Id) : null;
            if (accuracy != null)
            {
                string tag = skill.Id == 15 ? "light" : skill.Id == 265 ? "dwarf" :
                    skill.Id == 485 ? "hunter" : skill.Id == 5085 ? "beast" : "";
                bool split = skill.Id == 15 || skill.Id == 5085;
                return fields.Number("active_type") == 3 && fields.Text("passive_attr") == accuracy &&
                    fields.Text("plus_attr") == accuracy && fields.Number("buff_id") == 0 &&
                    fields.Text("aura_tag") == tag && fields.Number("aura_coeff") == (tag.Length == 0 ? 1 : split ? .5f : 0) &&
                    slot.Fields.Text("growths[1].field") == "base_value" &&
                    slot.Fields.Text("growths[2].field") == (split || skill.Id == MoonlightDodge ? "script_arg1" : "");
            }
            if (skill.Id == MechanicalHeart)
                return fields.Number("active_type") == 3 && fields.Text("passive_attr") == "MAGIC_RESISTANCE" &&
                    fields.Text("aura_tag") == "light" && fields.Number("aura_coeff") == 0 &&
                    fields.Number("plus_mul") == 0 && slot.Fields.Text("growths[1].field") == "base_value";
            string attribute = AlliedAttribute(skill.Id);
            bool critical = attribute == "PHYSICAL_CRIT" || attribute == "MAGICAL_CRIT";
            bool healing = attribute == "HEAL" || attribute == "HEAL_MOD";
            int introduced = healing ? 15 : critical ? 14 : IsOriginalPhysicalAttackAura(skill.Id) ? 1 : 5;
            if (attribute == null || rulesVersion < introduced) return false;
            return fields.Number("active_type") == 3 && fields.Text("passive_attr") == attribute &&
                fields.Text("plus_attr") == attribute && fields.Number("plus_mul") == (skill.Id == 5864 || skill.Id == 6124 ? 1 : 0) &&
                fields.Text("aura_tag").Length == 0 && fields.Number("aura_coeff") == 1 && fields.Number("buff_id") == 0 &&
                slot.Fields.Text("growths[1].field") == "base_value" && slot.Fields.Text("growths[2].field").Length == 0;
        }

        // The published description grants this resistance to allies of the Light until the end
        // of the fight. A campaign squad keeps those fighters between waves; a new wave owns its
        // own enemies. Arena rosters each permit only one Ferdinand, even in a mirrored match.
        private void ApplyEncounterAuras(List<BattleFighter> party)
        {
            float encounterDodge = 0;
            foreach (var fighter in party)
            {
                fighter.AuraEncounter = this;
                if (fighter.EmittedAuraAttribute != null || fighter.RecipientAura != null) hasAlliedAuras = true;
                if (fighter.EmittedAuraAttribute == "AGILITY" || fighter.EmittedAuraAttribute == "INTELLIGENCE" ||
                    fighter.TryGetAbility(5165,out _) || fighter.TryGetAbility(5264,out _)) HasAlliedPrimaryAura = true;
                if (fighter.TryGetAbility(MoonlightDodge, out var moon)) encounterDodge += moon.Number("base_value");
                if (fighter.HostileAura != null) hasHostileAuras = true;
                if (fighter.DeathEffect != null) hasDeathEffects = true;
            }
            foreach (var fighter in party) fighter.EncounterDodge = encounterDodge;
            BattleAbility heart = null;
            foreach (var source in party)
                if (source.TryGetAbility(MechanicalHeart, out heart)) break;
            if (heart == null) return;

            string tag = heart.Skill.Fields.Text("aura_tag");
            float resistance = heart.Number("base_value");
            foreach (var recipient in party)
                if (HasUnitTag(recipient,tag)) recipient.AuraMagicResistance = resistance;
        }

        // Sources are evaluated at the moment the attribute is read. A source killed or charmed
        // by an earlier impact in this tick must already affect the next impact differently.
        internal float AlliedAuraFor(BattleFighter recipient, string attribute)
        {
            if (!recipient.IsAlive || string.IsNullOrEmpty(attribute)) return 0;
            float bonus = PetAuraFor(recipient,attribute,false);
            if (!hasAlliedAuras) return bonus;
            bool side = recipient.CombatEnemySide;
            AddAlliedAuras(heroes, recipient, attribute, side, ref bonus);
            AddAlliedAuras(enemies, recipient, attribute, side, ref bonus);
            return bonus;
        }

        private static void AddAlliedAuras(List<BattleFighter> roster, BattleFighter recipient, string attribute, bool side, ref float bonus)
        {
            foreach (var unit in roster)
            {
                if (!unit.IsAlive || unit.CombatEnemySide != side) continue;
                if (unit.EmittedAuraAttribute == attribute) bonus += unit.EmittedAuraValue;
                if (unit.RecipientAura != null) bonus += unit.RecipientAura.For(recipient, attribute);
            }
        }
    }
}
