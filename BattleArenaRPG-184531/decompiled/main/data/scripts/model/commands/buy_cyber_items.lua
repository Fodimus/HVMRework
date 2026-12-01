local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "buy_cyber_items"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.is_action_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "cyber action not active"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_gems_price_def
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "not available"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  L5_2 = L3_2.price
  if L4_2 < L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "need more gems"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.generate_chip_drop
  L7_2 = A1_2.exec_time
  L8_2 = A1_2.rand
  L9_2 = L3_2.reward_amount
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.rewards = L5_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_gems
  L7_2 = L3_2.price
  L8_2 = A0_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L3_2.price
  A0_2.spent_currency = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.on_gems_buy
  L7_2 = A1_2
  L8_2 = A1_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = ipairs
  L6_2 = A0_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
