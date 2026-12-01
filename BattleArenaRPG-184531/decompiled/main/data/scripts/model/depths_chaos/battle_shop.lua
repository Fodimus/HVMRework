local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.state
  L3_2 = L3_2.point
  L4_2 = A2_2.key
  if L3_2 == L4_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = L1_1.depths_chaos_battle_shop
  L4_2 = L4_2.by_slot_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2
    L7_2 = L7_2.generate_item
    L9_2 = A1_2
    L10_2 = A2_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2[L6_2]
    L7_2.price_level = 0
  end
  L3_2 = A0_2.state
  L4_2 = A1_2.exec_time
  L3_2.generate_seed = L4_2
  L3_2 = A0_2.state
  L4_2 = A2_2.key
  L3_2.point = L4_2
end

L2_1.generate_items = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.point = 0
end

L2_1.forget_last_point = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.depths_chaos_battle_pricing
  L3_2 = L3_2.by_quality
  L3_2 = L3_2[A2_2]
  L4_2 = L3_2.slot_prices
  L5_2 = A0_2[A1_2]
  L6_2 = L5_2
  L5_2 = L5_2.get_buy_count
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2 + 1
  L6_2 = L4_2.by_id
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.prices
  L7_2 = L6_2[L5_2]
  if not L7_2 then
    L7_2 = #L6_2
    L7_2 = L6_2[L7_2]
  end
  return L7_2
end

L2_1.get_price = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.depths_chaos_battle_shop
  L3_2 = L3_2.by_slot_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = A0_2[L5_2]
    L8_2 = L8_2.item_id
    L6_2(L7_2, L8_2)
  end
  return L1_2
end

L2_1.get_items = L3_1
return L2_1
