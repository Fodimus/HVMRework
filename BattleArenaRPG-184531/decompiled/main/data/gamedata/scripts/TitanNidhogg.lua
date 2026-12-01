local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = require
L1_1 = "model.battle.titan_unit"
L0_1 = L0_1(L1_1)
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.relic_ban = true
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.add_hide_hp
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.relic_ban = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  A1_2.attack_counter = 0
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = override_method
  L8_2 = L6_2.on_added
  L9_2 = L3_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_added = L7_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L4_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if not L5_2 then
    return
  end
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    L6_2 = L5_2.position
    L7_2 = L6_2[1]
    L8_2 = L5_2.direction
    L8_2 = L8_2 * 50
    L7_2 = L7_2 + L8_2
    L8_2 = L4_2.position
    L8_2 = L8_2[1]
    L7_2 = L7_2 - L8_2
    L8_2 = L6_2[2]
    L9_2 = L4_2.position
    L9_2 = L9_2[2]
    L8_2 = L8_2 - L9_2
    L9_2 = 0.3
    L10_2 = L7_2 / L9_2
    L11_2 = L8_2 / L9_2
    L12_2 = {}
    L13_2 = L10_2
    L14_2 = L11_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L4_2.walk_velocity = L12_2
    L13_2 = L4_2
    L12_2 = L4_2.update_velocity
    L12_2(L13_2)
  else
    L5_2 = A1_2.attack_counter
    if L5_2 == 2 then
      L5_2 = A1_2.target
      L5_2 = L5_2.direction
      L5_2 = -L5_2
      L4_2.direction = L5_2
      L5_2 = {}
      L6_2 = 0
      L7_2 = 0
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L4_2.walk_velocity = L5_2
      L6_2 = L4_2
      L5_2 = L4_2.update_velocity
      L5_2(L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.remove_buff_by_id
      L7_2 = L1_1
      L5_2(L6_2, L7_2)
    else
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.unit
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_heal
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L9_2 = "mp"
      L10_2 = L5_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L6_2 = L5_2.skills
      L6_2 = L6_2.TitanNidhogg_ult_support
      if L6_2 then
        L6_2.improved = true
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = L1_1
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.skills
  L3_2 = L3_2.TitanNidhogg_ult_support
  if L3_2 then
    L2_2.need_cast_ult_support = true
  end
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_cast_ult_support
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.TitanNidhogg_ult_support
    L4_2 = L3_2.improved
    if L4_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L7_2 = L3_2
      L6_2 = L3_2.affected_camp
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L8_2 = L7_2.buff_effects
        L8_2 = L8_2.untargetable
        if not L8_2 then
          L9_2 = L7_2
          L8_2 = L7_2.is_invulnerable
          L8_2 = L8_2(L9_2)
          if L8_2 then
          elseif L7_2 == A1_2 then
            L9_2 = L7_2
            L8_2 = L7_2.take_heal
            L10_2 = L3_2.def
            L10_2 = L10_2.base_value
            L10_2 = L10_2 * 2
            L11_2 = "hp"
            L12_2 = A1_2
            L8_2(L9_2, L10_2, L11_2, L12_2)
          else
            L9_2 = L7_2
            L8_2 = L7_2.take_heal
            L10_2 = L3_2.def
            L10_2 = L10_2.base_value
            L11_2 = "hp"
            L12_2 = A1_2
            L8_2(L9_2, L10_2, L11_2, L12_2)
          end
        end
      end
      L3_2.improved = nil
    else
      L5_2 = A1_2
      L4_2 = A1_2.take_heal
      L6_2 = L3_2.def
      L6_2 = L6_2.base_value
      L7_2 = "hp"
      L8_2 = A1_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
    A1_2.need_cast_ult_support = nil
  end
end

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  L6_2 = A1_2
  L5_2 = A1_2.handle_unit_die_event_for_summon
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.battle
  L3_2 = {}
  L4_2 = A1_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.level
  L3_2.level = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.stars
  L3_2.stars = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.rank
  L3_2.rank = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.equip
  L3_2.equip = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.skills
  if not L4_2 then
    L4_2 = {}
  end
  L3_2.skills = L4_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L5_2 = A1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = A1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = A1_2.config
  L5_2 = L5_2.estimate_skill
  if not L5_2 then
    L5_2 = L3_2.skills
    L5_2 = L5_2[1]
    L5_2 = not L5_2
  end
  L4_2.estimate_skill = L5_2
  L5_2 = Unit
  L6_2 = L5_2
  L5_2 = L5_2.get_position_near_target
  L7_2 = A1_2.position
  L8_2 = A1_2.direction
  L9_2 = 0
  L10_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.shader_blue
  L6_2.def = L7_2
  L6_2.unremovable_effect = true
  L6_2.external = true
  L7_2 = L0_1
  L8_2 = L3_2
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.set_camp
  L10_2 = A0_2.self_camp
  L8_2(L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L13_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = A0_2.self_camp
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L12_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L7_2.manual_skill = nil
  L9_2 = L2_2
  L8_2 = L2_2.summon_unit
  L10_2 = L7_2
  L11_2 = L5_2
  L12_2 = A0_2
  L13_2 = "Idle"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L7_2
  L8_2 = L7_2.add_effect
  L10_2 = {}
  L11_2 = Defs
  L11_2 = L11_2.effects
  L11_2 = L11_2.by_name
  L11_2 = L11_2.HeroLizard_epic_1_sp3_goal
  L10_2.def = L11_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.add_effect
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.add_must_die
  L10_2 = {}
  L10_2.caster = A0_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.skills
  L8_2 = L8_2.TitanNidhogg_pasv1
  L10_2 = L8_2
  L9_2 = L8_2.take_effect_on
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
end

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A1_2
  L5_2 = A1_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A1_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      goto lbl_16
    end
  end
  do return end
  ::lbl_16::
  L5_2 = A1_2.pasv1_triggered
  if not L5_2 then
    L5_2 = A2_2.self_camp
    L6_2 = A1_2.self_camp
    L6_2 = -L6_2
    if L5_2 == L6_2 then
      L5_2 = A2_2.def
      L5_2 = L5_2.unit_type
      L6_2 = Constants
      L6_2 = L6_2.unit_type
      L6_2 = L6_2.titan
      if L5_2 == L6_2 then
        L5_2 = A2_2.config
        L5_2 = L5_2.is_summoned
        if not L5_2 then
          A1_2.pasv1_triggered = true
          L5_2 = L14_1
          L6_2 = A1_2
          L7_2 = A2_2
          L5_2(L6_2, L7_2)
        end
      end
    end
  end
end

L16_1 = titan
L16_1 = L16_1.skills
L16_1 = L16_1.TitanNidhogg_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L1_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.select_target
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.select_target = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L8_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
end
L17_1 = titan
L17_1 = L17_1.skills
L17_1 = L17_1.TitanNidhogg_ult_support
if L17_1 then
  L18_1 = titan
  L19_1 = override_method
  L20_1 = titan
  L20_1 = L20_1.do_delay_damage
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_delay_damage = L19_1
end
L18_1 = titan
L18_1 = L18_1.skills
L18_1 = L18_1.TitanNidhogg_pasv1
if L18_1 then
  L20_1 = L16_1
  L19_1 = L16_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroLizard_epic_1_sp3_goal
  L19_1(L20_1, L21_1)
  L19_1 = titan
  L20_1 = override_method
  L21_1 = titan
  L21_1 = L21_1.handle_unit_die_event
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.handle_unit_die_event = L20_1
end
