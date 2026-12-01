local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_tree_days_offer_rewards"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.offer_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.tree_days_offer
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "tree_days pack not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.tree_days_packs
  L4_2 = A0_2.args
  L4_2 = L4_2.offer_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_solded
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "tree_days pack not purchased"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  A0_2.days_taken = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.have_rewards
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = ipairs
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.take_pack_day_reward
    L13_2 = A1_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.tree_days_packs
  L4_2 = A0_2.args
  L4_2 = L4_2.offer_id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_taken
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "tree_days pack is taken"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.day_available
  L6_2 = A2_2
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "tree_days pack is not available for today"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.on_take_reward
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_days_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 or L5_2
  if not L4_2 then
    L5_2 = {}
  end
  L5_2 = L5_2[A2_2]
  L6_2 = ipairs
  L7_2 = L5_2 or L7_2
  if not L5_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L3_2
    L11_2 = L3_2.do_take_reward
    L13_2 = A1_2
    L14_2 = A0_2
    L15_2 = L10_2
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A0_2.days_taken
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

L4_1.take_pack_day_reward = L5_1
return L4_1
