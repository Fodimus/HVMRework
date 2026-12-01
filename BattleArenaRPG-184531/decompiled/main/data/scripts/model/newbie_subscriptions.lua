local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.time"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L3_1.get_subscription = L4_1

function L4_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.daily_rewards_period
  return L2_2(L3_2)
end

L3_1.is_active = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.daily_rewards_period
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.daily_rewards_period = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.daily_reward_available
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.daily_reward_available = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_avaliable_subscriptions_list
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L8_2 = A0_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.was_bought
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L8_2 = false
      L9_2 = "subscription id "
      L10_2 = L7_2
      L11_2 = " was not bought"
      L9_2 = L9_2 .. L10_2 .. L11_2
      return L8_2, L9_2
    end
    L8_2 = A0_2[L7_2]
    L8_2 = L8_2.reward_taken
    L9_2 = A0_2.info
    L9_2 = L9_2.subscr_chest_taken
    if L8_2 <= L9_2 then
      L8_2 = false
      L9_2 = "chest cannot be taken, subscription id "
      L10_2 = L7_2
      L11_2 = " reward was not taken before it"
      L9_2 = L9_2 .. L10_2 .. L11_2
      return L8_2, L9_2
    end
  end
  L2_2 = true
  return L2_2
end

L3_1.is_chest_available = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.subscr_chest_taken
  return L1_2
end

L3_1.chest_taken = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_avaliable_subscriptions_list
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = A0_2[L8_2]
    L10_2 = L9_2
    L9_2 = L9_2.was_bought
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      L9_2 = false
      return L9_2
    end
    L9_2 = A0_2[L8_2]
    L9_2 = L9_2.reward_taken
    L10_2 = A0_2.info
    L10_2 = L10_2.subscr_chest_taken
    if L9_2 == L10_2 then
      L9_2 = A0_2[L8_2]
      L10_2 = L9_2
      L9_2 = L9_2.daily_reward_available
      L11_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2)
      if not L9_2 then
        L9_2 = true
        return L9_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.is_chest_taken = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.send_daily_mail
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.send_reward_chest_mail
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.process_login = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.daily_reward_available
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L3_2 = L0_1.day_of_time
  L4_2 = A0_2.info
  L4_2 = L4_2.subscription_mail_at
  L4_2 = L4_2 + L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.day_of_time
  L5_2 = A1_2.exec_time
  L5_2 = L5_2 + L2_2
  L4_2 = L4_2(L5_2)
  if L3_2 >= L4_2 then
    return
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.inbox
  L4_2 = L3_2
  L3_2 = L3_2.add_mail
  L5_2 = {}
  L6_2 = L2_1.mail_type
  L6_2 = L6_2.default
  L5_2.type = L6_2
  L6_2 = {}
  L6_2.button = "GO_TO"
  L7_2 = L1_1.units
  L7_2 = L7_2.by_id
  L8_2 = A1_2.ds
  L8_2 = L8_2.actions
  L8_2 = L8_2.newbie_offer
  L8_2 = L8_2.unit_id
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.soul_stone_id
  L6_2.item_icon = L7_2
  L5_2.text_params = L6_2
  L5_2.title = "newbie_subscriptions.mail.new.title"
  L5_2.text = "newbie_subscriptions.mail.new.text"
  L5_2.accept_action = "view_newbie_subscription_window"
  L6_2 = A1_2.exec_time
  L6_2 = L6_2 + 86400
  L5_2.remove_at = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.info
  L4_2 = A1_2.exec_time
  L3_2.subscription_mail_at = L4_2
end

L3_1.send_daily_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_chest_available
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.daily_rewards_period
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.subscriptions_chest_mail_at
  if 0 < L2_2 then
    return
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = L2_2
  L2_2 = L2_2.add_mail
  L4_2 = {}
  L5_2 = L2_1.mail_type
  L5_2 = L5_2.default
  L4_2.type = L5_2
  L5_2 = {}
  L5_2.button = "GO_TO"
  L6_2 = L1_1.settings
  L6_2 = L6_2.newbie_subscriptions_reward_chest
  L5_2.chest_icon = L6_2
  L4_2.text_params = L5_2
  L4_2.title = "newbie_subscriptions_reward_chest.mail.new.title"
  L4_2.text = "newbie_subscriptions_reward_chest.mail.new.text"
  L4_2.accept_action = "view_newbie_subscription_window"
  L5_2 = A1_2.exec_time
  L5_2 = L5_2 + 604800
  L4_2.remove_at = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.info
  L3_2 = A1_2.exec_time
  L2_2.subscriptions_chest_mail_at = L3_2
end

L3_1.send_reward_chest_mail = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_avaliable_subscriptions_list
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L7_2 = A0_2[L7_2]
    L8_2 = L7_2
    L7_2 = L7_2.was_bought
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.has_avaliable_subscriptions = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.root
  L2_2 = L2_2.inbox
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.accept_action
    if L6_2 == "view_newbie_subscription_window" then
      L6_2 = A0_2.root
      L6_2 = L6_2.inbox
      L7_2 = L6_2
      L6_2 = L6_2.remove_mail
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
      break
    end
  end
end

L3_1.remove_newbie_subscriptions_mail = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.get_command_exec_time
    L3_2 = L3_2(L4_2)
  end
  L4_2 = ipairs
  L5_2 = L1_1.newbie_subscription
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.enable
    if L9_2 then
      L9_2 = A0_2.root
      L9_2 = L9_2.donate
      L10_2 = L8_2.product_id
      L9_2 = L9_2[L10_2]
      L11_2 = L9_2
      L10_2 = L9_2.state
      L12_2 = L3_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L2_1.donate_state
      L11_2 = L11_2.disabled
      if L10_2 ~= L11_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L2_2
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L2_2
end

L3_1.get_avaliable_subscriptions_list = L4_1
return L3_1
