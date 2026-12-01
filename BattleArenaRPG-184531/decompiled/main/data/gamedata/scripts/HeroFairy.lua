local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = hero
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroFairy_pasv
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_on
    L7_2 = A2_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.state
  L4_2 = Constants
  L4_2 = L4_2.battle_state
  L4_2 = L4_2.finish
  if L3_2 ~= L4_2 then
    L3_2 = 70
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L6_2 = L2_2
    L5_2 = L2_2.add_buff
    L7_2 = L4_2
    L8_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.def
  L3_2 = A1_2.buff_def
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = L2_2
  L6_2 = {}
  L6_2.buff_id = 70
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.def = L4_2
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[70]
  A1_2.buff_def = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 * 1.5
  A1_2.def = L2_2
  A1_2.buff_def = L3_2
  return L4_2
end

L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroFairy_ult
if L4_1 then
  L6_1 = L4_1
  L5_1 = L4_1.register_additional_buff
  L7_1 = 70
  L5_1(L6_1, L7_1)
  L5_1 = override_method
  L6_1 = L4_1.create_buff
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.create_buff = L5_1
  L5_1 = override_method
  L6_1 = L4_1.calc_gs
  L7_1 = L3_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.calc_gs = L5_1
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
end
