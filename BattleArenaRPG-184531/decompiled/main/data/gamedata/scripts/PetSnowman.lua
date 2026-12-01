local L0_1, L1_1, L2_1, L3_1, L4_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A1_2
  L4_2 = A1_2.base_take_effect_on
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A2_2.def
    L5_2 = L5_2.role
    L6_2 = Constants
    L6_2 = L6_2.unit_role
    L6_2 = L6_2.doctor
    if L5_2 == L6_2 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.support_skills
      L5_2 = L5_2.PetSnowman_atk2
      if L5_2 then
        L7_2 = L5_2
        L6_2 = L5_2.take_effect_on
        L8_2 = A2_2
        L9_2 = A3_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
  L5_2 = A1_2.unit
  L5_2 = L5_2.support_skills
  L5_2 = L5_2.PetSnowman_atk3
  L7_2 = A2_2
  L6_2 = A2_2.is_alive
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_invulnerable
    L6_2 = L6_2(L7_2)
    if not L6_2 and L5_2 then
      L6_2 = ipairs
      L7_2 = A2_2.buff_list
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = L10_2.def
        L11_2 = L11_2.shield_type
        if L11_2 then
          L12_2 = L10_2.shield
          L11_2 = L12_2 or L11_2
          if L12_2 then
            L12_2 = L10_2.shield
            L11_2 = 0 < L12_2
          end
        end
        if L11_2 then
          L12_2 = L10_2.def
          L12_2 = L12_2.shield_with_charges
          L11_2 = not L12_2
        end
        if L11_2 then
          L13_2 = L5_2
          L12_2 = L5_2.take_effect_on
          L14_2 = A2_2
          L15_2 = A3_2
          L12_2(L13_2, L14_2, L15_2)
          break
        end
      end
    end
  end
  return L4_2
end

L1_1 = pet
L1_1 = L1_1.skills
L1_1 = L1_1.PetSnowman_atk
if L1_1 then
  L2_1 = override_method
  L3_1 = L1_1.take_effect_on
  L4_1 = L0_1
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.take_effect_on = L2_1
end
