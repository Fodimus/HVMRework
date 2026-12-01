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
L5_1 = {}
L6_1 = {}
L6_1.type = "string"
L5_1.type = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.reward_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titans_arena_take_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = {}
  A0_2.chests_rewards = L2_2
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = A0_2.args
  L2_2 = L2_2.type
  L3_2 = "take_"
  L4_2 = L2_2
  L5_2 = "_reward"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L3_2 = A0_2[L3_2]
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = A0_2.chests_rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.rewards
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.rewards
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_item
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = {}
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.args
  L2_2 = L2_2.reward_id
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "need reward id"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans_arena
  L5_2 = L3_2
  L4_2 = L3_2.is_souls_reward_available
  L6_2 = L2_2
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "reward not available"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_souls_road
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.road
  L5_2 = L5_2[L2_2]
  L7_2 = L3_2
  L6_2 = L3_2.take_one_trophy_reward
  L8_2 = A1_2
  L9_2 = A0_2
  L10_2 = L5_2
  L11_2 = "titans_arena_daily"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = L3_2
  L6_2 = L3_2.set_souls_reward
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
end

L4_1.take_soul_reward = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.args
  L2_2 = L2_2.reward_id
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "need league id"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans_arena
  L5_2 = L3_2
  L4_2 = L3_2.league_reward_is_available
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "reward not available"
    L4_2(L5_2)
  end
  L4_2 = L2_1.titans_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = L4_2.rewards
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = ipairs
  L7_2 = L5_2.by_num_sorted
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = {}
    L12_2 = L10_2.type
    L11_2.reward_type = L12_2
    L12_2 = L10_2.id
    L11_2.reward_id = L12_2
    L12_2 = L10_2.amount
    L11_2.reward_amount = L12_2
    L12_2 = L10_2.tag
    L11_2.reward_tag = L12_2
    L12_2 = L10_2.variants
    L11_2.reward_variants = L12_2
    L13_2 = L3_2
    L12_2 = L3_2.take_one_trophy_reward
    L14_2 = A1_2
    L15_2 = A0_2
    L16_2 = L11_2
    L17_2 = "titans_arena"
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  end
  L7_2 = L3_2
  L6_2 = L3_2.set_rewarded_league
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
end

L4_1.take_league_reward = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.titans_arena
  L4_2 = L2_2
  L3_2 = L2_2.daily_reward_is_ready
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2.throw
    L4_2 = "reward not available"
    L3_2(L4_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.check_daily_reward
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L4_1.take_daily_reward = L5_1
return L4_1
