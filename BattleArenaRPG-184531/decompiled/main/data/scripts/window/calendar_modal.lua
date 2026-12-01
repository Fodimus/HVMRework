local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.calendar_event.calendar_event_modal"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.daily_rewards_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.tab_bar"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.daily_gift_drop"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L2_1
L8_1 = L8_1(L9_1)
L8_1.name = "calendar_modal"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/calendar/window.layout"
  L2_2 = {}
  L3_2 = L4_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.daily_rewards = L3_2
  A0_2.tabs = L2_2
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.calendar_event
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = A0_2.tabs
    L6_2 = L3_1
    L7_2 = A0_2
    L6_2 = L6_2(L7_2)
    L5_2.calendar_event = L6_2
  end
  L5_2 = {}
  A0_2.days = L5_2
  A0_2.has_reward = nil
  A0_2.last_reward = 0
  A0_2.tab_to_activate = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.calendar_event
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "goto_calendar_event"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "goto_daily_rewards"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.active
  if L7_2 then
    L8_2 = L5_2
    L7_2 = L5_2.findWidget
    L9_2 = "calendar_event_label"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "gamedata/art/actions/calendar_event_"
    L9_2 = L4_2.def
    L9_2 = L9_2.reskin
    L10_2 = "_pass_icon.nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = "calendar.season_reward."
    L10_2 = L4_2.def
    L10_2 = L10_2.reskin
    L9_2 = L9_2 .. L10_2
    L10_2 = TRSTR
    L10_2 = L10_2[L9_2]
    L7_2.caption = L10_2
    L11_2 = L5_2
    L10_2 = L5_2.findWidget
    L12_2 = "calendar_event_icon"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = application
    L11_2 = L11_2.resources
    L12_2 = L11_2
    L11_2 = L11_2.GetDelayedImage
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.image = L11_2
    L11_2 = L7_2.textSize
    L11_2 = L11_2.width
    L12_2 = L10_2.size
    L12_2 = L12_2.width
    L13_2 = L12_2 + L11_2
    L14_2 = L5_2.size
    L14_2 = L14_2.width
    L14_2 = L14_2 - L13_2
    L14_2 = L14_2 / 2
    L15_2 = MyGUI
    L15_2 = L15_2.IntPoint
    L16_2 = L14_2
    L17_2 = L10_2.position
    L17_2 = L17_2.top
    L15_2 = L15_2(L16_2, L17_2)
    L10_2.position = L15_2
    L15_2 = MyGUI
    L15_2 = L15_2.IntPoint
    L16_2 = L14_2 + L12_2
    L16_2 = L16_2 - 3
    L17_2 = L7_2.position
    L17_2 = L17_2.top
    L15_2 = L15_2(L16_2, L17_2)
    L7_2.position = L15_2
  else
    L5_2.visible = false
  end
  L7_2 = L6_1.timestamp_to_time
  L8_2 = L1_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.stats
  L8_2 = L8_2.tz
  L8_2 = L3_2 + L8_2
  L9_2 = L7_1.daily_gift_reset_time
  L9_2 = L9_2()
  L8_2 = L8_2 - L9_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.month
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "header"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["calendar.reward_calendar"]
  L10_2 = " "
  L11_2 = TRSTR
  L12_2 = "calendar.in_"
  L13_2 = L7_2
  L14_2 = "_month"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2 = L11_2[L12_2]
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2.caption = L9_2
  L8_2 = L4_2.active
  if L8_2 then
    L8_2 = "calendar_event"
    if L8_2 then
      goto lbl_108
    end
  end
  L8_2 = "daily_rewards"
  ::lbl_108::
  L9_2 = A0_2.tabs
  L10_2 = A0_2.tab_to_activate
  L9_2 = L9_2[L10_2]
  if L9_2 then
    L8_2 = A0_2.tab_to_activate
  end
  L9_2 = L5_1
  L10_2 = A0_2
  L11_2 = "tabs_panel"
  L12_2 = A0_2.tabs
  L13_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  A0_2.tab_bar = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.update_dots
  L9_2(L10_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.on_show_modal
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
end

L8_1.on_show_modal = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_tab
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.update_content
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.update_content
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
end

L8_1.update_content = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  return L1_2(L2_2)
end

L8_1.get_current_tab = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_tab
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_ready_quest_layout
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L8_1.get_ready_quest_layout = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_current_tab
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_quest_by_id
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_award
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
end

L8_1.process_get_award = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = pairs
  L2_2 = A0_2.tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.tab_bar
    L7_2 = L6_2
    L6_2 = L6_2.set_notification
    L8_2 = L4_2
    L9_2 = L5_2.get_notification
    L9_2 = L9_2()
    L6_2(L7_2, L8_2, L9_2)
  end
end

L8_1.update_dots = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.process_events
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L8_1.process_events = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L8_1.on_window_close_pressed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L8_1.on_close_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
end

L8_1.on_close = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_current_tab
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.update
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.update
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.buy_pass
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.buy_pass
      L2_2(L3_2)
    end
  end
end

L8_1.on_pass_bnt_MouseButtonClick = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L7_2 = A0_2
  L6_2 = A0_2.get_current_tab
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = L6_2.drop_rewards
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.drop_rewards
      L9_2 = A1_2
      L10_2 = A2_2
      L11_2 = A3_2
      L12_2 = A4_2
      L13_2 = A5_2
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
end

L8_1.drop_rewards = L9_1
return L8_1
