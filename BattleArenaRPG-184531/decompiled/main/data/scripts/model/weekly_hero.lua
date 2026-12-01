local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.actions.bulks_action"
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = L4_1.get_bulk_reward
L5_1.get_bulk_reward = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.send_untaken_rewards_by_mail
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2.last_bulk_reward_taken = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_random_hero
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.hero_id = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.set_used_recently
  L5_2 = A0_2.hero_id
  L3_2(L4_2, L5_2)
  L3_2 = L1_1.action_settings
  L3_2 = L3_2.weekly_hero_sale_groups
  L5_2 = A0_2
  L4_2 = A0_2.get_current_group
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  A0_2.sale_id = L3_2
  L3_2 = A1_2.exec_time
  A0_2.last_generated_at = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.next_generate_at
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.tz
  L3_2 = L3_2 + L4_2
  A0_2.next_generate_at_tz = L3_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.inbox
  L4_2 = L3_2
  L3_2 = L3_2.add_mail
  L5_2 = {}
  L5_2.accept_action = "view_vip_shop_weekly_hero"
  L6_2 = A1_2.exec_time
  L5_2.created_at = L6_2
  L6_2 = A1_2.exec_time
  L6_2 = L6_2 + 86400
  L5_2.remove_at = L6_2
  L6_2 = L0_1.mail_type
  L6_2 = L6_2.default
  L5_2.type = L6_2
  L5_2.title = "weekly_hero.mail.new.title"
  L5_2.text = "weekly_hero.mail.new.text"
  L6_2 = {}
  L7_2 = "hero."
  L8_2 = A0_2.hero_id
  L9_2 = ".name"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.hero = L7_2
  L6_2.button = "GO_TO"
  L6_2.icon = "icon_gems"
  L5_2.text_params = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.exec_time
  A0_2.last_announce_at = L3_2
end

L5_1.generate_new_hero = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L1_1.settings
  L1_2 = L1_2.enable_weekly_hero_offer
  return L1_2
end

L5_1.is_enabled = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.is_enabled
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2.next_generate_at_tz
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  L3_2 = A1_2 + L3_2
  if L2_2 > L3_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.next_generate_at
  L2_2 = L2_2(L3_2)
  L2_2 = A1_2 >= L2_2
  return L2_2
end

L5_1.need_generate = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_week_start_time
  L3_2 = A0_2.last_generated_at
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = L1_2 + 604800
  return L1_2
end

L5_1.next_generate_at = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = L1_1.action_settings
  L5_2 = L5_2.weekly_hero_reset_shift
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_1.timestamp_to_time
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L5_2 = L3_2 + L5_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.day_of_week
  L4_2 = L4_2 - 1
  L5_2 = L4_2 * 86400
  L5_2 = L3_2 - L5_2
  return L5_2
end

L5_1.get_week_start_time = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.get_command_exec_time
    L3_2 = L3_2(L4_2)
    A1_2 = L3_2 or A1_2
    if not L3_2 then
      A1_2 = 0
    end
    A2_2 = true
  end
  L3_2 = L3_1.get_hero_variants
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.get_context
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  L6_2 = L5_1.get_low_level_hero_variants
  L7_2 = L1_1.action_settings
  L7_2 = L7_2.weekly_hero_give_preset_hero_groups
  L9_2 = A0_2
  L8_2 = A0_2.get_current_group
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2[L8_2]
  L7_2 = 0 < L7_2
  L8_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L5_1.get_hero_variants = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_variants
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = L3_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random_element
  L6_2 = L2_2
  return L4_2(L5_2, L6_2)
end

L5_1.get_random_hero = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.weekly_hero_low_level_units_list
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.model
    L9_2 = L9_2.actions
    L10_2 = L9_2
    L9_2 = L9_2.was_hero_used_recently
    L11_2 = L8_2
    L12_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  return L3_2
end

L5_1.get_low_level_hero_variants = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.used_units
  if L2_2 == 0 then
    A0_2.used_units = A1_2
  else
    L2_2 = 1
    L3_2 = tostring
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L4_2 = string
    L4_2 = L4_2.gmatch
    L5_2 = tostring
    L6_2 = A0_2.used_units
    L5_2 = L5_2(L6_2)
    L6_2 = "([^;]+)"
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = L1_1.settings
      L8_2 = L8_2.action_hero_rotation_count
      if L2_2 >= L8_2 then
        break
      end
      L8_2 = L3_2
      L9_2 = ";"
      L10_2 = L7_2
      L3_2 = L8_2 .. L9_2 .. L10_2
      L2_2 = L2_2 + 1
    end
    A0_2.used_units = L3_2
  end
end

L5_1.set_used_recently = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.used_units
  if L2_2 ~= 0 then
    L2_2 = L1_1.settings
    L2_2 = L2_2.weekly_hero_rotation_count
    if L2_2 ~= 0 then
      goto lbl_10
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_10::
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.used_units
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L5_1.was_used_recently = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L1_1.pair_chests
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.type
    if L7_2 == "weekly_hero" then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  return L1_2
