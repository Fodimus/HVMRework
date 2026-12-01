local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 and not (A1_2 < 1) then
    L4_2 = L0_1.elemental_stones
    L4_2 = #L4_2
    if not (A1_2 > L4_2) then
      goto lbl_14
    end
  end
  L4_2 = L3_1.get_all_stones
  L5_2 = A2_2
  do return L4_2(L5_2) end
  goto lbl_25
  ::lbl_14::
  L4_2 = {}
  L5_2 = {}
  L6_2 = L0_1.reward_type
  L7_2 = "elemental_stone_"
  L8_2 = A1_2
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.type = L6_2
  L5_2.amount = A2_2
  L4_2[1] = L5_2
  do return L4_2 end
  ::lbl_25::
end

L3_1.generate_elemental_stone = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = L0_1.elemental_stones
  L2_2 = #L2_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2 / L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = 0
  L5_2 = 1
  L6_2 = L2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2
    L4_2 = L4_2 + L9_2
    if A0_2 < L4_2 then
      L10_2 = A0_2 - L4_2
      L9_2 = L9_2 - L10_2
    end
    if 0 < L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = {}
      L13_2 = L0_1.reward_type
      L14_2 = "elemental_stone_"
      L15_2 = L8_2
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L12_2.type = L13_2
      L12_2.amount = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L1_2
end

L3_1.get_all_stones = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_elemental_stone_stat
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.amount
    L3_3 = A1_3.amount
    if L2_3 == L3_3 then
      L2_3 = A0_3.quality
      L3_3 = A1_3.quality
      L2_3 = L2_3 < L3_3
      return L2_3
    else
      L2_3 = A0_3.amount
      L3_3 = A1_3.amount
      L2_3 = L2_3 < L3_3
      return L2_3
    end
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L3_2[1]
  L6_2 = L6_2.amount
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.amount
    if L12_2 == L6_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L8_2 = A2_2
  L7_2 = A2_2.random_element
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.quality
  L4_2[L8_2] = A1_2
  L8_2 = A0_2.user
  L9_2 = L8_2
  L8_2 = L8_2.update_elemental_stone_stat
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = L0_1.reward_type
  L10_2 = "elemental_stone_"
  L11_2 = L7_2.quality
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L8_2.type = L9_2
  L8_2.amount = A1_2
  return L8_2
end

L3_1.get_rnd_stone = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = 1
  end
  L8_2 = L0_1.item_category_types
  L8_2 = L8_2.titan_fragment
  L9_2 = L1_1.titans_items
  L9_2 = L9_2.by_category_sorted
  L9_2 = L9_2[L8_2]
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.quality
    if L15_2 == L7_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L6_2
      L17_2 = L14_2.id
      L15_2(L16_2, L17_2)
    end
  end
  L10_2 = A4_2
  if not L10_2 then
    L11_2 = A0_2.ds
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.get_rnd_titan_fragment_seed
    L13_2 = A0_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2 = L11_2
    L11_2 = A0_2.ds
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.update_rnd_titan_fragment_seed
    L13_2 = A0_2
    L11_2(L12_2, L13_2)
  end
  L11_2 = L2_1
  L12_2 = L10_2
  L11_2 = L11_2(L12_2)
  L12_2 = math
  L12_2 = L12_2.min
  L13_2 = A3_2 or L13_2
  if not A3_2 then
    L13_2 = 4
  end
  L14_2 = #L6_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = 0
  L14_2 = math
  L14_2 = L14_2.ceil
  L15_2 = A2_2 / L12_2
  L14_2 = L14_2(L15_2)
  L15_2 = 1
  L16_2 = L12_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L20_2 = L11_2
    L19_2 = L11_2.random
    L21_2 = 1
    L22_2 = #L6_2
    L19_2 = L19_2(L20_2, L21_2, L22_2)
    L20_2 = L14_2
    L13_2 = L13_2 + L20_2
    if A2_2 < L13_2 then
      L21_2 = L13_2 - A2_2
      L20_2 = L20_2 - L21_2
    end
    if L20_2 <= 0 then
      break
    end
    L21_2 = table
    L21_2 = L21_2.insert
    L22_2 = L5_2
    L23_2 = {}
    L24_2 = L0_1.reward_type
    L24_2 = L24_2.titan_item
    L23_2.type = L24_2
    L24_2 = L6_2[L19_2]
    L23_2.id = L24_2
    L23_2.amount = L20_2
    L21_2(L22_2, L23_2)
    L21_2 = table
    L21_2 = L21_2.remove
    L22_2 = L6_2
    L23_2 = L19_2
    L21_2(L22_2, L23_2)
  end
  L15_2 = table
  L15_2 = L15_2.sort
  L16_2 = L5_2
  
  function L17_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L15_2(L16_2, L17_2)
  return L5_2
end

L3_1.get_rnd_fragments = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L2_2[L8_2] = L6_2
  end
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = L2_2[L8_2]
    if L8_2 then
      L8_2 = L7_2.id
      L8_2 = L2_2[L8_2]
      L8_2 = A0_2[L8_2]
      L9_2 = L8_2.amount
      L10_2 = L7_2.amount
      L9_2 = L9_2 + L10_2
      L8_2.amount = L9_2
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = L7_2.id
      L9_2 = #A0_2
      L2_2[L8_2] = L9_2
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.drop_titan_fragment_rnd
  if not L2_2 then
    L2_2 = {}
    A0_2.drop_titan_fragment_rnd = L2_2
  end
  L2_2 = L4_1
  L3_2 = A0_2.drop_titan_fragment_rnd
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.register_rnd_fragments = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 or L2_2
  if not A0_2 then
    L2_2 = 1
  end
  L3_2 = L0_1.titans_skin_currency
  L3_2 = #L3_2
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L0_1.titans_skin_currency
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = {}
    L11_2.amount = L1_2
    L12_2 = L0_1.reward_type
    L12_2 = L12_2[L8_2]
    L11_2.type = L12_2
    L9_2(L10_2, L11_2)
    L2_2 = L2_2 + L1_2
  end
  if A0_2 > L2_2 then
    L4_2 = L3_2[1]
    if L4_2 then
      L4_2 = L3_2[1]
      L5_2 = L3_2[1]
      L5_2 = L5_2.amount
      L6_2 = A0_2 - L2_2
      L5_2 = L5_2 + L6_2
      L4_2.amount = L5_2
    end
  end
  return L3_2
end

L3_1.get_rnd_skin_coins = L5_1
return L3_1
