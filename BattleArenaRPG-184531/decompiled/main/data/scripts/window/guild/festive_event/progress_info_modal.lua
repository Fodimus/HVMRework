local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.busy_indicator"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_info_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "festival_progress_info_modal"
L9_1.parent_visible = true
L10_1 = {}
L10_1.halloween = "ui/guild/festive_event/halloween_progress_info.layout"
L10_1.cyberd = "ui/guild/festive_event/common_progress_info.layout"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._reskin = A1_2
  L2_2 = A0_2._reskin
  L2_2 = L10_1[L2_2]
  if not L2_2 then
    L2_2 = L10_1.cyberd
  end
  A0_2.layout = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.festive_controller
  A0_2._controller = L2_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_thread
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    while true do
      L0_3 = A0_2._controller
      L0_3 = L0_3.level
      if L0_3 then
        break
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_window
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "festive_event.progress_hint."
  L4_2 = A0_2._reskin
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "festive_event.info_descr."
  L4_2 = A0_2._reskin
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = 2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rewards_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "info_lv"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.left
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = L4_2.textSize
  L5_2 = L5_2.height
  L2_2 = L2_2 + L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "level_rewards"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.left
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "busy"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L6_2.left
  L9_2 = L2_2 - 10
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L7_2 = L5_2.height
  L2_2 = L2_2 + L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L3_2.width
  L9_2 = L2_2 + 2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.size = L7_2
  L7_2 = L3_2.top
  L2_2 = L7_2 + L2_2
  L7_2 = L2_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.festive_event
  L8_2 = A0_2._controller
  L9_2 = L8_2
  L8_2 = L8_2.can_join
  L8_2, L9_2 = L8_2(L9_2)
  L11_2 = L7_2
  L10_2 = L7_2.calc_participant
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "alert"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L11_2.left
  L14_2 = L2_2 + 4
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.position = L12_2
  if L8_2 then
    if 0 < L10_2 then
      L11_2.visible = true
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L15_2 = "festive_event.info_min_points."
      L16_2 = A0_2._reskin
      L15_2 = L15_2 .. L16_2
      L14_2 = L14_2[L15_2]
      L13_2.count = L10_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L11_2.caption = L12_2
      L12_2 = L11_2.textSize
      L12_2 = L12_2.height
      L2_2 = L2_2 + L12_2
    else
      L11_2.visible = false
    end
  elseif L9_2 == "late_join" then
    L11_2.visible = true
    L12_2 = TRSTR
    L12_2 = L12_2["festive_event.cant_join.late_join"]
    L11_2.caption = L12_2
    L12_2 = L11_2.textSize
    L12_2 = L12_2.height
    L2_2 = L2_2 + L12_2
  end
  L13_2 = A0_2
  L12_2 = A0_2.resize_wnd
  L14_2 = L2_2 + 4
  L12_2(L13_2, L14_2)
end

L9_1.fill = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2._controller
  L1_2 = L1_2.level
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "window_caption"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L6_2 = "festive_event.object_name.format."
  L7_2 = A0_2._reskin
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L4_2.level = L1_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rewards_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "alert"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "level_rewards"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.top
  L6_2 = L4_2.height
  L5_2 = L5_2 + L6_2
  L6_2 = L3_1.festive_event_progress
  L6_2 = L6_2.by_level
  L6_2 = L6_2[L1_2]
  L8_2 = A0_2
  L7_2 = A0_2.fill_rewards
  L9_2 = L4_2
  L10_2 = L6_2.rewards
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L5_2 = 0
    L4_2.visible = false
    L9_2 = L2_2
    L8_2 = L2_2.findWidget
    L10_2 = "info_lv"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  L8_2 = L3_1.festive_event_progress
  L8_2 = L8_2.by_level
  L9_2 = L1_2 + 1
  L8_2 = L8_2[L9_2]
  if L8_2 then
    L9_2 = L8_2.skip_draw
    if not L9_2 then
      L5_2 = L5_2 + 4
      L10_2 = L2_2
      L9_2 = L2_2.findWidget
      L11_2 = "info_next_lv"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = true
      L10_2 = MyGUI
      L10_2 = L10_2.IntPoint
      L11_2 = L9_2.left
      L12_2 = L5_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.position = L10_2
      L10_2 = L9_2.textSize
      L10_2 = L10_2.height
      L5_2 = L5_2 + L10_2
      L11_2 = L2_2
      L10_2 = L2_2.findWidget
      L12_2 = "next_level_rewards"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      L11_2 = MyGUI
      L11_2 = L11_2.IntPoint
      L12_2 = L10_2.left
      L13_2 = L5_2
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.position = L11_2
      L11_2 = L10_2.height
      L5_2 = L5_2 + L11_2
      L12_2 = A0_2
      L11_2 = A0_2.fill_rewards
      L13_2 = L10_2
      L14_2 = L8_2.rewards
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L2_2.width
  L11_2 = L5_2 + 2
  L9_2 = L9_2(L10_2, L11_2)
  L2_2.size = L9_2
  L9_2 = L2_2.top
  L5_2 = L9_2 + L5_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L3_2.left
  L11_2 = L5_2 + 4
  L9_2 = L9_2(L10_2, L11_2)
  L3_2.position = L9_2
  L9_2 = L3_2.visible
  if L9_2 then
    L9_2 = L3_2.textSize
    L9_2 = L9_2.height
    L5_2 = L5_2 + L9_2
  end
  L10_2 = A0_2
  L9_2 = A0_2.resize_wnd
  L11_2 = L5_2 + 4
  L9_2(L10_2, L11_2)
end

L9_1.setup_window = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A2_2.by_num_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L5_1.prepear_reward_data
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/treasure/reward_empty.layout"
    L13_2 = ""
    L14_2 = A1_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = L5_1.fill_event_reward
    L12_2 = L10_2
    L13_2 = L9_2
    L14_2 = {}
    L14_2.is_small = true
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = L6_1.setup_button_click
    L12_2 = L10_2
    
    function L13_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L7_1.get_reward_info
      L1_3 = L9_2
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L1_3 = L0_3.title
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.show_popup
          L3_3 = L10_2
          L4_3 = L0_3.title
          L1_3(L2_3, L3_3, L4_3)
        end
      end
    end
    
    L11_2(L12_2, L13_2)
  end
  L4_2 = L6_1.center_widgets_in_container_h
  L5_2 = A1_2
  L6_2 = L3_2
  L7_2 = 2
  L8_2 = nil
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L3_2[1]
  return L4_2
end

L9_1.fill_rewards = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = A0_2.root
  L4_2 = L4_2.width
  L5_2 = A1_2 + 6
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.center_root
  L2_2(L3_2)
end

L9_1.resize_wnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L8_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L11_1
return L9_1
