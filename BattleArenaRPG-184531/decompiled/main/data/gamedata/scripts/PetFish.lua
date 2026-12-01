local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A1_2
    L11_2 = A1_2.take_effect_on
    L13_2 = L10_2
    L14_2 = L4_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L6_2 = L4_2.support_skills
  L6_2 = L6_2.PetFish_atk3
  if L6_2 then
    L7_2 = table
    L7_2 = L7_2.sort
    L8_2 = L5_2
    
    function L9_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3.hp
      L3_3 = A0_3.attribs
      L3_3 = L3_3.HP
      L2_3 = L2_3 / L3_3
      L3_3 = A1_3.hp
      L4_3 = A1_3.attribs
      L4_3 = L4_3.HP
      L3_3 = L3_3 / L4_3
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L6_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L9_2 = #L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = 1
    L9_2 = L7_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = L5_2[L11_2]
      L14_2 = L6_2
      L13_2 = L6_2.take_effect_on
      L15_2 = L12_2
      L16_2 = A3_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L6_2 = L5_2.support_skills
    L6_2 = L6_2.PetFish_atk2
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

L2_1 = pet
L2_1 = L2_1.skills
L2_1 = L2_1.PetFish_atk
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.take_effect_at
  L5_1 = L0_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_at = L3_1
  L3_1 = override_method
  L4_1 = L2_1.take_effect_on
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_on = L3_1
end
