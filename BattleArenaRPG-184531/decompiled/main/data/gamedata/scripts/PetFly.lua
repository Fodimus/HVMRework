local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.get_affected_camp
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = A1_2.attack_counter
  if L3_2 == 0 then
    L3_2 = L2_2[1]
    A1_2.target = L3_2
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = #L2_2
  if L3_2 < 1 then
    A1_2.target = nil
    return
  end
  L4_2 = L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A1_2.affected_targets
    L9_2 = L2_2[L7_2]
    L8_2 = L8_2[L9_2]
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L2_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L6_2 = L4_2
  L5_2 = L4_2.random
  L7_2 = 1
  L8_2 = #L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2[L5_2]
  A1_2.target = L6_2
  L6_2 = A1_2.target
  if L6_2 then
    L6_2 = A1_2.affected_targets
    L7_2 = A1_2.target
    L6_2[L7_2] = true
  end
  L6_2 = A1_2.target
  return L6_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = {}
  A1_2.affected_targets = L3_2
  A1_2.attack_counter = 0
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A1_2.affected_targets = L2_2
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = A1_2.buff_def
  L5_2 = A1_2.unit
  L5_2 = L5_2.support_skills
  L5_2 = L5_2.PetFly_atk2
  if L5_2 then
    L6_2 = A1_2.buff_def
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L10_2 = L5_2.def
    L10_2 = L10_2.base_value
    L9_2.MAGIC_RESISTANCE = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    A1_2.buff_def = L7_2
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2 = L7_2
    A1_2.buff_def = L6_2
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
  end
  return L3_2
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetFly_atk
if L4_1 then
  L5_1 = {}
  L4_1.affected_targets = L5_1
  L5_1 = override_method
  L6_1 = L4_1.select_target
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.select_target = L5_1
  L5_1 = override_method
  L6_1 = L4_1.start
  L7_1 = L1_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.start = L5_1
  L5_1 = override_method
  L6_1 = L4_1.finish
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.finish = L5_1
end
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetFly_atk2
if L5_1 then
  L6_1 = override_method
  L7_1 = L4_1.create_buff
  L8_1 = L3_1
  L6_1 = L6_1(L7_1, L8_1)
  L4_1.create_buff = L6_1
end
