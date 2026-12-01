local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.drop_with_arena"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.rune_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.titan_utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "model.actions.timetable_base"
L9_1, L10_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1)
L8_1.name = "rewards_road"
L9_1 = 604800

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = 0
  return L2_2, L3_2
end

L8_1.get_local_time = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.started_at
  L4_2 = L2_2.def
  L4_2 = L4_2.start_at
  L3_2 = L3_2 == L4_2
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = not L3_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.next_action_info
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.start_at
  end
  L7_2 = L4_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L8_1.need_start = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_local_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.rewards_road
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2.start_at
    if L2_2 >= L9_2 then
      L9_2 = L7_2 + 1
      L9_2 = L3_2[L9_2]
      return L9_2
    end
  end
end

L8_1.next_action_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[rewards_road] false attempt to start"
    L2_2(L3_2)
    return
  end
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[rewards_road] action start"
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.start_at
  A0_2.started_at = L3_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = {}
  L6_2 = pairs
  L7_2 = A1_2.ds
  L7_2 = L7_2.donate
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.last_purchased_at
    L12_2 = L2_2.def
    L12_2 = L12_2.start_at
    L13_2 = L9_1
    L12_2 = L12_2 - L13_2
    if L11_2 > L12_2 then
      L11_2 = L10_2.last_purchased_at
      L12_2 = L2_2.def
      L12_2 = L12_2.start_at
      if L11_2 < L12_2 then
        L11_2 = L1_1.donate
        L11_2 = L11_2.by_id
        L12_2 = L10_2.id
        L11_2 = L11_2[L12_2]
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L5_2
        L14_2 = {}
        L15_2 = L11_2.price
        L14_2.price = L15_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.price
    L3_3 = A1_3.price
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L5_2[1]
  if L6_2 then
    L6_2 = L5_2[1]
    L6_2 = L6_2.price
    if L6_2 then
      goto lbl_68
      L4_2 = L6_2 or L4_2
    end
  end
  L4_2 = 0
  ::lbl_68::
  L6_2 = L1_1.rewards_road_tiers
  L6_2 = L6_2.by_id_sorted
  L7_2 = 1
  L8_2 = #L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    if L4_2 ~= 0 then
      L11_2 = L6_2[L10_2]
      L11_2 = L11_2.price_from
      if not (L4_2 > L11_2) then
        goto lbl_90
      end
    end
    L11_2 = #L6_2
    if L10_2 ~= L11_2 then
      L11_2 = L6_2[L10_2]
      L11_2 = L11_2.price_to
      if not (L4_2 <= L11_2) then
        goto lbl_90
      end
    end
    L11_2 = L6_2[L10_2]
    L3_2 = L11_2.id
    do break end
    ::lbl_90::
  end
  L7_2 = L3_2 or L7_2
  if not L3_2 then
    L7_2 = 1
  end
  A0_2.tier_id = L7_2
  A0_2.road = 0
  A0_2.reward = 0
  A0_2.view_count = 0
end

L8_1.start = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.view_count = 1
end

L8_1.add_video_views_count = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  A2_2.chests = L3_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_reward
  L5_2 = A1_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L4_2 == "past" then
    return
  elseif L4_2 == "no_config" then
    L5_2 = A2_2.throw
    L6_2 = "no reward for collect"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_reward_donate
  L7_2 = L3_2
  L8_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "no purchase for reward"
    L5_2(L6_2)
  end
  L5_2 = ipairs
  L6_2 = L3_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.collect_reward_def
    L12_2 = A1_2
    L13_2 = A2_2
    L14_2 = L9_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
  L5_2 = ipairs
  L6_2 = A2_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A2_2
    L10_2 = A2_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L14_2 = {}
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
  A0_2.road = 1
  L5_2 = L3_2.id
  A0_2.reward = L5_2
  A0_2.view_count = 0
end

