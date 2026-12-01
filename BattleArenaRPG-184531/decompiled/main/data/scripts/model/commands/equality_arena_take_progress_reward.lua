local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = {}
L9_1 = {}
L9_1.type = "number"
L8_1.reward_id = L9_1
L7_1.arguments_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "equality_arena_take_progress_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = {}
  A0_2.chests_rewards = L2_2
  L2_2 = A0_2.args
  L2_2 = L2_2.reward_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.equality_arena_map
  L5_2 = L3_2
  L4_2 = L3_2.get
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_available
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "reward not available"
    L5_2(L6_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.is_taken
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "reward is taken"
    L5_2(L6_2)
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_reward_def
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "reward not exist"
    L6_2(L7_2)
  end
  L6_2 = L5_2.type
  L7_2 = L5_1.extra_reward_type
  L7_2 = L7_2.skin_chest
  if L6_2 == L7_2 then
    L6_2 = L5_2.tag
    if L6_2 ~= "" then
      L7_2 = A0_2
      L6_2 = A0_2.take_chest
      L8_2 = A1_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
  else
    L6_2 = L5_2.type
    L7_2 = L5_1.extra_reward_type
    L7_2 = L7_2.soul_stone_rnd
    if L6_2 == L7_2 then
      L6_2 = L4_1.drop_soul_stone_rnd
      L7_2 = A1_2
      L8_2 = L5_2
      L9_2 = A0_2.chests_rewards
      L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.chests
      L10_2 = {}
      L10_2.type = "heroes"
      L10_2.level = L7_2
      L10_2.mechanics = "eq_arena"
      L10_2.rewards = L6_2
      L8_2(L9_2, L10_2)
    else
      L6_2 = L5_2.type
      L7_2 = L5_1.extra_reward_type
      L7_2 = L7_2.legend_soul_stone_rnd
      if L6_2 == L7_2 then
        L6_2 = L4_1.drop_legend_soul_stone_rnd
        L7_2 = A1_2
        L8_2 = L5_2
        L9_2 = A0_2.chests_rewards
        L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2.chests
        L10_2 = {}
        L10_2.type = "legend"
        L10_2.level = L7_2
        L10_2.mechanics = "eq_arena"
        L10_2.rewards = L6_2
        L8_2(L9_2, L10_2)
      else
        L6_2 = L5_2.type
        L7_2 = L5_1.extra_reward_type
        L7_2 = L7_2.none
        if L6_2 == L7_2 then
          L6_2 = L5_2.tag
          if L6_2 ~= "" then
            L7_2 = A0_2
            L6_2 = A0_2.take_chest
            L8_2 = A1_2
            L9_2 = L5_2
            L6_2(L7_2, L8_2, L9_2)
          end
        else
          L6_2 = L5_2.type
          L7_2 = L5_1.extra_reward_type
          L7_2 = L7_2.rune_rnd
          if L6_2 == L7_2 then
            L6_2 = tonumber
            L7_2 = L5_2.tag
            L6_2 = L6_2(L7_2)
            L7_2 = L3_1.get_rnd_runes
            L8_2 = A1_2
            L9_2 = L6_2
            L10_2 = L5_2.amount
            L7_2 = L7_2(L8_2, L9_2, L10_2)
            L8_2 = ipairs
            L9_2 = L7_2
            L8_2, L9_2, L10_2 = L8_2(L9_2)
            for L11_2, L12_2 in L8_2, L9_2, L10_2 do
              L13_2 = table
              L13_2 = L13_2.insert
              L14_2 = A0_2.rewards
              L15_2 = {}
              L16_2 = L5_1.reward_type
              L16_2 = L16_2.rune
              L15_2.type = L16_2
              L16_2 = L12_2.id
              L15_2.id = L16_2
              L15_2.level = 1
              L16_2 = L12_2.amount
              L15_2.amount = L16_2
              L13_2(L14_2, L15_2)
            end
            L8_2 = L3_1.register_rnd_runes
            L9_2 = A0_2
            L10_2 = L7_2
            L8_2(L9_2, L10_2)
          else
            L6_2 = L5_2.type
            L7_2 = L5_1.extra_reward_type
            L7_2 = L7_2.pair_chest
            if L6_2 == L7_2 then
              L6_2 = A1_2.ds
              L6_2 = L6_2.pair_chests
              L7_2 = L5_2.id
              L6_2 = L6_2[L7_2]
              L8_2 = L6_2
              L7_2 = L6_2.is_available_to_get_now
              L9_2 = A1_2.exec_time
              L7_2, L8_2 = L7_2(L8_2, L9_2)
              if not L7_2 then
                L9_2 = A0_2.throw
                L10_2 = "chest is not available: "
                L11_2 = L8_2
                L10_2 = L10_2 .. L11_2
                L9_2(L10_2)
              end
              L10_2 = L6_2
              L9_2 = L6_2.on_chest_got
              L11_2 = A1_2.exec_time
              L13_2 = L6_2
              L12_2 = L6_2.is_play_along
              L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2)
              L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
              A0_2.force_checker = "chest_select"
            else
              L6_2 = table
              L6_2 = L6_2.insert
              L7_2 = A0_2.rewards
              L8_2 = L5_2
              L6_2(L7_2, L8_2)
            end
          end
        end
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A0_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L7_2 = L4_2
  L6_2 = L4_2.collect
  L8_2 = A1_2.exec_time
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = A0_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

L7_1.execute_impl = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_current_league
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = L6_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L6_2 = L5_2.chest_level
    L4_2 = L6_2 or L4_2
    if not L6_2 then
    end
  end
  L6_2 = 1
  L7_2 = A2_2.amount
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L2_1.generate
    L11_2 = A1_2
    L12_2 = {}
    L13_2 = A2_2.tag
    L12_2.type = L13_2
    L12_2.level = L4_2
    L12_2.mechanics = "equality_arena"
    L13_2 = A0_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = {}
    L12_2 = A2_2.tag
    L11_2.type = L12_2
    L11_2.level = L4_2
    L11_2.rewards = L10_2
    L11_2.mechanics = "eq_arena"
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A0_2.chests
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = ipairs
    L13_2 = L10_2 or L13_2
    if not L10_2 then
      L13_2 = {}
    end
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = A0_2.chests_rewards
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    end
  end
end

L7_1.take_chest = L8_1
return L7_1
