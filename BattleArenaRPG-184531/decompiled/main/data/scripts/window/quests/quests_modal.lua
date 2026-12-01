local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.quests.quests_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tab_bar"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.return_bonus_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.quests.start_quests"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "quests_modal"

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/quests_daily_events/window.layout"
  L2_2 = {}
  L3_2 = L3_1.quests
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.quests = L3_2
  L3_2 = L3_1.daily_events
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.daily_events = L3_2
  A0_2.tabs = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.start_quests
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = A0_2.tabs
    L4_2 = L6_1
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L3_2.start_quests = L4_2
  end
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.return_bonus
  L5_2 = L3_2
  L4_2 = L3_2.is_active
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2.tabs
    L5_2 = L5_1
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L4_2.return_bonus = L5_2
  end
  A0_2.tab_to_activate = A1_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2.tab_to_activate
  if not L2_2 then
    L2_2 = L2_1.instance
    L2_2 = L2_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.is_active
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L1_2 = "quests"
    else
      L2_2 = A0_2.tabs
      L2_2 = L2_2.daily_events
      L2_2 = L2_2.get_notification
      L2_2 = L2_2()
      if L2_2 then
        L1_2 = "daily_events"
      else
        L2_2 = A0_2.tabs
        L2_2 = L2_2.quests
        L2_2 = L2_2.get_notification
        L2_2 = L2_2()
        if L2_2 then
          L1_2 = "quests"
        else
          L2_2 = A0_2.tabs
          L2_2 = L2_2.return_bonus
          if L2_2 then
            L2_2 = A0_2.tabs
            L2_2 = L2_2.return_bonus
            L2_2 = L2_2.get_notification
            L2_2 = L2_2()
            if L2_2 then
              L1_2 = "return_bonus"
          end
          else
            L2_2 = A0_2.tabs
            L2_2 = L2_2.start_quests
            if L2_2 then
              L2_2 = A0_2.tabs
              L2_2 = L2_2.start_quests
              L2_2 = L2_2.get_notification
              L2_2 = L2_2()
              if L2_2 then
                L1_2 = "start_quests"
            end
            else
              L1_2 = "daily_events"
            end
          end
        end
      end
    end
  end
  L2_2 = L4_1
  L3_2 = A0_2
  L4_2 = "tabs_panel"
  L5_2 = A0_2.tabs
  L6_2 = A0_2.tab_to_activate
  if not L6_2 then
    L6_2 = L1_2
  end
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2.tab_bar = L2_2
  L2_2 = A0_2.tab_bar
  L3_2 = L2_2
  L2_2 = L2_2.reload_tabs
  L2_2(L3_2)
  L2_2 = A0_2.tabs
  L2_2 = L2_2.return_bonus
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "goto_return_bonus"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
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

L7_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_current_tab
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.update_content
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_dots
  L2_2(L3_2)
end

L7_1.update_content = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "list"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.manualScroll = A1_2
end

L7_1.set_manual_scroll = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.get_current_tab
  return L1_2(L2_2)
end

L7_1.get_current_tab = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_tab
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_ready_quest_layout
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L7_1.get_ready_quest_layout = L8_1

function L8_1(A0_2, A1_2, A2_2)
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

L7_1.process_get_award = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  if A2_2 then
    L4_2 = A2_2
    L3_2 = A2_2.deactivate
    L3_2(L4_2)
  end
  L4_2 = A1_2
  L3_2 = A1_2.activate
  L3_2(L4_2)
  L3_2 = true
  return L3_2
end

L7_1.on_tab_change = L8_1

function L8_1(A0_2)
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

L7_1.update_dots = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.process_events
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L7_1.process_events = L8_1

function L8_1()
  local L0_2, L1_2
  L0_2 = L3_1.quests
  L0_2 = L0_2.get_notification
  L0_2 = L0_2()
  if not L0_2 then
    L0_2 = L3_1.daily_events
    L0_2 = L0_2.get_notification
    L0_2 = L0_2()
    if not L0_2 then
      L0_2 = L5_1.get_notification
      L0_2 = L0_2()
      if not L0_2 then
        L0_2 = L6_1.get_notification
        L0_2 = L0_2()
      end
    end
  end
  return L0_2
end

L7_1.get_notification = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L7_1.on_window_close_pressed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L7_1.on_close_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
end

L7_1.on_close = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.baseclass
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

L7_1.update = L8_1
return L7_1
