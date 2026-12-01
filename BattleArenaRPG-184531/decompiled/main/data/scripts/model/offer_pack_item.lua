local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.chest_drop"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.rune_utils"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pack_last_started_at
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_taken
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = 0
    end
    return L3_2
  end
  L3_2 = A0_2.last_taken_at
  if L2_2 <= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_taken
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = 0
  ::lbl_20::
  return L3_2
end

L4_1.get_curr_taken = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.taken_count
  return L1_2
end

L4_1.get_taken = L5_1

function L5_1(A0_2, A1_2)
  A0_2.taken_count = A1_2
end

L4_1.set_taken = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L2_2 = L2_2.action_name
  L3_2 = A0_2.root
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get_without_level_limit
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L4_1.get_action = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2.active
  if not L4_2 then
    L4_2 = L2_2.prev_start
    if L4_2 then
      L5_2 = A0_2.root
      L5_2 = L5_2.actions
      L6_2 = L5_2
      L5_2 = L5_2.get_without_level_limit
      L7_2 = L3_2
      L8_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L2_2 = L5_2
    end
  end
  return L2_2
end

L4_1.get_last_action = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_action
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.parent
  L4_2 = L3_2
  L3_2 = L3_2.get_pack_last_started_at
  L5_2 = L2_2
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  return L3_2
end

L4_1.get_pack_last_started_at = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_last_action
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = false
    L6_2 = "offer not active"
    return L5_2, L6_2
  end
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = A0_2.def
    L5_2 = L5_2.available_purchase_count
  end
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_curr_taken
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    if 0 < L5_2 and L5_2 <= L6_2 then
      L7_2 = false
      L8_2 = "too many taken"
      return L7_2, L8_2
    end
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L7_2 = A0_2.def
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = L6_2
  L6_2 = L6_2.state
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.donate_state
  L7_2 = L7_2.available
  if L6_2 ~= L7_2 then
    L6_2 = false
    L7_2 = "donate not available"
    return L6_2, L7_2
  end
  if A3_2 and A3_2 ~= 0 then
    L6_2 = A0_2.root
    L6_2 = L6_2.donate
    L7_2 = A0_2.def
    L7_2 = L7_2.id
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2.last_purchased_at
    L6_2 = L6_2 + A3_2
    if A1_2 <= L6_2 then
      L6_2 = false
      L7_2 = "donate still active"
      return L6_2, L7_2
    end
  end
  L6_2 = true
  return L6_2
end

L4_1.is_available_to_get = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.get_last_action
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = false
    L6_2 = "offer not active"
    return L5_2, L6_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = A0_2.def
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  if A3_2 and A3_2 ~= 0 then
    L6_2 = L5_2 + A3_2
    if A1_2 > L6_2 then
      L6_2 = false
      L7_2 = "card not active"
      return L6_2, L7_2
    end
  end
  L6_2 = A0_2.root
  L6_2 = L6_2.donate
  L6_2 = L6_2[A2_2]
  L6_2 = L6_2.last_purchased_at
  if L5_2 <= L6_2 then
    L6_2 = false
    L7_2 = "update is active"
    return L6_2, L7_2
  end
  L6_2 = L0_1.bonus_cards
  L6_2 = L6_2.by_donate_id
  L7_2 = A0_2.def
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = A0_2.root
  L7_2 = L7_2.bonus_cards
  L8_2 = L7_2
  L7_2 = L7_2.get_update
  L9_2 = L6_2.id
  L10_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 then
    L8_2 = L7_2.def
    L8_2 = L8_2.donate_id
    if L8_2 == A2_2 then
      goto lbl_55
    end
  end
  L8_2 = false
  L9_2 = "update not exist"
  do return L8_2, L9_2 end
  ::lbl_55::
  L8_2 = true
  return L8_2
end

L4_1.is_available_to_update = L5_1

function L5_1(A0_2, A1_2, A2_2)
  A0_2.item_in_hero_pack = A1_2
  A0_2.last_generated_at = A2_2
end

L4_1.set_item_in_hero_pack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_regenerate_item
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = 0
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = A0_2.item_in_hero_pack
  ::lbl_10::
  return L2_2
end

