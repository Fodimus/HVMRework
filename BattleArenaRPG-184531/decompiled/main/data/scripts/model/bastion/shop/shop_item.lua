local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.shop.shop_item"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.items
  L1_2 = L1_2.by_id
  L3_2 = A0_2
  L2_2 = A0_2.get_id
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_def = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L5_1.get_max_buy_count = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.buy_price
  return L1_2
end

L5_1.get_price = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.group
  return L1_2
end

L5_1.get_group = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_shop
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_currency
  return L2_2(L3_2)
end

L5_1.get_currency = L6_1

function L6_1(A0_2, A1_2)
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

L5_1._get_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
    L8_2 = A0_2.root
    L8_2 = L8_2.bastion
    L9_2 = L8_2
    L8_2 = L8_2.has_pass
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = A1_2.throw
      L9_2 = "item cant be buyed"
      L8_2(L9_2)
    end
  end
  L9_2 = L6_2
  L8_2 = L6_2.spend_currency
  L10_2 = L4_2
  L11_2 = L7_2
  L12_2 = A1_2
  L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  if not L8_2 then
    L10_2 = A1_2.throw
    L11_2 = L9_2
    L10_2(L11_2)
  end
  L11_2 = A0_2
  L10_2 = A0_2._get_rewards
  L12_2 = L3_2
  L13_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L11_2 = ipairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = A1_2
      L16_2 = A1_2.add_item
      L18_2 = L2_2
      L19_2 = L15_2
      L20_2 = {}
      L16_2(L17_2, L18_2, L19_2, L20_2)
    end
  else
    L11_2 = A1_2.throw
    L12_2 = "undefined rewards for type: "
    L14_2 = A0_2
    L13_2 = A0_2.get_reward_type
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L11_2(L12_2)
  end
  L11_2 = A0_2.buy_count
  L11_2 = L11_2 + 1
  A0_2.buy_count = L11_2
  A1_2.rewards = L10_2
  A1_2.currency = L5_2
  A1_2.spent_currency = L4_2
end

L5_1.buy = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.variant_id
  return L1_2
end

L5_1.get_variant_id = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_donate
  L1_2 = L1_2 == 1
  return L1_2
end

L5_1.need_pass = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.can_afford = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L5_1.is_multi_buy = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L5_1.get_discount = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L5_1.get_unlock_level = L6_1
return L5_1
