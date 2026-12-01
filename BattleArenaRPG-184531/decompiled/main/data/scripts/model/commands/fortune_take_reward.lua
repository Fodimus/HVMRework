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
  L4_2 = "fortune_take_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "fortune_action"
  L5_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "fortune_action not active"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.fortune
  L4_2 = {}
  A0_2.rewards = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.have_reward
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.take_reward
    L6_2 = A1_2
    L7_2 = A0_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A0_2.fortune_chest
  if L4_2 then
    L4_2 = A0_2.add_stat_resources
    L5_2 = A0_2.fortune_chest
    L5_2 = #L5_2
    L4_2.fortune_chest = L5_2
    L4_2 = A1_2.ds
    L4_2 = L4_2.actions
    L4_2 = L4_2.fortune_action
    L5_2 = L4_2
    L4_2 = L4_2.get_my_league
    L4_2 = L4_2(L5_2)
    A0_2.league = L4_2
    L4_2 = A1_2.ds
    L4_2 = L4_2.actions
    L4_2 = L4_2.fortune_action
    L4_2 = L4_2.season_id
    A0_2.season_id = L4_2
  end
  L4_2 = ipairs
  L5_2 = A0_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_item
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = {}
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
