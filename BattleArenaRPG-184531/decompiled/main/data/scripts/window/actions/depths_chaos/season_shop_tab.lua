local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.shop.shop_base_modal"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "ui.tab_page_base"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.name = "depths_chaos_season_shop_tab"
L4_1 = L2_1.add_item_cells
L3_1.add_item_cells = L4_1
L4_1 = L2_1.fill_items_list
L3_1.fill_items_list = L4_1
L4_1 = L2_1.on_item_click
L3_1.on_item_click = L4_1
L4_1 = L2_1.realign_items
L3_1.realign_items = L4_1
L4_1 = L2_1.animate_refresh_items
L3_1.animate_refresh_items = L4_1
L4_1 = L2_1.create_refresh_command
L3_1.create_refresh_command = L4_1
L3_1.max_visible_items = 6
L3_1.items_per_line = 3
L3_1.item_heigh = 98
L3_1.item_v_space = 7
L4_1 = L3_1.item_v_space
L3_1.item_x_space = L4_1
L3_1.items_v_margin = 2

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/shop/depths_chaos_shop_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.category = "depths_chaos_season"
end

L3_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.container
  if not L1_2 then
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
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.container
  L1_2.visible = true
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "refresh_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "refresh"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_gems_label_button"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_coins_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_coins2_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "add_souls_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.update_tab_content
  L1_2(L2_2)
end

L3_1.on_show = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.shop_depths_chaos_season
  return L1_2
end

L3_1.get_model = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_item_cells
  L1_2(L2_2)
end

L3_1.update_window = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_item_cells
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_window
  L2_2(L3_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.animate_refresh_items
    L2_2(L3_2)
  end
end

L3_1.update_tab_content = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_items
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = {}
  A0_2.items = L5_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.window
    L11_2 = L10_2
    L10_2 = L10_2.create_item
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.items
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = not L3_2
  return L5_2
end

L3_1.fill_data = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.setup_window = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.need_refresh
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L3_1.get_need_notification = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L3_1.on_show_modal = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.send_refresh_stat = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.container
  if L1_2 then
    L1_2 = A0_2.container
    L1_2.visible = false
  end
end

L3_1.on_hide = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.do_refresh = L4_1
return L3_1
