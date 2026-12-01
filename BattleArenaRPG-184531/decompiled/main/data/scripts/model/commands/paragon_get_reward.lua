local L0_1, L1_1, L2_1, L3_1, L4_1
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
L4_1 = {}
L4_1.type = "string"
L3_1.type = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "paragon_get_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.args
  L2_2 = L2_2.type
  L3_2 = A1_2.ds
  L3_2 = L3_2.paragon
  L5_2 = L3_2
  L4_2 = L3_2.is_started
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "event not active"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = "take_reward_"
  L5_2 = L2_2
  L4_2 = L4_2 .. L5_2
  L4_2 = A0_2[L4_2]
  L5_2 = A0_2
  L6_2 = A1_2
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
end

L2_1.execute_impl = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.have_free_reward
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "reward not ready"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.on_take_free_reward
  L5_2 = A0_2
  L6_2 = A1_2.exec_time
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.emmit_quest_event
  L5_2 = "paragon_take_free_reward"
  L6_2 = {}
  L6_2.count = 1
  L3_2(L4_2, L5_2, L6_2)
end

L2_1.take_reward_free = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.paragon
  L4_2 = L2_2
  L3_2 = L2_2.have_road_reward
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "reward not ready"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.on_take_road_reward
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.emmit_quest_event
  L5_2 = "paragon_take_scene_reward"
  L6_2 = {}
  L6_2.count = 1
  L3_2(L4_2, L5_2, L6_2)
end

L2_1.take_reward_road = L3_1
return L2_1
