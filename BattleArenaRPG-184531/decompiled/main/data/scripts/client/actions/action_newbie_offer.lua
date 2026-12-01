local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "client.actions.action_with_btn"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.main_btn_layout = "ui/main/action_icon.layout"
L3_1.priority = 0.1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "newbie_offer"
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.newbie_offer.subscriptions_window"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  else
    L2_2 = L1_2.force_show_button
    if L2_2 then
      L2_2 = require
      L3_2 = "window.newbie_offer.subscriptions_window"
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2
      L3_2 = L3_2()
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
    else
      L2_2 = L1_2.force_show_not_subscription_button
      if L2_2 then
        L2_2 = require
        L3_2 = "window.newbie_offer.rewards_modal"
        L2_2 = L2_2(L3_2)
        L3_2 = L2_2
        L3_2 = L3_2()
        L5_2 = L3_2
        L4_2 = L3_2.show
        L4_2(L5_2)
      end
    end
  end
end

L3_1.on_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L0_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.get
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = A0_2._name
  L4_2 = L4_2[L5_2]
  L5_2 = L0_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.newbie_subscriptions
  L6_2 = L4_2.unit_id
  L3_2.unit_id = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.daily_rewards_period
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_chest_available
    L6_2 = L6_2(L7_2)
  end
  L3_2.force_show_button = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.daily_rewards_period
  L6_2 = L6_2(L7_2)
  L3_2.force_show_not_subscription_button = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.daily_reward_available
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.daily_reward_available
    L8_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.is_chest_available
      L6_2 = L6_2(L7_2)
    end
  end
  L3_2.need_notification = L6_2
  L6_2 = L4_2.unit_id
  if L6_2 then
    L6_2 = L2_1.units
    L6_2 = L6_2.by_id
    L7_2 = L4_2.unit_id
    L6_2 = L6_2[L7_2]
    if L6_2 then
      L7_2 = L2_1
      L8_2 = L7_2
      L7_2 = L7_2.get_unit_icon
      L9_2 = L6_2.id
      L10_2 = L2_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = "avatar/"
      L9_2 = L7_2
      L10_2 = ".jpg"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L3_2.icon = L8_2
    end
  end
  L6_2 = L3_2.force_show_button
  if not L6_2 then
    L6_2 = L3_2.force_show_not_subscription_button
    if not L6_2 then
      goto lbl_73
    end
  end
  L6_2 = L1_1.wraptable
  L7_2 = L3_2.def
  L8_2 = {}
  L8_2.show_after_complete = true
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.def = L6_2
  goto lbl_79
  ::lbl_73::
  L6_2 = L1_1.wraptable
  L7_2 = L3_2.def
  L8_2 = {}
  L8_2.show_after_complete = nil
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.def = L6_2
  ::lbl_79::
  return L3_2
end

L3_1.get = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "first_donate_bonus"
  L4_2 = "beginner_booster"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L0_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.actions
    L8_2 = L8_2[L7_2]
    L9_2 = L0_1.instance
    L10_2 = L9_2
    L9_2 = L9_2.server_time
    L9_2 = L9_2(L10_2)
    L11_2 = L8_2
    L10_2 = L8_2.is_active
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.bonus_is_active
      L12_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        goto lbl_34
      end
      L11_2 = L8_2
      L10_2 = L8_2.is_prolongate
      L10_2 = L10_2(L11_2)
      if L10_2 then
        goto lbl_34
      end
    end
    L10_2 = false
    do return L10_2 end
    ::lbl_34::
  end
  L3_2 = L1_2.active
  if not L3_2 then
    L3_2 = L1_2.force_show_button
    if not L3_2 then
      L3_2 = L1_2.force_show_not_subscription_button
    end
  end
  return L3_2
end

L3_1.need_show_btn = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "bonus_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
end

L3_1.additional_gui_setup = L4_1
return L3_1
