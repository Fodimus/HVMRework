local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = {}
L0_1.HeroDemon = "HeroDemon_sp1_damage"
L0_1.HeroDemon_rare_1 = "HeroDemon_rare1_sp1_damage"
L0_1.HeroDemon_epic_1 = "HeroDemon_sp1_damage"
L0_1.HeroDemon_epic_2 = "HeroDemon_epic_2_sp1_damage"
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.select_force_target
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return L2_2
  end
  L3_2 = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_affected_camp
  L6_2 = A0_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.hp
    if L3_2 < L10_2 then
      L3_2 = L9_2.hp
      L2_2 = L9_2
    end
  end
  return L2_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.opp_camp
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = #L1_2
  L2_2 = 0 < L2_2
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = L3_1
  L5_2 = A1_2.unit
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    if not A3_2 then
      A3_2 = A1_2.unit
    end
    L5_2 = assert
    L6_2 = A3_2
    L5_2(L6_2)
    L5_2 = assert
    L6_2 = A2_2
    L5_2(L6_2)
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = false
      return L5_2
    end
    L6_2 = L4_2
    L5_2 = L4_2.is_invulnerable
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.add_invulnerable_popup
      L5_2(L6_2)
      L5_2 = false
      return L5_2
    end
    L5_2 = A1_2.unit
    L6_2 = A1_2.def
    L7_2 = "hp"
    L8_2 = L6_2.impact_effect
    if L8_2 then
      L8_2 = {}
      L9_2 = L6_2.impact_effect
      L8_2.def = L9_2
      L8_2.external = true
      L8_2.shader_finish = true
      L9_2 = A1_2.need_effect_reflection
      L8_2.reflection = L9_2
      L10_2 = A2_2
      L9_2 = A2_2.add_effect
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
    L9_2 = A1_2
    L8_2 = A1_2.power
    L10_2 = A3_2
    L11_2 = A2_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    if L7_2 == "hp" then
      L10_2 = L5_2.attribs
      L10_2 = L10_2.HEAL
      if L10_2 then
        goto lbl_57
      end
    end
    L10_2 = 0
    ::lbl_57::
    L11_2 = L10_2 / 100
    L11_2 = 1 + L11_2
    L8_2 = L8_2 * L11_2
    L12_2 = L4_2
    L11_2 = L4_2.take_damage
    L13_2 = {}
    L13_2.amount = L8_2
    L14_2 = Constants
    L14_2 = L14_2.damage_type
    L14_2 = L14_2.phisical
    L13_2.damage_type = L14_2
    L13_2.field = "hp"
    L14_2 = A1_2.unit
    L13_2.source = L14_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 and 0 < L11_2 then
      L12_2 = A1_2.def
      L12_2 = L12_2.script_args
      L12_2 = L12_2[1]
      L8_2 = L11_2 * L12_2
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L14_2 = A1_2.unit
      L14_2 = L14_2.def
      L14_2 = L14_2.skelet
      L14_2 = L0_1[L14_2]
      L13_2 = L13_2[L14_2]
      L12_2.def = L13_2
      L14_2 = L4_2
      L13_2 = L4_2.add_effect
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    else
      L12_2 = false
      return L12_2
    end
    L13_2 = A2_2
    L12_2 = A2_2.take_heal
    L14_2 = L8_2
    L15_2 = L7_2
    L16_2 = L5_2
    L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = true
    return L12_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.unit
  L4_2 = L4_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 or not A2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2._jump_borders
  if not L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_battle_borders
    L4_2 = L4_2(L5_2)
  end
  L3_2._jump_borders = L4_2
  L5_2 = A2_2.position
  L5_2 = L5_2[1]
  L6_2 = L4_2.minX
  L5_2 = L5_2 >= L6_2
  L6_2 = A2_2.position
  L6_2 = L6_2[2]
  L7_2 = L4_2.minY
  L6_2 = L6_2 >= L7_2
  L7_2 = L5_2 or L7_2
  if L5_2 then
    L7_2 = L6_2
  end
  return L7_2
end

