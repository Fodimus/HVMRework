local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.simple"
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
L4_1.name = "offer_return"
L5_1 = 86400

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.apply_at
    if 0 < L3_2 then
      L3_2 = {}
      L4_2 = L2_2.name
      L3_2.name = L4_2
      L3_2.def = L2_2
      L3_2.mul = 1
      L3_2.active = true
      L4_2 = A0_2.apply_at
      L3_2.start_at = L4_2
      L3_2.end_at = nil
      return L3_2
    else
      L3_2 = {}
      L4_2 = L2_2.name
      L3_2.name = L4_2
      L3_2.def = L2_2
      L3_2.mul = 1
      L3_2.active = true
      L4_2 = A0_2.started_at
      L3_2.start_at = L4_2
      L4_2 = A0_2.started_at
      L5_2 = L2_2.length
      L4_2 = L4_2 + L5_2
      L3_2.end_at = L4_2
      return L3_2
    end
  end
  L3_2 = {}
  L4_2 = A0_2.name
  L3_2.name = L4_2
  L3_2.def = L2_2
  L3_2.active = false
  return L3_2
end

L4_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.apply_at
  if 0 < L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = A0_2.started_at
  if 0 < L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_def
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.started_at
    L4_2 = L2_2.length
    L3_2 = L3_2 + L4_2
    L3_2 = A1_2 <= L3_2
    return L3_2
  end
  L2_2 = false
  return L2_2
end

L4_1.is_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.last_login_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.intro
  if L2_2 < 100 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L2_2.level
  if L3_2 < L4_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.last_login_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_1.action_settings
  L4_2 = L4_2.return_offer_offline_days
  L5_2 = L5_1
  L4_2 = L4_2 * L5_2
  L5_2 = L3_2 > L4_2
  return L5_2
end

L4_1.need_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_chest
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.process_login = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.exec_time
  A0_2.apply_at = L2_2
  A0_2.started_at = 0
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1
  L4_2 = L3_2
  L3_2 = L3_2.get_action_extra_data
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.offer_variant
  if not L4_2 then
    L4_2 = 1
  end
  A0_2.offer_id = L4_2
  L4_2 = A1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = 1
  L6_2 = ipairs
  L7_2 = L2_1.chest_return_rewards
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.level_to
    if L11_2 then
      L11_2 = L10_2.level_to
      if not (L4_2 <= L11_2) then
        goto lbl_36
      end
    end
    L5_2 = L10_2.id
    do break end
    ::lbl_36::
  end
  A0_2.chest_idx = L5_2
  A0_2.rewards_taken = 0
end

L4_1.start_chest = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  A0_2.apply_at = 0
  L2_2 = A1_2.exec_time
  A0_2.started_at = L2_2
end

