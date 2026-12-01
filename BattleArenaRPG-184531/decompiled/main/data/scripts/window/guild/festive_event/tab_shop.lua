local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L5_1 = L0_1.class
L6_1 = L4_1
L7_1 = L3_1
L6_1, L7_1 = L6_1(L7_1)
L5_1 = L5_1(L6_1, L7_1)
L5_1.name = "shop"
L5_1.item_heigh = 108

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2._reskin
  A0_2._reskin = L2_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "festive"
  L5_2 = A1_2
  L6_2 = "ui/guild/festive_event/shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L5_1._init = L6_1

function L6_1(A0_2, ...)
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
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = A0_2.container
  L2_2 = L2_2.size
  L1_2.size = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_new
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.action_info
  L3_2 = L2_2.active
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
    L5_2 = A0_2.window
    L6_2 = L5_2
    L5_2 = L5_2.get_model
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.get_pass
    L8_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L3_2.visible = false
      L7_2 = {}
      L8_2 = 7
      L9_2 = 44
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L4_2.position = L7_2
    else
      L3_2.visible = true
      L7_2 = {}
      L8_2 = 7
      L9_2 = 29
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L4_2.position = L7_2
    end
  end
end

L5_1.update_content = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_window
  L1_2(L2_2)
end

L5_1.on_activate_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.discard_resource_items
  L1_2(L2_2)
end

L5_1.on_hide = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.discard_resource_items
  L1_2(L2_2)
end

L5_1.on_close = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_pass
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_model
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2
    L4_2 = L4_2.need_refresh
    L6_2 = L1_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.server_time
    L6_2, L7_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2)
  end
  return L4_2
end

L5_1.get_need_notification = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L5_1.on_add_gems_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_add_gems_MouseButtonClick
  L1_2(L2_2)
end

L5_1.on_add_gems_label_button_MouseButtonClick = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.update_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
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

L5_1.on_show_modal = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
end

L5_1.process_events = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_pass
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "refresh"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L3_2
  L5_2 = not L5_2
  L4_2.stateSelected = L5_2
end

L5_1.update_refresh_button = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.setup_refresh
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_refresh_button
  L1_2(L2_2)
end

L5_1.setup_refresh = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_pass
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L5_1.baseclass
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

L5_1.on_refresh_MouseButtonClick = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.show_poppup = L6_1
return L5_1
