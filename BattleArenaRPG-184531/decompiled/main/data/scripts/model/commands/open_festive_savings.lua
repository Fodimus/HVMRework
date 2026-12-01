local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_festive_savings"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.level = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.festive_event
  L4_2 = L2_2
  L3_2 = L2_2.can_take_savings
  L5_2 = A1_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = A0_2.throw
    L6_2 = "cant take festive savings "
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
  end
  L5_2 = {}
  A0_2.rewards = L5_2
  L5_2 = {}
  A0_2.chests_rewards = L5_2
  L5_2 = {}
  A0_2.chests = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.on_take_savings
  L5_2(L6_2)
  L5_2 = L2_1.festive_event_progress
  L5_2 = L5_2.by_level
  L6_2 = A0_2.args
  L6_2 = L6_2.level
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    return
  end
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L7_2 = L7_2.by_num_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = {}
    L12_2 = L10_2.type
    L11_2.reward_type = L12_2
    L12_2 = L10_2.tag
    L11_2.reward_tag = L12_2
    L12_2 = L10_2.id
    L11_2.reward_id = L12_2
    L12_2 = L10_2.amount
    L11_2.reward_amount = L12_2
    L12_2 = L10_2.variants
    L11_2.reward_variants = L12_2
    L13_2 = L2_2
    L12_2 = L2_2.take_one_trophy_reward
    L14_2 = A1_2
    L15_2 = A0_2
    L16_2 = L11_2
    L17_2 = "festive_chest"
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  end
  L6_2 = ipairs
  L7_2 = A0_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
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

L3_1.execute_impl = L4_1
return L3_1
