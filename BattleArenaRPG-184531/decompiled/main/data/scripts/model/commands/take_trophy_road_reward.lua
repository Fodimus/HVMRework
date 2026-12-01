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
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L6_1.reward_id = "number"
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_trophy_road_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L2_1.trophy_road_rewards
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.reward_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "unknown trophy_road rewards"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L3_2 = L3_2.max_rating
  L4_2 = L2_2.rating_target
  if L3_2 < L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "not enough rating to take trophy_road rewards"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.trophy_road_rewards
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A0_2.args
  L5_2 = L5_2.reward_id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.can_take
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A0_2.throw
    L5_2 = "can not take trophy_road rewards"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.trophy_road_rewards
  L5_2 = A0_2.args
  L5_2 = L5_2.reward_id
  L4_2 = L4_2[L5_2]
  L5_2 = A1_2.exec_time
  L4_2.taken_at = L5_2
  L4_2 = {}
  A0_2.rewards = L4_2
  L4_2 = L2_2.reward_type
  L5_2 = L3_1.extra_reward_type
  L5_2 = L5_2.pair_chest
  if L4_2 == L5_2 then
    L4_2 = A1_2.ds
    L4_2 = L4_2.pair_chests
    L5_2 = L2_2.reward_id
    L4_2 = L4_2[L5_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_available_to_get_now
    L7_2 = A1_2.exec_time
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L7_2 = A0_2.throw
      L8_2 = "chest is not available: "
      L9_2 = L6_2
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
    L8_2 = L4_2
    L7_2 = L4_2.on_chest_got
    L9_2 = A1_2.exec_time
    L11_2 = L4_2
    L10_2 = L4_2.is_play_along
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    A0_2.force_checker = "chest_select"
  else
    L4_2 = L2_2.reward_type
    L5_2 = L3_1.extra_reward_type
    L5_2 = L5_2.none
    if L4_2 == L5_2 then
      L4_2 = A1_2.ds
      L4_2 = L4_2.user
      L4_2 = L4_2.pvp_arena
      L5_2 = L4_2
      L4_2 = L4_2.get_current_league
      L6_2 = A1_2.exec_time
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = 1
      L6_2 = L2_1.pvp_arena_leagues
      L6_2 = L6_2.by_id
      L6_2 = L6_2[L4_2]
      if L6_2 then
        L7_2 = L6_2.chest_level
        L5_2 = L7_2 or L5_2
        if not L7_2 then
        end
      end
      L7_2 = {}
      L8_2 = L2_2.reward_chest
      L7_2.type = L8_2
      L7_2.level = L5_2
      A0_2.chest = L7_2
      L7_2 = {}
      L8_2 = L2_2.reward_chest
      L7_2.type = L8_2
      L7_2.level = L5_2
      L7_2.mechanics = "trophy_road"
      L8_2 = L4_1.generate
      L9_2 = A1_2
      L10_2 = L7_2
      L11_2 = A0_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = ipairs
      L10_2 = L8_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A0_2.rewards
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    else
      L4_2 = {}
      L5_2 = {}
      L6_2 = L2_2.reward_id
      L5_2.id = L6_2
      L6_2 = L2_2.reward_type
      L5_2.type = L6_2
      L6_2 = L2_2.reward_amount
      L5_2.amount = L6_2
      L6_2 = L2_2.reward_tag
      L5_2.tag = L6_2
      L4_2[1] = L5_2
      A0_2.rewards = L4_2
    end
  end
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

L5_1.execute_impl = L6_1
return L5_1
