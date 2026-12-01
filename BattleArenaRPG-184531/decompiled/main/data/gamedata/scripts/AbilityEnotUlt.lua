local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.unit
  L7_2 = L7_2.self_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2
    L9_2 = L8_2.take_heal
    L11_2 = L4_2
    L12_2 = "hp"
    L13_2 = A1_2.unit
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

L3_1 = ability
L4_1 = override_method
L5_1 = ability
L5_1 = L5_1.create_buff
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.create_buff = L4_1
L3_1 = ability
L4_1 = override_method
L5_1 = ability
L5_1 = L5_1.take_effect_at
L6_1 = L1_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.take_effect_at = L4_1
