local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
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
L4_1 = "model.actions.timetable_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.bulk_can_be_given_from
  if L3_2 ~= 0 then
    L3_2 = A0_2.bulk_can_be_given_from
    if L3_2 then
      goto lbl_8
    end
  end
  L3_2 = A1_2.exec_time
  ::lbl_8::
  L4_2 = true
  L6_2 = A0_2
  L5_2 = A0_2.action_with_bulk_still_active
  L7_2 = A1_2.exec_time
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L4_2 = false
  else
    L6_2 = A0_2
    L5_2 = A0_2.is_bulk_reward_available
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L4_2 = false
    else
      L5_2 = A0_2.bulk_reward_mail_at
      L7_2 = A0_2
      L6_2 = A0_2.get_bulk_from_time
      L8_2 = A1_2.exec_time
      L6_2 = L6_2(L7_2, L8_2)
      if L5_2 >= L6_2 then
        L4_2 = false
      end
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_all_rewards
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      return
    end
    L7_2 = A0_2
    L6_2 = A0_2.get_info
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = {}
    L10_2 = L2_1.mail_type
    L10_2 = L10_2.default_reward
    L9_2.type = L10_2
    L10_2 = {}
    L10_2.button = "take"
    L10_2.always_hide_reward = true
    L11_2 = L1_1.units
    L11_2 = L11_2.by_id
    L13_2 = A0_2
    L12_2 = A0_2.get_hero_id
    L14_2 = L3_2
    L15_2 = L6_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L11_2 = L11_2[L12_2]
    L11_2 = L11_2.soul_stone_id
    L10_2.item_icon = L11_2
    L9_2.text_params = L10_2
    L9_2.title = "artifact_action.mail.bulk_reward_title"
    L9_2.text = "artifact_action.mail.bulk_reward_text"
    L9_2.rewards = L5_2
    L9_2.accept_action = "get_mail_reward"
    L10_2 = A1_2.exec_time
    L10_2 = L10_2 + 604800
    L9_2.remove_at = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = L6_2.end_at
    L7_2 = L7_2 + 1
    if not L7_2 then
      L7_2 = A1_2.exec_time
    end
    A0_2.bulk_reward_mail_at = L7_2
  end
end

L4_1.login_bulks_actions = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.sale_def
  if L3_2 then
    L3_2 = L2_2.sale_def
    L3_2 = L3_2.bulks
    L3_2 = #L3_2
    if 0 < L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.login_bulks_actions
      L5_2 = A1_2
      L6_2 = L2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L4_1.process_login = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L2_2.sale_def
  L5_2 = L5_2.variants
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.root
    L9_2 = L9_2.donate
    L10_2 = L8_2.donate_id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2
    L9_2 = L9_2.get_purchases_from
    L12_2 = A0_2
    L11_2 = A0_2.get_bulk_from_time
    L13_2 = A1_2
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L3_2 = L3_2 + L9_2
  end
  return L3_2
end

L4_1.get_purchased_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.sale_def
  L3_2 = L3_2.bulks
  L5_2 = A0_2
  L4_2 = A0_2.get_purchased_count
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.last_bulk_reward_taken
  L5_2 = L5_2 + 1
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_2
  L8_2 = #L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    if 0 < L9_2 then
      return L8_2
    end
  end
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L4_2
  L7_2 = #L3_2
  L7_2 = L7_2 + 1
  return L5_2(L6_2, L7_2)
end

L4_1.get_next_reward_index = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.action_with_bulk_still_active = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.sale_def
  L3_2 = L3_2.bulks
  L5_2 = A0_2
  L4_2 = A0_2.get_purchased_count
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.start_at
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_bulk_from_time
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L2_2.start_at
    if L5_2 < L6_2 then
      L5_2 = false
      L6_2 = "not buy in new action"
      return L5_2, L6_2
    end
  end
  L5_2 = A0_2.last_bulk_reward_taken
  if L4_2 <= L5_2 then
    L5_2 = false
    L6_2 = "rewards already taken"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_next_reward_index
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L3_2
  if L5_2 > L6_2 then
    L6_2 = false
    L7_2 = "no more rewards"
    return L6_2, L7_2
  end
  L6_2 = L3_2[L5_2]
  if L6_2 <= 0 then
    L6_2 = false
    L7_2 = "reward is empty"
    return L6_2, L7_2
  end
  L6_2 = true
  return L6_2
end

