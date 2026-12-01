local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "collect_mine"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L5_1 = {}
L5_1.type = "id"
L5_1.table = "islands_map"
L4_1.place_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L3_2 = A0_2.args
  L3_2 = L3_2.place_id
  L3_2 = L2_2[L3_2]
  L5_2 = L3_2
  L4_2 = L3_2.can_be_collected
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "invalid state"
    L4_2(L5_2)
  end
  L4_2 = 0
  L5_2 = 0
  L7_2 = L3_2
  L6_2 = L3_2.collect
  L8_2 = A1_2.exec_time
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L5_2 = L7_2
  A0_2.rewards = L6_2
  L6_2 = A0_2.rewards
  L6_2 = L6_2[1]
  if L6_2 then
    L6_2 = A0_2.rewards
    L6_2 = L6_2[1]
    L6_2 = L6_2.amount
    L4_2 = L6_2 or L4_2
    if not L6_2 then
      L4_2 = 0
    end
  end
  L6_2 = pairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.emmit_quest_event
    L13_2 = "event_islands_collect_"
    L14_2 = L2_1.reward_type
    L15_2 = L10_2.type
    L14_2 = L14_2[L15_2]
    L13_2 = L13_2 .. L14_2
    L14_2 = {}
    L15_2 = L10_2.amount
    L14_2.count = L15_2
    L11_2(L12_2, L13_2, L14_2)
  end
  if 0 < L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.emmit_quest_event
    L8_2 = "event_island_collect_key"
    L9_2 = {}
    L9_2.count = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = next
  L7_2 = A0_2.rewards
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.drop_rewards
    L8_2 = A1_2
    L9_2 = A0_2.rewards
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = A1_2.ds
    L6_2 = L6_2.islands_history
    L7_2 = L6_2
    L6_2 = L6_2.on_mine_collected
    L8_2 = A1_2.exec_time
    L9_2 = A0_2.rewards
    L6_2(L7_2, L8_2, L9_2)
  end
  L7_2 = L3_2
  L6_2 = L3_2.update_after_collect
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  if L6_2 then
    L7_2 = {}
    L9_2 = L3_2
    L8_2 = L3_2.start
    L10_2 = A1_2.exec_time
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2)
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L7_2[5] = L12_2
    L7_2[6] = L13_2
    L7_2[7] = L14_2
    L7_2[8] = L15_2
    A0_2.mines_active = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.emmit_quest_event
    L9_2 = "event_start_mine"
    L7_2(L8_2, L9_2)
  end
  L8_2 = L3_2
  L7_2 = L3_2.recalc_power
  L7_2(L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.recalc_rate
  L7_2(L8_2)
  L7_2 = L2_2.info
  L7_2 = L7_2.last_action_at
  L8_2 = A1_2.exec_time
  if L7_2 < L8_2 then
    L7_2 = L2_2.info
    L8_2 = A1_2.exec_time
    L7_2.last_action_at = L8_2
  end
  L7_2 = L3_2.level
  A0_2.mine_level = L7_2
end

L3_1.execute_impl = L4_1
return L3_1