L4_1.get_item_in_hero_pack = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.def
  L3_2 = L3_2.special_rewards
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.type
    L8_2 = L1_1.offer_pack_reward_type
    L8_2 = L8_2.item_quality
    if L7_2 == L8_2 then
      L8_2 = A0_2
      L7_2 = A0_2.get_pack_last_started_at
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A0_2.last_generated_at
      L7_2 = L7_2 > L8_2
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.need_regenerate_item = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.category
  L2_2 = L1_1.item_category_types
  L2_2 = L2_2.parts
  L1_2 = L1_2 == L2_2
  return L1_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  if A1_2 < 1 then
    L4_2 = error
    L5_2 = "not found items"
    L4_2(L5_2)
  end
  L4_2 = {}
  if not A2_2 then
    L5_2 = {}
    A2_2 = L5_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = pairs
  L7_2 = A0_2.root
  L7_2 = L7_2.inventory
  L7_2 = L7_2.items
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L0_1.items
    L11_2 = L11_2.by_id
    L12_2 = tonumber
    L13_2 = L9_2
    L12_2 = L12_2(L13_2)
    L11_2 = L11_2[L12_2]
    L12_2 = L5_1
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L12_2 = L11_2.id
      L12_2 = A2_2[L12_2]
      if not L12_2 then
        L12_2 = L11_2.quality
        if L12_2 == A1_2 then
          L12_2 = L11_2.level
          if L5_2 >= L12_2 then
            L12_2 = A0_2.root
            L12_2 = L12_2.inventory
            L13_2 = L12_2
            L12_2 = L12_2.get_craft_item_available_recursive
            L14_2 = L11_2.id
            L12_2 = L12_2(L13_2, L14_2)
            if L12_2 then
              L12_2 = table
              L12_2 = L12_2.insert
              L13_2 = L4_2
              L14_2 = L11_2
              L12_2(L13_2, L14_2)
            end
          end
        end
      end
    end
  end
  L6_2 = next
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = ipairs
    L7_2 = L0_1.items
    L7_2 = L7_2.by_quality_sorted
    L7_2 = L7_2[A1_2]
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.level
      if L5_2 >= L11_2 then
        L11_2 = L5_1
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L11_2 = L10_2.id
          L11_2 = A2_2[L11_2]
          if not L11_2 then
            L11_2 = L10_2.quality
            if L11_2 == A1_2 then
              L11_2 = table
              L11_2 = L11_2.insert
              L12_2 = L4_2
              L13_2 = L10_2
              L11_2(L12_2, L13_2)
            end
          end
        end
      end
    end
    L6_2 = next
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.generate_item_in_hero_pack
      L8_2 = A1_2 - 1
      L9_2 = A2_2
      L10_2 = A3_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
      return
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L4_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_2.root
    L2_3 = L2_3.inventory
    L3_3 = L2_3
    L2_3 = L2_3.get_items_count
    L4_3 = A0_3.id
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_2.root
    L3_3 = L3_3.inventory
    L4_3 = L3_3
    L3_3 = L3_3.get_items_count
    L5_3 = A1_3.id
    L3_3 = L3_3(L4_3, L5_3)
    if L2_3 == L3_3 then
      L4_3 = A0_3.enhance_value
      if not L4_3 then
        L4_3 = 0
      end
      L5_3 = A1_3.enhance_value
      if not L5_3 then
        L5_3 = 0
      end
      L4_3 = L4_3 > L5_3
      return L4_3
    end
    L4_3 = L2_3 < L3_3
    return L4_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L4_2[1]
  L7_2 = L6_2.id
  A2_2[L7_2] = 1
  L8_2 = A0_2
  L7_2 = A0_2.set_item_in_hero_pack
  L9_2 = L6_2.id
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

