local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.bubble"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.tab_page_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.shop.shop_base_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.bastion.shop.shop_cell_item"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.bastion.shop.shop_cell_resourse"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.rewards_fill"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.actions"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.utils"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L5_1
L16_1 = L16_1(L17_1)
L17_1 = L6_1.max_visible_items
L16_1.max_visible_items = L17_1
L17_1 = L6_1.item_left_right_border
L16_1.item_left_right_border = L17_1
L17_1 = L6_1.items_per_line
L16_1.items_per_line = L17_1
L16_1.item_width = 148
L16_1.item_heigh = 98
L16_1.item_v_space = 6
L16_1.item_x_space = 6
L16_1.items_v_margin = 0
L17_1 = L6_1.fill_items_list
L16_1.fill_items_list = L17_1
L17_1 = L6_1.realign_items
L16_1.realign_items = L17_1
L16_1.name = "shop"

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/bastion/shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.currency_name = "bastion_soul"
  A0_2.category = "bastion"
end

L16_1._init = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_shop_model
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.config
  L4_2 = L4_2.season_id
  A0_2.season_id = L4_2
  L4_2 = A0_2.season_id
  if L4_2 then
    L4_2 = A0_2.season_id
    L5_2 = L3_1
    L6_2 = L5_2
    L5_2 = L5_2.get_bastion_season
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L4_2 == L5_2 then
      goto lbl_22
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.on_hide
  L4_2(L5_2)
  do return end
  ::lbl_22::
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "window_content"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.container = L4_2
  L4_2 = A0_2.window
  L4_2 = L4_2.thread
  A0_2.thread = L4_2
  L4_2 = L16_1.baseclass
  L4_2 = L4_2.on_show
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = A0_2.resource_label
  if not L4_2 then
    L4_2 = L7_1
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "resource_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.resource_label = L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.pass_resize
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_refresh
  L4_2(L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.need_refresh
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.animate_refresh_items
    L7_2 = nil
    L5_2(L6_2, L7_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.update_window
    L5_2(L6_2)
  end
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.update_dots
  L5_2(L6_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.bastion
  return L1_2
end

L16_1.get_model = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.shop_bastion
  return L1_2
end

L16_1.get_shop_model = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_item_cells
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_refresh_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_refresh
  L1_2(L2_2)
end

L16_1.update_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.items = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_shop_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_items_data
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.create_item
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A0_2.items
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = log
      L12_2 = L12_2.error
      L13_2 = "["
      L14_2 = A0_2.name
      L15_2 = "] undefinite item type "
      L17_2 = L10_2
      L16_2 = L10_2.get_type
      L16_2 = L16_2(L17_2)
      L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2
      L12_2(L13_2)
    end
  end
end

L16_1.fill_data = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A2_2
  L3_2 = A2_2.get_type
  L3_2 = L3_2(L4_2)
  L4_2 = L13_1.get_reward_icon
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L9_1
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A0_2.window
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    return L5_2
  else
    L5_2 = L2_1.extra_reward_type
    L5_2 = L5_2.item
    if L3_2 == L5_2 then
      L5_2 = L8_1
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A0_2.window
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L7_2 = A2_2
      L6_2 = A2_2.get_id
      L6_2 = L6_2(L7_2)
      L7_2 = L3_1.items
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      L8_2 = L7_2.category
      L9_2 = L2_1.item_category_types
      L9_2 = L9_2.soul_stone
      if L8_2 == L9_2 then
        L5_2._layout = "item_cell"
        return L5_2
      end
      L5_2._layout = "item_cell"
      return L5_2
    end
  end
end

L16_1.create_item = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.refresh_shop
  L3_2 = {}
  L4_2 = A0_2.category
  L3_2.shop = L4_2
  L3_2.paid = A1_2
  return L2_2(L3_2)
end

L16_1.create_refresh_command = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_refresh
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.items
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2.layout
    L8_2(L9_2, L10_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.create_refresh_command
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_refresh
    L4_2(L5_2)
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_item_cells
  L6_2 = true
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2.items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.layout
    L10_2.visible = false
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2.layout
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "items_list"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L6_2.phases = 3
  L6_2.hard = 5
  L6_2.time = 0.5
  L7_2 = Sandbox
  L7_2 = L7_2.LuaThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L5_2.needMouse = false
    L0_3 = math
    L0_3 = L0_3.floor
    L1_3 = L4_2
    L1_3 = #L1_3
    L2_3 = A0_2.items_per_line
    L1_3 = L1_3 / L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = 1
    L2_3 = A0_2.items_per_line
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L0_3
      L6_3 = L4_2
      L6_3 = #L6_3
      L7_3 = A0_2.items_per_line
      L7_3 = L7_3 * L0_3
      L6_3 = L6_3 - L7_3
      L6_3 = L6_3 - L4_3
      if 0 <= L6_3 then
        L5_3 = L5_3 + 1
      end
      L6_3 = false
      L7_3 = 0
      L8_3 = L5_3 - 1
      L9_3 = 1
      for L10_3 = L7_3, L8_3, L9_3 do
        L11_3 = A0_2.items_per_line
        L11_3 = L10_3 * L11_3
        L11_3 = L11_3 + L4_3
        L11_3 = L2_2[L11_3]
        if L11_3 then
          L12_3 = L4_1
          L13_3 = L11_3
          L14_3 = L6_2
          L12_3 = L12_3(L13_3, L14_3)
          L13_3 = L12_3
          L12_3 = L12_3.hide
          L12_3(L13_3)
          L6_3 = true
        end
      end
      if L6_3 then
        L7_3 = coroutine
        L7_3 = L7_3.yield
        L8_3 = 0.2
        L7_3(L8_3)
      end
      L7_3 = 0
      L8_3 = L5_3 - 1
      L9_3 = 1
      for L10_3 = L7_3, L8_3, L9_3 do
        L11_3 = A0_2.items_per_line
        L11_3 = L10_3 * L11_3
        L11_3 = L11_3 + L4_3
        L11_3 = L4_2[L11_3]
        L12_3 = L4_1
        L13_3 = L11_3
        L14_3 = L6_2
        L12_3 = L12_3(L13_3, L14_3)
        L13_3 = L12_3
        L12_3 = L12_3.show
        L12_3(L13_3)
      end
      L7_3 = coroutine
      L7_3 = L7_3.yield
      L8_3 = 0.3
      L7_3(L8_3)
    end
    L1_3 = ipairs
    L2_3 = L2_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = MyGUI
      L6_3 = L6_3.Gui
      L6_3 = L6_3.getInstancePtr
      L6_3 = L6_3()
      L7_3 = L6_3
      L6_3 = L6_3.destroyWidget
      L8_3 = L5_3
      L6_3(L7_3, L8_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_refresh_panel
    L1_3(L2_3)
    L5_2.needMouse = true
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup_refresh
    L1_3(L2_3)
    A0_2._animate_refresh = nil
  end
  
  L7_2 = L7_2(L8_2)
  A0_2._animate_refresh = L7_2
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = A0_2._animate_refresh
  L7_2(L8_2, L9_2)
end

L16_1.animate_refresh_items = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L16_1.on_hide = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L16_1.on_close = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "items_list"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.scrollToWidget
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  
  L4_2(L5_2, L6_2)
end

L16_1.on_item_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_shop_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.need_refresh
  L6_2 = L2_2
  return L4_2(L5_2, L6_2)
end

L16_1.get_need_notification = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_shop_model
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_next_refresh_time
  L4_2 = L4_2(L5_2)
  L5_2 = L10_1.timestamp_to_time
  L6_2 = application
  L6_2 = L6_2.app
  L6_2 = L6_2.UTCOffset
  L6_2 = L4_2 + L6_2
  L5_2 = L5_2(L6_2)
  L6_2 = L10_1.timestamp_to_time
  L7_2 = application
  L7_2 = L7_2.app
  L7_2 = L7_2.UTCOffset
  L7_2 = L3_2 + L7_2
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.minutes
  if L7_2 < 10 then
    L8_2 = "0"
    L9_2 = L7_2
    L7_2 = L8_2 .. L9_2
  end
  L8_2 = TRSTR
  L8_2 = L8_2["shop.today"]
  L9_2 = L6_2.day_of_week
  L10_2 = L5_2.day_of_week
  if L9_2 ~= L10_2 then
    L9_2 = TRSTR
    L8_2 = L9_2["shop.tomorrow"]
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "refresh_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["shop.refresh_at_format"]
  L11_2.day = L8_2
  L13_2 = L5_2.hours
  L11_2.hh = L13_2
  L11_2.mm = L7_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
end

L16_1.update_refresh_panel = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_bastion_pass_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L1_2.accepted
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.pass_resize
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L16_1.on_activate_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L1_2
  L4_2 = L1_2.has_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "activate"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "items_list"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = L5_2.size
    L7_2 = L7_2.width
    L8_2 = 234
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
  end
end

L16_1.pass_resize = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.add_item_cells
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.items_v_margin = 0
end

L16_1.add_item_cells = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = TRSTR
  L2_2 = L2_2["bastion.bastion_soul_info"]
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = A0_2.popup
    if not L3_2 then
      L3_2 = L12_1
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
      L3_2 = L3_2(L4_2)
      A0_2.popup = L3_2
    end
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L16_1.on_resource_panel_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "refresh"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.stateSelected = false
  L1_2.enabled = false
end

L16_1.lock_refresh = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_shop_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_paid_reset_price
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.paid_reset_available
  L8_2 = L2_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_1.currency
  L8_2 = L8_2._tostring
  L8_2 = L8_2[L5_2]
  L9_2 = L1_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2[L8_2]
  if L4_2 > L9_2 then
    L10_2 = L15_1.colors
    L10_2 = L10_2.insufficient
    if L10_2 then
      goto lbl_26
    end
  end
  L10_2 = ""
  ::lbl_26::
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "refresh"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["shop.refresh_for"]
  L15_2 = L10_2
  L16_2 = L4_2
  L17_2 = "#ffffff"
  L15_2 = L15_2 .. L16_2 .. L17_2
  L13_2.price = L15_2
  L15_2 = TRSTR
  L16_2 = "icon_"
  L17_2 = L8_2
  L16_2 = L16_2 .. L17_2
  L15_2 = L15_2[L16_2]
  L13_2.currency = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L11_2.stateSelected = L6_2
  L11_2.enabled = true
end

L16_1.setup_refresh = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._animate_refresh
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_shop_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_paid_reset_price
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_1.currency
  L5_2 = L5_2._tostring
  L5_2 = L5_2[L4_2]
  L7_2 = L1_2
  L6_2 = L1_2.paid_reset_available
  L8_2 = L2_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    if L7_2 and 0 < L7_2 then
      L8_2 = L14_1.need_vip_level
      L9_2 = {}
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["chest_info.NOT_ENOUGH_VIP_format"]
      L11_2.level = L7_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L9_2.text = L10_2
      L8_2(L9_2)
    end
    return
  end
  L8_2 = L1_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2[L5_2]
  if L3_2 > L8_2 then
    L9_2 = "need_more_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L10_2 = L14_1[L9_2]
    L11_2 = {}
    L11_2.cost = L3_2
    L10_2(L11_2)
    return
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "refresh"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.enabled = false
  L10_2 = A0_2
  L9_2 = A0_2.animate_refresh_items
  L11_2 = true
  L9_2(L10_2, L11_2)
end

L16_1.on_refresh_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.season_id
  if not L2_2 then
    return
  end
  L2_2 = A0_2._animate_refresh
  if L2_2 then
    return
  end
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L2_2 = L1_1.instance
      L4_2 = A0_2
      L3_2 = A0_2.get_shop_model
      L3_2 = L3_2(L4_2)
      L5_2 = L2_2
      L4_2 = L2_2.server_time
      L4_2 = L4_2(L5_2)
      L6_2 = L3_2
      L5_2 = L3_2.need_refresh
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L7_2 = A0_2
        L6_2 = A0_2.update_window
        L6_2(L7_2)
      end
    end
  end
end

L16_1.process_events = L17_1
return L16_1
