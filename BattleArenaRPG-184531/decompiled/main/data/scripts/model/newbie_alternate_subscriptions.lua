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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = L4_2.mail_at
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
  L7_2 = A0_2.root
  L7_2 = L7_2.actions
  L7_2 = L7_2.newbie_offer_alternate
  L7_2 = L7_2.soul_stone
  L6_2.item_icon = L7_2
  L5_2.text_params = L6_2
  L5_2.title = "newbie_alternate_subscriptions.mail.new.title"
  L5_2.text = "newbie_alternate_subscriptions.mail.new.text"
  L5_2.accept_action = "view_newbie_alternate_subscription_window"
  L6_2 = A1_2.exec_time
  L6_2 = L6_2 + 86400
  L5_2.remove_at = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.info
  L4_2 = A1_2.exec_time
  L3_2.mail_at = L4_2
end

L3_1.process_login = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.root
  L2_2 = L2_2.inbox
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.accept_action
    if L6_2 == "view_newbie_alternate_subscription_window" then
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

L3_1.remove_subscription_mail = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = L1_1.newbie_alternate_subscription
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    L6_2 = A0_2[L6_2]
    L7_2 = L6_2
    L6_2 = L6_2.was_bought
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.has_avaliable_subscriptions = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = true
  L5_2 = ipairs
  L6_2 = L1_1.newbie_alternate_subscription
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.id
    L10_2 = A0_2[L10_2]
    L11_2 = L9_2.donate_id
    L12_2 = A2_2.args
    L12_2 = L12_2.product_id
    if L11_2 == L12_2 then
      L12_2 = L10_2
      L11_2 = L10_2.was_bought
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = A2_2.throw
        L12_2 = "subscription already buyed"
        L11_2(L12_2)
      end
      L10_2.started_at = A3_2
    end
    L12_2 = L10_2
    L11_2 = L10_2.was_bought
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L4_2 = false
    end
  end
  if L4_2 then
    L5_2 = A0_2.info
    L5_2 = L5_2.skin_taken
    if L5_2 == 0 then
      L5_2 = A0_2.root
      L5_2 = L5_2.actions
      L5_2 = L5_2.newbie_offer_alternate
      L6_2 = L5_2.skin
      if L6_2 == 0 then
        L6_2 = A2_2.throw
        L7_2 = "no skin for newbie action"
        L6_2(L7_2)
      end
      L7_2 = A2_2
      L6_2 = A2_2.add_item
      L8_2 = A1_2
      L9_2 = {}
      L10_2 = L2_1.reward_type
      L10_2 = L10_2.skin
      L9_2.type = L10_2
      L10_2 = L5_2.skin
      L9_2.id = L10_2
      L9_2.amount = 1
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = A0_2.info
      L6_2.skin_taken = 1
    end
  end
end

L3_1.do_purchase = L4_1
return L3_1
