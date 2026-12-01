local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.tab_page_base"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.shop.shop_base_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.resource_drop_label"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.shop.simple_cell.shop_cell_resourse"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.shop.simple_cell.shop_cell_skillpoints"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.shop.simple_cell.shop_cell_chest"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.shop.simple_cell.shop_cell_stone"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.shop.simple_cell.shop_cell_skin"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.rewards_fill"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.commands"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.chest.coins_chests_modal"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L7_1
L18_1 = L18_1(L19_1)
L19_1 = L8_1.max_visible_items
L18_1.max_visible_items = L19_1
L19_1 = L8_1.item_left_right_border
L18_1.item_left_right_border = L19_1
L19_1 = L8_1.items_per_line
L18_1.items_per_line = L19_1
L19_1 = L8_1.item_width
L18_1.item_width = L19_1
L19_1 = L8_1.item_heigh
L18_1.item_heigh = L19_1
L18_1.item_v_space = 4
L18_1.item_x_space = 8
L18_1.items_v_margin = 1
L19_1 = L8_1.add_item_cells
L18_1.add_item_cells = L19_1
L19_1 = L8_1.fill_items_list
L18_1.fill_items_list = L19_1
L19_1 = L8_1.realign_items
L18_1.realign_items = L19_1
L18_1.name = "tournament_sale_tab"

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/tournament/sale_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.currency_name = "tournament_coins"
end

