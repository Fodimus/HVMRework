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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tab_bar"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.config"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = L3_1.get_filter_tabs
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A0_2.tab_type
  L7_2 = A0_2.tab_prefix
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.tabs = L3_2
  L3_2 = A0_2.tabs
  L3_2 = L3_2.filter_tag_all
  A0_2.active_filter = L3_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L7_1.gui_mechanics_lv_show
  L3_2 = L3_2.view_heroes_tag_filters
  if L2_2 >= L3_2 then
    L2_2 = L4_1
    L3_2 = A0_2
    L4_2 = "tabs_panel"
    L5_2 = A0_2.tabs
    L6_2 = A0_2.active_filter
    L6_2 = L6_2.name
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    A0_2.tab_bar = L2_2
    L2_2 = A0_2.notification_popup
    if not L2_2 then
      L2_2 = L5_1
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/common/baloon_title.layout"
      L6_2 = ""
      L7_2 = A0_2.root
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = L3_2[1]
      L2_2 = L2_2(L3_2)
      A0_2.notification_popup = L2_2
    end
    L2_2 = pairs
    L3_2 = A0_2.tabs
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "goto_"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.eventMouseButtonPressed
      
      function L9_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = A0_2.tab_bar
        L2_3 = L1_3
        L1_3 = L1_3.get_current_tab
        L1_3 = L1_3(L2_3)
        L1_3 = L1_3.name
        L2_3 = L5_2
        if L1_3 == L2_3 then
          L1_3 = A0_2.notification_popup
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget_vert
          L3_3 = A0_3
          L4_3 = TRSTR
          L5_3 = "heroes_info."
          L6_3 = L5_2
          L5_3 = L5_3 .. L6_3
          L4_3 = L4_3[L5_3]
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L7_2(L8_2, L9_2)
    end
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.update_notifications
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.check_red_dot_tab_visible
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.setup_gui_low_level
    L2_2(L3_2)
  end
end

L8_1.create_filter_tabs = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["main.heroes"]
  L1_2.caption = L2_2
  L1_2 = pairs
  L2_2 = A0_2.tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "goto_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "filter_tag_name"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
end

L8_1.setup_gui_low_level = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.active_filter = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.rebuild_and_update
  L2_2(L3_2)
  L2_2 = A0_2.container
  L2_2.scroll = 0
  L2_2 = true
  return L2_2
end

L8_1.on_tab_change = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.check_red_dot_tab_visible = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.active_filter
  L2_2 = L2_2.filter
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L8_1.check_available_tag = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.rebuild_and_update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L8_1.close = L9_1
return L8_1
