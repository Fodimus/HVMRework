local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.unit_utils"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.get_relics_chain
      L7_2, L8_2 = L7_2(L8_2)
      L9_2 = ipairs
      L10_2 = L7_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L0_1.relics
        L14_2 = L14_2.by_id
        L15_2 = L13_2.id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.skill_id
          L16_2 = A1_2.skill_id
          if L15_2 == L16_2 then
            L15_2 = true
            return L15_2
          end
        end
      end
    end
  end
  L2_2 = false
  return L2_2
end

L2_1.used_same_relic = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_unlocked
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L10_2 = L6_2
      L9_2 = L6_2.dump
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L2_2 = L1_1.get_sorted_heroes_power
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 0
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = #L2_2
  L6_2 = 15
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_2[L8_2]
    L9_2 = L9_2.power
    L3_2 = L3_2 + L9_2
  end
  return L3_2
end

L2_1.get_top15_power = L3_1
return L2_1
