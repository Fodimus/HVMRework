local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroPrince_atk4
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.take_effect_on
    L4_2 = A0_2
    L5_2 = A0_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_counter
  if 1 < L3_2 then
    L4_2 = A1_2.target
    return L4_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    L7_2 = A1_2.target
    A1_2.orig_target = L7_2
    if L5_2 then
      L7_2 = L4_2.direction
      A1_2.init_dir = L7_2
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -60
      L11_2 = 1
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  elseif L6_2 == 2 then
    L7_2 = A1_2.orig_target
    A1_2.target = L7_2
    L7_2 = nil
    L8_2 = A1_2.orig_target
    if L8_2 then
      L8_2 = A1_2.target
      L7_2 = L8_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L7_2 = {}
    L8_2 = L4_2.orig_position
    L8_2 = L8_2[1]
    L9_2 = L4_2.orig_position
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    A1_2.init_dir = nil
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.attack_counter = 0
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.attack_counter = 0
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    A1_2.orig_target = L5_2
    if L5_2 then
      L7_2 = L4_2.direction
      A1_2.init_dir = L7_2
      L7_2 = {}
      L8_2 = L5_2.position
      L8_2 = L8_2[1]
      L9_2 = L4_2.direction
      L9_2 = L9_2 * 90
      L8_2 = L8_2 - L9_2
      L9_2 = L5_2.position
      L9_2 = L9_2[2]
      L9_2 = L9_2 + 1
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L4_2.position = L7_2
      L7_2 = L4_2.position
      L7_2 = L7_2[1]
      if not (799 < L7_2) then
        L7_2 = L4_2.position
        L7_2 = L7_2[1]
      end
      if L7_2 < 1 then
        L7_2 = L4_2.position
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        L9_2 = L4_2.direction
        L9_2 = L9_2 * 90
        L8_2 = L8_2 + L9_2
        L7_2[1] = L8_2
      end
    end
  elseif 1 < L6_2 and L6_2 < 8 then
    L7_2 = A1_2.orig_target
    A1_2.target = L7_2
    L7_2 = A1_2.target
    if L7_2 then
      L7_2 = A0_2
      L8_2 = A1_2
      L9_2 = A1_2.target
      L9_2 = L9_2.position
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  else
    L7_2 = {}
    L8_2 = L4_2.orig_position_atk2
    L8_2 = L8_2[1]
    L9_2 = L4_2.orig_position_atk2
    L9_2 = L9_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    A1_2.init_dir = nil
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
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
  L4_2.orig_position_atk2 = L5_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L2_1
  L3_2 = A1_2.unit
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A1_2.impact_counter = 0
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.attack_counter
  L4_2 = A1_2.unit
  if L3_2 == 1 then
    L5_2 = L4_2.battle
    L5_2 = L5_2.delegate
    if L5_2 and A2_2 then
      L6_2 = A2_2
      L5_2 = A2_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = A2_2.position
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.HeroPrince_sp3_explosion
        L6_2.def = L7_2
        L6_2.origin = L5_2
        L7_2 = L4_2.battle
        L7_2 = L7_2.delegate
        L8_2 = L7_2
        L7_2 = L7_2.add_effect
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
      end
    end
  else
    L5_2 = A1_2.impact_counter
    L5_2 = L5_2 + 1
    A1_2.impact_counter = L5_2
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2(L6_2, L7_2)
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.impact_counter
  if 0 < L2_2 then
    L2_2 = A1_2.unit
    L3_2 = 252
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L5_2 = A1_2.buff_def
    A1_2.buff_def = L4_2
    L6_2 = L2_2.battle
    L7_2 = L6_2
    L6_2 = L6_2.foreach_alive_unit
    L8_2 = L2_2.self_camp
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L11_2 = L9_2
      L10_2 = L9_2.add_buff
      L13_2 = A1_2
      L12_2 = A1_2.create_buff
      L14_2 = L9_2
      L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    L6_2 = 90
    L8_2 = L2_2
    L7_2 = L2_2.set_mp
    L9_2 = A1_2.unit
    L9_2 = L9_2.mp
    L10_2 = A1_2.unit
    L10_2 = L10_2.battle
    L10_2 = L10_2.mp_bonus
    L10_2 = L6_2 * L10_2
    L9_2 = L9_2 + L10_2
    L7_2(L8_2, L9_2)
    A1_2.buff_def = L5_2
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.impact_counter
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L8_2.PHYSICAL_DAMAGE = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.def = L6_2
  return L4_2
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = 6
  return L2_2
end

L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroPrince_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L0_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.start
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.start = L17_1
  L17_1 = override_method
  L18_1 = L16_1.select_target
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.select_target = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L14_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroPrince_atk2
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L8_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_at
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_events_multiplier
  L20_1 = L15_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_events_multiplier = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroPrince_atk3
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = 252
  L19_1(L20_1, L21_1)
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroPrince_sp3_explosion
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.create_buff
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_buff = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
end
