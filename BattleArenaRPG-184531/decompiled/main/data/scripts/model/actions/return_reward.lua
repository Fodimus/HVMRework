local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.actions.bulks_action"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = require
L7_1 = "model.actions.base"
L6_1, L7_1, L8_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1, L8_1)
L5_1.name = "return_reward"
L6_1 = L4_1.get_next_reward_index
L5_1.get_next_reward_index = L6_1
L6_1 = L4_1.is_bulk_reward_available
L5_1.is_bulk_reward_available = L6_1
L6_1 = L4_1.get_bulk_reward
L5_1.get_bulk_reward = L6_1
L6_1 = L4_1.get_relic_item_id
L5_1.get_relic_item_id = L6_1
L6_1 = L4_1.get_all_rewards
L5_1.get_all_rewards = L6_1
L6_1 = L4_1.get_items_to_give
L5_1.get_items_to_give = L6_1
L6_1 = L4_1.encode_items
L5_1.encode_items = L6_1
L6_1 = L4_1.bulk_reward_taken
L5_1.bulk_reward_taken = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = assert
    L8_2 = L6_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    L8_2 = L8_2 == L9_2
    L7_2(L8_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2.id
    L10_2 = ":"
    L11_2 = L6_2.amount
    if not L11_2 then
      L11_2 = 1
    end
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = L1_2
  L4_2 = ";"
  return L2_2(L3_2, L4_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 ~= "string" then
    L1_2 = {}
    return L1_2
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L5_2
    L8_2 = "(%d+):(%d+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L6_2 = L8_2
    L8_2 = L0_1.items
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L6_2]
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = {}
      L11_2 = L3_1.reward_type
      L11_2 = L11_2.item
      L10_2.type = L11_2
      L10_2.id = L6_2
      L11_2 = tonumber
      L12_2 = L7_2
      L11_2 = L11_2(L12_2)
      L10_2.amount = L11_2
      L8_2(L9_2, L10_2)
    else
      L8_2 = log
      L8_2 = L8_2.error
      L9_2 = "unknown item:"
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  return L1_2
end

function L8_1(A0_2)
  local L1_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L1_2 = L1_2.return_reward
  return L1_2
end

L5_1.get_def = L8_1

function L8_1()
  local L0_2, L1_2
  L0_2 = L0_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L5_1.day_reset_time = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = L5_1.name
  L3_2.name = L4_2
  L3_2.def = L2_2
  L4_2 = L0_1.sales
  L4_2 = L4_2.by_id
  L5_2 = assert
  L6_2 = L2_2.sale_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2[L5_2]
  L3_2.sale_def = L4_2
  L3_2.mul = 1
  L3_2.active = false
  L3_2.accepted = false
  if L2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_active
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L0_1.units
      L4_2 = L4_2.by_id
      L5_2 = A0_2.hero_id
      L4_2 = L4_2[L5_2]
      L5_2 = L4_2.soul_stone_id
      L3_2.active = true
      L6_2 = A0_2.items_generated_at
      L3_2.start_at = L6_2
      L6_2 = A0_2.items_generated_at
      L7_2 = L2_2.length
      L6_2 = L6_2 + L7_2
      L3_2.end_at = L6_2
      L7_2 = A0_2
      L6_2 = A0_2.is_completed
      L8_2 = A1_2
      L6_2 = L6_2(L7_2, L8_2)
      L3_2.completed = L6_2
      L7_2 = A0_2
      L6_2 = A0_2.is_hi_level
      L6_2 = L6_2(L7_2)
      L3_2.unlimited_skillpoints = L6_2
      L6_2 = setmetatable
      L7_2 = {}
      L7_2.item_id = L5_2
      L8_2 = {}
      L9_2 = L3_2.sale_def
      L8_2.__index = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L3_2.sale_def = L6_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_accepted
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L3_2.active = false
    L3_2.accepted = true
    L4_2 = A0_2.hero_id
    L3_2.hero_id = L4_2
    L4_2 = A0_2.accepted_at
    L5_2 = L0_1.action_settings
    L5_2 = L5_2.return_reward_accept_time
    L4_2 = L4_2 + L5_2
    L3_2.end_at = L4_2
  end
  return L3_2
end

L5_1.get_info = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.items_generated_at
  if L2_2 ~= 0 then
    L3_2 = A0_2
    L2_2 = A0_2.get_info
    L4_2 = A0_2.items_generated_at
    return L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.get_info_for_donate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.return_reward
  L3_2 = A0_2.items_generated_at
  L3_2 = A1_2 >= L3_2
  return L3_2
end

L5_1.is_active = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.can_start
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.is_accepted = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.return_reward
  L3_2 = L2_2.sale
  L4_2 = A0_2.last_bulk_reward_taken
  L5_2 = L3_2.variants
  L5_2 = #L5_2
  if L4_2 >= L5_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L5_1.is_completed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.return_reward_available
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.items_generated_at
  if 0 < L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.accepted_at
  if 0 < L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = assert
  L3_2 = L0_1.actions
  L3_2 = L3_2.by_name
  L3_2 = L3_2.return_reward
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L2_2.level
  L3_2 = L3_2 >= L4_2
  return L3_2
end

L5_1.need_accept = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.items_generated_at
  if 0 < L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.accepted_at
  if L2_2 == 0 then
    L3_2 = false
    return L3_2
  end
  if A1_2 < L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.return_reward_accept_time
  L3_2 = L2_2 + L3_2
  if A1_2 > L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  L5_2 = L3_2 - A1_2
  return L4_2, L5_2
end

L5_1.can_start = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.can_start
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "can not start"
    L4_2(L5_2)
  end
  A0_2.items_generated_at = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L4_2 = L4_2(L5_2)
  A2_2.rewards = L4_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A2_2
    L10_2 = A2_2.add_item
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
  A0_2.rewards = 0
  L6_2 = A0_2
  L5_2 = A0_2.set_items_to_give
  L7_2 = A1_2.exec_time
  L5_2(L6_2, L7_2)
end

L5_1.start = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.need_accept
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "can not accept"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.generate_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.accepted_at = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.emmit_event
  L6_2 = {}
  L6_2.name = "action_accepted"
  L7_2 = A0_2.name
  L6_2.action = L7_2
  L4_2(L5_2, L6_2)
end

L5_1.accept = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.unit_id
  L2_2 = L2_2 ~= A1_2
  return L2_2
end

L5_1.was_used_recently = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.accept_level
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.return_reward_level
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L5_1.is_hi_level = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.items_generated_at
  if L2_2 == 0 or A1_2 < L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_hi_level
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L0_1.actions
  L3_2 = L3_2.by_name
  L3_2 = L3_2.return_reward
  L4_2 = L3_2.length
  L4_2 = L2_2 + L4_2
  if A1_2 < L4_2 then
    L5_2 = true
    L6_2 = L4_2 - A1_2
    return L5_2, L6_2
  end
  L5_2 = false
  return L5_2
end

L5_1.unlimited_skillpoints = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1
  L2_2 = A0_2.rewards
  return L1_2(L2_2)
end

L5_1.get_rewards = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = L0_1.hero_equipment_slots
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = 1
  L5_2 = A1_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = ipairs
  L7_2 = L3_2.ranks
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = log
    L11_2 = L11_2.debug
    L12_2 = "check rank"
    L13_2 = L9_2
    L14_2 = L5_2
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = false
    L12_2 = 1
    L13_2 = L3_1.hero_equipment_slots
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = "equip"
      L17_2 = L15_2
      L18_2 = "_id"
      L16_2 = L16_2 .. L17_2 .. L18_2
      L16_2 = L10_2[L16_2]
      if L16_2 then
        L17_2 = log
        L17_2 = L17_2.debug
        L18_2 = "check item_id:"
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
        L17_2 = L0_1.items
        L17_2 = L17_2.by_id
        L17_2 = L17_2[L16_2]
        if L17_2 then
          L18_2 = L17_2.level
          if L5_2 < L18_2 then
            L11_2 = true
            break
          end
        else
          L18_2 = log
          L18_2 = L18_2.debug
          L19_2 = "unknown item"
          L20_2 = L16_2
          L18_2(L19_2, L20_2)
        end
      end
    end
    if L11_2 then
      break
    end
    L4_2 = L9_2
  end
  return L4_2
end

L5_1.find_last_rank = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L0_1.action_settings
  L5_2 = L5_2.return_reward_units
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.model
    L9_2 = L9_2.heroes
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2
    L9_2 = L9_2.is_unlocked
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = #L3_2
  if L4_2 == 0 then
    L4_2 = L0_1.action_settings
    L3_2 = L4_2.return_reward_units
  end
  L4_2 = A1_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random_element
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = assert
  L6_2 = L0_1.units
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.soul_stone
  L7_2 = {}
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = L7_2
  L10_2 = {}
  L11_2 = L3_1.reward_type
  L11_2 = L11_2.item
  L10_2.type = L11_2
  L11_2 = L6_2.id
  L10_2.id = L11_2
  L10_2.amount = 10
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.team
  L8_2 = L8_2.level
  L10_2 = A0_2
  L9_2 = A0_2.find_last_rank
  L11_2 = A1_2
  L12_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = log
  L10_2 = L10_2.debug
  L11_2 = "max_rank:"
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = {}
  L11_2 = L0_1.hero_equipment_slots
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L4_2]
  while true do
    L12_2 = #L10_2
    if not (L12_2 < 6 and 0 < L9_2) then
      break
    end
    L12_2 = 1
    L13_2 = L3_1.hero_equipment_slots
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = L11_2.ranks
      L16_2 = L16_2[L9_2]
      L17_2 = "equip"
      L18_2 = L15_2
      L19_2 = "_id"
      L17_2 = L17_2 .. L18_2 .. L19_2
      L16_2 = L16_2[L17_2]
      if L16_2 then
        L17_2 = L0_1.items
        L17_2 = L17_2.by_id
        L17_2 = L17_2[L16_2]
        if L17_2 then
          L18_2 = L17_2.level
          if L8_2 >= L18_2 then
            L18_2 = #L10_2
            if L18_2 < 6 then
              L18_2 = table
              L18_2 = L18_2.insert
              L19_2 = L10_2
              L20_2 = L17_2
              L18_2(L19_2, L20_2)
            end
          end
        end
      end
    end
    L9_2 = L9_2 - 1
  end
  L12_2 = table
  L12_2 = L12_2.sort
  L13_2 = L10_2
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L12_2(L13_2, L14_2)
  L12_2 = ipairs
  L13_2 = L10_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L7_2
    L19_2 = {}
    L20_2 = L3_1.reward_type
    L20_2 = L20_2.item
    L19_2.type = L20_2
    L20_2 = L16_2.id
    L19_2.id = L20_2
    L19_2.amount = 1
    L17_2(L18_2, L19_2)
  end
  L12_2 = L0_1.action_settings
  L12_2 = L12_2.return_reward_level
  L12_2 = L8_2 >= L12_2
  L13_2 = 5
  L14_2 = #L7_2
  if L13_2 >= L14_2 then
    L14_2 = #L7_2
    L13_2 = L14_2 + 1
  end
  L14_2 = table
  L14_2 = L14_2.insert
  L15_2 = L7_2
  L16_2 = L13_2
  L17_2 = {}
  L18_2 = L3_1.reward_type
  L18_2 = L18_2.item
  L17_2.type = L18_2
  L18_2 = L0_1.action_settings
  L18_2 = L18_2.return_reward_exp_item
  L17_2.id = L18_2
  if L12_2 then
    L18_2 = L0_1.action_settings
    L18_2 = L18_2.return_reward_exp_amount_hi
    if L18_2 then
      goto lbl_155
    end
  end
  L18_2 = L0_1.action_settings
  L18_2 = L18_2.return_reward_exp_amount_lo
  ::lbl_155::
  L17_2.amount = L18_2
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = L6_1
  L15_2 = L7_2
  L14_2 = L14_2(L15_2)
  A0_2.rewards = L14_2
  A0_2.accept_level = L8_2
  A0_2.hero_id = L4_2
