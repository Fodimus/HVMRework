local L0_1, L1_1, L2_1, L3_1, L4_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.unit
  L7_2 = L5_2
  L6_2 = L5_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L7_2 = L5_2.battle
  L7_2 = L7_2.rand
  L8_2 = math
  L8_2 = L8_2.min
  L9_2 = L4_2
  L10_2 = #L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L7_2
    L13_2 = L7_2.random
    L15_2 = 1
    L16_2 = #L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L6_2[L13_2]
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L6_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L5_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    if L15_2 then
      L17_2 = L14_2
      L16_2 = L14_2.take_damage
      L18_2 = {}
      L19_2 = A1_2.def
      L19_2 = L19_2.script_args
      L19_2 = L19_2[2]
      L18_2.amount = L19_2
      L19_2 = Constants
      L19_2 = L19_2.damage_type
      L19_2 = L19_2.holy
      L18_2.damage_type = L19_2
      L18_2.field = "mp"
      L18_2.source = L5_2
      L16_2(L17_2, L18_2)
    end
  end
end

L1_1 = pet
L1_1 = L1_1.skills
L1_1 = L1_1.PetImp_atk
if L1_1 then
  L2_1 = override_method
  L3_1 = L1_1.take_effect_at
  L4_1 = L0_1
  L2_1 = L2_1(L3_1, L4_1)
  L1_1.take_effect_at = L2_1
end
