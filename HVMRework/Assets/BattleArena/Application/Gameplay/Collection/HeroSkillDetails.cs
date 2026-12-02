using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using BattleArena.Combat;
using BattleArena.Progression;
namespace BattleArena.Collection
{

    public sealed class HeroSkillDetails
    {
        public int SkillId, OpeningRank, InitialLevel, ShownLevel, ComparisonLevel;
        public bool Owned, Unlocked, Basic;
        public string Name, Description, FormulaAttribute;
        public double? EffectDuration;
        public double AttributeMultiplier;
        public List<HeroSkillParameter> Parameters = new List<HeroSkillParameter>();

        public static string ReadDescription(FighterSkill skill) =>
            Regex.Replace(skill.RussianDescription ?? "", "#[a-fA-F0-9]{6}", "").Trim();

        public static string ReadName(FighterDefinition hero, FighterSkill skill) =>
            string.IsNullOrEmpty(skill.RussianName) && skill.Id == hero.BasicSkillId ? "Обычная атака" : skill.DisplayName;

        public static HeroSkillDetails Read(FighterDefinition fighter, int index, FighterSkill skill,
            HeroProgress member, SkillProgressionRules rules)
        {
            var slot = fighter.AssignedSkills[index];
            if (skill.Id != slot.SkillId) throw new ArgumentException("Skill does not match its assignment.");
            var info = new HeroSkillDetails { SkillId = skill.Id, Name = ReadName(fighter, skill),
                Description = ReadDescription(skill), Owned = member != null, Basic = skill.Id == fighter.BasicSkillId };
            if (!info.Basic)
            {
                if (!rules.TryGetUpgrade(fighter.UnitId, index, member?.level ?? 1, member?.rank ?? 1,
                    member?.SkillLevelOverride(skill.Id) ?? -1, out var quote)) return info;
                info.OpeningRank = quote.UnlockedAtRank;
                info.InitialLevel = quote.ConfiguredInitialLevel;
                info.Unlocked = member != null && quote.IsUnlocked;
                info.ShownLevel = info.Unlocked ? quote.CurrentLevel : info.InitialLevel;
                // The comparison describes a level even if the current hero is too young to buy it.
                rules.TryGetUpgrade(fighter.UnitId, index, int.MaxValue, info.OpeningRank, info.ShownLevel, out var comparison);
                if (comparison.CanIncrease) info.ComparisonLevel = comparison.NextLevel;
            }
            var current = new BattleAbility(skill, slot, index, Math.Max(1, info.ShownLevel));
            var next = info.ComparisonLevel > 0 ? new BattleAbility(skill, slot, index, info.ComparisonLevel) : null;
            bool factionAura = global::BattleArena.Combat.FactionAurasPart.TryGetFactionAura(skill.Id, out var faction, out var auraAttribute, out var otherField);
            bool allianceAura = global::BattleArena.Combat.AllianceAurasPart.TryGetAllianceAura(skill.Id, out var requiredTag, out var allianceAttribute);
            bool hasBuff = PeriodicEffectCatalog.TryGetAssignmentBuff(fighter.UnitId, skill.Id, out var buff);
            bool usesPeriodicDamage = PeriodicEffectCatalog.TryGet(fighter.UnitId, skill.Id, out var periodic);
            bool injury = hasBuff && fighter.AssignedSkills.Any(parent =>
                global::BattleArena.Combat.UltimateInjuryPart.TryGetUltimateInjury(fighter.UnitId,parent.SkillId,out int modifier) && modifier==skill.Id);
            bool bypass = global::BattleArena.Combat.UltimateDamageModifiersPart.IsUltimateDamageModifier(skill.Id);
            bool bypassUsesBase = bypass && global::BattleArena.Combat.UltimateDamageModifiersPart.UltimateAttributeBypassesDefense(skill.Id);
            if (bypass && skill.Id == 6925)
                info.Description += "\nЗдоровье цели проверяется перед попаданием.";
            if (injury)
                info.Description += "\nВ бою рана наносит урон раз в секунду после попадания ультимейта. Повторное попадание обновляет её длительность.";
            if (hasBuff) info.EffectDuration = buff.DurationSeconds;
            var growths = slot.Fields.Texts.Where(f => f.key.StartsWith("growths[", StringComparison.Ordinal) &&
                f.key.EndsWith("].field", StringComparison.Ordinal)).ToArray();
            foreach (var field in growths)
            {
                if (info.Basic) break;
                string prefix = field.key.Substring(0, field.key.Length - "field".Length);
                string key = field.value;
                if (hasBuff && key == "HEALTH_SUPPLY" && growths.Count(f => f.value == key) == 1) continue;
                if (key.StartsWith("script_arg", StringComparison.Ordinal) && int.TryParse(key.Substring(10), out int n))
                    key = $"script_args[{n}]";
                if (!slot.Fields.TryGetNumber(prefix + "value", out double step)) continue;
                slot.Fields.TryGetText(prefix + "descr_type", out var kind);
                slot.Fields.TryGetNumber(prefix + "mul", out var multiplier);
                // Some coefficients refer to a buff, use another display scale, or share a source field.
                // Only a separately identifiable base from the skill row supports an absolute comparison.
                bool precise = growths.Count(f => f.value == field.value) == 1 &&
                    skill.Fields.TryGetNumber(key, out _);
                var (resourceLabel,scale)=ResourceParameter(skill.Id,kind,multiplier);
                string label = resourceLabel ?? (multiplier == 1 ? GrowthLabel(kind) : null);
                if ((fighter.UnitId == 4 && skill.Id == 45 || injury) && key == "base_value")
                    label = "Добавочный урон ультимейта";
                if (injury && key=="base_value") precise=true;
                if (bypass && (key == "base_value" || key == "script_args[1]"))
                {
                    label = ((key == "base_value") == bypassUsesBase) ? "Добавка в обход защиты" : "Добавка до защиты";
                    precise = true;
                }
                if (factionAura && (key == "base_value" || key == otherField))
                    label = AuraParameter(auraAttribute, key == otherField ? "остальные" : TagName(faction));
                if (fighter.UnitId==3 && skill.Id==34 && key=="script_args[1]") label="Энергия за атаку";
                if (allianceAura && key == "base_value")
                    label = AuraParameter(allianceAttribute, requiredTag.Length == 0 ? "все союзники" : TagName(requiredTag));
                if (fighter.UnitType==4 && index==3 && key=="base_value" && CampaignPetLoadout.SupportsTaggedAura(fighter.UnitId))
                    label=AuraParameter(skill.Fields.Text("passive_attr"),TagName(skill.Fields.Text("aura_tag")));
                var row = new HeroSkillParameter { Label = label ?? "Поле эффекта · " + field.value, PerLevel = step*scale };
                if (precise)
                {
                    skill.Fields.TryGetNumber(key, out double baseValue);
                    row.Base = baseValue*scale;
                    row.AtLevel = current.Number(key)*scale;
                    if (next != null) row.AtNextLevel = next.Number(key)*scale;
                }
                info.Parameters.Add(row);
            }
            if (hasBuff)
            {
                var supply = growths.Where(field => field.value == "HEALTH_SUPPLY").ToArray();
                double? step = null;
                if (supply.Length == 1 && slot.Fields.TryGetNumber(supply[0].key.Replace("].field", "].value"), out double gain))
                    step = gain;
                if (usesPeriodicDamage)
                    info.Parameters.Add(new HeroSkillParameter { Label = "Урон за срабатывание", Base = periodic.HealthLossPerTick(1),
                        PerLevel = -periodic.GrowthPerLevel, AtLevel = periodic.HealthLossPerTick(current.Level),
                        AtNextLevel = next == null ? (double?)null : periodic.HealthLossPerTick(next.Level) });
                else if (injury)
                    info.Parameters.Add(new HeroSkillParameter { Label="Урон за секунду ранения", Base=-buff.BaseHealthSupply,
                        PerLevel=-step, AtLevel=global::BattleArena.Combat.UltimateInjuryPart.InjuryLossPerTick(current,buff),
                        AtNextLevel=next==null ? (double?)null : global::BattleArena.Combat.UltimateInjuryPart.InjuryLossPerTick(next,buff) });
                else
                    info.Parameters.Add(new HeroSkillParameter { Label = "Изменение восстановления HP", Base = buff.BaseHealthSupply, PerLevel = step });
            }
            bool hasDirectComponent = (!usesPeriodicDamage || periodic.HasDirectHit) &&
                                      (!injury || global::BattleArena.Combat.UltimateInjuryPart.AddsInjuryContactDamage(skill.Id));
            if (hasDirectComponent && (info.Basic || !growths.Any(f => f.value == "base_value")) && skill.Fields.TryGetNumber("base_value", out double fixedBase) &&
                fixedBase != 0)
            {
                if(skill.Id==6964) fixedBase*=100;
                info.Parameters.Insert(0, new HeroSkillParameter { Label = skill.Id==6964 ? "Лечение противников, %" : "Базовое значение",
                    Base = fixedBase, AtLevel = fixedBase, AtNextLevel = next != null ? fixedBase : (double?)null });
            }
            bool ravenWounds = fighter.UnitId == 4 && skill.Id == 45;
            if (ravenWounds || skill.Id == 7002)
            {
                void Detail(string label,double value) => info.Parameters.Add(new HeroSkillParameter {Label=label,Base=value,
                    AtLevel=value,AtNextLevel=next==null?(double?)null:value});
                if (ravenWounds)
                {
                    info.Description += "\nПравило порта. Добавка входит в урон «Демонического гнева» до крита и защиты. Сжигание энергии проверяется отдельно для каждой выжившей цели.";
                    Detail("Сжигаемая энергия, до", skill.Fields.Number("script_args[1]"));
                    Detail("Шанс сжигания, %", skill.Fields.Number("script_args[2]"));
                }
                else
                {
                    Detail("Мышей за применение",skill.Fields.Number("script_args[1]"));
                    Detail("Возврат снятого здоровья, %",100);
                }
            }
            if (hasDirectComponent && !factionAura && !allianceAura && skill.Fields.TryGetNumber("plus_mul", out double ratio) && ratio != 0 &&
                skill.Fields.TryGetText("plus_attr", out var attr))
            {
                switch (attr)
                {
                    case "PHYSICAL_DAMAGE": info.FormulaAttribute = "Физическая атака"; break;
                    case "MAGIC_STRENGTH": info.FormulaAttribute = "Магическая сила"; break;
                    case "HP": info.FormulaAttribute = "Здоровье"; break;
                    case "HEAL" when skill.Fields.Number("damage_type")==3: info.FormulaAttribute = "Бонус исцеления навыками"; break;
                }
                if (usesPeriodicDamage && !string.IsNullOrEmpty(info.FormulaAttribute))
                    info.FormulaAttribute = "К начальному удару · " + info.FormulaAttribute;
                if (ravenWounds || injury)
                    info.FormulaAttribute = "К добавочному урону · " + info.FormulaAttribute;
                if (bypass)
                    info.FormulaAttribute = (bypassUsesBase ? "К урону в обход защиты · " : "К урону до защиты · ") + info.FormulaAttribute;
                info.AttributeMultiplier = ratio;
            }
            return info;
        }