end

L5_1.generate_rewards = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = assert
  L4_2 = L2_2.sale_def
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.bulks
  L4_2 = {}
  L5_2 = A0_2.hero_id
  L7_2 = A0_2
  L6_2 = A0_2.find_last_rank
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.get_context
  L8_2 = L8_2(L9_2)
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L6_2 = L6_2 + 1
  L7_2 = L0_1.hero_equipment_slots
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L5_2]
  L7_2 = L7_2.ranks
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L6_2 = L6_2 - 1
    L8_2 = L0_1.hero_equipment_slots
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L5_2]
    L8_2 = L8_2.ranks
    L7_2 = L8_2[L6_2]
  end
  L8_2 = {}
  L9_2 = {}
  if L7_2 then
    L10_2 = 1
    L11_2 = 6
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = "equip"
      L15_2 = L13_2
      L16_2 = "_id"
      L14_2 = L14_2 .. L15_2 .. L16_2
      L15_2 = L7_2[L14_2]
      L9_2[L15_2] = true
    end
  end
  L10_2 = {}
  L11_2 = pairs
  L12_2 = L9_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L0_1.items
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L14_2]
    L17_2 = L16_2.quality
    L18_2 = L16_2.quality
    L18_2 = L10_2[L18_2]
    if not L18_2 then
      L18_2 = {}
    end
    L10_2[L17_2] = L18_2
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L16_2.quality
    L18_2 = L10_2[L18_2]
    L19_2 = {}
    L19_2.item_id = L14_2
    L17_2(L18_2, L19_2)
  end
  L11_2 = {}
  L12_2 = pairs
  L13_2 = L10_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = table
    L17_2 = L17_2.insert
    L18_2 = L11_2
    L19_2 = {}
    L19_2.quality = L15_2
    L19_2.items = L16_2
    L17_2(L18_2, L19_2)
  end
  L12_2 = table
  L12_2 = L12_2.sort
  L13_2 = L11_2
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.quality
    L3_3 = A1_3.quality
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L12_2(L13_2, L14_2)
  L12_2 = 0
  L13_2 = 1
  L14_2 = #L3_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L17_2 = L3_2[L16_2]
    if 0 < L17_2 then
      L17_2 = L0_1.bulks
      L17_2 = L17_2.by_id
      L18_2 = L3_2[L16_2]
      L17_2 = L17_2[L18_2]
      L18_2 = L17_2.type
      L19_2 = L3_1.reward_type
      L19_2 = L19_2.relic
      if L18_2 ~= L19_2 then
        L18_2 = L17_2.pack
        L18_2 = #L18_2
        L12_2 = L12_2 + L18_2
      end
    end
  end
  L13_2 = {}
  L14_2 = 0
  while true do
    L15_2 = #L13_2
    if not (L12_2 > L15_2) then
      break
    end
    L14_2 = L14_2 + 1
    L15_2 = L11_2[L14_2]
    L15_2 = L15_2.items
    L16_2 = #L15_2
    L17_2 = #L13_2
    L17_2 = L12_2 - L17_2
    if L16_2 <= L17_2 then
      L16_2 = ipairs
      L17_2 = L15_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = L13_2
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      end
    else
      L16_2 = ipairs
      L17_2 = L15_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = 0
        L22_2 = {}
        while true do
          L23_2 = A0_2.root
          L23_2 = L23_2.inventory
          L24_2 = L23_2
          L23_2 = L23_2.get_craft_item_available_recursive
          L25_2 = L20_2.item_id
          L26_2 = 1
          L27_2 = L22_2
          L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
          if not L23_2 then
            break
          end
          L21_2 = L21_2 + 1
        end
        L20_2.can_have = L21_2
      end
      L16_2 = table
      L16_2 = L16_2.sort
      L17_2 = L15_2
      
      function L18_2(A0_3, A1_3)
        local L2_3, L3_3
        L2_3 = A0_3.can_have
        L3_3 = A1_3.can_have
        if L2_3 ~= L3_3 then
          L2_3 = A0_3.can_have
          L3_3 = A1_3.can_have
          L2_3 = L2_3 < L3_3
          return L2_3
        else
          L2_3 = A0_3.item_id
          L3_3 = A1_3.item_id
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      end
      
      L16_2(L17_2, L18_2)
      L16_2 = 1
      L17_2 = #L13_2
      L17_2 = L12_2 - L17_2
      L18_2 = 1
      for L19_2 = L16_2, L17_2, L18_2 do
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = L13_2
        L22_2 = L15_2[L19_2]
        L20_2(L21_2, L22_2)
      end
    end
  end
  L15_2 = table
  L15_2 = L15_2.sort
  L16_2 = L13_2
  
  function L17_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = L0_1.items
    L2_3 = L2_3.by_id
    L3_3 = A0_3.item_id
    L2_3 = L2_3[L3_3]
    L3_3 = L0_1.items
    L3_3 = L3_3.by_id
    L4_3 = A1_3.item_id
    L3_3 = L3_3[L4_3]
    L4_3 = L2_3.enhance_value
    L5_3 = L3_3.enhance_value
    if L4_3 ~= L5_3 then
      L4_3 = L2_3.enhance_value
      if not L4_3 then
        L4_3 = 0
      end
      L5_3 = L3_3.enhance_value
      if not L5_3 then
        L5_3 = 0
      end
      L4_3 = L4_3 > L5_3
      return L4_3
    else
      L4_3 = A0_3.item_id
      L5_3 = A1_3.item_id
      L4_3 = L4_3 > L5_3
      return L4_3
    end
  end
  
  L15_2(L16_2, L17_2)
  
  function L15_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L1_3 = A0_3.type
    L2_3 = L3_1.reward_type
    L2_3 = L2_3.relic
    if L1_3 == L2_3 then
      L1_3 = {}
      L2_3 = ipairs
      L3_3 = A0_3.pack
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = A0_2
        L8_3 = L7_3
        L7_3 = L7_3.get_relic_item_id
        L9_3 = L6_3.item_id
        L10_3 = L2_2
        L7_3 = L7_3(L8_3, L9_3, L10_3)
        L8_3 = table
        L8_3 = L8_3.insert
        L9_3 = L1_3
        L10_3 = {}
        L11_3 = assert
        L12_3 = L7_3
        L11_3 = L11_3(L12_3)
        L10_3.item_id = L11_3
        L10_3.tag = "any"
        L8_3(L9_3, L10_3)
      end
      return L1_3
    end
    L1_3 = {}
    L2_3 = A0_3.pack
    L2_3 = #L2_3
    L3_3 = 1
    L4_3 = L2_3
    L5_3 = 1
    for L6_3 = L3_3, L4_3, L5_3 do
      L7_3 = table
      L7_3 = L7_3.remove
      L8_3 = L13_2
      L9_3 = L13_2
      L9_3 = #L9_3
      L7_3 = L7_3(L8_3, L9_3)
      if L7_3 then
        L8_3 = table
        L8_3 = L8_3.insert
        L9_3 = L1_3
        L10_3 = L7_3
        L8_3(L9_3, L10_3)
      end
    end
    return L1_3
  end
  
  L16_2 = 1
  L17_2 = #L3_2
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L20_2 = L3_2[L19_2]
    if 0 < L20_2 then
      L20_2 = L15_2
      L21_2 = L0_1.bulks
      L21_2 = L21_2.by_id
      L22_2 = L3_2[L19_2]
      L21_2 = L21_2[L22_2]
      L20_2 = L20_2(L21_2)
      L21_2 = #L20_2
      if 0 < L21_2 then
        L21_2 = {}
        L22_2 = 1
        L23_2 = #L20_2
        L24_2 = 1
        for L25_2 = L22_2, L23_2, L24_2 do
          L26_2 = table
          L26_2 = L26_2.insert
          L27_2 = L21_2
          L28_2 = L20_2[L25_2]
          L28_2 = L28_2.item_id
          L26_2(L27_2, L28_2)
        end
        L22_2 = L3_2[L19_2]
        L4_2[L22_2] = L21_2
      end
    end
  end
  L16_2 = next
  L17_2 = L4_2
  L16_2 = L16_2(L17_2)
  if L16_2 then
    L16_2 = L5_1.encode_items
    L17_2 = L4_2
    L16_2 = L16_2(L17_2)
    A0_2.items_to_give = L16_2
    A0_2.items_generated_at = A1_2
  end
