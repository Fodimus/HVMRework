local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop_with_arena"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = {}
L10_1 = {}
L10_1.type = "number"
L9_1.reward_id = L10_1
L8_1.arguments_def = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "treasure_take_trophy_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.args
  L2_2 = L2_2.reward_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.treasure
  L5_2 = L3_2
  L4_2 = L3_2.is_action_active
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "treasure action not active"
    L4_2(L5_2)
  end
  L4_2 = {}
  A0_2.chests = L4_2
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = {}
  A0_2.chests_rewards = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.get_trophy_reward
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.is_trophy_reward_avail
    L7_2 = L2_2
    L8_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "treasure trophy rewards is not avail"
      L5_2(L6_2)
    end
    L5_2 = L4_2.reward_type
    L6_2 = L2_1.extra_reward_type
    L6_2 = L6_2.none
    if L5_2 == L6_2 then
      L5_2 = L4_2.reward_tag
      if L5_2 ~= "" then
        L6_2 = A0_2
        L5_2 = A0_2.take_chest
        L7_2 = A1_2
        L8_2 = L4_2
        L5_2(L6_2, L7_2, L8_2)
    end
    else
      L5_2 = L4_2.reward_type
      L6_2 = L2_1.extra_reward_type
      L6_2 = L6_2.legend_soul_stone_rnd
      if L5_2 == L6_2 then
        L5_2 = A1_2.ds
        L5_2 = L5_2.user
        L6_2 = L5_2
        L5_2 = L5_2.get_chest_level
        L7_2 = A1_2
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = L4_1
        L7_2 = {}
        L8_2 = A1_2.rand
        L7_2.rand = L8_2
        L7_2.level = L5_2
        L8_2 = A1_2.exec_time
        L7_2.at = L8_2
        L6_2 = L6_2(L7_2)
        L7_2 = A1_2.ds
        L6_2._ds = L7_2
        L7_2 = L4_2.reward_variants
        if not L7_2 then
          L7_2 = 1
        end
        L8_2 = 1
        L9_2 = L7_2
        L10_2 = 1
        for L11_2 = L8_2, L9_2, L10_2 do
          L13_2 = L6_2
          L12_2 = L6_2.generate
          L14_2 = A0_2.rewards
          L15_2 = {}
          L16_2 = L2_1.drop_type
          L16_2 = L16_2.legend_soul_stone
          L15_2.drop_type = L16_2
          L16_2 = L4_2.reward_amount
          L15_2.count = L16_2
          L12_2(L13_2, L14_2, L15_2)
        end
        L8_2 = {}
        L8_2.type = "legend"
        L9_2 = A1_2.ds
        L9_2 = L9_2.user
        L10_2 = L9_2
        L9_2 = L9_2.get_chest_level
        L11_2 = A1_2
        L9_2 = L9_2(L10_2, L11_2)
        L8_2.level = L9_2
        L9_2 = A0_2.rewards
        L8_2.rewards = L9_2
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A0_2.chests
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      else
        L5_2 = L4_2.reward_type
        L6_2 = L2_1.extra_reward_type
        L6_2 = L6_2.titan_soul_stone_rnd
        if L5_2 == L6_2 then
          L5_2 = L4_2.reward_variants
          if not L5_2 then
            L5_2 = 1
          end
          L6_2 = {}
          L6_2.variants = L5_2
          L7_2 = L4_2.reward_amount
          L7_2 = L7_2 / L5_2
          L6_2.amount = L7_2
          L7_2 = L6_1.drop_titan_soul_stone_rnd
          L8_2 = A1_2
          L9_2 = L6_2
          L10_2 = A0_2.chests_rewards
          L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A0_2.chests
          L11_2 = {}
          L11_2.type = "heroes"
          L11_2.level = L8_2
          L11_2.mechanics = "treasure"
          L11_2.rewards = L7_2
          L9_2(L10_2, L11_2)
        else
          L5_2 = L4_2.reward_type
          L6_2 = L2_1.extra_reward_type
          L6_2 = L6_2.rune_rnd
          if L5_2 == L6_2 then
            L5_2 = tonumber
            L6_2 = L4_2.reward_tag
            L5_2 = L5_2(L6_2)
            L6_2 = L5_1.get_rnd_runes
            L7_2 = A1_2
            L8_2 = L5_2
            L9_2 = L4_2.reward_amount
            L6_2 = L6_2(L7_2, L8_2, L9_2)
            L7_2 = ipairs
            L8_2 = L6_2
            L7_2, L8_2, L9_2 = L7_2(L8_2)
            for L10_2, L11_2 in L7_2, L8_2, L9_2 do
              L12_2 = table
              L12_2 = L12_2.insert
              L13_2 = A0_2.rewards
              L14_2 = {}
              L15_2 = L2_1.reward_type
              L15_2 = L15_2.rune
              L14_2.type = L15_2
              L15_2 = L11_2.id
              L14_2.id = L15_2
              L14_2.level = 1
              L15_2 = L11_2.amount
              L14_2.amount = L15_2
              L12_2(L13_2, L14_2)
            end
            L7_2 = L5_1.register_rnd_runes
            L8_2 = A0_2
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
          else
            L5_2 = table
            L5_2 = L5_2.insert
            L6_2 = A0_2.rewards
            L7_2 = {}
            L8_2 = L4_2.reward_type
            L7_2.type = L8_2
            L8_2 = L4_2.reward_id
            L7_2.id = L8_2
            L8_2 = L4_2.reward_amount
            L7_2.amount = L8_2
            L8_2 = L4_2.reward_tag
            L7_2.tag = L8_2
            L5_2(L6_2, L7_2)
          end
        end
      end
    end
    L5_2 = ipairs
    L6_2 = A0_2.rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.add_item
      L12_2 = A1_2
      L13_2 = L9_2
      L14_2 = {}
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    L5_2 = ipairs
    L6_2 = A0_2.chests_rewards
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.add_item
      L12_2 = A1_2
      L13_2 = L9_2
      L14_2 = {}
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
    L6_2 = L3_2
    L5_2 = L3_2.take_trophy_reward
    L7_2 = L2_2
    L8_2 = A1_2.exec_time
    L5_2(L6_2, L7_2, L8_2)
  end
end

L8_1.execute_impl = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_chest_level
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = A2_2.reward_amount
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_1.generate
    L9_2 = A1_2
    L10_2 = {}
    L11_2 = A2_2.reward_tag
    L10_2.type = L11_2
    L10_2.level = L3_2
    L10_2.mechanics = "treasure"
    L11_2 = A0_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = {}
    L10_2 = A2_2.reward_tag
    L9_2.type = L10_2
    L9_2.level = L3_2
    L9_2.rewards = L8_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.chests
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = ipairs
    L11_2 = L8_2 or L11_2
    if not L8_2 then
      L11_2 = {}
    end
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = A0_2.rewards
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
end

L8_1.take_chest = L9_1
return L8_1