L4_1.is_bulk_reward_available = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = L1_1.bulks
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A2_2]
  L5_2 = {}
  L6_2 = L4_2.is_quant
  if L6_2 then
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L1_1.units
    L9_2 = L9_2.by_id
    L9_2 = L9_2[A1_2]
    L9_2 = L9_2.soul_stone_id
    L8_2.item_id = L9_2
    L6_2(L7_2, L8_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_items_to_give
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2 = L6_2
    if L5_2 then
      L6_2 = #L5_2
      if L6_2 ~= 0 then
        goto lbl_35
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.calculate_bulk_reward_items
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2 = L6_2
  end
  ::lbl_35::
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L4_2.pack
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = {}
    L15_2 = L4_2.type
    if not L15_2 then
      L15_2 = L2_1.reward_type
      L15_2 = L15_2.item
    end
    L14_2.type = L15_2
    L15_2 = L5_2[L10_2]
    L15_2 = L15_2.item_id
    L14_2.id = L15_2
    L15_2 = L11_2.count
    L14_2.amount = L15_2
    L15_2 = L5_2[L10_2]
    L15_2 = L15_2.tag
    L14_2.tag = L15_2
    L12_2(L13_2, L14_2)
  end
  return L6_2
end

L4_1.get_bulk_reward = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = assert
  L4_2 = A1_2
  L3_2(L4_2)
  if A1_2 < 0 then
    L3_2 = A2_2.def
    L3_2 = L3_2.relics
    L3_2 = L3_2.by_id
    L4_2 = -A1_2
    L3_2 = L3_2[L4_2]
    L3_2 = L3_2.item_id
    return L3_2
  end
  return A1_2
end

L4_1.get_relic_item_id = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L4_2 = assert
  L5_2 = A3_2
  L4_2(L5_2)
  L4_2 = L1_1.bulks
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A2_2]
  L5_2 = L4_2.is_quant
  if L5_2 then
    L5_2 = {}
    return L5_2
  end
  L5_2 = L4_2.type
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.relic
  if L5_2 == L6_2 then
    L5_2 = {}
    L6_2 = ipairs
    L7_2 = L4_2.pack
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = A0_2
      L11_2 = A0_2.get_relic_item_id
      L13_2 = L10_2.item_id
      L14_2 = A3_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = {}
      L15_2 = assert
      L16_2 = L11_2
      L15_2 = L15_2(L16_2)
      L14_2.item_id = L15_2
      L14_2.tag = "any"
      L12_2(L13_2, L14_2)
    end
    return L5_2
  end
  L5_2 = {}
  L6_2 = {}
  L7_2 = L4_2.rank_from
  L8_2 = L4_2.rank_to
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_1.hero_equipment_slots
    L11_2 = L11_2.by_id
    L11_2 = L11_2[A1_2]
    L11_2 = L11_2.ranks
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = 1
      L13_2 = 6
      L14_2 = 1
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = "equip"
        L17_2 = L15_2
        L18_2 = "_id"
        L16_2 = L16_2 .. L17_2 .. L18_2
        L17_2 = L11_2[L16_2]
        L6_2[L17_2] = true
      end
    end
  end
  L7_2 = {}
  L8_2 = pairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L1_1.items
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L11_2]
    L14_2 = L13_2.quality
    L15_2 = L13_2.quality
    L15_2 = L7_2[L15_2]
    if not L15_2 then
      L15_2 = {}
    end
    L7_2[L14_2] = L15_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L13_2.quality
    L15_2 = L7_2[L15_2]
    L16_2 = {}
    L16_2.item_id = L11_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L7_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L8_2
    L16_2 = {}
    L16_2.quality = L12_2
    L16_2.items = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L8_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.quality
    L3_3 = A1_3.quality
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L4_2.pack
  L9_2 = #L9_2
  L10_2 = {}
  L11_2 = 0
  while true do
    L12_2 = #L5_2
    if not (L9_2 > L12_2) then
      break
    end
    L11_2 = L11_2 + 1
    L12_2 = L8_2[L11_2]
    L10_2 = L12_2.items
    L12_2 = #L10_2
    L13_2 = #L5_2
    L13_2 = L9_2 - L13_2
    if L12_2 <= L13_2 then
      L12_2 = ipairs
      L13_2 = L10_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L5_2
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    else
      L12_2 = ipairs
      L13_2 = L10_2
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = 0
        L18_2 = {}
        while true do
          L19_2 = A0_2.root
          L19_2 = L19_2.inventory
          L20_2 = L19_2
          L19_2 = L19_2.get_craft_item_available_recursive
          L21_2 = L16_2.item_id
          L22_2 = 1
          L23_2 = L18_2
          L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
          if not L19_2 then
            break
          end
          L17_2 = L17_2 + 1
        end
        L16_2.can_have = L17_2
      end
      L12_2 = table
      L12_2 = L12_2.sort
      L13_2 = L10_2
      
      function L14_2(A0_3, A1_3)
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
      
      L12_2(L13_2, L14_2)
      L12_2 = 1
      L13_2 = #L5_2
      L13_2 = L9_2 - L13_2
      L14_2 = 1
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L5_2
        L18_2 = L10_2[L15_2]
        L16_2(L17_2, L18_2)
      end
    end
  end
  L12_2 = table
  L12_2 = L12_2.sort
  L13_2 = L5_2
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = L1_1.items
    L2_3 = L2_3.by_id
    L3_3 = A0_3.item_id
    L2_3 = L2_3[L3_3]
    L3_3 = L1_1.items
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
  
  L12_2(L13_2, L14_2)
  return L5_2
