local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.args
  L2_2 = L2_2.buy_all
  L4_2 = A0_2
  L3_2 = A0_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_amount_per_purchase
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_price
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_multi_buy
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_buy_count
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_max_buy_count
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.assert
    L9_2 = L6_2 < L7_2
    L10_2 = "already bought all items of type "
    L12_2 = A0_2
    L11_2 = A0_2.get_type
    L11_2 = L11_2(L12_2)
    L12_2 = " with id "
    L14_2 = A0_2
    L13_2 = A0_2.get_id
    L13_2 = L13_2(L14_2)
    L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    L8_2(L9_2, L10_2)
    if L2_2 then
      L8_2 = A1_2.assert
      L10_2 = A0_2
      L9_2 = A0_2.get_type
      L9_2 = L9_2(L10_2)
      L10_2 = L0_1.shop_slot_type
      L10_2 = L10_2.chest
      L9_2 = L9_2 ~= L10_2
      L10_2 = "cannot use buy_all for chests"
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.get_remaining_buy_count
      L8_2 = L8_2(L9_2)
      L4_2 = L4_2 * L8_2
    end
    L8_2 = L7_2 or L8_2
    if not L2_2 or not L7_2 then
      L8_2 = L6_2 + 1
    end
    A0_2.buy_count = L8_2
  else
    A0_2.buy_count = 1
  end
  L7_2 = A0_2
  L6_2 = A0_2._get_rewards
  L8_2 = L4_2
  L9_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = A1_2
      L12_2 = A1_2.add_item
      L14_2 = L3_2
      L15_2 = L11_2
      L16_2 = {}
      L12_2(L13_2, L14_2, L15_2, L16_2)
    end
  else
    L7_2 = A1_2.throw
    L8_2 = "undefined rewards for type: "
    L10_2 = A0_2
    L9_2 = A0_2.get_type
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_currency
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.spend_currency
  L10_2 = L7_2
  L11_2 = L5_2
  L12_2 = A1_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  A1_2.rewards = L6_2
  A1_2.currency = L7_2
  A1_2.spent_currency = L5_2
end

L2_1.buy = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  return L1_2(L2_2)
end

L2_1.get_context = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.id
  return L1_2
end

L2_1.get_id = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.type
  return L1_2
end

L2_1.get_type = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.parent
  return L1_2
end

L2_1.get_shop = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.key
  return L1_2
end

L2_1.get_cell_id = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.slot_id
  return L1_2
end

L2_1.get_slot_id = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2._get_progressive_price_accessor
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L2_1.is_multi_buy = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.buy_count
  return L1_2
end

L2_1.get_buy_count = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = math
  L1_2 = L1_2.max
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_max_buy_count
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_buy_count
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  return L1_2(L2_2, L3_2)
end

L2_1.get_remaining_buy_count = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_multi_buy
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2._get_progressive_price_accessor
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    return L3_2
  else
    L1_2 = 1
    return L1_2
  end
end

L2_1.get_max_buy_count = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.count
  return L1_2
end

L2_1.get_amount_per_purchase = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.currency
  return L1_2
end

L2_1.get_currency = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.currency
  L1_2 = L1_2._tostring
  L3_2 = A0_2
  L2_2 = A0_2.get_currency
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  return L1_2
end

L2_1.get_currency_name = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.discount
  if L1_2 ~= 0 then
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2.discount
    L2_2 = 100 - L2_2
    return L1_2(L2_2)
  end
end

L2_1.get_discount = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_shop
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.slots
  L2_2 = L2_2.by_id
  L4_2 = A0_2
  L3_2 = A0_2.get_slot_id
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = error
    L3_2 = "unknown slot:"
    L5_2 = A0_2
    L4_2 = A0_2.get_slot_id
    L4_2 = L4_2(L5_2)
    L5_2 = " for item "
    L7_2 = A0_2
    L6_2 = A0_2.get_cell_id
    L6_2 = L6_2(L7_2)
    L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
    L2_2 = L2_2(L3_2)
  end
  L3_2 = L2_2.unlock_level
  return L3_2
end

L2_1.get_unlock_level = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.is_multi_buy
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2._get_progressive_price_accessor
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2
    L3_2, L4_2 = L3_2(L4_2)
    L2_2 = L4_2 or L2_2
    if not A1_2 or not L4_2 then
      L2_2 = L3_2
    end
  else
    L2_2 = A0_2.buy_price
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_amount_per_purchase
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 * L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_discount
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.floor
  if L3_2 then
    L5_2 = 100 - L3_2
    L5_2 = L5_2 / 100
    if L5_2 then
      goto lbl_31
    end
  end
  L5_2 = 1
  ::lbl_31::
  L5_2 = L2_2 * L5_2
  L5_2 = L5_2 + 0.5
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2
  return L4_2, L5_2
end

L2_1.get_price = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_remaining_buy_count
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 == 0
  return L1_2
end

L2_1.is_out_of_stock = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L5_2 = A0_2
  L4_2 = A0_2.get_currency_name
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  if A1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_price
    L6_2 = true
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      goto lbl_18
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_price
  L4_2 = L4_2(L5_2)
  ::lbl_18::
  L5_2 = L3_2 >= L4_2
  return L5_2
end

L2_1.can_afford = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1._get_progressive_price_accessor = L3_1

function L3_1(A0_2, A1_2, A2_2)
end

L2_1._get_rewards = L3_1
return L2_1
