local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.chest_drop"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ds
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league_level
  L3_2 = A0_2.exec_time
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  L3_2 = L2_2 or L3_2
  if not L2_2 then
    L3_2 = 1
  end
  return L3_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.type
  L2_2 = ipairs
  L3_2 = L2_1.chest_shops_progressive_prices
  L3_2 = L3_2.by_chest_type_name
  L3_2 = L3_2[L1_2]
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_currency
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.currency
    if L7_2 == L8_2 then
      return L6_2
    end
  end
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.purchases
  L1_2 = L1_2.by_count_sorted
  L2_2 = #L1_2
  L3_2 = math
  L3_2 = L3_2.min
  L5_2 = A0_2
  L4_2 = A0_2.get_buy_count
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 + 1
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_context
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2[L3_2]
  L6_2 = L6_2.level_price
  L7_2 = L1_1.at_index_or_last
  L8_2 = L6_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2
  L9_2 = nil
  L10_2 = L2_2
  return L8_2, L9_2, L10_2
end

L6_1 = L1_1.class
L7_1 = require
L8_1 = "model.shop.shop_item"
L7_1, L8_1 = L7_1(L8_1)
L6_1 = L6_1(L7_1, L8_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.chest_types
  L1_2 = L1_2.by_id
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = error
    L2_2 = "unknown chest in shop "
    L4_2 = A0_2
    L3_2 = A0_2.get_id
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 .. L3_2
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L6_1.get_def = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L5_1
    return L1_2
  end
end

L6_1._get_progressive_price_accessor = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_def
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.type
  L4_2.type = L5_2
  L5_2 = L3_1
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.level = L5_2
  L5_2 = "shop_"
  L7_2 = A0_2
  L6_2 = A0_2.get_shop
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.get_category
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L4_2.mechanics = L5_2
  A2_2.chest = L4_2
  L4_2 = L0_1.generate
  L5_2 = L3_2
  L6_2 = A2_2.chest
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

L6_1._get_rewards = L7_1
return L6_1
