local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.titan_utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.complexity = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.reward_id = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titans_take_complexity_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.args
  L2_2 = L2_2.reward_id
  L3_2 = A0_2.args
  L3_2 = L3_2.complexity
  L4_2 = A1_2.ds
  L4_2 = L4_2.titans_pve
  L6_2 = L4_2
  L5_2 = L4_2.is_complexity_reward_available
  L7_2 = L3_2
  L8_2 = L2_2
  L9_2 = A1_2.exec_time
  L10_2 = nil
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "reward not available"
    L5_2(L6_2)
  end
  L5_2 = {}
  A0_2.rewards = L5_2
  L5_2 = {}
  A0_2.chests_rewards = L5_2
  L5_2 = {}
  A0_2.chests = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.get_complexity_road
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.road
  L6_2 = L6_2[L2_2]
  L7_2 = L6_2.reward_type
  L8_2 = L2_1.extra_reward_type
  L8_2 = L8_2.titan_soul_stone_rnd
  if L7_2 == L8_2 then
    L7_2 = L6_2.reward_variants
    if not L7_2 then
      L7_2 = 1
    end
    L8_2 = {}
    L8_2.variants = L7_2
    L9_2 = L6_2.reward_amount
    L9_2 = L9_2 / L7_2
    L8_2.amount = L9_2
    L9_2 = L3_1.drop_titan_soul_stone_rnd
    L10_2 = A1_2
    L11_2 = L8_2
    L12_2 = A0_2.chests_rewards
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.chests
    L13_2 = {}
    L13_2.type = "heroes"
    L13_2.level = L10_2
    L13_2.mechanics = "titans_complexity_road"
    L13_2.rewards = L9_2
    L11_2(L12_2, L13_2)
  else
    L7_2 = L6_2.reward_type
    L8_2 = L2_1.extra_reward_type
    L8_2 = L8_2.titan_fragment_rnd
    if L7_2 == L8_2 then
      L7_2 = tonumber
      L8_2 = L6_2.reward_tag
      L7_2 = L7_2(L8_2)
      L8_2 = L4_1.get_rnd_fragments
      L9_2 = A1_2
      L10_2 = L7_2
      L11_2 = L6_2.reward_amount
      L12_2 = L6_2.reward_variants
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L9_2 = ipairs
      L10_2 = L8_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A0_2.rewards
        L16_2 = {}
        L17_2 = L2_1.reward_type
        L17_2 = L17_2.titan_item
        L16_2.type = L17_2
        L17_2 = L13_2.id
        L16_2.id = L17_2
        L17_2 = L13_2.amount
        L16_2.amount = L17_2
        L14_2(L15_2, L16_2)
      end
      L9_2 = L4_1.register_rnd_fragments
      L10_2 = A0_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.rewards
      L9_2 = {}
      L10_2 = L6_2.reward_type
      L9_2.type = L10_2
      L10_2 = L6_2.reward_id
      L9_2.id = L10_2
      L10_2 = L6_2.reward_amount
      L9_2.amount = L10_2
      L10_2 = L6_2.reward_tag
      L9_2.tag = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L7_2 = ipairs
  L8_2 = A0_2.chests_rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.rewards
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.set_complexity_reward
  L9_2 = L3_2
  L10_2 = L2_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = ipairs
  L8_2 = A0_2.rewards
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.add_item
    L14_2 = A1_2
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
end

L5_1.execute_impl = L6_1
return L5_1