end

L5_1.set_items_to_give = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.items_generated_at
  return L2_2
end

L5_1.get_bulk_from_time = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.hero_id
  return L1_2
end

L5_1.get_hero_id = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  if A1_2 < 0 then
    L3_2 = A0_2.root
    L3_2 = L3_2.inventory
    L4_2 = A0_2.root
    L4_2 = L4_2.heroes
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = L0_1.action_settings
    L7_2 = L7_2.return_reward_relics
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = assert
      L12_2 = L0_1.relics
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L10_2]
      L11_2 = L11_2(L12_2)
      L13_2 = L3_2
      L12_2 = L3_2.has_same_relic
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L13_2 = L4_2
        L12_2 = L4_2.used_same_relic
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L5_2
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
    L6_2 = #L5_2
    if L6_2 == 0 then
      L6_2 = ipairs
      L7_2 = L0_1.action_settings
      L7_2 = L7_2.return_reward_relics
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L5_2
        L13_2 = L0_1.relics
        L13_2 = L13_2.by_id
        L13_2 = L13_2[L10_2]
        L11_2(L12_2, L13_2)
      end
    end
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.get_context
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.rand
    L7_2 = L6_2
    L6_2 = L6_2.random_element
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2 = L6_2.id
    return L6_2
  end
  return A1_2