end

L5_1.get_chests = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  L2_2.active = true
  L3_2 = A0_2.last_generated_at
  L2_2.start_at = L3_2
  return L2_2
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_purchased_count
  L3_2 = L3_2(L4_2)
  L2_2.current_buys = L3_2
  L3_2 = A0_2.last_bulk_reward_taken
  L2_2.taken_count = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_sale_def
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.bulks
  L4_2 = #L3_2
  L2_2.total_buys = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if 0 < L10_2 then
      L11_2 = {}
      L13_2 = A0_2
      L12_2 = A0_2.get_bulk_reward
      L14_2 = A0_2.hero_id
      L15_2 = L10_2
      L16_2 = L4_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L11_2.items = L12_2
      L12_2 = L1_1.bulks
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L10_2]
      L12_2 = L12_2.is_quant
      L2_2.is_quant = L12_2
      L11_2.buy_count = L9_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L2_2.reward_buys = L5_2
  return L2_2
end

L5_1.get_bulk_params = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_chests
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L8_2 = L8_2.pair_chests
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L10_2 = L8_2
    L9_2 = L8_2.is_free
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.get_curr_week_taken
      L9_2 = L9_2(L10_2)
      L2_2 = L2_2 + L9_2
    end
  end
  return L2_2
end

L5_1.get_purchased_count = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_sale_def
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.bulks
  L4_2 = A0_2
  L3_2 = A0_2.get_purchased_count
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.last_bulk_reward_taken
  L4_2 = L4_2 + 1
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L3_2
  L7_2 = #L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L2_2[L7_2]
    if 0 < L8_2 then
      return L7_2
    end
  end
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = L3_2
  L6_2 = #L2_2
  L6_2 = L6_2 + 1
  return L4_2(L5_2, L6_2)
end

L5_1.get_next_reward_index = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.sales
  L1_2 = L1_2.by_id
  L2_2 = A0_2.sale_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_sale_def = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_sale_def
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_sale_def
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.bulks
  L3_2 = A0_2
  L2_2 = A0_2.get_purchased_count
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.last_bulk_reward_taken
  if L2_2 <= L3_2 then
    L3_2 = false
    L4_2 = "rewards already taken"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_next_reward_index
  L3_2 = L3_2(L4_2)
  L4_2 = #L1_2
  if L3_2 > L4_2 then
    L4_2 = false
    L5_2 = "no more rewards"
    return L4_2, L5_2
  end
  L4_2 = L1_2[L3_2]
  if L4_2 <= 0 then
    L4_2 = false
    L5_2 = "reward is empty"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

L5_1.is_bulk_reward_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.is_bulk_reward_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = L2_2
  L2_2 = L2_2.add_mail
  L4_2 = {}
  L5_2 = L0_1.mail_type
  L5_2 = L5_2.default_reward
  L4_2.type = L5_2
  L5_2 = {}
  L5_2.button = "take"
  L5_2.always_hide_reward = true
  L6_2 = L1_1.units
  L6_2 = L6_2.by_id
  L7_2 = A0_2.hero_id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.soul_stone_id
  L5_2.item_icon = L6_2
  L4_2.text_params = L5_2
  L4_2.title = "artifact_action.mail.bulk_reward_title"
  L4_2.text = "artifact_action.mail.bulk_reward_text"
  L6_2 = A0_2
  L5_2 = A0_2.get_all_rewards
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.rewards = L5_2
  L4_2.accept_action = "get_mail_reward"
  L5_2 = A1_2.exec_time
  L5_2 = L5_2 + 604800
  L4_2.remove_at = L5_2
  L2_2(L3_2, L4_2)
end

L5_1.send_untaken_rewards_by_mail = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2
  L2_2 = A0_2.get_purchased_count
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_sale_def
  L4_2 = L4_2(L5_2)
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
      L12_2 = A0_2.hero_id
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

L5_1.get_all_rewards = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.action_settings
  L1_2 = L1_2.weekly_hero_groups_by_level
  L1_2 = #L1_2
  L2_2 = 1
  while true do
    L3_2 = L1_1.action_settings
    L3_2 = L3_2.weekly_hero_groups_by_level
    L4_2 = L2_2 + 1
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      break
    end
    L3_2 = A0_2.root
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_team_level
    L3_2 = L3_2(L4_2)
    L4_2 = L1_1.action_settings
    L4_2 = L4_2.weekly_hero_groups_by_level
    L5_2 = L2_2 + 1
    L4_2 = L4_2[L5_2]
    if not (L3_2 >= L4_2) then
      break
    end
    L2_2 = L2_2 + 1
  end
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = L2_2
  L5_2 = 1
  return L3_2(L4_2, L5_2)
end

L5_1.get_current_group = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = "weekly_hero"
  return L1_2
end

L5_1.get_name = L6_1
return L5_1
