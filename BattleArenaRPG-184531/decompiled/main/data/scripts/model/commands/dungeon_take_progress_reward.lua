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
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.reward = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "dungeon_take_progress_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.can_take_progress_reward
  L5_2 = A0_2.args
  L5_2 = L5_2.reward
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "cat not take reward"
    L3_2(L4_2)
  end
  L3_2 = L2_1.dungeon_special_rewards
  L3_2 = L3_2.by_level
  L4_2 = A0_2.args
  L4_2 = L4_2.reward
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "unknown reward for level"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  A0_2.chest_rewards = L4_2
  L4_2 = {}
  A0_2.chests = L4_2
  L4_2 = ipairs
  L5_2 = L3_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L2_2
    L9_2 = L2_2.take_progress_reward
    L11_2 = A0_2
    L12_2 = A1_2
    L13_2 = L8_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L5_2 = L2_2
  L4_2 = L2_2.set_progress_reward
  L6_2 = A0_2.args
  L6_2 = L6_2.reward
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = A0_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L4_2 = ipairs
  L5_2 = A0_2.chest_rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
