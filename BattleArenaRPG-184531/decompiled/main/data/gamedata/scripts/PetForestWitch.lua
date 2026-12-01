local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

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

function L1_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L5_2 = A4_2.field
  if L5_2 == "hp" then
    L5_2 = A1_2.caster
    L5_2 = L5_2.support_skills
    L5_2 = L5_2.PetForestWitch_atk2
    if L5_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.base_value
      A2_2 = A2_2 - L6_2
    end
  end
  return A2_2
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.support_skills
  L5_2 = L5_2.PetForestWitch_atk2
  if L5_2 then
    L5_2 = override_method
    L6_2 = L4_2.on_damaged
    L7_2 = L1_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.on_damaged = L5_2
  end
  return L4_2
end

L3_1 = pet
L3_1 = L3_1.skills
L3_1 = L3_1.PetForestWitch_atk
if L3_1 then
  L4_1 = override_method
  L5_1 = L3_1.take_effect_at
  L6_1 = L0_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.take_effect_at = L4_1
  L4_1 = override_method
  L5_1 = L3_1.create_buff
  L6_1 = L2_1
  L4_1 = L4_1(L5_1, L6_1)
  L3_1.create_buff = L4_1
end
