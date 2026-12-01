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
L4_1 = require
L5_1 = "model.drop_with_arena"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L6_1.type = "string"
L6_1.quest_id = "number"
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_quest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = A0_2.args
  L3_2 = L3_2.type
  if L3_2 == "daily" then
    L3_2 = assert
    L4_2 = A1_2.ds
    L4_2 = L4_2.quests_daily
    L5_2 = A0_2.args
    L5_2 = L5_2.quest_id
    L4_2 = L4_2[L5_2]
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L3_2 = A0_2.args
    L3_2 = L3_2.type
    if L3_2 == "line" then
      L3_2 = assert
      L4_2 = A1_2.ds
      L4_2 = L4_2.quests_lines
      L5_2 = A0_2.args
      L5_2 = L5_2.quest_id
      L4_2 = L4_2[L5_2]
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    else
      L3_2 = A0_2.args
      L3_2 = L3_2.type
      if L3_2 == "start" then
        L3_2 = assert
        L4_2 = A1_2.ds
        L4_2 = L4_2.start_quests
        L5_2 = A0_2.args
        L5_2 = L5_2.quest_id
        L4_2 = L4_2[L5_2]
        L3_2 = L3_2(L4_2)
        L2_2 = L3_2
      else
        L3_2 = A0_2.throw
        L4_2 = "unknown quest type"
        L3_2(L4_2)
      end
    end
  end
  return L2_2
end

L5_1.get_linked_quest = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.quests_daily
  L3_2 = L2_2
  L2_2 = L2_2.get_visible_quests
  L4_2 = A1_2.exec_time
  L5_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.get_state
    L10_2 = A1_2.exec_time
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L3_1.quest_state
    L9_2 = L9_2.taken
    if L8_2 ~= L9_2 then
      L9_2 = L3_1.quest_state
      L9_2 = L9_2.inactive
      if L8_2 ~= L9_2 then
        L9_2 = false
        return L9_2
      end
    end
  end
  L3_2 = true
  return L3_2
end

L5_1.check_last_quest_complete = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_linked_quest
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_state
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.quest_state
  L4_2 = L4_2.complete
  if L3_2 ~= L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "quest must be completed"
    L4_2(L5_2)
  end
  L4_2 = L3_1.quest_state
  L4_2 = L4_2.taken
  L2_2.state = L4_2
  L4_2 = A0_2.args
  L4_2 = L4_2.type
  if L4_2 == "daily" then
    L4_2 = L2_2.def
    L4_2 = L4_2.window
    L4_2 = not L4_2
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.check_last_quest_complete
      L7_2 = A1_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.emmit_quest_event
        L7_2 = "event_daily_quests_completed"
        L5_2(L6_2, L7_2)
      end
    end
  end
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  A0_2.legend_quantums = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.get_rewards
  L6_2 = A1_2
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L3_1.extra_reward_type
    L11_2 = L11_2.legend_soul_stone_rnd
    if L10_2 == L11_2 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L11_2 = L10_2
      L10_2 = L10_2.get_chest_level
      L12_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L4_1
      L12_2 = {}
      L13_2 = A1_2.rand
      L12_2.rand = L13_2
      L12_2.level = L10_2
      L13_2 = A1_2.exec_time
      L12_2.at = L13_2
      L11_2 = L11_2(L12_2)
      L13_2 = L11_2
      L12_2 = L11_2.generate
      L14_2 = A0_2.legend_quantums
      L15_2 = {}
      L16_2 = L3_1.drop_type
      L16_2 = L16_2.legend_soul_stone
      L15_2.drop_type = L16_2
      L16_2 = L9_2.amount
      L15_2.count = L16_2
      L12_2(L13_2, L14_2, L15_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L11_2 = A0_2
      L10_2 = A0_2.add_item
      L12_2 = A1_2
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  L5_2 = ipairs
  L6_2 = A0_2.legend_quantums
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = A0_2.args
  L5_2 = L5_2.type
  if L5_2 == "daily" then
    L6_2 = A0_2
    L5_2 = A0_2.emmit_quest_event
    L7_2 = "event_take_daily_quest"
    L8_2 = {}
    L9_2 = L2_2.def
    L9_2 = L9_2.id
    L8_2.id = L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_linked_quest
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.type
  if L3_2 == "daily" then
    L3_2 = L2_2.def
    L3_2 = L3_2.chest_point
    if L3_2 then
      L3_2 = A1_2.ds
      L3_2 = L3_2.user
      L3_2 = L3_2.chests_daily
      L5_2 = L3_2
      L4_2 = L3_2.fixed_today
      L6_2 = A1_2.exec_time
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L6_2 = L3_2
        L5_2 = L3_2.fix
        L7_2 = A1_2.exec_time
        L5_2(L6_2, L7_2)
      end
    end
  end
end

L5_1.execute_follow = L6_1
return L5_1
