local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1.name = "beginner_booster"
L5_1 = "type_s"
L6_1 = "first_donate_bonus"

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L0_1.beginner_booster
  L4_2 = L4_2.by_id
  L4_2 = L4_2[1]
  L6_2 = A0_2
  L5_2 = A0_2.bonus_is_active
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = L4_2.rewards
    L7_2 = A0_2
    L6_2 = A0_2.send_reward_mail
    L8_2 = A1_2
    L9_2 = A3_2
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L4_1.do_purchase = L7_1

function L7_1()
  local L0_2, L1_2
  L0_2 = L0_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L4_1.day_reset_time = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L2_2 = A0_2.name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L4_1.get_def = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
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
    L5_2 = A0_2.started_at
    L6_2 = L3_2.length
    L5_2 = L5_2 + L6_2
    L4_2.end_at = L5_2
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
      L6_2 = A0_2
      L5_2 = A0_2.get_bonus_start_time
      L5_2 = L5_2(L6_2)
      L6_2 = {}
      L7_2 = L3_2.name
      L6_2.name = L7_2
      L6_2.def = L3_2
      L7_2 = L3_2.mul
      L6_2.mul = L7_2
      L6_2.active = true
      L6_2.start_at = L5_2
      L7_2 = L5_2 + L4_2
      L6_2.end_at = L7_2
      return L6_2
    end
  end
  L4_2 = {}
  L5_2 = A0_2.name
  L4_2.name = L5_2
  L4_2.def = L3_2
  L4_2.active = false
  return L4_2
end

L4_1.get_info = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_start_time
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L4_2 = A0_2
    L3_2 = A0_2.get_def
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.started_at
    L5_2 = L3_2.length
    L4_2 = L4_2 + L5_2
    L4_2 = A1_2 <= L4_2
    return L4_2
  end
  L3_2 = false
  return L3_2
end

L4_1.is_active = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.started_at
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_start_time
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_active_time
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2 >= L2_2
  return L4_2
end

L4_1.bonus_is_active = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L0_1.beginner_booster
  L1_2 = L1_2.by_id
  L1_2 = L1_2[1]
  L2_2 = L1_2.length
  L3_2 = L0_1.beginner_booster
  L3_2 = L3_2.by_id
  L3_2 = L3_2[2]
  L4_2 = L3_2.product_id
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L5_2 = L5_2[L4_2]
  L6_2 = L5_2.last_purchased_at
  if 0 < L6_2 then
    L6_2 = L3_2.length
    L2_2 = L2_2 + L6_2
  end
  return L2_2
end

L4_1.get_active_time = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.beginner_booster
  L1_2 = L1_2.by_id
  L1_2 = L1_2[1]
  L2_2 = L1_2.product_id
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.last_purchased_at
  return L4_2
end

L4_1.get_bonus_start_time = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.beginner_booster
  L1_2 = L1_2.by_id
  L1_2 = L1_2[2]
  L2_2 = L1_2.product_id
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.last_purchased_at
  L4_2 = 0 < L4_2
  return L4_2
end

L4_1.is_prolongate = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.started_at
  if 0 < L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.beginner_booster_available
  if not L3_2 then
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
  L4_2 = true
  return L4_2
end

L4_1.need_start = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = L6_1
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = true
  return L5_2
end

L4_1.check_associated_action = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.action_settings
  L3_2 = L3_2.beginner_booster_available
  if not L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "not started by ab"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 100 then
    L3_2 = A2_2.throw
    L4_2 = "tutorial not completed"
    L3_2(L4_2)
  end
  L3_2 = A0_2.started_at
  if 0 < L3_2 then
    L3_2 = A2_2.throw
    L4_2 = "already started"
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.team
  L4_2 = L4_2.level
  L5_2 = L3_2.level
  if L4_2 < L5_2 then
    L4_2 = A2_2.throw
    L5_2 = "too low level"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.check_associated_action
  L6_2 = A1_2
  L7_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "associated_action active"
    L4_2(L5_2)
  end
  L4_2 = A1_2.exec_time
  A0_2.started_at = L4_2
end

