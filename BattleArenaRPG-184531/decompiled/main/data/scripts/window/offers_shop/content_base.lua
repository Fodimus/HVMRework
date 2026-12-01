local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._window = A1_2
  A0_2.order = 0
  A0_2.time_left = 0
  A0_2.same_time_order = 0
  A0_2.is_active = false
  L3_2 = A0_2
  L2_2 = A0_2.create_list_container
  L2_2 = L2_2(L3_2)
  A0_2._container = L2_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = false
  return L3_2
end

L4_1.process_update = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.process_events = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.is_new = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.is_active = true
  L1_2 = A0_2._select_widget
  if L1_2 then
    L1_2 = A0_2._select_widget
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "multistate"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.multistate = 2
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_select_btn
  L1_2(L2_2)
end

L4_1.activate = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.is_active = false
  L1_2 = A0_2._select_widget
  if L1_2 then
    L1_2 = A0_2._select_widget
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "multistate"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.multistate = 1
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_select_btn
  L1_2(L2_2)
end

L4_1.deactivate = L5_1
L5_1 = 3

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._select_widget
  if L1_2 then
    L1_2 = A0_2._select_widget
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.is_new
    L2_2 = L2_2(L3_2)
    L1_2.visible = L2_2
  end
end

L4_1.update_is_new = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._select_widget
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._select_widget
    L1_2(L2_2, L3_2)
    A0_2._select_widget = nil
  end
end

L4_1.destroy = L6_1

function L6_1(A0_2, A1_2)
end

L4_1.resize_select_btn = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._select_widget
  if L1_2 then
    L1_2 = A0_2.is_active
    if L1_2 then
      L1_2 = "#ffffff"
      if L1_2 then
        goto lbl_11
      end
    end
    L1_2 = "#1ec5f5"
    ::lbl_11::
    L2_2 = A0_2._select_widget
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "pack_name"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L1_2
    L5_2 = A0_2
    L4_2 = A0_2.get_name
    L4_2 = L4_2(L5_2)
    L5_2 = "#ffffff"
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2.caption = L3_2
    L3_2 = A0_2
    L2_2 = A0_2.update_notification_state
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.resize_select_btn
    L4_2 = A0_2._select_widget
    L2_2(L3_2, L4_2)
  end
end

L4_1.fill_select_btn = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._select_widget
  if L2_2 then
    L2_2 = A0_2._select_widget
    L3_2 = {}
    L4_2 = A1_2.x
    L5_2 = A1_2.y
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.position = L3_2
    L2_2 = A0_2._select_widget
    L2_2 = L2_2.height
    L3_2 = A1_2.y
    L3_2 = L3_2 + L2_2
    L4_2 = L5_1
    L3_2 = L3_2 + L4_2
    A1_2.y = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.update_is_new
    L3_2(L4_2)
  end
end

L4_1.update_select_btn = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/offers_shop/pack_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2._select_widget = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_select_btn
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "pack_base"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L6_2 = L3_2
  L5_2 = L3_2.eventMouseButtonClick
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = L4_2._window
    L1_3 = L0_3
    L0_3 = L0_3.on_select_offer
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
  return L3_2
end

L4_1.create_select_btn = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.on_purcased = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.check_sale = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.get_sale_end = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L4_1.get_products = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.update_sale_state = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2.items = L1_2
end

