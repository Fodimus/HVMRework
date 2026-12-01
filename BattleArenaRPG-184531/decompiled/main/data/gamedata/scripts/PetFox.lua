local L0_1, L1_1, L2_1, L3_1, L4_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetFox_atk3
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.take_effect_on
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2(L8_2, L9_2, L10_2)
    end
    L7_2 = pairs
    L8_2 = A2_2.buff_list
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.has_negative_controll_effect
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = L5_2.support_skills
        L12_2 = L12_2.PetFox_atk2
        if L12_2 then
          L14_2 = L12_2
          L13_2 = L12_2.take_effect_on
          L15_2 = A2_2
          L16_2 = A3_2
          L13_2(L14_2, L15_2, L16_2)
        end
        break
      end
    end
  end
  return L4_2
end

L1_1 = pet
L1_1 = L1_1.skills
L1_1 = L1_1.PetFox_atk
if L1_1 then
  L2_1 = override_method
  L3_1 = L1_1.take_effect_on
  L4_1 = L0_1
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.take_effect_on = L2_1
end