L4_1.accept = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_start_time
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 or A1_2 < L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_active_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 + L3_2
  if A1_2 < L4_2 then
    L5_2 = true
    L6_2 = L4_2 - A1_2
    return L5_2, L6_2
  end
  L5_2 = false
  return L5_2
end

L4_1.unlimited_skillpoints = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.need_mail
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_mail_rewards
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A1_2.exec_time
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.server_time
      L3_2 = L3_2(L4_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.send_reward_mail
    L6_2 = A1_2
    L7_2 = L3_2
    L8_2 = L2_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L4_1.process_login = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.exec_time
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.get_command_exec_time
    L2_2 = L2_2(L3_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.bonus_is_active
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.reward_mail_at
    if L2_2 < L3_2 then
      L2_2 = A0_2.reward_mail_at
    end
    L4_2 = A1_2
    L3_2 = A1_2.get_begin_of_local_day
    L5_2 = 0
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.get_begin_of_local_day
    L6_2 = 0
    L7_2 = A0_2.reward_mail_at
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = L3_2 > L4_2
    return L5_2
  end
  L3_2 = false
  return L3_2
end

L4_1.need_mail = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.exec_time
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_bonus_start_time
  L3_2 = L3_2(L4_2)
  if L2_2 < L3_2 then
    return
  end
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L0_1.beginner_booster
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.length
    L4_2 = L4_2 + L10_2
    L10_2 = L3_2 + L4_2
    if L2_2 < L10_2 then
      L10_2 = L9_2.rewards
      return L10_2
    end
  end
end

L4_1.get_mail_rewards = L7_1

function L7_1(A0_2)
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
  L2_2 = 3
  return L2_2
end

L4_1.get_modifier = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_bonus_start_time
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_active_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 + L3_2
  L4_2 = L4_2 - A1_2
  if L4_2 < 0 then
    L4_2 = 0
  end
  return L4_2
end

L4_1.get_bonus_last_time = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if A3_2 then
    L4_2 = next
    L5_2 = A3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L4_2 = {}
  L5_2 = L3_1.mail_type
  L5_2 = L5_2.default
  L4_2.type = L5_2
  L4_2.title = "beginner_booster.reward_mail.title"
  L4_2.text = "beginner_booster.reward_mail.text"
  L4_2.created_at = A2_2
  L5_2 = L0_1.action_settings
  L5_2 = L5_2.beginner_booster_letter_time
  L5_2 = A2_2 + L5_2
  L4_2.remove_at = L5_2
  L4_2.accept_action = "get_mail_reward"
  L5_2 = {}
  L5_2.button = "take"
  L6_2 = A0_2.name
  L5_2.is_action = L6_2
  L4_2.text_params = L5_2
  L5_2 = {}
  L4_2.rewards = L5_2
  L5_2 = ipairs
  L6_2 = A3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2.rewards
    L12_2 = {}
    L13_2 = L9_2.type
    L12_2.type = L13_2
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.amount
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.inbox
  L6_2 = L5_2
  L5_2 = L5_2.add_mail
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  A0_2.reward_mail_at = A2_2
end

L4_1.send_reward_mail = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.bonus_is_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_prolongate
    L2_2 = L2_2(L3_2)
    L2_2 = not L2_2
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_active_time
    L3_2 = L3_2(L4_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_bonus_start_time
    L4_2 = L4_2(L5_2)
    L5_2 = 90000
    L6_2 = L4_2 + L3_2
    L6_2 = L6_2 - L5_2
    L6_2 = A1_2 > L6_2
    return L6_2
  end
  L3_2 = false
  return L3_2
end

L4_1.need_reminder = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2
  L4_2 = A0_2.bonus_is_active
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_prolongate
    L4_2 = L4_2(L5_2)
    L4_2 = not L4_2
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_active_time
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_bonus_start_time
    L6_2 = L6_2(L7_2)
    L7_2 = 90000
    L8_2 = L6_2 + L5_2
    L8_2 = L8_2 - L7_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A1_2
    L11_2 = {}
    L11_2.name = "beginner_booster_end"
    L11_2.time = L8_2
    L11_2.config = A3_2
    L9_2(L10_2, L11_2)
  end
end

L4_1.schedule_notifications = L7_1
return L4_1