        internal static string PetAuraStatus(FighterSkill skill,float strength)
        {
            string group=TagName(skill.Fields.Text("aura_tag"));
            string amount=strength.ToString("0.##",System.Globalization.CultureInfo.GetCultureInfo("ru-RU"));
            string stat=skill.Fields.Text("passive_attr") switch
            {
                "MAGIC_RESISTANCE" => "Сопротивление магии",
                "PHYSICAL_ARMOR" => "Броня",
                "PHYSICAL_CRIT" => "Физический крит",
                "MAGICAL_CRIT" => "Магический крит",
                "IGNORE_MAGIC_RESISTANCE" => "Пробивание магзащиты",
                _ => UtilityAuraName(skill.Fields.Text("passive_attr"))
            };
            return (stat==null ? "" : stat+"\n")+group+"   +"+amount;
        }

        internal static string AuraParameter(string attribute, string group)
        {
            string stat = attribute switch
            {
                "MAGIC_RESISTANCE" => "Сопротивление магии",
                "MAGIC_STRENGTH" => "Магическая сила",
                "PHYSICAL_ARMOR" => "Броня",
                "PHYSICAL_DAMAGE" => "Физическая атака",
                "PHYSICAL_CRIT" => "Физический крит",
                "MAGICAL_CRIT" => "Магический крит",
                "INTELLIGENCE" => "Интеллект",
                "AGILITY" => "Ловкость",
                _ => UtilityAuraName(attribute) ?? attribute
            };
            return stat + " · " + group;
        }

