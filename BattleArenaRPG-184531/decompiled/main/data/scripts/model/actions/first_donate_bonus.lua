local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.simple"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L2_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "first_donate_bonus"
L5_1 = "type_s"

function L6_1()
  local L0_2, L1_2
  L0_2 = L0_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L4_1.day_reset_time = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = {}
    L5_2 = L3_2.name
    L4_2.name = L5_2
    L4_2.def = L3_2
    L5_2 = L3_2.mul
    L4_2.mul = L5_2
    L4_2.active = true
    L5_2 = A0_2.started_at
    L4_2.start_at = L5_2
    return L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.bonus_is_active
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.get_active_time
      L4_2 = L4_2(L5_2)
      L5_2 = {}
      L6_2 = L3_2.name
      L5_2.name = L6_2
      L5_2.def = L3_2
      L6_2 = L3_2.mul
      L5_2.mul = L6_2
      L5_2.active = true
      L6_2 = A0_2.given_at
      L5_2.start_at = L6_2
      L6_2 = A0_2.given_at
      L6_2 = L6_2 + L4_2
      L5_2.end_at = L6_2
      return L5_2
    end
  end
  L4_2 = {}
  L5_2 = A0_2.name
  L4_2.name = L5_2
  L4_2.def = L3_2
  L4_2.active = false
  return L4_2
end

L4_1.get_info = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.started_at
  if L1_2 == 0 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.given_at
  if 0 < L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.team
  L1_2 = L1_2.level
  L2_2 = L0_1.action_settings
  L2_2 = L2_2.first_donate_bonus_max_level
  L1_2 = L1_2 <= L2_2
  return L1_2
end

L4_1.is_active = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.given_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_active_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.given_at
  L3_2 = A1_2 >= L3_2
  return L3_2
end

L4_1.bonus_is_active = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.started_at
  if 0 < L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.beginner_booster_available
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = L0_1.action_settings
  L4_2 = L4_2.first_donate_bonus_max_level
  if L3_2 > L4_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = L3_2.level
  if L4_2 < L5_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.tutorial
  L4_2 = L4_2.intro
  if L4_2 < 100 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.check_associated_action
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_last_donate
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L4_1.need_start = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.model
  L2_2 = L2_2.donate
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.last_purchased_at
    if 0 < L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.has_last_donate = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = L5_1
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L4_1.check_associated_action = L6_1

function L6_1(A0_2, A1_2)
  A0_2.started_at = A1_2
end

L4_1.start = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.get_action_extra_data
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L4_1.get_reward_data = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.given_at = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.get_reward_data
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.stone_id
  if L4_2 then
    L4_2 = {}
    L5_2 = L3_1.mail_type
    L5_2 = L5_2.default
    L4_2.type = L5_2
    L4_2.title = "first_donate_bonus.reward_mail.title"
    L4_2.text = "first_donate_bonus.reward_mail.text"
    L4_2.created_at = A2_2
    L5_2 = L0_1.action_settings
    L5_2 = L5_2.first_donate_bonus_mail_time
    L5_2 = A2_2 + L5_2
    L4_2.remove_at = L5_2
    L4_2.accept_action = "get_mail_reward"
    L5_2 = {}
    L5_2.button = "take"
    L5_2.action = "first_donate_bonus"
    L5_2.always_hide_reward = true
    L6_2 = L3_2.stone_id
    L5_2.item_icon = L6_2
    L4_2.text_params = L5_2
    L5_2 = {}
    L4_2.rewards = L5_2
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L4_2.rewards
    L7_2 = {}
    L8_2 = L3_1.reward_type
    L8_2 = L8_2.item
    L7_2.type = L8_2
    L8_2 = L3_2.stone_id
    L7_2.id = L8_2
    L8_2 = L3_2.stone_amount
    L7_2.amount = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = A1_2.ds
    L5_2 = L5_2.inbox
    L6_2 = L5_2
    L5_2 = L5_2.add_mail
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L4_1.apply = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_reward_data
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.bonus_time
    if L2_2 then
      L2_2 = L1_2.bonus_time
      return L2_2
    end
  end
  L2_2 = 0
  return L2_2
end

L4_1.get_active_time = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_command_exec_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.bonus_is_active
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = 2
  return L2_2
end

L4_1.get_modifier = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_command_exec_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.bonus_is_active
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return A1_2
  end
  L3_2 = 2 * A1_2
  return L3_2
end

L4_1.apply_bonus = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.given_at
  if L2_2 == 0 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_active_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.given_at
  L3_2 = L3_2 + L2_2
  L3_2 = L3_2 - A1_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  return L3_2
end

L4_1.get_bonus_last_time = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L4_1.is_prolongate = L6_1
return L4_1
