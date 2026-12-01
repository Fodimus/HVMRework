using System;
using System.Collections.Generic;
using System.Globalization;
using BattleArena.Combat;

namespace BattleArena.Titans
{
    internal static class TitanSkillNumbers
    {
        internal static string Format(double value) => value.ToString("0.####", CultureInfo.GetCultureInfo("ru-RU"));
        static string Signed(double value) => value>0 ? "+"+Format(value) : Format(value);
        static string Unit(string unit) => string.IsNullOrEmpty(unit) ? "" : " "+unit;

        // growths[].field identifies the effect; descr_type establishes what the original number measures.
        // mul is presentation metadata. A multihit or multi-tick total must not be passed off as one hit.
        static (string label, string unit) Measure(string kind) => kind switch
        {
            "increase_ability_damage" => ("Базовый урон", "HP"),
            "increase_ability_healing" => ("Базовое лечение", "HP"),
            "recovery_hero_health" or "restore_every_ally_health" => ("Восстановление здоровья", "HP"),
            "periodically_deals_damage" => ("Периодический урон","HP"),
            "lost_health_to_damage_ratio" => ("Доля максимального здоровья цели","%"),
            "increase_effect_time" => ("Время действия","с"),
            "hero_resurrection_time" => ("Время жизни","с"),
            "burning_energy" => ("Сжигание энергии","ед."),
            "restore_ally_energy" => ("Восстановление энергии","ед."),
            "steal_enemy_energy" => ("Похищение энергии","ед."),
            "absorbing_damage" or "absorbing_physical_damage" or "increase_shield_value" => ("Ёмкость щита","HP"),
            "increase_ability_damage_percent" => ("Доля урона","%"),
            "ability_decrease_max_hp" => ("Снижение максимального здоровья","%"),
            "chance_apply" or "chance_apply_knock" => ("Шанс срабатывания","%"),
            "decrease_enemy_magic_strenght_percent" => ("Похищение магической силы","%"),
            "decrease_every_enemy_damage_proc" => ("Снижение урона противника","%"),
            "decrease_incoming_damage" => ("Снижение получаемого урона","%"),
            "add_proc_damage" or "shield_proc_damage" => ("Доля урона","%"),
            "every_hit_steal_health" => ("Похищение здоровья за удар","HP"),
            "increase_hero_health" or "increase_ally_hp" => ("Запас здоровья","HP"),
            "increase_magic_strength" => ("Магическая сила","ед."),
            "increase_physical_damage" or "increase_ally_physical_damage" => ("Физическая атака","ед."),
            "increase_hero_armor" or "increase_ally_armor" or "decrease_enemy_armor" => ("Броня","ед."),
            "decrease_enemies_magic_resistance" or "decrease_magic_resistence" or "increase_every_ally_magic_resistance"
                or "increase_hero_magic_resistance" => ("Сопротивление магии","ед."),
            "increase_hero_intelligence" or "increase_other_intelligence" or "increase_titan_intelligence" => ("Интеллект","ед."),
            "increase_hero_dexterity" or "increase_agility" => ("Ловкость","ед."),
            "increase_hero_strength" or "decrease_enemies_strength" => ("Сила","ед."),
            "increase_physical_armor_penetration" => ("Пробивание брони","ед."),
            "magical_resistance_ignore" => ("Пробивание сопротивления магии","ед."),
            "increase_hit" or "decrease_hit" => ("Меткость","ед."),
            "increase_ally_dodge" or "increase_hero_dodge" or "increase_orher_dodge" or "decrease_probability_dooge" => ("Уклонение","ед."),
            "increase_health_stealing" => ("Рейтинг вампиризма","ед."),
            "increase_phys_crit" or "decrease_phys_crit" => ("Физический критический рейтинг","ед."),
            "increase_magic_crit" => ("Магический критический рейтинг","ед."),
            "increase_heal_mod" or "decrease_heal_mod" => ("Получаемое лечение","%"),
            "increase_aoe_radius" => ("Радиус действия","ед."),
            "ability_will_work_enemy_level" => ("Предельный уровень цели","ур."),
            _ => (null,null)
        };