L4_1.fill_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "base"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.findSkinWidget
  L4_2 = "action_name"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_name
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "separator_left"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.findSkinWidget
  L6_2 = "separator_right"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 5
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = L1_2.size
  L7_2 = L7_2.width
  L8_2 = L2_2.textSize
  L8_2 = L8_2.width
  L7_2 = L7_2 - L8_2
  L8_2 = 2 * L5_2
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / 2
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.setup_timer
  L9_2 = L1_2.size
  L9_2 = L9_2.width
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L2_2.textSize
  L9_2 = L9_2.width
  L10_2 = L2_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L2_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L6_2
  L10_2 = L3_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L3_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = math
  L9_2 = L9_2.max
  L10_2 = L6_2 - L7_2
  L11_2 = 0
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L4_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L6_2 + L5_2
  L10_2 = L2_2.position
  L10_2 = L10_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L2_2.position = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = 2 * L5_2
  L9_2 = L6_2 + L9_2
  L10_2 = L2_2.textSize
  L10_2 = L10_2.width
  L9_2 = L9_2 + L10_2
  L10_2 = L4_2.position
  L10_2 = L10_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.position = L8_2
end

L4_1.setup_offers_page = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "offer_timer"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = false
  L5_2 = 0
  L6_2 = A0_2._pack_def
  if L6_2 then
    L6_2 = L2_1.instance
    L8_2 = L6_2
    L7_2 = L6_2.server_time
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.model
    L8_2 = L8_2.offer_shop
    L9_2 = L8_2
    L8_2 = L8_2.get_pack_time_left
    L10_2 = A0_2._pack_def
    L11_2 = L7_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["#{clock_battle_icon}"]
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = " #70cffb"
    L12_2 = L3_1.timediff_tostring
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    L10_2 = L10_2 .. L11_2 .. L12_2
    if 0 < L8_2 then
      L4_2 = true
      L3_2.caption = L10_2
      L11_2 = L3_2.textSize
      L11_2 = L11_2.width
      L11_2 = L11_2 + A2_2
      L5_2 = L11_2 + 3
      L11_2 = MyGUI
      L11_2 = L11_2.IntPoint
      L12_2 = A1_2 - L5_2
      L13_2 = L3_2.position
      L13_2 = L13_2.top
      L11_2 = L11_2(L12_2, L13_2)
      L3_2.position = L11_2
      L11_2 = MyGUI
      L11_2 = L11_2.IntSize
      L12_2 = L5_2
      L13_2 = L3_2.height
      L11_2 = L11_2(L12_2, L13_2)
      L3_2.size = L11_2
    end
  end
  L3_2.visible = L4_2
  return L5_2
end

L4_1.setup_timer = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "offer_timer"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._pack_def
  if L4_2 then
    L4_2 = A1_2.model
    L4_2 = L4_2.offer_shop
    L5_2 = L4_2
    L4_2 = L4_2.get_pack_time_left
    L6_2 = A0_2._pack_def
    L7_2 = A2_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["#{clock_battle_icon}"]
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = " #70cffb"
    L8_2 = L3_1.timediff_tostring
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L6_2 = L6_2 .. L7_2 .. L8_2
    if 0 < L4_2 then
      L3_2.caption = L6_2
    end
  end
end

L4_1.update_timer = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L4_1.get_sub_items_count = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = "nx_offer_shop_list"
  return L1_2
end

L4_1.get_list_skin = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_list_skin
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._window
  L2_2 = L2_2.products_scroll
  if not L2_2 then
    L2_2 = A0_2._window
    L2_2 = L2_2._root
  end
  L4_2 = L2_2
  L3_2 = L2_2.createWidget
  L5_2 = "Widget"
  L6_2 = L1_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 0
  L9_2 = 0
  L10_2 = 370
  L11_2 = 100
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L9_2 = "Top Left"
  L8_2 = L8_2(L9_2)
  L9_2 = ""
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2.inheritsPick = true
  return L3_2
end

L4_1.create_list_container = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.update_notification_state = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = 0
  return L1_2
end

L4_1.get_sub_items_size = L6_1

function L6_1(A0_2, A1_2)
  return A1_2
end

L4_1.update_content = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.is_visible = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._container
  L1_2 = L1_2.position
  L1_2 = L1_2.top
  return L1_2
end

L4_1.get_scroll_target = L6_1

function L6_1(A0_2, A1_2, A2_2)
end

L4_1.process = L6_1
return L4_1
