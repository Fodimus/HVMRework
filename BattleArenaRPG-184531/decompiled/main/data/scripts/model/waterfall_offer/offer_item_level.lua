local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = require
L6_1 = "model.waterfall_offer.offer_item"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.waterfall_offer_level_rewards
  L1_2 = L1_2.by_id
  L2_2 = A0_2.rewards_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_offer_def = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A0_2
  L3_2 = A0_2.available
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_1.waterfall_offer_levels
    L3_2 = L3_2.by_level
    L3_2 = L3_2[A2_2]
    if L3_2 then
      L4_2 = L3_2.level
      if L4_2 then
        goto lbl_14
      end
    end
    L4_2 = nil
    ::lbl_14::
    return L4_2
  end
  L3_2 = nil
  return L3_2
end

L4_1.find_offer = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = L2_1.waterfall_offer_levels
  L2_2 = L2_2.by_level_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L2_1.waterfall_offer_levels
    L6_2 = L6_2.by_level_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.level
    if L1_2 >= L7_2 then
      L7_2 = L6_2.level
      return L7_2
    end
  end
end

L4_1.find_offer_by_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.available
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.id
    if L1_2 == 0 then
      L2_2 = A0_2
      L1_2 = A0_2.find_offer_by_level
      return L1_2(L2_2)
    end
  end
end

L4_1.find_retro_offer = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.def
  if L2_2 then
    L3_2 = L2_2.disabled
    if not L3_2 then
      goto lbl_9
    end
  end
  L3_2 = nil
  do return L3_2 end
  ::lbl_9::
  L3_2 = L2_1.waterfall_offer_level_seasons
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2.by_id_sorted
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.start_at
    if A1_2 > L9_2 then
      L9_2 = L8_2.start_at
      L10_2 = L8_2.length
      L9_2 = L9_2 + L10_2
      if A1_2 < L9_2 then
        L9_2 = L8_2.id
        L10_2 = A0_2.season_id
        if L9_2 > L10_2 then
          L10_2 = A0_2
          L9_2 = A0_2.find_offer_by_level
          L9_2 = L9_2(L10_2)
          L10_2 = L8_2.id
          return L9_2, L10_2
        end
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L4_1.find_season_offer = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.exec_time
  L5_2 = A0_2.def
  L6_2 = L2_1.waterfall_offer_levels
  L6_2 = L6_2.by_level
  L6_2 = L6_2[A2_2]
  if L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.get_user_donate_type
    L9_2 = L4_2
    L10_2 = L5_2.donate_days
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = nil
    L9_2 = ipairs
    L10_2 = L6_2.donates
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L2_1.waterfall_offer_level_rewards
      L14_2 = L14_2.by_id
      L14_2 = L14_2[L13_2]
      L15_2 = L14_2.donate_activity
      L16_2 = L0_1.donate_activity_type
      L16_2 = L16_2.all
      if L15_2 ~= L16_2 then
        L15_2 = L14_2.donate_activity
        if L15_2 ~= L7_2 then
          goto lbl_30
        end
      end
      L8_2 = L14_2.id
      do break end
      ::lbl_30::
    end
    L9_2 = {}
    L10_2 = L6_2.legend_set
    if L10_2 then
      L10_2 = L3_1.get_legend_list
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        goto lbl_42
      end
    end
    L10_2 = L6_2.heroes
    ::lbl_42::
    if L10_2 then
      L11_2 = next
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = ipairs
        L12_2 = L10_2
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = A0_2.root
          L16_2 = L16_2.heroes
          L16_2 = L16_2[L15_2]
          L17_2 = L16_2
          L16_2 = L16_2.is_unlocked
          L16_2 = L16_2(L17_2)
          if not L16_2 then
            L16_2 = table
            L16_2 = L16_2.insert
            L17_2 = L9_2
            L18_2 = L15_2
            L16_2(L17_2, L18_2)
          end
        end
      end
    end
    L11_2 = A1_2.rand
    L12_2 = L11_2
    L11_2 = L11_2.random_element
    L13_2 = #L9_2
    L13_2 = L9_2 or L13_2
    if not (0 < L13_2) or not L9_2 then
      L13_2 = L10_2
    end
    L11_2 = L11_2(L12_2, L13_2)
    if L8_2 and L11_2 then
      A0_2.id = A2_2
      A0_2.start_at = L4_2
      A0_2.rewards_id = L8_2
      L12_2 = L2_1.units
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L11_2]
      L12_2 = L12_2.soul_stone_id
      A0_2.soul_stone = L12_2
      if A3_2 then
        A0_2.season_id = A3_2
      else
        L12_2 = A0_2.start_count
        L12_2 = L12_2 + 1
        A0_2.start_count = L12_2
      end
      A0_2.completed = 0
      L12_2 = true
      return L12_2
    end
  end
  L7_2 = false
  return L7_2
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A2_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  A0_2.completed = 1
end

L4_1.do_purchase = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = L2_1.waterfall_offer_level_rewards
  L2_2 = L2_2.by_id
  L3_2 = A0_2.rewards_id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L1_2
    L5_2 = {}
    L6_2 = L0_1.reward_type
    L6_2 = L6_2.item
    L5_2.type = L6_2
    L6_2 = A0_2.soul_stone
    L5_2.id = L6_2
    L6_2 = L2_2.soul_stones
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = L2_2.gems
    if L3_2 then
      L3_2 = L2_2.gems
      if 0 < L3_2 then
        L3_2 = table
        L3_2 = L3_2.insert
        L4_2 = L1_2
        L5_2 = {}
        L6_2 = L0_1.reward_type
        L6_2 = L6_2.gems
        L5_2.type = L6_2
        L7_2 = A0_2
        L6_2 = A0_2.get_vip_bonus_gems
        L8_2 = L2_2.gems
        L6_2 = L6_2(L7_2, L8_2)
        L5_2.amount = L6_2
        L3_2(L4_2, L5_2)
      end
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = L1_2
    L5_2 = {}
    L6_2 = L0_1.extra_reward_type
    L6_2 = L6_2.skillpoints
    L5_2.type = L6_2
    L6_2 = L2_2.skillpoints
    L5_2.amount = L6_2
    L3_2(L4_2, L5_2)
  end
  return L1_2
end

L4_1.get_rewards = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_with_stone
  L3_2 = A0_2.soul_stone
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = {}
    L3_2 = L1_2.id
    L2_2.k3 = L3_2
    return L2_2
  end
  L2_2 = nil
  return L2_2
end

L4_1.get_stat_params = L5_1
return L4_1
