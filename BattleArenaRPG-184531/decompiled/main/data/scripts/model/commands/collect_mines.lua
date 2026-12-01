local L0_1, L1_1, L2_1, L3_1, L4_1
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
  L4_2 = "collect_mines"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1
L4_1 = {}
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.can_be_collected
    L10_2 = A1_2.exec_time
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = 0
      L9_2 = 0
      L11_2 = L7_2
      L10_2 = L7_2.collect
      L12_2 = A1_2.exec_time
      L10_2, L11_2 = L10_2(L11_2, L12_2)
      L12_2 = L10_2[1]
      if L12_2 then
        L12_2 = L10_2[1]
        L12_2 = L12_2.amount
        L8_2 = L12_2 or L8_2
        if not L12_2 then
          L8_2 = 0
        end
      end
      L12_2 = L0_1.extend_list
      L13_2 = A0_2.rewards
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
      L12_2 = pairs
      L13_2 = L10_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L18_2 = A0_2
        L17_2 = A0_2.emmit_quest_event
        L19_2 = "event_islands_collect_"
        L20_2 = L2_1.reward_type
        L21_2 = L16_2.type
        L20_2 = L20_2[L21_2]
        L19_2 = L19_2 .. L20_2
        L20_2 = {}
        L21_2 = L16_2.amount
        L20_2.count = L21_2
        L17_2(L18_2, L19_2, L20_2)
      end
      if 0 < L11_2 then
        L13_2 = A0_2
        L12_2 = A0_2.emmit_quest_event
        L14_2 = "event_island_collect_key"
        L15_2 = {}
        L15_2.count = L11_2
        L12_2(L13_2, L14_2, L15_2)
      end
      L13_2 = L7_2
      L12_2 = L7_2.update_after_collect
      L14_2 = L8_2
      L15_2 = L11_2
      L16_2 = A1_2.exec_time
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      if L12_2 then
        L13_2 = A0_2.mines_active
        if not L13_2 then
          L13_2 = {}
          L15_2 = L7_2
          L14_2 = L7_2.start
          L16_2 = A1_2.exec_time
          L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L14_2(L15_2, L16_2)
          L13_2[1] = L14_2
          L13_2[2] = L15_2
          L13_2[3] = L16_2
          L13_2[4] = L17_2
          L13_2[5] = L18_2
          L13_2[6] = L19_2
          L13_2[7] = L20_2
          L13_2[8] = L21_2
          A0_2.mines_active = L13_2
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = A0_2.mines_active
          L16_2 = L7_2
          L15_2 = L7_2.start
          L17_2 = A1_2.exec_time
          L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L15_2(L16_2, L17_2)
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        end
      end
      L14_2 = L7_2
      L13_2 = L7_2.recalc_power
      L13_2(L14_2)
      L14_2 = L7_2
      L13_2 = L7_2.recalc_rate
      L13_2(L14_2)
    end
  end
  L3_2 = next
  L4_2 = A0_2.rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.drop_rewards
    L5_2 = A1_2
    L6_2 = A0_2.rewards
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.ds
    L3_2 = L3_2.islands_history
    L4_2 = L3_2
    L3_2 = L3_2.on_mine_collected
    L5_2 = A1_2.exec_time
    L6_2 = A0_2.rewards
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = L2_2.info
  L3_2 = L3_2.last_action_at
  L4_2 = A1_2.exec_time
  if L3_2 < L4_2 then
    L3_2 = L2_2.info
    L4_2 = A1_2.exec_time
    L3_2.last_action_at = L4_2
  end
  L3_2 = A0_2.mines_active
  if L3_2 then
    L3_2 = next
    L4_2 = A0_2.mines_active
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.emmit_quest_event
      L5_2 = "event_start_mine"
      L3_2(L4_2, L5_2)
    end
  end
end

L3_1.execute_impl = L4_1
return L3_1
