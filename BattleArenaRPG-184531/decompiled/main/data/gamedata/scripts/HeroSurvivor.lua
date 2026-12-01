local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.take_effect_on
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.skills
    L4_2 = L4_2.HeroSurvivor_pasv2
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.create_buff
      L7_2 = A2_2
      L5_2 = L5_2(L6_2, L7_2)
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = L3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L5_2 = A2_2
    L4_2 = A2_2.remove_negative_buffs
    L4_2(L5_2)
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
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
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
  L7_2 = A1_2.def
  A1_2.origin_def = L7_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.origin_def
    A1_2.def = L2_2
  else
    L2_2 = common
    L2_2 = L2_2.wraptable
    L3_2 = A1_2.origin_def
    L4_2 = {}
    L4_2.gain_mp = 0
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.def = L2_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.orig_target = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.origin_def
  A1_2.def = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroSurvivor_pasv
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_on
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSurvivor_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroSurvivor_ult
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L2_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroSurvivor_atk2
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = L0_1
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.start
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.start = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
  L13_1 = override_method
  L14_1 = L12_1.finish
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.finish = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
  L13_1 = override_method
  L14_1 = L12_1.on_attack_frame
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.on_attack_frame = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroSurvivor_atk3
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroSurvivor_pasv
if L14_1 then
  if L12_1 then
    L15_1 = override_method
    L16_1 = L12_1.take_effect_on
    L17_1 = L9_1
    L15_1 = L15_1(L16_1, L17_1)
    L12_1.take_effect_on = L15_1
  end
  if L13_1 then
    L15_1 = override_method
    L16_1 = L13_1.take_effect_on
    L17_1 = L9_1
    L15_1 = L15_1(L16_1, L17_1)
    L13_1.take_effect_on = L15_1
  end
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSurvivor_pasv2
if L15_1 then
  L16_1 = override_method
  L17_1 = L11_1.power
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L11_1.power = L16_1
end
