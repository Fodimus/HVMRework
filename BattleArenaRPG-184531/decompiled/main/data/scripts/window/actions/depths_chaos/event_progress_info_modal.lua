local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_info_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "depths_chaos_event_progress_info_modal"
L8_1.parent_visible = true

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/actions/depths_chaos/event_progress_info.layout"
  A0_2._level = A1_2
  A0_2._reskin = A2_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "loot_description"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["depths_chaos_event.loot_description"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_level
  L3_2 = "current"
  L4_2 = A0_2._level
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L3_1.depths_chaos_event_progress
  L1_2 = L1_2.by_level
  L2_2 = A0_2._level
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  if L1_2 then
    L3_2 = L1_2.skip_draw
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.fill_level
      L5_2 = "next"
      L6_2 = A0_2._level
      L6_2 = L6_2 + 1
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L2_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "current"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.root
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = A0_2.root
    L6_2 = L6_2.width
    L7_2 = A0_2.root
    L7_2 = L7_2.height
    L8_2 = L2_2.top
    L9_2 = L3_2.top
    L8_2 = L8_2 - L9_2
    L7_2 = L7_2 - L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
  end
  L3_2 = L2_1.instance
  L4_2 = L3_2.depths_chaos_event_controller
  L5_2 = L4_2
  L4_2 = L4_2.can_join
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = L3_1.depths_chaos_event_settings
  L6_2 = L6_2.min_damage
  L7_2 = L3_2.model
  L7_2 = L7_2.depths_chaos_event
  L7_2 = L7_2.state
  L7_2 = L7_2.damage
  L6_2 = L6_2 - L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "alert"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_2.visible
  L8_2 = L2_2 or L8_2
  if not L8_2 or not L2_2 then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "current"
    L8_2 = L8_2(L9_2, L10_2)
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L7_2.left
  L11_2 = L8_2.top
  L12_2 = L8_2.height
  L11_2 = L11_2 + L12_2
  L11_2 = L11_2 + 4
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.position = L9_2
  L7_2.visible = false
  if L4_2 then
    if 0 < L6_2 then
      L7_2.visible = true
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["depths_chaos_event.info_min_damage"]
      L10_2.count = L6_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L7_2.caption = L9_2
    end
  elseif L5_2 == "late_join" then
    L7_2.visible = true
    L9_2 = TRSTR
    L9_2 = L9_2["festive_event.cant_join.late_join"]
    L7_2.caption = L9_2
  end
  L9_2 = L7_2.visible
  if L9_2 then
    L9_2 = A0_2.root
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = A0_2.root
    L11_2 = L11_2.width
    L12_2 = A0_2.root
    L12_2 = L12_2.height
    L13_2 = L7_2.textSize
    L13_2 = L13_2.height
    L12_2 = L12_2 + L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
  end
  L10_2 = A0_2
  L9_2 = A0_2.center_root
  L9_2(L10_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = L3_1.depths_chaos_event_progress
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A2_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L9_2 = "depths_chaos_event."
  L10_2 = A1_2
  L11_2 = "_reward"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.level = A2_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "rewards"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = ipairs
  if L3_2 then
    L8_2 = L3_2.rewards
    if L8_2 then
      L8_2 = L3_2.rewards
      L8_2 = L8_2.by_num_sorted
      if L8_2 then
        goto lbl_38
      end
    end
  end
  L8_2 = {}
  ::lbl_38::
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = "ui/treasure/reward_empty.layout"
    L15_2 = ""
    L16_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L13_2 = L5_1.prepear_reward_data
    L14_2 = L11_2
    L13_2 = L13_2(L14_2)
    L14_2 = L5_1.fill_event_reward
    L15_2 = L12_2
    L16_2 = L13_2
    L17_2 = {}
    L17_2.is_small = true
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L4_1.setup_button_click
    L15_2 = L12_2
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = L6_1.get_reward_info
      L2_3 = L13_2
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L2_3 = L1_3.title
        if L2_3 then
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.show_popup
          L4_3 = A0_3
          L5_3 = L1_3.title
          L2_3(L3_3, L4_3, L5_3)
        end
      end
    end
    
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L6_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "empty"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = #L6_2
  L8_2 = L8_2 == 0
  L7_2.visible = L8_2
  L8_2 = TRSTR
  L8_2 = L8_2["depths_chaos_event.no_level_rewards"]
  L7_2.caption = L8_2
  L8_2 = #L6_2
  if 0 < L8_2 then
    L8_2 = L4_1.center_widgets_in_container_h
    L9_2 = L5_2
    L10_2 = L6_2
    L11_2 = 2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L8_1.fill_level = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L7_1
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
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.show_popup = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L9_1
return L8_1