L8_1.collect_reward = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A3_2.type
  L5_2 = L2_1.reward_type
  L5_2 = L5_2.item
  if L4_2 == L5_2 then
    L4_2 = L1_1.items
    L4_2 = L4_2.by_id
    L5_2 = A3_2.id
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.category
    L6_2 = L2_1.item_category_types
    L6_2 = L6_2.soul_stone
    if L5_2 == L6_2 then
      L5_2 = L1_1
      L6_2 = L5_2
      L5_2 = L5_2.get_hero_with_stone
      L7_2 = A3_2.id
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L1_1.evolve_levels
      L6_2 = L6_2.by_id
      L7_2 = L5_2.initial_stars
      if not L7_2 then
        L7_2 = 1
      end
      L6_2 = L6_2[L7_2]
      L6_2 = L6_2.summon_fragments
      L7_2 = A1_2.ds
      L7_2 = L7_2.heroes
      L8_2 = L5_2.id
      L7_2 = L7_2[L8_2]
      L8_2 = A1_2.ds
      L8_2 = L8_2.inventory
      L9_2 = L8_2
      L8_2 = L8_2.get_hero_drop
      L10_2 = L5_2.id
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = L7_2
      L9_2 = L7_2.is_unlocked
      L9_2 = L9_2(L10_2)
      if not L9_2 and L8_2 == 0 then
        L9_2 = A3_2.amount
        if L6_2 <= L9_2 then
          L9_2 = A2_2.add_stat_resources
          L10_2 = A2_2.add_stat_resources
          L10_2 = L10_2.soul_stone
          if not L10_2 then
            L10_2 = 0
          end
          L10_2 = L10_2 + L6_2
          L9_2.soul_stone = L10_2
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.rewards
          L11_2 = {}
          L12_2 = L2_1.reward_type
          L12_2 = L12_2.hero
          L11_2.type = L12_2
          L12_2 = L5_2.id
          L11_2.id = L12_2
          L11_2.amount = 1
          L9_2(L10_2, L11_2)
          L9_2 = A3_2.amount
          L9_2 = L9_2 - L6_2
          if 0 < L9_2 then
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = A2_2.rewards
            L11_2 = {}
            L12_2 = A3_2.type
            L11_2.type = L12_2
            L12_2 = A3_2.id
            L11_2.id = L12_2
            L12_2 = A3_2.amount
            L12_2 = L12_2 - L6_2
            L11_2.amount = L12_2
            L9_2(L10_2, L11_2)
          end
      end
      else
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = {}
        L12_2 = A3_2.type
        L11_2.type = L12_2
        L12_2 = A3_2.id
        L11_2.id = L12_2
        L12_2 = A3_2.amount
        L11_2.amount = L12_2
        L12_2 = A3_2.tag
        L11_2.tag = L12_2
        L9_2(L10_2, L11_2)
      end
    else
      L5_2 = L4_2.category
      L6_2 = L2_1.item_category_types
      L6_2 = L6_2.pet_soul_stone
      if L5_2 == L6_2 then
        L5_2 = L1_1
        L6_2 = L5_2
        L5_2 = L5_2.get_pet_with_stone
        L7_2 = A3_2.id
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = L1_1.pets_evolve_levels
        L6_2 = L6_2.by_id
        L7_2 = L5_2.initial_stars
        if not L7_2 then
          L7_2 = 1
        end
        L6_2 = L6_2[L7_2]
        L6_2 = L6_2.summon_fragments
        L7_2 = A1_2.ds
        L7_2 = L7_2.pets
        L8_2 = L5_2.id
        L7_2 = L7_2[L8_2]
        L8_2 = A1_2.ds
        L8_2 = L8_2.inventory
        L9_2 = L8_2
        L8_2 = L8_2.get_pet_drop
        L10_2 = L5_2.id
        L8_2 = L8_2(L9_2, L10_2)
        L10_2 = L7_2
        L9_2 = L7_2.is_unlocked
        L9_2 = L9_2(L10_2)
        if not L9_2 and L8_2 == 0 then
          L9_2 = A3_2.amount
          if L6_2 <= L9_2 then
            L9_2 = A2_2.add_stat_resources
            L10_2 = A2_2.add_stat_resources
            L10_2 = L10_2.soul_stone
            if not L10_2 then
              L10_2 = 0
            end
            L10_2 = L10_2 + L6_2
            L9_2.soul_stone = L10_2
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = A2_2.rewards
            L11_2 = {}
            L12_2 = L2_1.reward_type
            L12_2 = L12_2.pet
            L11_2.type = L12_2
            L12_2 = L5_2.id
            L11_2.id = L12_2
            L11_2.amount = 1
            L9_2(L10_2, L11_2)
            L9_2 = A3_2.amount
            L9_2 = L9_2 - L6_2
            if 0 < L9_2 then
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = A2_2.rewards
              L11_2 = {}
              L12_2 = A3_2.type
              L11_2.type = L12_2
              L12_2 = A3_2.id
              L11_2.id = L12_2
              L12_2 = A3_2.amount
              L12_2 = L12_2 - L6_2
              L11_2.amount = L12_2
              L9_2(L10_2, L11_2)
            end
        end
        else
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.rewards
          L11_2 = {}
          L12_2 = A3_2.type
          L11_2.type = L12_2
          L12_2 = A3_2.id
          L11_2.id = L12_2
          L12_2 = A3_2.amount
          L11_2.amount = L12_2
          L12_2 = A3_2.tag
          L11_2.tag = L12_2
          L9_2(L10_2, L11_2)
        end
      else
        L5_2 = L4_2.category
        L6_2 = L2_1.item_category_types
        L6_2 = L6_2.titan_soul_stone
        if L5_2 == L6_2 then
          L5_2 = L1_1
          L6_2 = L5_2
          L5_2 = L5_2.get_titan_with_stone
          L7_2 = A3_2.id
          L5_2 = L5_2(L6_2, L7_2)
          L6_2 = L1_1.titans_evolve_levels
          L6_2 = L6_2.by_id
          L7_2 = L5_2.initial_stars
          if not L7_2 then
            L7_2 = 1
          end
          L6_2 = L6_2[L7_2]
          L6_2 = L6_2.summon_fragments
          L7_2 = A1_2.ds
          L7_2 = L7_2.titans
          L8_2 = L5_2.id
          L7_2 = L7_2[L8_2]
          L8_2 = A1_2.ds
          L8_2 = L8_2.inventory
          L9_2 = L8_2
          L8_2 = L8_2.get_titan_drop
          L10_2 = L5_2.id
          L8_2 = L8_2(L9_2, L10_2)
          L10_2 = L7_2
          L9_2 = L7_2.is_unlocked
          L9_2 = L9_2(L10_2)
          if not L9_2 and L8_2 == 0 then
            L9_2 = A3_2.amount
            if L6_2 <= L9_2 then
              L9_2 = A2_2.add_stat_resources
              L10_2 = A2_2.add_stat_resources
              L10_2 = L10_2.soul_stone
              if not L10_2 then
                L10_2 = 0
              end
              L10_2 = L10_2 + L6_2
              L9_2.soul_stone = L10_2
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = A2_2.rewards
              L11_2 = {}
              L12_2 = L2_1.reward_type
              L12_2 = L12_2.titan
              L11_2.type = L12_2
              L12_2 = L5_2.id
              L11_2.id = L12_2
              L11_2.amount = 1
              L9_2(L10_2, L11_2)
              L9_2 = A3_2.amount
              L9_2 = L9_2 - L6_2
              if 0 < L9_2 then
                L9_2 = table
                L9_2 = L9_2.insert
                L10_2 = A2_2.rewards
                L11_2 = {}
                L12_2 = A3_2.type
                L11_2.type = L12_2
                L12_2 = A3_2.id
                L11_2.id = L12_2
                L12_2 = A3_2.amount
                L12_2 = L12_2 - L6_2
                L11_2.amount = L12_2
                L9_2(L10_2, L11_2)
              end
          end
          else
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = A2_2.rewards
            L11_2 = {}
            L12_2 = A3_2.type
            L11_2.type = L12_2
            L12_2 = A3_2.id
            L11_2.id = L12_2
            L12_2 = A3_2.amount
            L11_2.amount = L12_2
            L12_2 = A3_2.tag
            L11_2.tag = L12_2
            L9_2(L10_2, L11_2)
          end
        else
          L5_2 = table
          L5_2 = L5_2.insert
          L6_2 = A2_2.rewards
          L7_2 = {}
          L8_2 = A3_2.type
          L7_2.type = L8_2
          L8_2 = A3_2.id
          L7_2.id = L8_2
          L8_2 = A3_2.amount
          L7_2.amount = L8_2
          L8_2 = A3_2.tag
          L7_2.tag = L8_2
          L5_2(L6_2, L7_2)
        end
      end
    end
  else
    L4_2 = A3_2.type
    L5_2 = L2_1.extra_reward_type
    L5_2 = L5_2.pair_chest
    if L4_2 == L5_2 then
      L4_2 = A1_2.ds
      L4_2 = L4_2.pair_chests
      L5_2 = A3_2.id
      L4_2 = L4_2[L5_2]
      L6_2 = L4_2
      L5_2 = L4_2.is_available_to_get_now
      L7_2 = A1_2.exec_time
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L7_2 = A2_2.throw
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
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      A2_2.force_checker = "chest_select"
    else
      L4_2 = A3_2.type
      L5_2 = L2_1.extra_reward_type
      L5_2 = L5_2.none
      if L4_2 == L5_2 then
        L4_2 = A3_2.tag
        if L4_2 ~= "" then
          L5_2 = A0_2
          L4_2 = A0_2.take_chest
          L6_2 = A1_2
          L7_2 = A2_2
          L8_2 = A3_2
          L4_2(L5_2, L6_2, L7_2, L8_2)
      end
      else
        L4_2 = A3_2.type
        L5_2 = L2_1.extra_reward_type
        L5_2 = L5_2.skin_rnd
        if L4_2 == L5_2 then
          L5_2 = A0_2
          L4_2 = A0_2.collect_random_skin
          L6_2 = A1_2
          L7_2 = A3_2
          L8_2 = A2_2
          L4_2(L5_2, L6_2, L7_2, L8_2)
        else
          L4_2 = A3_2.type
          L5_2 = L2_1.extra_reward_type
          L5_2 = L5_2.legend_soul_stone_rnd
          if L4_2 == L5_2 then
            L4_2 = A1_2.ds
            L4_2 = L4_2.user
            L5_2 = L4_2
            L4_2 = L4_2.get_chest_level
            L6_2 = A1_2
            L4_2 = L4_2(L5_2, L6_2)
            L5_2 = L3_1
            L6_2 = {}
            L7_2 = A1_2.rand
            L6_2.rand = L7_2
            L6_2.level = L4_2
            L7_2 = A1_2.exec_time
            L6_2.at = L7_2
            L5_2 = L5_2(L6_2)
            L6_2 = A3_2.variants
            if not L6_2 then
              L6_2 = 1
            end
            L7_2 = 1
            L8_2 = L6_2
            L9_2 = 1
            for L10_2 = L7_2, L8_2, L9_2 do
              L12_2 = L5_2
              L11_2 = L5_2.generate
              L13_2 = A2_2.rewards
              L14_2 = {}
              L15_2 = L2_1.drop_type
              L15_2 = L15_2.legend_soul_stone
              L14_2.drop_type = L15_2
              L15_2 = A3_2.amount
              L14_2.count = L15_2
              L11_2(L12_2, L13_2, L14_2)
            end
          else
            L4_2 = A3_2.type
            L5_2 = L2_1.extra_reward_type
            L5_2 = L5_2.titans_rune_rnd
            if L4_2 ~= L5_2 then
              L4_2 = A3_2.type
              L5_2 = L2_1.extra_reward_type
              L5_2 = L5_2.rune_rnd
              if L4_2 ~= L5_2 then
                goto lbl_390
              end
            end
            L5_2 = A0_2
            L4_2 = A0_2.collect_random_runes
            L6_2 = A1_2
            L7_2 = A3_2
            L8_2 = A2_2
            L9_2 = A3_2.type
            L10_2 = L2_1.extra_reward_type
            L10_2 = L10_2.titans_rune_rnd
            L9_2 = L9_2 == L10_2
            L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
            goto lbl_441
            ::lbl_390::
            L4_2 = A3_2.type
            L5_2 = L2_1.extra_reward_type
            L5_2 = L5_2.titan_fragment_rnd
            if L4_2 == L5_2 then
              L4_2 = tonumber
              L5_2 = A3_2.tag
              L4_2 = L4_2(L5_2)
              L5_2 = A3_2.amount
              L6_2 = L7_1.get_rnd_fragments
              L7_2 = A1_2
              L8_2 = L4_2
              L9_2 = L5_2
              L10_2 = A3_2.variants
              L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
              L7_2 = ipairs
              L8_2 = L6_2
              L7_2, L8_2, L9_2 = L7_2(L8_2)
              for L10_2, L11_2 in L7_2, L8_2, L9_2 do
                L12_2 = table
                L12_2 = L12_2.insert
                L13_2 = A2_2.rewards
                L14_2 = {}
                L15_2 = L2_1.reward_type
                L15_2 = L15_2.titan_item
                L14_2.type = L15_2
                L15_2 = L11_2.id
                L14_2.id = L15_2
                L15_2 = L11_2.amount
                L14_2.amount = L15_2
                L12_2(L13_2, L14_2)
              end
              L7_2 = L7_1.register_rnd_fragments
              L8_2 = A2_2
              L9_2 = L6_2
              L7_2(L8_2, L9_2)
            else
              L4_2 = table
              L4_2 = L4_2.insert
              L5_2 = A2_2.rewards
              L6_2 = {}
              L7_2 = A3_2.type
              L6_2.type = L7_2
              L7_2 = A3_2.id
              L6_2.id = L7_2
              L7_2 = A3_2.amount
              L6_2.amount = L7_2
              L7_2 = A3_2.tag
              L6_2.tag = L7_2
              L4_2(L5_2, L6_2)
            end
          end
        end
      end
    end
  end
  ::lbl_441::