L4_1.generate_item_in_hero_pack = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.id
  if L2_2 then
    L2_2 = L0_1
    L3_2 = L2_2
    L2_2 = L2_2.is_artifact_item
    L4_2 = A0_2.id
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      return
    end
  end
  L2_2 = A0_2.amount
  if not L2_2 then
    L2_2 = 1
  end
  L2_2 = L2_2 * A1_2
  A0_2.amount = L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = ipairs
  L6_2 = A4_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.extra_reward_type
    L11_2 = L11_2.rune_rnd
    if L10_2 == L11_2 then
      L10_2 = tonumber
      L11_2 = L9_2.tag
      L10_2 = L10_2(L11_2)
      L11_2 = L3_1.get_rnd_runes
      L12_2 = A1_2
      L13_2 = L10_2
      L14_2 = L9_2.amount
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = ipairs
      L13_2 = L11_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = A2_2.rewards
        L19_2 = {}
        L20_2 = L1_1.reward_type
        L20_2 = L20_2.rune
        L19_2.type = L20_2
        L20_2 = L16_2.id
        L19_2.id = L20_2
        L19_2.level = 1
        L20_2 = L16_2.amount
        L19_2.amount = L20_2
        L17_2(L18_2, L19_2)
      end
      L12_2 = L3_1.register_rnd_runes
      L13_2 = A2_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = ipairs
  L6_2 = A4_2.special_rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L1_1.offer_pack_reward_type
    L11_2 = L11_2.pair_chest
    if L10_2 == L11_2 then
      L10_2 = L0_1.pair_chests
      L10_2 = L10_2.by_id
      L11_2 = L9_2.id
      L10_2 = L10_2[L11_2]
      if not L10_2 then
        L11_2 = A2_2.throw
        L12_2 = "chest not found"
        L11_2(L12_2)
      end
      L11_2 = A1_2.ds
      L11_2 = L11_2.pair_chests
      L12_2 = L10_2.id
      L11_2 = L11_2[L12_2]
      L13_2 = L11_2
      L12_2 = L11_2.on_chest_got
      L14_2 = A3_2
      L15_2 = L10_2.play_along
      L12_2(L13_2, L14_2, L15_2)
      A2_2.force_checker = "chest_select"
    else
      L10_2 = L9_2.type
      L11_2 = L1_1.offer_pack_reward_type
      L11_2 = L11_2.item_quality
      if L10_2 == L11_2 then
        L11_2 = A0_2
        L10_2 = A0_2.get_item_in_hero_pack
        L12_2 = A3_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L0_1.items
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L10_2]
        if not L11_2 then
          L11_2 = A2_2.throw
          L12_2 = "item not generated"
          L11_2(L12_2)
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A2_2.rewards
        L13_2 = {}
        L14_2 = L1_1.reward_type
        L14_2 = L14_2.item
        L13_2.type = L14_2
        L14_2 = L9_2.amount
        if not L14_2 then
          L14_2 = 1
        end
        L13_2.amount = L14_2
        L13_2.id = L10_2
        L11_2(L12_2, L13_2)
      else
        L10_2 = L9_2.type
        L11_2 = L1_1.offer_pack_reward_type
        L11_2 = L11_2.skin_silver_shop
        if L10_2 ~= L11_2 then
          L10_2 = L9_2.type
          L11_2 = L1_1.offer_pack_reward_type
          L11_2 = L11_2.skin_gold_shop
          if L10_2 ~= L11_2 then
            L10_2 = L9_2.type
            L11_2 = L1_1.offer_pack_reward_type
            L11_2 = L11_2.skin_royal_shop
            if L10_2 ~= L11_2 then
              goto lbl_182
            end
          end
        end
        L10_2 = A1_2.ds
        L10_2 = L10_2.user
        L10_2 = L10_2.pvp_arena
        L11_2 = L10_2
        L10_2 = L10_2.get_current_league
        L12_2 = A1_2.exec_time
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = 1
        L12_2 = L0_1.pvp_arena_leagues
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L10_2]
        if L12_2 then
          L13_2 = L12_2.chest_level
          L11_2 = L13_2 or L11_2
          if not L13_2 then
          end
        end
        L13_2 = L9_2.amount
        if not L13_2 then
          L13_2 = 1
        end
        L14_2 = L2_1.generate
        L15_2 = A1_2
        L16_2 = {}
        L17_2 = L1_1.offer_pack_reward_type
        L18_2 = L9_2.type
        L17_2 = L17_2[L18_2]
        L16_2.type = L17_2
        L16_2.level = L11_2
        L16_2.mechanics = "offer_pack"
        L17_2 = A2_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L15_2 = ipairs
        L16_2 = L14_2
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L6_1
          L21_2 = L19_2
          L22_2 = L13_2
          L20_2(L21_2, L22_2)
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = A2_2.rewards
          L22_2 = L19_2
          L20_2(L21_2, L22_2)
        end
        L15_2 = {}
        L15_2.rewards = L14_2
        L16_2 = L1_1.offer_pack_reward_type
        L17_2 = L9_2.type
        L16_2 = L16_2[L17_2]
        L15_2.type = L16_2
        L16_2 = L13_2 or L16_2
        if not (1 < L13_2) or not L13_2 then
          L16_2 = nil
        end
        L15_2.chest_count = L16_2
        A2_2.chest_drop = L15_2
        goto lbl_185
        ::lbl_182::
        L10_2 = A2_2.throw
        L11_2 = "unknown reward type"
        L10_2(L11_2)
      end
    end
    ::lbl_185::
  end
