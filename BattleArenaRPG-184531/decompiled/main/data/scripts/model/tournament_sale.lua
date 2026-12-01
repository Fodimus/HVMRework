local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.tournament"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.get_tournament_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "[tournament] not active at: "
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
    L3_2 = L2_1.get_last_season_id
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = L0_1.tournament_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.sale_def
  if L4_2 then
    L5_2 = L4_2.slots
    L5_2 = L5_2.by_num_sorted
    if L5_2 then
      goto lbl_31
    end
  end
  L5_2 = {}
  ::lbl_31::
  return L5_2
end

L3_1.get_sale_items = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.price_add
  if L2_2 then
    L2_2 = A1_2.price_max_add
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.get_sale_purchases
      L2_2 = L2_2(L3_2)
      L3_2 = A1_2.num
      L3_2 = L2_2[L3_2]
      if L3_2 then
        L4_2 = math
        L4_2 = L4_2.min
        L5_2 = L3_2
        L6_2 = A1_2.price_max_add
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = A1_2.base_price
        L6_2 = A1_2.price_add
        L6_2 = L6_2 * L4_2
        L5_2 = L5_2 + L6_2
        return L5_2
      end
    end
  end
  L2_2 = A1_2.base_price
  return L2_2
end

L3_1.get_item_price = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = type
  L3_2 = A0_2.info
  L3_2 = L3_2.purchases
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = A0_2.info
    L2_2 = L2_2.purchases
    if L2_2 == 0 then
      return L1_2
    end
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.info
  L4_2 = L4_2.purchases
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "^([%d_]+):([%d_]+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L1_2[L8_2] = L9_2
  end
  return L1_2
end

L3_1.get_sale_purchases = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = type
  L3_2 = A0_2.info
  L3_2 = L3_2.purchases
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    L2_2 = A0_2.info
    L2_2 = L2_2.purchases
    if L2_2 == 0 then
      L2_2 = A0_2.info
      L3_2 = A1_2
      L4_2 = ":"
      L5_2 = 1
      L3_2 = L3_2 .. L4_2 .. L5_2
      L2_2.purchases = L3_2
      return
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_sale_purchases
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  if L3_2 then
    L3_2 = L2_2[A1_2]
    L3_2 = L3_2 + 1
    L2_2[A1_2] = L3_2
  else
    L2_2[A1_2] = 1
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = L7_2
    L12_2 = ":"
    L13_2 = L8_2
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = string
    L2_3 = L2_3.match
    L3_3 = A0_3
    L4_3 = "^([%d_]+):([%d_]+)"
    L2_3, L3_3 = L2_3(L3_3, L4_3)
    L4_3 = string
    L4_3 = L4_3.match
    L5_3 = A1_3
    L6_3 = "^([%d_]+):([%d_]+)"
    L4_3, L5_3 = L4_3(L5_3, L6_3)
    L6_3 = tonumber
    L7_3 = L2_3
    L6_3 = L6_3(L7_3)
    L7_3 = tonumber
    L8_3 = L4_3
    L7_3 = L7_3(L8_3)
    L8_3 = L6_3 < L7_3
    return L8_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.info
  L5_2 = table
  L5_2 = L5_2.concat
  L6_2 = L3_2
  L7_2 = ";"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.purchases = L5_2
end

L3_1.add_sale_purchases = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.purchases = 0
end

L3_1.clear = L4_1
return L3_1
