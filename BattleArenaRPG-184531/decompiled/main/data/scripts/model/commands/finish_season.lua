local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L2_1 = require
L3_1 = "model.commands.base"
L2_1, L3_1 = L2_1(L3_1)
L1_1 = L1_1(L2_1, L3_1)
L2_1 = {}
L1_1.arguments_def = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "finish_season"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = {}
  A0_2.chests_rewards = L2_2
  L2_2 = {}
  A0_2.bank_rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.season_battle
  L2_2 = L2_2.bank
  L3_2 = L2_2
  L2_2 = L2_2.collect_rewards
  L4_2 = A0_2.bank_rewards
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.season_rewards
  L3_2 = L2_2
  L2_2 = L2_2.collect_rewards
  L4_2 = A1_2
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.season_battle_safe
  L3_2 = L2_2
  L2_2 = L2_2.collect_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = {}
    A0_2.safe_rewards = L3_2
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.safe_rewards
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = ipairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.rewards
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.finish_season
  L5_2 = A1_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = A0_2.throw
    L6_2 = "failed finish season"
    L7_2 = {}
    L7_2.reason = L4_2
    L5_2(L6_2, L7_2)
  end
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
  L5_2 = ipairs
  L6_2 = A0_2.chests_rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L5_2 = ipairs
  L6_2 = A0_2.bank_rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L1_1.execute_impl = L2_1
return L1_1