end

L8_1.collect_reward_def = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L5_1.get_rnd_skin
  L5_2 = A1_2
  L6_2 = A2_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.skins
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = L5_1.is_premium
  L7_2 = L5_2.hero
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L1_1.evolve_levels
    L6_2 = L6_2.by_id
    L7_2 = L5_2.hero
    L7_2 = L7_2.initial_stars
    if not L7_2 then
      L7_2 = 1
    end
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.summon_fragments
    L7_2 = A1_2.ds
    L7_2 = L7_2.heroes
    L8_2 = L5_2.hero
    L8_2 = L8_2.id
    L7_2 = L7_2[L8_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A3_2.rewards
      L10_2 = {}
      L11_2 = L2_1.reward_type
      L11_2 = L11_2.item
      L10_2.type = L11_2
      L11_2 = L5_2.hero
      L11_2 = L11_2.soul_stone_id
      L10_2.id = L11_2
      L10_2.amount = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A3_2.rewards
  L8_2 = {}
  L9_2 = L2_1.reward_type
  L9_2 = L9_2.skin
  L8_2.type = L9_2
  L8_2.id = L4_2
  L8_2.amount = 1
  L6_2(L7_2, L8_2)
  A3_2.force_checker = "unlock_skin"
end

L8_1.collect_random_skin = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L1_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = 1
  L8_2 = A3_2.amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L4_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "rewards_road"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2 or L14_2
    if not L11_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L8_1.take_chest = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.tier_id
  L4_2 = L2_2.def
  L5_2 = "roads_tier"
  L6_2 = L3_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  if L4_2 == nil then
    L4_2 = L2_2.def
    L4_2 = L4_2.roads_tier1
    L4_2 = L4_2.list
    L4_2 = L4_2.by_id_sorted
    return L4_2
  else
    L4_2 = L2_2.def
    L5_2 = "roads_tier"
    L6_2 = L3_2
    L5_2 = L5_2 .. L6_2
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.list
    L4_2 = L4_2.by_id_sorted
    return L4_2
  end
end

L8_1.get_roads = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.reward
  if not L2_2 then
    L2_2 = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_roads
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2[1]
  L5_2 = not L4_2
  if L5_2 then
    L6_2 = nil
    L7_2 = "past"
    return L6_2, L7_2
  end
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.id
    if L2_2 < L11_2 then
      return L10_2
    end
  end
  L6_2 = nil
  L7_2 = "no_config"
  return L6_2, L7_2
end

L8_1.get_current_reward = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.donate_id
  if L3_2 then
    L3_2 = L8_1.baseclass
    L3_2 = L3_2.get_info
    L4_2 = A0_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L4_2 = L4_2.donate
    L5_2 = A1_2.donate_id
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.last_purchased_at
    L5_2 = L3_2.def
    L5_2 = L5_2.start_at
    if L4_2 < L5_2 then
      L5_2 = false
      return L5_2
    end
  end
  L3_2 = true
  return L3_2
end

L8_1.check_reward_donate = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.view_count
  L1_2 = 0 < L1_2
  return L1_2
end

L8_1.has_ad_view = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.check_reward_donate
    L5_2 = L2_2
    L6_2 = A1_2
    return L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = false
  return L3_2
end

L8_1.has_rewards = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not L2_2
  return L3_2
end

L8_1.is_completed = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_reward
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.id
    L5_2 = L3_2.id
    if L4_2 < L5_2 then
      L4_2 = "completed"
      return L4_2
    else
      L4_2 = A1_2.id
      L5_2 = L3_2.id
      if L4_2 == L5_2 then
        L4_2 = "active"
        return L4_2
      else
        L4_2 = "locked"
        return L4_2
      end
    end
  end
  L4_2 = "completed"
  return L4_2
end

L8_1.get_reward_state = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = tonumber
  L6_2 = A2_2.tag
  L5_2 = L5_2(L6_2)
  if A4_2 then
    L6_2 = L6_1.get_titans_rnd_runes
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A2_2.amount
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      goto lbl_18
    end
  end
  L6_2 = L6_1.get_rnd_runes
  L7_2 = A1_2
  L8_2 = L5_2
  L9_2 = A2_2.amount
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  ::lbl_18::
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = A3_2.rewards
    L14_2 = {}
    if A4_2 then
      L15_2 = L2_1.reward_type
      L15_2 = L15_2.titans_rune
      if L15_2 then
        goto lbl_34
      end
    end
    L15_2 = L2_1.reward_type
    L15_2 = L15_2.rune
    ::lbl_34::
    L14_2.type = L15_2
    L15_2 = L11_2.id
    L14_2.id = L15_2
    L14_2.level = 1
    L15_2 = L11_2.amount
    L14_2.amount = L15_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = L6_1.register_rnd_runes
  L8_2 = A3_2
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L8_1.collect_random_runes = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = 1
  L3_2 = 4
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = ipairs
    L7_2 = "roads_tier"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L7_2 = A1_2[L7_2]
    L7_2 = L7_2.list
    L7_2 = L7_2.by_id_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = ipairs
      L12_2 = L10_2.rewards
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L15_2.type
        L17_2 = L2_1.extra_reward_type
        L17_2 = L17_2.skin_rnd
        if L16_2 == L17_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = A0_2
          L18_2 = {}
          L19_2 = L15_2.id
          L18_2.id = L19_2
          L19_2 = L2_1.extra_reward_type
          L19_2 = L19_2.skin_rnd
          L18_2.type = L19_2
          L16_2(L17_2, L18_2)
        else
          L16_2 = L15_2.type
          L17_2 = L2_1.extra_reward_type
          L17_2 = L17_2.skin
          if L16_2 == L17_2 then
            L16_2 = table
            L16_2 = L16_2.insert
            L17_2 = A0_2
            L18_2 = {}
            L19_2 = L15_2.id
            L18_2.id = L19_2
            L19_2 = L2_1.extra_reward_type
            L19_2 = L19_2.skin
            L18_2.type = L19_2
            L16_2(L17_2, L18_2)
          end
        end
      end
    end
  end
end

L8_1.find_skins = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if A2_2 == 0 then
    L5_2 = L4_2.active
    if L5_2 then
      L5_2 = L8_1.find_skins
      L6_2 = L3_2
      L7_2 = L4_2.def
      L5_2(L6_2, L7_2)
    end
  end
  if 0 < A2_2 then
    L5_2 = L1_1.rewards_road
    L5_2 = L5_2.by_id_sorted
    L5_2 = #L5_2
    L6_2 = 1
    L7_2 = -1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L1_1.rewards_road
      L9_2 = L9_2.by_id_sorted
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.start_at
      if A1_2 <= L10_2 then
        L10_2 = L9_2.start_at
        L11_2 = A1_2 + A2_2
        if L10_2 <= L11_2 then
          L10_2 = L8_1.find_skins
          L11_2 = L3_2
          L12_2 = L9_2
          L10_2(L11_2, L12_2)
      end
      else
        L10_2 = L9_2.start_at
        if A1_2 > L10_2 then
          break
        end
      end
    end
  end
  return L3_2
end

L8_1.get_skins_exeptions = L10_1
return L8_1
