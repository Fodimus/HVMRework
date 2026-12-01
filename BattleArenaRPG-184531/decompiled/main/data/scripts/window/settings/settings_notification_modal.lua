local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.notifications"
L9_1 = L9_1(L10_1)
L9_1 = L9_1.notification_list
L10_1 = L3_1.class
L11_1 = L5_1
L10_1 = L10_1(L11_1)
L10_1.parent_visible = true
L10_1.name = "settings_notifications"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L3_1.copy
  L3_2 = L9_1
  L2_2 = L2_2(L3_2)
  A0_2.notification_list = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.get_notifications_config
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.notification_list
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.get_notifications_config
  L3_2 = L3_2(L4_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.notification_list
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L10_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  L10_1.layout = "ui/settings/notifications_window.layout"
  L4_2 = application
  L4_2 = L4_2.profile
  L4_2 = L4_2.notifications
  if not L4_2 then
    L4_2 = application
    L4_2 = L4_2.profile
    L5_2 = {}
    L4_2.notifications = L5_2
  end
  L4_2 = 1
  L5_2 = A0_2.notification_list
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = application
    L8_2 = L8_2.profile
    L8_2 = L8_2.notifications
    L9_2 = A0_2.notification_list
    L9_2 = L9_2[L7_2]
    L9_2 = L9_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = type
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "nil" then
      L8_2 = true
    end
    L9_2 = A0_2.notification_list
    L9_2 = L9_2[L7_2]
    L9_2.is_chosen = L8_2
  end
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_list
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.notification_list
  L2_2.notification_list = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.notification_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.notification_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/settings/notification_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_3.notification_list
    L4_3 = L2_3 + 1
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L4_3 = L3_3.is_chosen
      L4_3 = not L4_3
      L3_3.is_chosen = L4_3
      L4_3 = application
      L4_3 = L4_3.profile
      L4_3 = L4_3.notifications
      L5_3 = L3_3.id
      L6_3 = L3_3.is_chosen
      L4_3[L5_3] = L6_3
      L4_3 = L1_2
      L5_3 = L4_3
      L4_3 = L4_3.redrawItemAt
      L6_3 = L2_3
      L4_3(L5_3, L6_3)
    end
  end
  
  L2_2.on_box_click = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if L4_3 then
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "cell"
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.visible = true
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "title"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = TRSTR
      L6_3 = "notification."
      L7_3 = A2_3.id
      L8_3 = ".name"
      L6_3 = L6_3 .. L7_3 .. L8_3
      L5_3 = L5_3[L6_3]
      L4_3.caption = L5_3
      L5_3 = A1_3
      L4_3 = A1_3.findWidget
      L6_3 = "status"
      L4_3 = L4_3(L5_3, L6_3)
      L6_3 = L4_3
      L5_3 = L4_3.findSkinWidget
      L7_3 = "selector"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A2_3.is_chosen
      L5_3.visible = L6_3
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = A1_3.is_chosen
    L3_3 = not L3_3
    A1_3.is_chosen = L3_3
    L3_3 = application
    L3_3 = L3_3.profile
    L3_3 = L3_3.notifications
    L4_3 = A1_3.id
    L5_3 = A1_3.is_chosen
    L3_3[L4_3] = L5_3
    L3_3 = L1_2
    L4_3 = L3_3
    L3_3 = L3_3.redrawItemAt
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L10_1.fill_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1
return L10_1