        static string UtilityAuraName(string attribute) => attribute switch
        {
            "HIT" => "Меткость",
            "DODGE" => "Уклонение",
            "VAMPIREV" => "Рейтинг кражи здоровья",
            "PHYSICAL_ARMOR_PENETRATION" => "Пробивание брони",
            "IGNORE_MAGIC_RESISTANCE" => "Игнорирование сопротивления магии",
            _ => null
        };

        public static string ReadTags(FighterDefinition hero)
        {
            var tags = new List<string>();
            for (int i = 1; hero.UnitFields.TryGetText($"tags[{i}]", out var tag); i++)
                tags.Add(TagName(tag));
            return string.Join(" · ", tags);
        }

        internal static string TagName(string tag) => tag switch
        {
            "ordu" => "Орда", "unholy" => "Нечисть", "robot" => "Роботы",
            "light" => "Силы света", "sea_guards" => "Морские стражи", "hunter" => "Охотники",
            "fly" => "Полет", "elf" => "Эльфы", "beast" => "Звери",
            "dwarf" => "Гномы", "doctor" => "Целители", _ => tag
        };

        static (string label,double scale) ResourceParameter(int skillId,string kind,double displayMultiplier)
        {
            switch(kind)
            {
                case "restore_every_ally_energy_per_minute" when skillId==124 && displayMultiplier==60: return ("Энергия в минуту",60);
                case "restore_ally_health" when skillId==5365: return ("Здоровье в секунду",1);
                case "restore_energy" when skillId==5554: return ("Энергия каждые 30 с",1);
                case "increase_heal": case "decrease_heal": return ("Бонус исцеления навыками, HP",1);
                case "increase_heal_mod": case "decrease_heal_mod":
                    if(Math.Abs(displayMultiplier)==100) return ("Получаемое лечение, %",100);
                    break;
                case "increase_health_stealing" when skillId==6964: return ("Кража здоровья союзников Света",1);
                case "increase_health_stealing": return ("Рейтинг кражи здоровья",1);
                case "increase_light_health_stealing": return ("Кража здоровья союзников Света",1);
                case "increase_other_health_stealing": return ("Кража здоровья остальных союзников",1);
            }
            return (null,1);
        }