end

L4_1.defult_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.get_last_action
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.red_envelope_type
  L5_2 = L5_2._tostring
  L6_2 = L4_2.def
  L6_2 = L6_2.type
  L5_2 = L5_2[L6_2]
  L6_2 = L0_1.red_envelope_all_rewards
  L6_2 = L6_2.by_name
  L6_2 = L6_2[L5_2]
  L6_2 = L6_2.rewards
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.product_id
    L13_2 = A2_2.id
    if L12_2 == L13_2 then
      L12_2 = L11_2
      L13_2 = L4_2.def
      L13_2 = L13_2.type
      return L12_2, L13_2
    end
  end
end

L4_1.get_red_envelope_pack_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.get_red_envelope_pack_rewards
  L7_2 = A1_2
  L8_2 = A4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L7_2 = A2_2.throw
    L8_2 = "rewards for product not found"
    L7_2(L8_2)
  end
  L7_2 = L0_1.pair_chests
  L7_2 = L7_2.by_id
  L8_2 = L5_2.chest_id
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    L8_2 = A2_2.throw
    L9_2 = "chest not found"
    L8_2(L9_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.pair_chests
  L9_2 = L7_2.id
  L8_2 = L8_2[L9_2]
  L10_2 = L8_2
  L9_2 = L8_2.on_chest_got
  L11_2 = A3_2
  L12_2 = L7_2.play_along
  L9_2(L10_2, L11_2, L12_2)
  A2_2.force_checker = "chest_select"
  L9_2 = L5_2.envelope_id
  if not L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "not found red_envelope reward"
    L9_2(L10_2)
  end
  L9_2 = {}
  L10_2 = L1_1.mail_type
  L10_2 = L10_2.default
  L9_2.type = L10_2
  L9_2.accept_action = "red_envelope_share"
  L9_2.created_at = A3_2
  L10_2 = L0_1.settings
  L10_2 = L10_2.red_envelope_mail_lifetime
  L10_2 = A3_2 + L10_2
  L9_2.remove_at = L10_2
  L10_2 = {}
  L10_2.chest_icon = "pairs"
  L10_2.red_envelope_type = L6_2
  L11_2 = L5_2.envelope_id
  L10_2.red_envelope_id = L11_2
  L10_2.button = "red_envelope.button_send"
  L9_2.text_params = L10_2
  L10_2 = A1_2.ds
  L10_2 = L10_2.inbox
  L11_2 = L10_2
  L10_2 = L10_2.add_mail
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L4_1.red_envelope_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = ipairs
  L6_2 = A4_2.items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.bonus_card_items
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    L11_2 = A1_2.ds
    L11_2 = L11_2.bonus_cards
    L12_2 = L11_2
    L11_2 = L11_2.add
    L13_2 = L10_2.name
    L14_2 = A4_2.length
    L14_2 = A3_2 + L14_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L6_2 = A0_2.def
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L5_2.last_mail_at = 0
  L5_2 = A0_2.root
  L5_2 = L5_2.bonus_cards
  L6_2 = L5_2
  L5_2 = L5_2.try_create_card_mail_rewards
  L7_2 = A1_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.inbox
  L6_2 = L5_2
  L5_2 = L5_2.get_bonus_card_end_mail_id
  L7_2 = A4_2.id
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = A0_2.root
    L6_2 = L6_2.inbox
    L7_2 = L6_2
    L6_2 = L6_2.remove_mail
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L4_1.bonus_card_purchase = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A4_2.card_id
  L6_2 = L0_1.bonus_cards
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L7_2 = A0_2.root
  L7_2 = L7_2.offer_shop
  L8_2 = L7_2
  L7_2 = L7_2.get_for_donate
  L9_2 = {}
  L10_2 = L6_2.donate_id
  L9_2.id = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.is_available_to_update
  L10_2 = A3_2
  L11_2 = A4_2.donate_id
  L12_2 = L6_2.length
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  if not L8_2 then
    L8_2 = A2_2.throw
    L9_2 = "fail update card"
    L8_2(L9_2)
  end
  L8_2 = A0_2.root
  L8_2 = L8_2.donate
  L9_2 = L6_2.donate_id
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.last_purchased_at
  L9_2 = L6_2.length
  L8_2 = L8_2 + L9_2
  L9_2 = ipairs
  L10_2 = A4_2.bonus_items
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L0_1.bonus_card_items
    L14_2 = L14_2.by_id
    L14_2 = L14_2[L13_2]
    L15_2 = A1_2.ds
    L15_2 = L15_2.bonus_cards
    L16_2 = L15_2
    L15_2 = L15_2.add
    L17_2 = L14_2.name
    L18_2 = L8_2
    L15_2(L16_2, L17_2, L18_2)
  end
  L9_2 = A0_2.root
  L9_2 = L9_2.bonus_cards
  L10_2 = L9_2
  L9_2 = L9_2.get_update
  L11_2 = L5_2
  L12_2 = A3_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  if L9_2 then
    L10_2 = L9_2.bonus
    L10_2 = L10_2[1]
    if L10_2 then
      L10_2 = L9_2.bonus
      L10_2 = L10_2[1]
      L10_2 = L10_2.name
      if L10_2 == "spaceport_attempts" then
        L10_2 = A1_2.ds
        L10_2 = L10_2.user
        L10_2 = L10_2.spaceport
        L11_2 = L10_2
        L10_2 = L10_2.add_bonus_resets
        L12_2 = L9_2.bonus
        L12_2 = L12_2[1]
        L12_2 = L12_2.value
        L10_2(L11_2, L12_2)
      else
        L10_2 = L9_2.bonus
        L10_2 = L10_2[1]
        L10_2 = L10_2.name
        if L10_2 == "paragon_attempts" then
          L10_2 = A1_2.ds
          L10_2 = L10_2.paragon
          L11_2 = L10_2
          L10_2 = L10_2.add_bonus_resets
          L12_2 = L9_2.bonus
          L12_2 = L12_2[1]
          L12_2 = L12_2.value
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
end

L4_1.bonus_card_update = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L4_2 = A0_2.get_pack_def
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A2_2.throw
    L6_2 = "not fund pack_def"
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_available_to_get
  L7_2 = A3_2
  L8_2 = L4_2.available_purchase_count
  L9_2 = L4_2.length
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    L7_2 = A2_2.throw
    L8_2 = "not available: "
    L9_2 = L6_2
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
  end
  L7_2 = A0_2.def
  L7_2 = L7_2.action_name
  if L7_2 == "offer_shop_red_envelope" then
    L8_2 = A0_2
    L7_2 = A0_2.red_envelope_purchase
    L9_2 = A1_2
    L10_2 = A2_2
    L11_2 = A3_2
    L12_2 = L4_2
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L7_2 = A0_2.def
    L7_2 = L7_2.action_name
    if L7_2 == "offer_shop_cards_pack" then
      L7_2 = L0_1.bonus_cards
      L7_2 = L7_2.by_donate_id
      L8_2 = A0_2.def
      L8_2 = L8_2.id
      L7_2 = L7_2[L8_2]
      if L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.bonus_card_purchase
        L9_2 = A1_2
        L10_2 = A2_2
        L11_2 = A3_2
        L12_2 = L4_2
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      else
        L8_2 = A0_2
        L7_2 = A0_2.bonus_card_update
        L9_2 = A1_2
        L10_2 = A2_2
        L11_2 = A3_2
        L12_2 = L4_2
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      end
    else
      L8_2 = A0_2
      L7_2 = A0_2.defult_purchase
      L9_2 = A1_2
      L10_2 = A2_2
      L11_2 = A3_2
      L12_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L7_2 = A0_2.def
  L7_2 = L7_2.action_name
  if L7_2 == "offer_shop_diamonds_fund" then
    L7_2 = A1_2.ds
    L7_2 = L7_2.offer_shop
    L8_2 = L7_2
    L7_2 = L7_2.on_diamonds_fund_purchase
    L7_2(L8_2)
  else
    L7_2 = A0_2.def
    L7_2 = L7_2.action_name
    if L7_2 == "offer_shop_energy_fund" then
      L7_2 = A1_2.ds
      L7_2 = L7_2.offer_shop
      L8_2 = L7_2
      L7_2 = L7_2.on_res_fund_purchase
      L9_2 = "energy"
      L7_2(L8_2, L9_2)
    else
      L7_2 = A0_2.def
      L7_2 = L7_2.action_name
      if L7_2 == "offer_shop_mana_fund" then
        L7_2 = A1_2.ds
        L7_2 = L7_2.offer_shop
        L8_2 = L7_2
        L7_2 = L7_2.on_res_fund_purchase
        L9_2 = "mana"
        L7_2(L8_2, L9_2)
      else
        L7_2 = A0_2.def
        L7_2 = L7_2.action_name
        if L7_2 == "offer_shop_essence_fund" then
          L7_2 = A1_2.ds
          L7_2 = L7_2.offer_shop
          L8_2 = L7_2
          L7_2 = L7_2.on_res_fund_purchase
          L9_2 = "essence"
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L7_2 = L4_2.converter_stones
  if L7_2 then
    L7_2 = L4_2.converter_stones
    if 0 < L7_2 then
      L7_2 = A1_2.ds
      L7_2 = L7_2.actions
      L8_2 = L7_2
      L7_2 = L7_2.get
      L9_2 = "quantum_converter"
      L10_2 = A3_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = L7_2.active
      if L8_2 then
        L8_2 = {}
        L9_2 = L1_1.reward_type
        L9_2 = L9_2.converter_stone
        L8_2.type = L9_2
        L9_2 = L4_2.converter_stones
        L8_2.amount = L9_2
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.rewards
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.set_taken
  L10_2 = A0_2
  L9_2 = A0_2.get_curr_taken
  L11_2 = A3_2
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2 + 1
  L7_2(L8_2, L9_2)
  A0_2.last_taken_at = A3_2
end

L4_1.do_purchase = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L2_2 = A0_2.def
  L2_2 = L2_2.action_name
  if L2_2 == "offer_shop_daily_pack" then
    L2_2 = L0_1.daily_offer_items
    L2_2 = L2_2.by_pack_id
    L4_2 = A0_2
    L3_2 = A0_2.get_last_reward_pack
    L3_2 = L3_2(L4_2)
    L1_2 = L2_2[L3_2]
  else
    L2_2 = A0_2.def
    L2_2 = L2_2.action_name
    if L2_2 == "offer_shop_cards_pack" then
      L2_2 = L0_1.bonus_cards
      L2_2 = L2_2.by_donate_id
      L3_2 = A0_2.def
      L3_2 = L3_2.id
      L1_2 = L2_2[L3_2]
      if not L1_2 then
        L2_2 = L0_1.bonus_cards_update
        L2_2 = L2_2.by_donate_id
        L3_2 = A0_2.def
        L3_2 = L3_2.id
        L1_2 = L2_2[L3_2]
      end
    end
  end
  return L1_2
end

L4_1.get_pack_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.reward_packs
  if L2_2 == 0 then
    A0_2.reward_packs = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.reward_packs
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    A0_2.reward_packs = L2_2
  end
end

L4_1.set_reward_pack = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L2_2 = ""
  L3_2 = 0
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = A0_2.reward_packs
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    if L3_2 == 0 then
      L1_2 = L7_2
    end
    if 0 < L3_2 then
      L8_2 = L2_2
      if 1 < L3_2 then
        L9_2 = ";"
        if L9_2 then
          goto lbl_24
        end
      end
      L9_2 = ""
      ::lbl_24::
      L10_2 = L7_2
      L2_2 = L8_2 .. L9_2 .. L10_2
    end
    L3_2 = L3_2 + 1
  end
  A0_2.reward_packs = L2_2
  L4_2 = tonumber
  L5_2 = L1_2
  return L4_2(L5_2)
end

L4_1.get_last_reward_pack = L7_1
return L4_1
