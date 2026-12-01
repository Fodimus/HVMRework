local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 2
  L9_2 = #L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L6_2
    L12_2 = L6_2.random
    L14_2 = 1
    L15_2 = #L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L5_2[L12_2]
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
    L15_2 = A1_2
    L14_2 = A1_2.take_effect_on
    L16_2 = L13_2
    L17_2 = L4_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.thrown_unit
  if L5_2 then
    L5_2 = L4_2.thrown_unit
    L5_2 = L5_2.knock_up_time
    if L5_2 <= 0 then
      L5_2 = L4_2.support_skills
      L5_2 = L5_2.PetSpitfire_atk3
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_at
      L8_2 = L4_2.thrown_unit
      L8_2 = L8_2.position
      L6_2(L7_2, L8_2)
      L4_2.thrown_unit = nil
    end
  end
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
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetSpitfire_atk2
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

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.thrown_unit
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.battle
      L6_2 = L6_2.rand
      L8_2 = L6_2
      L7_2 = L6_2.random
      L9_2 = 1
      L10_2 = 2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L7_2 == 1 then
        L5_2.thrown_unit = A2_2
      end
    else
      L5_2.thrown_unit = A2_2
    end
  end
end

L4_1 = pet
L4_1 = L4_1.skills
L4_1 = L4_1.PetSpitfire_atk
if L4_1 then
  L5_1 = override_method
  L6_1 = L4_1.take_effect_at
  L7_1 = L0_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_at = L5_1
end
L5_1 = pet
L5_1 = L5_1.support_skills
L5_1 = L5_1.PetSpitfire_atk2
L6_1 = pet
L6_1 = L6_1.support_skills
L6_1 = L6_1.PetSpitfire_atk3
if L6_1 then
  L7_1 = override_method
  L8_1 = L4_1.take_effect_on
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L4_1.take_effect_on = L7_1
  L7_1 = override_method
  L8_1 = L4_1.update
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L4_1.update = L7_1
  L7_1 = override_method
  L8_1 = L5_1.take_effect_on
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L5_1.take_effect_on = L7_1
end