function L8_1(A0_2, A1_2)
  A1_2._jump_borders = nil
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L4_2.is_even = nil
  L5_2 = L4_2.direction
  A1_2.init_dir = L5_2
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
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L6_2 = L4_2.is_even
      if not L6_2 then
        L6_2 = {}
        L7_2 = L4_2.position
        L7_2 = L7_2[1]
        L8_2 = L4_2.position
        L8_2 = L8_2[2]
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L4_2.orig_position = L6_2
        L6_2 = {}
        L7_2 = L5_2.position
        L7_2 = L7_2[1]
        L8_2 = L4_2.direction
        L8_2 = L8_2 * 65
        L7_2 = L7_2 + L8_2
        L8_2 = L5_2.position
        L8_2 = L8_2[2]
        L8_2 = L8_2 + 1
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L4_2.position = L6_2
        L7_2 = L4_2
        L6_2 = L4_2.get_battle_borders
        L6_2 = L6_2(L7_2)
        L4_2._jump_borders = L6_2
        L7_2 = L4_2.position
        L7_2 = L7_2[1]
        L8_2 = L6_2.maxX
        if not (L7_2 >= L8_2) then
          L7_2 = L4_2.position
          L7_2 = L7_2[1]
          if not (L7_2 < 1) then
            goto lbl_48
          end
        end
        L7_2 = L4_2.position
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        L9_2 = L4_2.direction
        L9_2 = L9_2 * 100
        L8_2 = L8_2 - L9_2
        L7_2[1] = L8_2
        ::lbl_48::
        L7_2 = L4_2.position
        L7_2 = L7_2[1]
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        L7_2 = L7_2 > L8_2
        if L7_2 then
          L8_2 = L4_2.direction
          if L8_2 == 1 then
            goto lbl_66
          end
        end
        L8_2 = L4_2.direction
        ::lbl_66::
        if L8_2 == -1 and not L7_2 then
          L8_2 = L4_2.direction
          L8_2 = -L8_2
          L4_2.direction = L8_2
        end
        L4_2.is_even = true
    end
    else
      L6_2 = L4_2.orig_position
      if L6_2 then
        L6_2 = {}
        L7_2 = L4_2.orig_position
        L7_2 = L7_2[1]
        L8_2 = L4_2.orig_position
        L8_2 = L8_2[2]
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L4_2.position = L6_2
        L6_2 = A1_2.init_dir
        L4_2.direction = L6_2
        L4_2.is_even = nil
      end
    end
  else
    L5_2 = A1_2.target
    L6_2 = nil
    if L5_2 then
      L6_2 = L5_2.position
    end
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroDemon_pasv2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.check_level
    L7_2 = A2_2
    L8_2 = L4_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = 0
  L3_2 = 1
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2.attribs
    L8_2 = L8_2.INTELLIGENCE
    if L2_2 < L8_2 then
      L8_2 = L7_2.attribs
      L2_2 = L8_2.INTELLIGENCE
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.attack_counter
  L4_2 = L4_2 + 1
  A1_2.attack_counter = L4_2
  L4_2 = {}
  L6_2 = A1_2
  L5_2 = A1_2.select_force_target
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.take_effect_on
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = #L4_2
  if L6_2 > L7_2 then
    L6_2 = #L4_2
  end
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L14_1
    L12_2 = L4_2
    L11_2 = L11_2(L12_2)
    L12_2 = L4_2[L11_2]
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L12_2
    L16_2 = A1_2.unit
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L4_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
  end
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.self_camp
      L5_2 = A1_2.self_camp
      if L4_2 == L5_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroDemon_pasv
        L6_2 = L4_2
        L5_2 = L4_2.take_effect_on
        L7_2 = A1_2
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroDemon_ult
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.HeroDemon_sp1_damage
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.HeroDemon_rare1_sp1_damage
  L18_1(L19_1, L20_1)
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L20_1 = L20_1.HeroDemon_epic_2_sp1_damage
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L5_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.can_cast_with_target
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.can_cast_with_target = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroDemon_atk2
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L1_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.can_cast_with_target
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.can_cast_with_target = L19_1
  L19_1 = hero
  L19_1 = L19_1.on_change_monsters_packs
  if L19_1 then
    L19_1 = hero
    L20_1 = override_method
    L21_1 = hero
    L21_1 = L21_1.on_change_monsters_packs
    L22_1 = L8_1
    L20_1 = L20_1(L21_1, L22_1)
    L19_1.on_change_monsters_packs = L20_1
  end
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDemon_atk3
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L15_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDemon_pasv
if L20_1 then
  L21_1 = hero
  L22_1 = override_method
  L23_1 = hero
  L23_1 = L23_1.handle_unit_die_event
  L24_1 = L16_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.handle_unit_die_event = L22_1
end
