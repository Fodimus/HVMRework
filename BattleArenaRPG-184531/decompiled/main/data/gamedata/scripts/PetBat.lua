local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = 3

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = #L3_2
  if L4_2 < 1 then
    return
  end
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = L2_2.battle
    L5_2 = L5_2.rand
    L6_2 = 1
    L7_2 = L0_1
    L8_2 = 1
    for L9_2 = L6_2, L7_2, L8_2 do
      L11_2 = L5_2
      L10_2 = L5_2.random
      L12_2 = 1
      L13_2 = #L3_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L3_2[L10_2]
      A1_2.target = L11_2
      L11_2 = A0_2
      L12_2 = A1_2
      L11_2(L12_2)
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  else
    L5_2 = ipairs
    L6_2 = L3_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      A1_2.target = L9_2
      L10_2 = A0_2
      L11_2 = A1_2
      L10_2(L11_2)
    end
    L5_2 = L0_1
    L5_2 = L5_2 - L4_2
    L6_2 = L2_2.battle
    L6_2 = L6_2.rand
    L7_2 = 1
    L8_2 = L5_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L11_2 = L6_2.random
      L13_2 = 1
      L14_2 = #L3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L11_2]
      A1_2.target = L12_2
      L12_2 = A0_2
      L13_2 = A1_2
      L12_2(L13_2)
    end
  end
end

L2_1 = pet
L2_1 = L2_1.skills
L2_1 = L2_1.PetBat_atk
if L2_1 then
  L3_1 = override_method
  L4_1 = L2_1.do_attack
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.do_attack = L3_1
end
