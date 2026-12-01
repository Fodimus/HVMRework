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
  L4_2 = "take_campaign_trophy_road_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = L2_1.campaign_trophy_road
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
  L3_2 = L3_2.campaign_trophy_road
  L5_2 = L3_2
  L4_2 = L3_2.calc_all_stars
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.stars_target
  if L4_2 < L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "not enough stars to take trophy_road reward"
    L5_2(L6_2)
  end
  L6_2 = L3_2
  L5_2 = L3_2.can_take
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "can not take trophy_road rewards"
    L5_2(L6_2)
  end
  L5_2 = L3_2.rewards
  L6_2 = A0_2.args
  L6_2 = L6_2.reward_id
  L5_2.last_id_taken = L6_2
  L5_2 = {}
  A0_2.rewards = L5_2
  L5_2 = L2_2.reward_type
  L6_2 = L3_1.extra_reward_type
  L6_2 = L6_2.pair_chest
  if L5_2 == L6_2 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.pair_chests
    L6_2 = L2_2.reward_id
    L5_2 = L5_2[L6_2]
    L7_2 = L5_2
    L6_2 = L5_2.is_available_to_get_now
    L8_2 = A1_2.exec_time
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L8_2 = A0_2.throw
      L9_2 = "chest is not available: "
      L10_2 = L7_2
      L9_2 = L9_2 .. L10_2
      L8_2(L9_2)
    end
    L9_2 = L5_2
    L8_2 = L5_2.on_chest_got
    L10_2 = A1_2.exec_time
    L12_2 = L5_2
    L11_2 = L5_2.is_play_along
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    A0_2.force_checker = "chest_select"
  else
    L5_2 = L2_2.reward_type
    L6_2 = L3_1.extra_reward_type
    L6_2 = L6_2.none
    if L5_2 == L6_2 then
      L5_2 = A1_2.ds
      L5_2 = L5_2.user
      L5_2 = L5_2.pvp_arena
      L6_2 = L5_2
      L5_2 = L5_2.get_current_league
      L7_2 = A1_2.exec_time
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = 1
      L7_2 = L2_1.pvp_arena_leagues
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L5_2]
      if L7_2 then
        L8_2 = L7_2.chest_level
        L6_2 = L8_2 or L6_2
        if not L8_2 then
        end
      end
      L8_2 = {}
      L9_2 = L2_2.reward_tag
      L8_2.type = L9_2
      L8_2.level = L6_2
      A0_2.chest = L8_2
      L8_2 = {}
      L9_2 = L2_2.reward_tag
      L8_2.type = L9_2
      L8_2.level = L6_2
      L8_2.mechanics = "campaign_trophy_road"
      L9_2 = L4_1.generate
      L10_2 = A1_2
      L11_2 = L8_2
      L12_2 = A0_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = ipairs
      L11_2 = L9_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = A0_2.rewards
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
    else
      L5_2 = {}
      L6_2 = {}
      L7_2 = L2_2.reward_id
      L6_2.id = L7_2
      L7_2 = L2_2.reward_type
      L6_2.type = L7_2
      L7_2 = L2_2.reward_amount
      L6_2.amount = L7_2
      L7_2 = L2_2.reward_tag
      L6_2.tag = L7_2
      L5_2[1] = L6_2
      A0_2.rewards = L5_2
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
    L10_2(L11_2, L12_2, L13_2)
  end
end

L5_1.execute_impl = L6_1
return L5_1
