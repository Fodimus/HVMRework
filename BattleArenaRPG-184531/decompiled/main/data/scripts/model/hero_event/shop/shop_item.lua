local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.shop.shop_item"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  return L2_2
end

L3_1.get_def = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.available
  if L1_2 == 0 then
    L2_2 = 999
    return L2_2
  else
    L2_2 = A0_2.available
    return L2_2
  end
end

L3_1.get_max_buy_count = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.available
  if L1_2 == 0 then
    L2_2 = false
    return L2_2
  else
    L2_2 = L3_1.baseclass
    L2_2 = L2_2.is_out_of_stock
    L3_2 = A0_2
    return L2_2(L3_2)
  end
end

L3_1.is_out_of_stock = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.buy_price
  if L1_2 == 0 then
    L1_2 = L1_1.hero_event_shop_slots
    L1_2 = L1_2.by_type
    L2_2 = A0_2.slot_type
    L1_2 = L1_2[L2_2]
    L2_2 = L1_2.variants
    L2_2 = L2_2.by_id
    L3_2 = A0_2.variant_id
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L3_2 = L2_2.array_price
      L4_2 = A0_2.buy_count
      L4_2 = L4_2 + 1
      L4_2 = L3_2[L4_2]
      if not L4_2 then
        L4_2 = #L3_2
        L4_2 = L3_2[L4_2]
      end
      return L4_2
    else
      L3_2 = 100000
      return L3_2
    end
  end
  L1_2 = A0_2.buy_price
  return L1_2
end

L3_1.get_price = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_shop
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_currency
  return L2_2(L3_2)
end

L3_1.get_currency = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_type
  L6_2 = L6_2(L7_2)
  L5_2.type = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.get_id
  L6_2 = L6_2(L7_2)
  L5_2.id = L6_2
  L5_2.amount = A1_2
  L3_2(L4_2, L5_2)
  return L2_2
end

L3_1._get_rewards = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A0_2
  L2_2 = A0_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_amount_per_purchase
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_price
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_currency
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_shop
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.get_command_exec_time
  L7_2 = L7_2(L8_2)
  L9_2 = A0_2
  L8_2 = A0_2.need_pass
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = A0_2.root
    L9_2 = L9_2.actions
    L9_2 = L9_2.hero_event
    L10_2 = L9_2
    L9_2 = L9_2.has_pass
    L11_2 = L7_2
    L12_2 = L8_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    if not L9_2 then
      L11_2 = A1_2.throw
      L12_2 = "item cant be buyed"
      L11_2(L12_2)
    end
  end
  L10_2 = L6_2
  L9_2 = L6_2.spend_currency
  L11_2 = L4_2
  L12_2 = L7_2
  L13_2 = A1_2
  L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  if not L9_2 then
    L11_2 = A1_2.throw
    L12_2 = L10_2
    L11_2(L12_2)
  end
  L12_2 = A0_2
  L11_2 = A0_2._get_rewards
  L13_2 = L3_2
  L14_2 = A1_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  if L11_2 then
    L12_2 = ipairs
    L13_2 = L11_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = A1_2
      L17_2 = A1_2.add_item
      L19_2 = L2_2
      L20_2 = L16_2
      L21_2 = {}
      L17_2(L18_2, L19_2, L20_2, L21_2)
    end
  else
    L12_2 = A1_2.throw
    L13_2 = "undefined rewards for type: "
    L15_2 = A0_2
    L14_2 = A0_2.get_reward_type
    L14_2 = L14_2(L15_2)
    L13_2 = L13_2 .. L14_2
    L12_2(L13_2)
  end
  L12_2 = A0_2.buy_count
  L12_2 = L12_2 + 1
  A0_2.buy_count = L12_2
  A1_2.rewards = L11_2
  A1_2.currency = L5_2
  A1_2.spent_currency = L4_2
end

L3_1.buy = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.donate_id
  if L1_2 ~= 0 then
    return L1_2
  end
  L2_2 = nil
  return L2_2
end

L3_1.need_pass = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_shop
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_coins
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_price
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2 >= L4_2
  return L5_2
end

L3_1.can_afford = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L3_1.is_multi_buy = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L3_1.get_discount = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L3_1.get_unlock_level = L4_1
return L3_1
