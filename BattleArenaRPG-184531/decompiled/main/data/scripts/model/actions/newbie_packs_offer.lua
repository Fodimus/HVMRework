local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.titan_utils"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = 86400

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L1_2 = L1_2.id
  L2_2 = A0_2.root
  L2_2 = L2_2.donate
  L2_2 = L2_2[L1_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_last_purchased_at
  L3_2 = L3_2(L4_2)
  L4_2 = 0 < L3_2
  return L4_2
end

L4_1.is_solded = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L4_1.is_unlocked = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_solded
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = false
    L2_2 = "sold out"
    return L1_2, L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    L2_2 = "locked"
    return L1_2, L2_2
  end
  L1_2 = true
  return L1_2
end

L4_1.is_available = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_unlock_time
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2 > L3_2
  return L4_2
end

L4_1.day_available = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.def
  L3_2 = L3_2.variants
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.extra_idx
    if not L7_2 then
      L7_2 = 1
    end
    L8_2 = L1_2[L7_2]
    if not L8_2 then
      L8_2 = {}
      L1_2[L7_2] = L8_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2[L7_2]
    L10_2 = L6_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

L4_1.get_days_rewards = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.newbie_packs
  L3_2 = L2_2.local_started_at
  if 1 < A1_2 and L3_2 == 0 then
    L4_2 = math
    L3_2 = L4_2.huge
  end
  L4_2 = 1
  L5_2 = A1_2 - 1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L5_1
    L3_2 = L3_2 + L8_2
  end
  return L3_2
end

L4_1.get_unlock_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_days_taken
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.days_taken = L3_2
end

L4_1.on_take_reward = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_days_taken
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.is_element_in_table
  L4_2 = L2_2
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L4_1.is_taken = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.is_solded
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_days_rewards
    L2_2 = L2_2(L3_2)
    L3_2 = nil
    L4_2 = {}
    L5_2 = true
    L6_2 = ipairs
    L7_2 = L2_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = A0_2
      L11_2 = A0_2.is_taken
      L13_2 = L9_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L3_2 = true
        L5_2 = nil
        L12_2 = A0_2
        L11_2 = A0_2.day_available
        L13_2 = L9_2
        L14_2 = A1_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L4_2
          L13_2 = L9_2
          L11_2(L12_2, L13_2)
        end
      end
    end
    L6_2 = L3_2
    L7_2 = L4_2
    L8_2 = L5_2
    return L6_2, L7_2, L8_2
  end
  L2_2 = false
  return L2_2
end

L4_1.have_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2.days_taken
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.days_taken
    if L1_2 == 0 then
      L1_2 = {}
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.days_taken
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L2_2(L3_2)
  return L1_2
end

L4_1.get_days_taken = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.newbie_packs
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "newbie_packs is not active now: "
    L7_2 = A3_2
    L5_2(L6_2, L7_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_available
  L5_2, L6_2 = L5_2(L6_2)
  if not L5_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "newbie_packs_offer is not available for purchase: "
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    return
  end
  L8_2 = L4_2
  L7_2 = L4_2.do_purchase
  L9_2 = A1_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_days_rewards
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L8_2
    L16_2 = {}
    L16_2.day = L12_2
    L16_2.rewards = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L8_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.day
    L3_3 = A1_3.day
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.day_available
    L16_2 = L13_2.day
    L17_2 = A3_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    if L14_2 then
      L15_2 = A0_2
      L14_2 = A0_2.is_taken
      L16_2 = L13_2.day
      L14_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        L15_2 = A0_2
        L14_2 = A0_2.on_take_reward
        L16_2 = L13_2.day
        L14_2(L15_2, L16_2)
        L14_2 = ipairs
        L15_2 = L13_2.rewards
        if not L15_2 then
          L15_2 = {}
        end
        L14_2, L15_2, L16_2 = L14_2(L15_2)
        for L17_2, L18_2 in L14_2, L15_2, L16_2 do
          L20_2 = A0_2
          L19_2 = A0_2.do_take_reward
          L21_2 = A1_2
          L22_2 = A2_2
          L23_2 = L18_2
          L19_2(L20_2, L21_2, L22_2, L23_2)
        end
      end
    else
      break
    end
  end
end

L4_1.do_purchase = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A3_2.type
  L5_2 = L0_1.reward_type
  L5_2 = L5_2.item
  if L4_2 == L5_2 then
    L4_2 = L1_1.items
    L4_2 = L4_2.by_id
    L5_2 = A3_2.id
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.category
    L6_2 = L0_1.item_category_types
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
          L12_2 = L0_1.reward_type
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
        L11_2 = A3_2
        L9_2(L10_2, L11_2)
      end
    else
      L5_2 = L4_2.category
      L6_2 = L0_1.item_category_types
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
            L12_2 = L0_1.reward_type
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
          L11_2 = A3_2
          L9_2(L10_2, L11_2)
        end
      else
        L5_2 = L4_2.category
        L6_2 = L0_1.item_category_types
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
              L12_2 = L0_1.reward_type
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
            L11_2 = A3_2
            L9_2(L10_2, L11_2)
          end
        else
          L5_2 = table
          L5_2 = L5_2.insert
          L6_2 = A2_2.rewards
          L7_2 = A3_2
          L5_2(L6_2, L7_2)
        end
      end
    end
  else
    L4_2 = A3_2.type
    L5_2 = L0_1.extra_reward_type
    L5_2 = L5_2.titan_fragment_rnd
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.collect_random_titan_fragment
      L6_2 = A1_2
      L7_2 = A3_2
      L8_2 = A2_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    else
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A2_2.rewards
      L6_2 = A3_2
      L4_2(L5_2, L6_2)
    end
  end
end

L4_1.do_take_reward = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.tag
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.get_rnd_fragments
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.amount
  L9_2 = A2_2.variants
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L0_1.reward_type
    L14_2 = L14_2.titan_item
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L3_1.register_rnd_fragments
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L4_1.collect_random_titan_fragment = L6_1
return L4_1