L18_1._init = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.tournament
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_current_season_id
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  _ = L5_2
  A0_2.season_id = L4_2
  L4_2 = A0_2.season_id
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.on_hide
    L4_2(L5_2)
    return
  end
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
  L4_2 = L18_1.baseclass
  L4_2 = L4_2.on_show
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = A0_2.container
  L5_2 = L5_2.size
  L4_2.size = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.pass_resize
  L4_2(L5_2)
  L4_2 = L3_1.tournament_seasons
  L4_2 = L4_2.by_id
  L5_2 = A0_2.season_id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.sale_def
  A0_2.sale_def = L5_2
  L5_2 = A0_2.resource_label
  if not L5_2 then
    L5_2 = L9_1
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "resource_panel"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.resource_label = L5_2
  end
  L6_2 = L1_2
  L5_2 = L1_2.get_user_profile_data
  L7_2 = "tournament_sale_last"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L4_2.from
  L6_2 = L5_2 < L6_2
  if L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.animate_refresh_items
    L7_2(L8_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.update_window
    L7_2(L8_2)
  end
  L8_2 = L1_2
  L7_2 = L1_2.set_user_profile_data
  L9_2 = "tournament_sale_last"
  L10_2 = L3_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.window
  L8_2 = L7_2
  L7_2 = L7_2.update_dots
  L7_2(L8_2)
end

L18_1.on_show = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.tournament
  return L1_2
end

L18_1.get_model = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.tournament_sale
  return L1_2
end

L18_1.get_sale_model = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
end

L18_1.on_show_modal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_item_cells
  L1_2(L2_2)
end

L18_1.update_window = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_sale_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_sale_items
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  A0_2.items = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.create_item
    L11_2 = L7_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.items
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = log
      L10_2 = L10_2.error
      L11_2 = "["
      L12_2 = A0_2.name
      L13_2 = "] undefinite item type "
      L14_2 = L8_2.type
      L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
      L10_2(L11_2)
    end
  end
end

L18_1.fill_data = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L15_1.get_reward_icon
  L4_2 = A2_2.type
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L10_1
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A0_2
    return L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = A2_2.type
    L5_2 = L2_1.extra_reward_type
    L5_2 = L5_2.item
    if L4_2 == L5_2 then
      L4_2 = L3_1.items
      L4_2 = L4_2.by_id
      L5_2 = A2_2.id
      L4_2 = L4_2[L5_2]
      L5_2 = L4_2.category
      L6_2 = L2_1.item_category_types
      L6_2 = L6_2.soul_stone
      if L5_2 == L6_2 then
        L5_2 = L13_1
        L6_2 = A1_2
        L7_2 = A2_2
        L8_2 = A0_2
        return L5_2(L6_2, L7_2, L8_2)
      end
    else
      L4_2 = A2_2.type
      L5_2 = L2_1.extra_reward_type
      L5_2 = L5_2.none
      if L4_2 == L5_2 then
        L4_2 = A2_2.chest_type
        if L4_2 then
          L4_2 = L12_1
          L5_2 = A1_2
          L6_2 = A2_2
          L7_2 = A0_2
          return L4_2(L5_2, L6_2, L7_2)
      end
      else
        L4_2 = A2_2.type
        L5_2 = L2_1.extra_reward_type
        L5_2 = L5_2.skillpoints
        if L4_2 == L5_2 then
          L4_2 = L11_1
          L5_2 = A1_2
          L6_2 = A2_2
          L7_2 = A0_2
          return L4_2(L5_2, L6_2, L7_2)
        else
          L4_2 = A2_2.type
          L5_2 = L2_1.extra_reward_type
          L5_2 = L5_2.skin
          if L4_2 == L5_2 then
            L4_2 = L14_1
            L5_2 = A1_2
            L6_2 = A2_2
            L7_2 = A0_2
            return L4_2(L5_2, L6_2, L7_2)
          end
        end
      end
    end
  end
end

L18_1.create_item = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2.items
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2.layout
    L7_2(L8_2, L9_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_item_cells
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.layout
    L8_2.visible = false
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2.layout
    L8_2(L9_2, L10_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "items_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L4_2.phases = 3
  L4_2.hard = 5
  L4_2.time = 0.5
  L5_2 = Sandbox
  L5_2 = L5_2.LuaThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L3_2.needMouse = false
    L0_3 = math
    L0_3 = L0_3.floor
    L1_3 = L2_2
    L1_3 = #L1_3
    L2_3 = A0_2.items_per_line
    L1_3 = L1_3 / L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = 1
    L2_3 = A0_2.items_per_line
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L0_3
      L6_3 = L2_2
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
        L11_3 = L1_2[L11_3]
        if L11_3 then
          L12_3 = L4_1
          L13_3 = L11_3
          L14_3 = L4_2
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
        L11_3 = L2_2[L11_3]
        L12_3 = L4_1
        L13_3 = L11_3
        L14_3 = L4_2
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
    L2_3 = L1_2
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
    L3_2.needMouse = true
    A0_2._animate_refresh = nil
  end
  
  L5_2 = L5_2(L6_2)
  A0_2._animate_refresh = L5_2
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  L7_2 = A0_2._animate_refresh
  L5_2(L6_2, L7_2)
end

L18_1.animate_refresh_items = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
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
end

L18_1.on_hide = L19_1

function L19_1(A0_2)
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

L18_1.on_close = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.has_pass
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["collection.disable_reason"]
    return L5_2
  else
    L5_2 = TRSTR
    L5_2 = L5_2["shop.sold"]
    return L5_2
  end
end

L18_1.get_item_lock_text = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_tournament_pass_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.season_id
  L1_2 = L1_2(L2_2)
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

L18_1.on_activate_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_sale_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_sale_purchases
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[A1_2]
  if not L4_2 then
    L4_2 = 0
  end
  return L4_2
end

L18_1.get_buy_count = L19_1

function L19_1(A0_2)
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
    L8_2 = 242
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
  end
end

L18_1.pass_resize = L19_1

function L19_1(A0_2, A1_2, A2_2)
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
    local L0_3, L1_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.on_click
    L0_3(L1_3)
  end
  
  L4_2(L5_2, L6_2)
end

L18_1.on_item_click = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L16_1.buy_tournament_sale_item
  L3_2 = {}
  L4_2 = A1_2.slot_idx
  L3_2.slot_id = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = "tournament_sale"
    L6_2 = A0_2.season_id
    L4_2.k1 = L6_2
    L6_2 = A1_2.slot_idx
    L4_2.k2 = L6_2
    L6_2 = L2_1.extra_reward_type
    L6_2 = L6_2._tostring
    L7_2 = A1_2._def
    L7_2 = L7_2.type
    L6_2 = L6_2[L7_2]
    L4_2.k3 = L6_2
    L4_2[1] = L5_2
    L5_2 = application
    L5_2 = L5_2.stat
    L6_2 = L5_2
    L5_2 = L5_2.spent
    L7_2 = {}
    L7_2.currency = "tournament_coins"
    L8_2 = L2_2.spend_tournament_coins
    L7_2.amount = L8_2
    L7_2.mechanics = L4_2
    L8_2 = L1_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L8_2 = L8_2.tournament_coins
    L7_2.value = L8_2
    L5_2(L6_2, L7_2)
    L5_2 = L6_1.stat_rewards
    L6_2 = L2_2.rewards
    L7_2 = L4_2
    L8_2 = {}
    L8_2.mechanics = "tournament"
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L3_2
    L6_2 = L2_2
    return L5_2, L6_2
  end
end

L18_1.buy_sale_item = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L17_1
  L2_2 = "tournament_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L18_1.on_resource_panel_MouseButtonClick = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1
  L2_2 = "tournament_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L18_1.on_add_currency_MouseButtonClick = L19_1

function L19_1(A0_2, A1_2, A2_2)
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

L18_1.show_popup = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.tournament
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.has_pass
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L1_2
    L5_2 = L1_2.get_user_profile_data
    L7_2 = "tournament_sale_last"
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = L3_1.tournament_settings
    L6_2 = L6_2.pass_donate_id
    L7_2 = L1_2.model
    L7_2 = L7_2.donate
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.last_purchased_at
    L8_2 = L5_2 < L8_2
    return L8_2
  end
  L5_2 = false
  return L5_2
end

L18_1.get_need_notification = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.has_pass
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

L18_1.check_item_locked = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_sale_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_item_price
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L18_1.get_price = L19_1
return L18_1
