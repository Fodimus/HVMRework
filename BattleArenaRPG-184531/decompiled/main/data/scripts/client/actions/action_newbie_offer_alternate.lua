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
L3_1.priority = 0.2

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "newbie_offer_alternate"
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if not L2_2 then
    L2_2 = L1_2.rewards_available
    if not L2_2 then
      goto lbl_16
    end
  end
  L2_2 = require
  L3_2 = "window.newbie_offer.newbie_offer_alternate_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  ::lbl_16::
end

L3_1.on_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L0_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.newbie_alternate_subscriptions
  L4_2 = L0_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L5_2 = A0_2._name
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.soul_stone
  L2_2.soul_stone = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.daily_rewards_period
  L4_2 = L4_2(L5_2)
  L2_2.rewards_available = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.daily_reward_available
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.need_notification = L4_2
  L4_2 = L2_2.soul_stone
  if L4_2 then
    L4_2 = L2_2.soul_stone
    if 0 < L4_2 then
      L4_2 = L2_1
      L5_2 = L4_2
      L4_2 = L4_2.get_hero_with_stone
      L6_2 = L2_2.soul_stone
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L5_2 = L2_1
        L6_2 = L5_2
        L5_2 = L5_2.get_unit_icon
        L7_2 = L4_2.id
        L8_2 = L1_2
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = "avatar/"
        L7_2 = L5_2
        L8_2 = ".jpg"
        L6_2 = L6_2 .. L7_2 .. L8_2
        L2_2.icon = L6_2
      end
    end
  end
  L4_2 = L2_2.rewards_available
  if L4_2 then
    L4_2 = L1_1.wraptable
    L5_2 = L2_2.def
    L6_2 = {}
    L6_2.show_after_complete = true
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  else
    L4_2 = L1_1.wraptable
    L5_2 = L2_2.def
    L6_2 = {}
    L6_2.show_after_complete = nil
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  end
  return L2_2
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
    L3_2 = L1_2.rewards_available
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
