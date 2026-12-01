local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.battle.battle"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.unit_utils"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2.info
  L6_2 = A0_2.info
  L6_2 = L6_2.attacks
  L6_2 = L6_2 + 1
  L5_2.attacks = L6_2
  L5_2 = A0_2.info
  L5_2 = L5_2.damage_taken
  if A1_2 < L5_2 then
    return
  end
  L5_2 = A0_2.info
  L5_2.damage_taken = A1_2
  L5_2 = A0_2.info
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  L5_2.power = L6_2
  L5_2 = A0_2.info
  L5_2.level = A4_2
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.extra_fields
    L10_2 = L10_2[L8_2]
    if not L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.clear
      L10_2(L11_2)
    end
  end
  L5_2 = ipairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = A0_2[L10_2]
    L11_2 = L10_2
    L10_2 = L10_2.write
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

L2_1.update_stat = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2.info
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L4_2.power = L5_2
  L4_2 = A0_2.info
  L4_2.level = A3_2
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L9_2 = A0_2[L9_2]
    L10_2 = L9_2
    L9_2 = L9_2.write
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L2_1.write_defender = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.dump
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.level
  if L2_2 < 1 then
    L3_2 = ipairs
    L4_2 = L1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.level
      if L2_2 < L8_2 then
        L2_2 = L7_2.level
      end
    end
  end
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_1.get_unit_class
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2.get_ideal
    L11_2 = L8_2.id
    L12_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L1_1.get_battle_unit
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    L12_2 = L11_2.gs
    L3_2 = L3_2 + L12_2
  end
  L4_2 = L0_1.sort_hero_list
  L5_2 = L1_2
  L4_2(L5_2)
  L4_2 = {}
  L4_2.level = L2_2
  L5_2 = A0_2.info
  L5_2 = L5_2.power
  L4_2.power = L5_2
  L4_2.max_power = L3_2
  L4_2.heroes = L1_2
  L5_2 = A0_2.info
  L5_2 = L5_2.attacks
  L4_2.attacks = L5_2
  return L4_2
end

L2_1.dump = L3_1
return L2_1