end

L4_1.calculate_bulk_reward_items = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L2_2 = A0_2.get_purchased_count
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2.sale_def
  L4_2 = L4_2.bulks
  L5_2 = {}
  L6_2 = A0_2.last_bulk_reward_taken
  L6_2 = L6_2 + 1
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = L2_2
  L9_2 = #L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L4_2[L9_2]
    if 0 < L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.get_bulk_reward
      L13_2 = A0_2
      L12_2 = A0_2.get_hero_id
      L14_2 = A1_2
      L15_2 = L3_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L4_2[L9_2]
      L14_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L5_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
    end
  end
  return L5_2
end

L4_1.get_all_rewards = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_info
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = L3_2.sale_def
  L6_2 = L6_2.item_id
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.id
  return L4_2
end

L4_1.get_hero_id = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A1_2 ~= 0 then
    L3_2 = A0_2.items_to_give
    if L3_2 ~= 0 then
      goto lbl_8
    end
  end
  L3_2 = {}
  do return L3_2 end
  ::lbl_8::
  L3_2 = A0_2.items_generated_at
  L4_2 = A2_2.start_at
  if not L4_2 then
    L4_2 = A2_2.def
    L4_2 = L4_2.start_at
    if not L4_2 then
      L4_2 = 0
    end
  end
  if L3_2 < L4_2 then
    L3_2 = {}
    return L3_2
  end
  L3_2 = L4_1.decode_items
  L4_2 = A0_2.items_to_give
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2[A1_2]
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[bulks]"
    L7_2 = "not found bulk with id:"
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = {}
    return L5_2
  end
  L5_2 = {}
  L6_2 = 1
  L7_2 = #L4_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L5_2
    L12_2 = {}
    L13_2 = L4_2[L9_2]
    L12_2.item_id = L13_2
    L12_2.tag = "any"
    L10_2(L11_2, L12_2)
  end
  return L5_2
end

L4_1.get_items_to_give = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = assert
  L4_2 = L2_2.sale_def
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.bulks
  L4_2 = {}
  L5_2 = 1
  L6_2 = #L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L3_2[L8_2]
    if 0 < L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.calculate_bulk_reward_items
      L12_2 = A0_2
      L11_2 = A0_2.get_hero_id
      L13_2 = A1_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L3_2[L8_2]
      L13_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
      L10_2 = #L9_2
      if 0 < L10_2 then
        L10_2 = {}
        L11_2 = 1
        L12_2 = #L9_2
        L13_2 = 1
        for L14_2 = L11_2, L12_2, L13_2 do
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L10_2
          L17_2 = L9_2[L14_2]
          L17_2 = L17_2.item_id
          L15_2(L16_2, L17_2)
        end
        L11_2 = L3_2[L8_2]
        L4_2[L11_2] = L10_2
      end
    end
  end
  L5_2 = next
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L4_1.encode_items
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    A0_2.items_to_give = L5_2
    A0_2.items_generated_at = A1_2
  end
end

L4_1.set_items_to_give = L5_1

function L5_1(A0_2, A1_2)
  A0_2.last_bulk_reward_taken = A1_2
end

L4_1.bulk_reward_taken = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L10_2 = ":"
    L11_2 = table
    L11_2 = L11_2.concat
    L12_2 = L6_2
    L13_2 = ":"
    L11_2 = L11_2(L12_2, L13_2)
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = L1_2
  L4_2 = ";"
  return L2_2(L3_2, L4_2)
end

L4_1.encode_items = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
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
    L8_2 = "(%d*):(.+)"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L8_2 = {}
    L9_2 = string
    L9_2 = L9_2.gmatch
    L10_2 = L7_2
    L11_2 = "([^:]+)"
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L8_2
      L15_2 = tonumber
      L16_2 = L12_2
      L15_2, L16_2 = L15_2(L16_2)
      L13_2(L14_2, L15_2, L16_2)
    end
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L1_2[L9_2] = L8_2
  end
  return L1_2
end

L4_1.decode_items = L5_1
return L4_1
