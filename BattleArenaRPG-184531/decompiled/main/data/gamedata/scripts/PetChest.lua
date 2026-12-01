local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L7_2 = A2_2
    L6_2 = A2_2.hurt
    L6_2(L7_2)
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetChest_atk2
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  return L4_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = L4_2.support_skills
  L7_2 = L7_2.PetChest_atk3
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L7_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L10_2 = #L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L6_2
    L13_2 = L6_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    L16_2 = L7_2
    L15_2 = L7_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.calc_add_value
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_buff_params
  L6_2 = A1_2.buff_def
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = A1_2.buff_def
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.create
  L7_2 = L5_2
  L8_2 = A2_2
  L9_2 = A1_2.unit
  L10_2 = A2_2.direction
  return L6_2(L7_2, L8_2, L9_2, L10_2)
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetChest_atk
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
end
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetChest_atk3
if L5_1 and L4_1 then
  L6_1 = override_method
  L7_1 = L4_1.take_effect_at
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L4_1.take_effect_at = L6_1
  L6_1 = override_method
  L7_1 = L4_1.create_buff
  L8_1 = L3_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end