L4_1.start_offer = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = L2_1.offer_return_params
  L5_2 = L5_2.by_id
  L6_2 = A0_2.offer_id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.subscribe
  if L5_2 then
    L7_2 = ipairs
    L8_2 = L5_2.offers
    L8_2 = L8_2.by_id_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.stone_id
      L3_2[L10_2] = L12_2
      L12_2 = L11_2.donate_id
      L4_2[L10_2] = L12_2
      L12_2 = {}
      L2_2[L10_2] = L12_2
      L12_2 = L2_1
      L13_2 = L12_2
      L12_2 = L12_2.get_hero_with_stone
      L14_2 = L11_2.stone_id
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = A0_2.root
      L13_2 = L13_2.heroes
      L14_2 = L12_2.id
      L13_2 = L13_2[L14_2]
      L14_2 = L13_2 or L14_2
      if L13_2 then
        L15_2 = L13_2
        L14_2 = L13_2.is_unlocked
        L14_2 = L14_2(L15_2)
      end
      if L14_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L2_2[L10_2]
        L17_2 = {}
        L18_2 = L3_1.reward_type
        L18_2 = L18_2.item
        L17_2.type = L18_2
        L19_2 = L13_2
        L18_2 = L13_2.get_stones_for_open
        L18_2 = L18_2(L19_2)
        L17_2.amount = L18_2
        L18_2 = L11_2.stone_id
        L17_2.id = L18_2
        L15_2(L16_2, L17_2)
      else
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L2_2[L10_2]
        L17_2 = {}
        L18_2 = L3_1.reward_type
        L18_2 = L18_2.hero
        L17_2.type = L18_2
        L18_2 = L13_2.id
        L17_2.id = L18_2
        L18_2 = math
        L18_2 = L18_2.max
        L19_2 = L13_2.def
        L19_2 = L19_2.initial_stars
        L20_2 = 3
        L18_2 = L18_2(L19_2, L20_2)
        L17_2.stars = L18_2
        L15_2(L16_2, L17_2)
      end
      L15_2 = A1_2.ds
      L15_2 = L15_2.donate
      L16_2 = L5_2.subscribe
      L15_2 = L15_2[L16_2]
      L17_2 = L15_2
      L16_2 = L15_2.get_geo_info
      L18_2 = L5_2.subscribe
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L16_2.enabled
      if L17_2 then
        L17_2 = L16_2.enabled
        L18_2 = L5_2.subscribe
        if L17_2 ~= L18_2 then
          L6_2 = L16_2.enabled
          L17_2 = A1_2.ds
          L17_2 = L17_2.donate
          L15_2 = L17_2[L6_2]
        end
      end
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L2_2[L10_2]
      L19_2 = {}
      L20_2 = L3_1.reward_type
      L20_2 = L20_2.none
      L19_2.type = L20_2
      L19_2.tag = "subscribe"
      L19_2.id = L6_2
      L17_2(L18_2, L19_2)
    end
  end
  L7_2 = L2_2
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = L6_2
  return L7_2, L8_2, L9_2, L10_2
end

L4_1.get_rewards = L6_1

function L6_1(A0_2, A1_2)
  A0_2.reward_idx = A1_2
end

L4_1.set_reward_idx = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2.reward_idx
  L6_2 = A0_2
  L5_2 = A0_2.get_rewards
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2[L4_2]
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.none
    if L11_2 == L12_2 then
      L11_2 = L10_2.id
      L12_2 = A1_2.ds
      L12_2 = L12_2.donate
      L12_2 = L12_2[L11_2]
      L14_2 = L12_2
      L13_2 = L12_2.is_subscribe
      L13_2 = L13_2(L14_2)
      if L13_2 then
        L14_2 = L12_2
        L13_2 = L12_2.calcuate_expires
        L15_2 = A3_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = A1_2.data_storage
        L15_2 = L14_2
        L14_2 = L14_2.set
        L16_2 = "donate"
        L17_2 = L11_2
        L18_2 = "expires_at"
        L19_2 = L13_2
        L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
        L14_2 = A1_2.data_storage
        L15_2 = L14_2
        L14_2 = L14_2.set
        L16_2 = "donate"
        L17_2 = L11_2
        L18_2 = "last_purchased_at"
        L19_2 = A3_2
        L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
        L14_2 = {}
        L16_2 = L12_2
        L15_2 = L12_2.get_gems_for_purchase
        L17_2 = A3_2
        L15_2 = L15_2(L16_2, L17_2)
        L14_2.amount = L15_2
        L15_2 = L3_1.reward_type
        L15_2 = L15_2.gems
        L14_2.type = L15_2
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = A2_2.rewards
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
      end
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.on_take_reward
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
end

L4_1.do_purchase = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2.rewards_taken
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.rewards_taken
    if L1_2 == 0 then
      L1_2 = {}
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.rewards_taken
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

L4_1.get_rewards_taken = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards_taken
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
  A0_2.rewards_taken = L3_2
end

L4_1.on_take_reward = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards_taken
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.is_element_in_table
  L4_2 = L2_2
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L4_1.is_taken = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = L2_1.chest_return_rewards
  L2_2 = L2_2.by_id
  L3_2 = A0_2.chest_idx
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.variants
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = {}
      L9_2 = L7_2.type
      L8_2.type = L9_2
      L9_2 = L7_2.amount
      L8_2.amount = L9_2
      L9_2 = L7_2.id
      L8_2.id = L9_2
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  return L1_2
end

L4_1.get_chest_rewards = L6_1
return L4_1