end

L5_1.get_relic_item_id = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L0_1.actions
  L2_2 = L2_2.by_name
  L2_2 = L2_2.return_reward
  L3_2 = L2_2.sale
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L3_2.variants
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.root
    L10_2 = L10_2.donate
    L11_2 = L9_2.donate_id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.get_purchases_from
    L13_2 = A0_2
    L12_2 = A0_2.get_bulk_from_time
    L14_2 = A1_2
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L4_2 = L4_2 + L10_2
  end
  return L4_2
end

L5_1.get_purchased_count = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "process_login"
  L6_2 = A1_2.exec_time
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.need_accept
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A1_2.exec_time
    L5_2 = A0_2.root
    L5_2 = L5_2.user
    L5_2 = L5_2.stats
    L5_2 = L5_2.last_login_at
    L4_2 = L4_2 - L5_2
    L5_2 = L0_1.action_settings
    L5_2 = L5_2.return_reward_offline_time
    if L4_2 > L5_2 then
      L5_2 = log
      L5_2 = L5_2.debug
      L6_2 = "time is ok"
      L7_2 = A1_2.exec_time
      L5_2(L6_2, L7_2)
      L5_2 = A0_2.root
      L5_2 = L5_2.donate
      L6_2 = L5_2
      L5_2 = L5_2.any_donated
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.accept
        L7_2 = A1_2
        L8_2 = A3_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.process_login
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.process_login = L8_1
return L5_1
