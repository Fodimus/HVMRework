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
  L4_2 = "buy_festive_elements"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.festive_event
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event action not active"
    L4_2(L5_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_gems_price_def
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "not available"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.resources
  L5_2 = L5_2.gems
  L6_2 = L4_2.price
  if L5_2 < L6_2 then
    L6_2 = A0_2.throw
    L7_2 = "need more gems"
    L6_2(L7_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.generate_festive_items_drop
  L8_2 = A1_2.exec_time
  L9_2 = A1_2.rand
  L10_2 = L4_2.reward_amount
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  A0_2.rewards = L6_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.spend_gems
  L8_2 = L4_2.price
  L9_2 = A0_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L4_2.price
  A0_2.spent_currency = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.on_gems_buy
  L8_2 = A1_2
  L9_2 = A1_2.exec_time
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
