local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.getEquipLevelExp
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L2_2
  L4_2 = L1_2[L2_2]
  return L3_2, L4_2
end

L2_1.getEquipMaxLevel = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.items
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    L2_2 = {}
    L3_2 = 0
    return L2_2, L3_2
  end
  L2_2 = L1_2.quality
  L3_2 = L1_1.enchant_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L3_2.max_level
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = 1
  ::lbl_19::
  L5_2 = {}
  if nil == L3_2 then
    L6_2 = L5_2
    L7_2 = 0
    return L6_2, L7_2
  end
  L6_2 = 1
  L7_2 = L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L5_2
    L12_2 = "price"
    L13_2 = L9_2
    L12_2 = L12_2 .. L13_2
    L12_2 = L3_2[L12_2]
    L10_2(L11_2, L12_2)
  end
  L6_2 = L5_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L2_1.getEquipLevelExp = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2
  L2_2 = A1_2.get_equip_id
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = assert
  L4_2 = L1_1.items
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = "unknown item id: "
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.quality
  L6_2 = A1_2
  L5_2 = A1_2.get_equip_level
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.enchant_levels
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  L7_2 = 0
  L8_2 = 1
  L9_2 = L5_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = "return"
    L13_2 = L11_2
    L12_2 = L12_2 .. L13_2
    L12_2 = L6_2[L12_2]
    L7_2 = L7_2 + L12_2
  end
  return L7_2
end

L2_1.getEquipLevelExpToReturn = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.getEquipLevelExp
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = 1
  L4_2 = #L1_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L1_2[L6_2]
    L2_2 = L2_2 + L7_2
  end
  return L2_2
end

L2_1.getTotalExp = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if A0_2 == 0 then
    L1_2 = 0
    return L1_2
  end
  L1_2 = L1_1.items
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L1_2.quality
  L3_2 = L1_1.enchant_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.price
  return L4_2
end

L2_1.getEnchantCost = L3_1
return L2_1