        internal static string Read(FighterDefinition titan, SkillAssignment slot, FighterSkill skill)
        {
            var lines = new List<string>();
            var fields = skill.Fields;
            bool hasBuff = PeriodicEffectCatalog.TryGetAssignmentBuff(titan.UnitId,skill.Id,out var buff);
            bool hasScalingComponent = false;
            bool basic = skill.Id==titan.BasicSkillId;
            for(int i=1; slot.Fields.TryGetText($"growths[{i}].field",out var field); i++)
            {
                string prefix=$"growths[{i}].";
                if(!slot.Fields.TryGetText(prefix+"descr_type",out var kind) ||
                   !slot.Fields.TryGetNumber(prefix+"value",out var growth)) continue;
                var (label, unit) = Measure(kind);
                if(label==null) continue;
                if(field=="base_value" && (kind=="increase_ability_damage" || kind=="increase_ability_healing")) hasScalingComponent=true;
                string key=field;
                if(key.StartsWith("script_arg",StringComparison.Ordinal) && int.TryParse(key.Substring(10),out int n))
                    key=$"script_args[{n}]";
                bool knownBase=fields.TryGetNumber(key,out var start);
                if(hasBuff && key=="HEALTH_SUPPLY")
                {
                    knownBase=true;
                    start=buff.BaseHealthSupply;
                }
                slot.Fields.TryGetNumber(prefix+"mul",out var display);
                double scale = 1;
                if(kind=="periodically_deals_damage" && (key=="HEALTH_SUPPLY" || start<0 || growth<0)) scale=-1;
                if(Math.Abs(display)==100 && unit=="%") scale=100;
                if(!knownBase && growth==0 || knownBase && start==0 && growth==0) continue;
                string value=knownBase && start!=0 ? Format(start*scale)+Unit(unit) : "";
                if(growth!=0)
                {
                    string step=Signed(growth*scale)+Unit(unit=="%"?"п. п.":unit)+"/ур.";
                    value+=value.Length>0?"  ("+step+")":step;
                }
                lines.Add(label+"   "+value);
                if(skill.Id==60140 && key=="script_args[3]" && display==3)
                    lines.Add("Прирост лечения в подсказке   "+Signed(growth*display)+" HP/ур. (×3)");
            }
            if(hasScalingComponent && fields.TryGetNumber("plus_mul",out var ratio) && ratio!=0 &&
               fields.TryGetText("plus_attr",out var attribute))
            {
                string label=attribute switch { "PHYSICAL_DAMAGE"=>"физической атаки", "MAGIC_STRENGTH"=>"магической силы",
                    "HP"=>"здоровья", _=>null };
                if(label!=null) lines.Add("Коэффициент   "+Format(ratio)+" × "+label);
            }
            if(hasBuff && buff.DurationSeconds>0) lines.Add("Длительность эффекта   "+Format(buff.DurationSeconds)+" с");
            if(basic && fields.TryGetNumber("damage_type",out var damage))
            {
                string kind=(int)damage switch {1=>"Физический",2=>"Магический",3=>"Лечение",4=>"Святой",_=>null};
                if(kind!=null) lines.Insert(0,"Тип   "+kind);
            }
            void Positive(TableFields source,string key,string label,string unit)
            {
                if(source.TryGetNumber(key,out var number) && number>0) lines.Add(label+"   "+Format(number)+Unit(unit));
            }
            if(basic) Positive(fields,"cd","Перезарядка","с");
            Positive(fields,"cost_mp","Расход энергии","ед.");
            Positive(fields,"gain_mp","Получение энергии","ед.");
            Positive(fields,"max_range","Дальность","ед.");
            if(!lines.Exists(line=>line.StartsWith("Радиус действия",StringComparison.Ordinal)))
                Positive(fields,"aoe_radius","Радиус действия","ед.");
            Positive(slot.Fields,"unlock","Ранг открытия","");
            Positive(slot.Fields,"init_level","Начальный уровень навыка","");
            return string.Join("\n",lines);
        }
    }
}
