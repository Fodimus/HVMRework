local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = 3

function L1_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L6_2 = L6_2.rand
  L7_2 = {}
  L8_2 = common
  L8_2 = L8_2.copy_list
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = L0_1
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L5_2[1]
    if not L13_2 then
      L13_2 = common
      L13_2 = L13_2.copy_list
      L14_2 = L8_2
      L13_2 = L13_2(L14_2)
      L5_2 = L13_2
    end
    L14_2 = L6_2
    L13_2 = L6_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L7_2
    L16_2 = L5_2[L13_2]
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = ipairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A1_2
    L14_2 = A1_2.take_effect_on
    L16_2 = L13_2
    L17_2 = L4_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

L2_1 = pet
L2_1 = L2_1.skills
L2_1 = L2_1.PetBear_atk
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.take_effect_at
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_at = L3_1
end
