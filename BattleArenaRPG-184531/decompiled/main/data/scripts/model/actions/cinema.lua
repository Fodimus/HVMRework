local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.timetable_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.name = "cinema"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.action_settings
  L2_2 = L2_2.cinema_is_global_time
  if L2_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.stats
  L3_2 = L3_2.tz
  ::lbl_12::
  L4_2 = A1_2 + L3_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.get_local_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.get_context
    L2_2 = L2_2(L3_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_platform
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.action_settings
  L4_2 = L4_2.cinema_platforms
  L5_2 = L0_1.is_element_in_table
  L6_2 = L4_2
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = L0_1.is_element_in_table
    L7_2 = L4_2
    L8_2 = "all"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  return L5_2
end

L4_1.available_for_platform = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.have_old_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.send_reward_mail
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.process_login = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.tickets
  return L1_2
end

L4_1.get_tickets = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_tickets
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2 + A1_2
    if L5_2 < 0 then
      L5_2 = 0
    end
    A0_2.tickets = L5_2
    L7_2 = A0_2
    L6_2 = A0_2.update_season
    L8_2 = A2_2
    L6_2(L7_2, L8_2)
  end
end

L4_1.add_tickets = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  L3_2 = L3_2.id
  A0_2.last_id = L3_2
end

L4_1.update_season = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.last_id
  L4_2 = A0_2.tickets
  L5_2 = L2_2.active
  if L5_2 then
    L5_2 = L2_2.def
    L5_2 = L5_2.id
    if L5_2 ~= L3_2 and 0 < L4_2 then
      L5_2 = true
      return L5_2
    end
  elseif 0 < L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L4_1.have_old_reward = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.last_id
  L3_2 = A0_2.tickets
  L4_2 = L1_1.cinema
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L5_2 = L4_2.compensation_coef
    L5_2 = L3_2 * L5_2
    L6_2 = {}
    L7_2 = L3_1.mail_type
    L7_2 = L7_2.default
    L6_2.type = L7_2
    L7_2 = {}
    L7_2.button = "take"
    L6_2.text_params = L7_2
    L6_2.title = "cinema.mail.reward_title"
    L6_2.text = "cinema.mail.reward_text"
    L6_2.accept_action = "get_mail_reward"
    L7_2 = A1_2.exec_time
    L8_2 = L1_1.action_settings
    L8_2 = L8_2.cinema_rewards_letter_time
    L7_2 = L7_2 + L8_2
    L6_2.remove_at = L7_2
    L7_2 = {}
    L6_2.rewards = L7_2
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L6_2.rewards
    L9_2 = {}
    L10_2 = L4_2.compensation_type
    L9_2.type = L10_2
    L9_2.amount = L5_2
    L7_2(L8_2, L9_2)
    L7_2 = A1_2.ds
    L7_2 = L7_2.inbox
    L8_2 = L7_2
    L7_2 = L7_2.add_mail
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  A0_2.tickets = 0
end

L4_1.send_reward_mail = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.def
  L3_2 = L3_2.config
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.type
    L10_2.type = L11_2
    L11_2 = L9_2.id
    L10_2.id = L11_2
    L11_2 = L9_2.amount
    L10_2.amount = L11_2
    L11_2 = L9_2.tag
    L10_2.tag = L11_2
    L11_2 = L9_2.level
    L10_2.level = L11_2
    L11_2 = L9_2.price
    L10_2.price = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  return L4_2
end

L4_1.get_items = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.model
  L2_2 = L2_2.video_ad
  L2_2 = L2_2.cinema
  L3_2 = L2_2.def
  L4_2 = L3_2.reward_amount
  return L4_2
end

L4_1.get_reward_amount = L5_1
return L4_1
