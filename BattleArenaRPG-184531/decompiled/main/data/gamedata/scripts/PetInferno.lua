local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L4_2.passive_targets = L5_2
  L5_2 = {}
  L4_2.passive_targets_list = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2.passive_targets_list
  L5_2 = L5_2[1]
  if not L5_2 then
    return
  end
  L5_2 = L4_2.battle
  L5_2 = L5_2.rand
  L7_2 = L5_2
  L6_2 = L5_2.random
  L8_2 = 1
  L9_2 = L4_2.passive_targets_list
  L9_2 = #L9_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2.passive_targets_list
  L7_2 = L7_2[L6_2]
  L8_2 = L4_2.support_skills
  L8_2 = L8_2.PetInferno_atk3
  L10_2 = L8_2
  L9_2 = L8_2.take_effect_at
  L11_2 = L7_2.position
  L9_2(L10_2, L11_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.passive_targets
    L6_2 = L6_2[A2_2]
    if not L6_2 then
      L6_2 = L5_2.passive_targets
      L6_2[A2_2] = true
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L5_2.passive_targets_list
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
    end
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetInferno_atk2
    if L6_2 and A2_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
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
L4_1 = L4_1.PetInferno_atk
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetInferno_atk3
if L5_1 and L4_1 then
  L6_1 = override_method
  L7_1 = L4_1.take_effect_at
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L4_1.take_effect_at = L6_1
  L6_1 = override_method
  L7_1 = L4_1.take_effect_on
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L4_1.take_effect_on = L6_1
  L6_1 = override_method
  L7_1 = L4_1.create_buff
  L8_1 = L3_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.create_buff = L6_1
end
