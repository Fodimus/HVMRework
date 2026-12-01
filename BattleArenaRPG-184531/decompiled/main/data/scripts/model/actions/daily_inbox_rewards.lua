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
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = L2_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "daily_inbox_rewards"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L2_2 = A0_2.name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L5_1.get_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L5_1.is_active = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.tutorial
  L3_2 = L3_2.intro
  if L3_2 < 100 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.need_mail
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.need_accept = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.need_mail
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.send_reward_mail
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L5_1.accept = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_send_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.get_begin_of_the_day
    L6_2 = L3_2
    L7_2 = A0_2.reward_mail_at
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A1_2
    L5_2 = A1_2.get_begin_of_the_day
    L7_2 = L3_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 == L4_2 then
      L6_2 = L5_2 + 86400
      L8_2 = A0_2
      L7_2 = A0_2.is_active
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        return L6_2
      end
    elseif L4_2 < L5_2 then
      return L5_2
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2.get_info
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.start_at
    if L5_2 then
      L5_2 = L4_2.start_at
      if A2_2 < L5_2 then
        L5_2 = L4_2.start_at
        return L5_2
      end
    end
  end
end

L5_1.find_next_mail = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_mail
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.send_reward_mail
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L5_1.process_login = L6_1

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
  if L2_2 then
    L3_2 = L2_2.send_time
    if L3_2 then
      L3_2 = tonumber
      L4_2 = L2_2.send_time
      return L3_2(L4_2)
    end
  end
  L3_2 = 0
  return L3_2
end

L5_1.get_send_time = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = A1_2.exec_time
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_active
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_send_time
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.get_begin_of_the_day
  L7_2 = L4_2
  L8_2 = A0_2.reward_mail_at
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A1_2
  L6_2 = A1_2.get_begin_of_the_day
  L8_2 = L4_2
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_next_reward_number
  L9_2 = A1_2
  L10_2 = L3_2
  L7_2 = L5_2 < L6_2 and L7_2
  return L7_2
end

L5_1.need_mail = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = A0_2.reward_mail_at
    L4_2 = L2_2.start_at
    if L3_2 < L4_2 then
      L3_2 = 0
      return L3_2
    end
  end
  L3_2 = A0_2.last_day
  return L3_2
end

L5_1.get_last_day = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.get_send_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.exec_time
  if not L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.get_command_exec_time
    L3_2 = L3_2(L4_2)
  end
  L5_2 = A1_2
  L4_2 = A1_2.get_begin_of_the_day
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2
  L6_2 = L0_1.daily_inbox_rewards
  L6_2 = L6_2.by_day_sorted
  L8_2 = A0_2
  L7_2 = A0_2.get_next_reward_number
  L9_2 = A1_2
  L10_2 = L3_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    return
  end
  L9_2 = L6_2[L8_2]
  L10_2 = "get_mail_reward"
  L11_2 = nil
  L12_2 = L9_2.type
  L13_2 = L3_1.extra_reward_type
  L13_2 = L13_2.none
  if L12_2 == L13_2 then
    L12_2 = L9_2.chest
    if L12_2 ~= "" then
      L10_2 = "get_mail_chest"
      L11_2 = L9_2.chest
    end
  end
  L12_2 = {}
  L13_2 = L3_1.mail_type
  L13_2 = L13_2.default
  L12_2.type = L13_2
  L12_2.title = "daily_inbox_rewards.reward_mail.title"
  L12_2.text = "daily_inbox_rewards.reward_mail.text"
  L12_2.created_at = L5_2
  L13_2 = L5_2 + 86400
  L12_2.remove_at = L13_2
  L12_2.accept_action = L10_2
  L13_2 = {}
  L14_2 = A0_2.name
  L13_2.is_action = L14_2
  L13_2.chest_type = L11_2
  L13_2.mechanics = "daily_inbox_rewards"
  L12_2.text_params = L13_2
  L13_2 = L9_2.type
  L14_2 = L3_1.extra_reward_type
  L14_2 = L14_2.none
  if L13_2 ~= L14_2 then
    L13_2 = {}
    L12_2.rewards = L13_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L12_2.rewards
    L15_2 = {}
    L16_2 = L9_2.type
    L15_2.type = L16_2
    L16_2 = L9_2.id
    L15_2.id = L16_2
    L16_2 = L9_2.amount
    L15_2.amount = L16_2
    L16_2 = L9_2.tag
    L15_2.tag = L16_2
    L13_2(L14_2, L15_2)
  end
  L13_2 = A1_2.ds
  L13_2 = L13_2.inbox
  L14_2 = L13_2
  L13_2 = L13_2.add_mail
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  A0_2.reward_mail_at = L3_2
  A0_2.last_day = L8_2
end

L5_1.send_reward_mail = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.get_send_time
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_active
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A4_2
    L6_2 = A4_2.get_begin_of_the_day
    L8_2 = L5_2
    L9_2 = A0_2.reward_mail_at
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A4_2
    L7_2 = A4_2.get_begin_of_the_day
    L9_2 = L5_2
    L10_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = nil
    if L6_2 == L7_2 then
      L9_2 = L7_2 + 86400
      L11_2 = A0_2
      L10_2 = A0_2.is_active
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L8_2 = L9_2
      end
    elseif L6_2 < L7_2 then
      L8_2 = L7_2
    end
    if L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2
      L11_2 = {}
      L11_2.name = "daily_inbox_rewards"
      L11_2.time = L8_2
      L11_2.config = A3_2
      L9_2(L10_2, L11_2)
    end
  end
end

L5_1.schedule_notifications = L6_1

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
  if L2_2 then
    L3_2 = L2_2.bg_name
    if L3_2 then
      L3_2 = L2_2.bg_name
      return L3_2
    end
  end
  L3_2 = ""
  return L3_2
end

L5_1.get_bg_art = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = L0_1.action_settings
  L1_2 = L1_2.daily_inbox_rewards_order
  return L1_2
end

L5_1.get_order_type = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.get_order_type
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.daily_inbox_rewards
  L4_2 = L4_2.by_day_sorted
  L5_2 = nil
  if L3_2 == 0 then
    L7_2 = A0_2
    L6_2 = A0_2.get_last_day
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2 + 1
    L7_2 = #L4_2
    if L5_2 > L7_2 then
      L5_2 = 1
    end
  elseif L3_2 == 1 then
    L7_2 = A0_2
    L6_2 = A0_2.get_send_time
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_info
    L9_2 = A2_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.active
    if not L8_2 then
      L8_2 = false
      return L8_2
    end
    L8_2 = L7_2.start_at
    L10_2 = A1_2
    L9_2 = A1_2.get_begin_of_the_day
    L11_2 = L6_2
    L12_2 = A2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = A1_2
    L10_2 = A1_2.get_begin_of_the_day
    L12_2 = L6_2
    L13_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L4_1.day_of_time
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L12_2 = L4_1.day_of_time
    L13_2 = L10_2
    L12_2 = L12_2(L13_2)
    L13_2 = L11_2 - L12_2
    L5_2 = L13_2 + 1
    L13_2 = #L4_2
    if L5_2 > L13_2 then
      L13_2 = false
      return L13_2
    end
  else
    L6_2 = false
    return L6_2
  end
  L6_2 = true
  L7_2 = L5_2
  return L6_2, L7_2
end

L5_1.get_next_reward_number = L6_1
return L5_1