        static string GrowthLabel(string kind)
        {
            switch (kind)
            {
                case "restore_ally_energy": return "Восстановление энергии союзника";
                case "restore_energy": return "Восстановление энергии";
                case "increase_ability_damage": return "Базовый урон";
                case "increase_ability_healing": return "Базовое лечение";
                case "increase_ability_holy_damage": return "Базовый святой урон";
                case "recover_hero_health": case "recovery_hero_health": case "restore_hero_health": return "Восстановление здоровья героя";
                case "restore_ally_health": return "Восстановление здоровья союзника";
                case "periodically_deals_damage": case "increase_periodically_damage": return "Периодический урон";
                case "stun_will_apply_enemy_level": return "Уровень цели для оглушения";
                case "flip_will_apply_enemy_level": case "throwing_will_apply_enemy_level": return "Уровень цели для подбрасывания";
                case "magic_prohibition_will_work_enemy_level": return "Уровень цели для безмолвия";
                case "ability_will_work_enemy_level": return "Уровень цели для действия эффекта";
                case "absorbing_damage": case "absorb_damage": return "Поглощение урона";
                case "absorbing_physical_damage": return "Поглощение физического урона";
                case "absorbing_magic_damage": return "Поглощение магического урона";
                case "increase_hero_strength": return "Сила героя";
                case "increase_hero_dexterity": return "Ловкость героя";
                case "increase_hero_intelligence": return "Интеллект героя";
                case "increase_hero_health": return "Здоровье героя";
                case "increase_hero_armor": return "Броня героя";
                case "increase_hero_magic_resistance": return "Магическая защита героя";
                case "increase_hero_magic_power": case "increase_magic_strength": return "Магическая сила";
                case "increase_hero_physical_damage": case "increase_physical_damage": return "Физическая атака";
                case "increase_hit": return "Меткость";
                case "increase_probability_evasion": return "Уклонение";
                case "increase_physical_armor_penetration": return "Пробивание физической брони";
                default: return null;
            }
        }
    }
}
