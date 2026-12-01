local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.vip.vip_shop_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.tab_page_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.shop.shop_currency_mixin"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L4_1
L8_1 = L3_1
L7_1, L8_1 = L7_1(L8_1)
L6_1 = L6_1(L7_1, L8_1)
L6_1.name = "cyber_sale"
L6_1.item_heigh = 108

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "cyber"
  L5_2 = A1_2
  L6_2 = "ui/cyber/sale_tab.layout"
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L6_1._init = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2._season
  A0_2.season = L1_2
  L1_2 = A0_2.season
  L1_2 = L1_2.reskin
  if not L1_2 then
    L1_2 = ""
  end
  A0_2.reskin = L1_2
  L1_2 = A0_2.season
  L1_2 = L1_2.card_reskin
  if L1_2 then
    L1_2 = "_"
    L2_2 = A0_2.season
    L2_2 = L2_2.card_reskin
    L1_2 = L1_2 .. L2_2
    if L1_2 then
      goto lbl_39
    end
  end
  L1_2 = ""
  ::lbl_39::
  A0_2.text_reskin = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_new
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.cyber
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    if L3_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "activate"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "items_list"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L1_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.cyber
      L7_2 = L5_2
      L6_2 = L5_2.has_donate_pass
      L8_2 = L1_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L3_2.visible = false
        L6_2 = {}
        L7_2 = 2
        L8_2 = 44
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L4_2.position = L6_2
      else
        L3_2.visible = true
        L6_2 = {}
        L7_2 = 2
        L8_2 = 29
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L4_2.position = L6_2
      end
    end
  end
end

L6_1.update_content = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_modal
  L1_2(L2_2)
end

L6_1.on_activate_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.discard_resource_items
  L1_2(L2_2)
end

L6_1.on_hide = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.discard_resource_items
  L1_2(L2_2)
end

L6_1.on_close = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.has_donate_pass
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.need_refresh
    L5_2 = L1_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
  end
  return L3_2
end

L6_1.get_need_notification = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L6_1.on_add_gems_MouseButtonClick = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gems_MouseButtonClick
  L1_2(L2_2)
end

L6_1.on_add_gems_label_button_MouseButtonClick = L7_1

function L7_1(A0_2, A1_2)
end

L6_1.update_data = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_refresh_button
  L1_2(L2_2)
end

L6_1.on_show_modal = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
end

L6_1.process_events = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "refresh"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.has_donate_pass
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.stateSelected = L4_2
end

L6_1.update_refresh_button = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.setup_refresh
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_refresh_button
  L1_2(L2_2)
end

L6_1.setup_refresh = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.cyber
  L4_2 = L2_2
  L3_2 = L2_2.has_donate_pass
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L6_1.baseclass
    L3_2 = L3_2.on_refresh_MouseButtonClick
    L4_2 = A0_2
    L3_2(L4_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.show_poppup
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "refresh"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["collection.disable_reason"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L6_1.on_refresh_MouseButtonClick = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.show_poppup = L7_1
return L6_1
