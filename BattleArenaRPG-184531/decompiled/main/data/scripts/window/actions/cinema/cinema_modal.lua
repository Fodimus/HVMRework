local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.shop.shop_base_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.money_get"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.cinema.shop_cell_resourse"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.actions.cinema.shop_cell_pair_chest"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.cinema.shop_cell_skillpoints"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.actions.cinema.shop_cell_perk"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.rewards_fill"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.string"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.anim.bubble"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.notification_popup"
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L1_1
L19_1 = L19_1(L20_1)
L19_1.name = "shop_cinema_modal"
L20_1 = L4_1.max_visible_items
L19_1.max_visible_items = L20_1
L20_1 = L4_1.item_left_right_border
L19_1.item_left_right_border = L20_1
L20_1 = L4_1.items_per_line
L19_1.items_per_line = L20_1
L20_1 = L4_1.item_width
L19_1.item_width = L20_1
L20_1 = L4_1.item_heigh
L19_1.item_heigh = L20_1
L20_1 = L4_1.item_v_space
L19_1.item_v_space = L20_1
L20_1 = L4_1.item_x_space
L19_1.item_x_space = L20_1
L19_1.items_v_margin = 6
L20_1 = L4_1.add_item_cells
L19_1.add_item_cells = L20_1
L20_1 = L4_1.fill_items_list
L19_1.fill_items_list = L20_1
L20_1 = L4_1.realign_items
L19_1.realign_items = L20_1
L19_1.video_ad_tag = "cinema"

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.time = 1
  A0_2.layout = "ui/actions/cinema/cinema_window.layout"
  A0_2._time = 0
end

L19_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_user_profile_data
  L3_2 = "cinema_last_id"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  A0_2._action = L4_2
  L5_2 = A0_2.resource_panel
  if not L5_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "resource_panel"
    L5_2 = L5_2(L6_2, L7_2)
    A0_2.resource_panel = L5_2
  end
  L5_2 = L4_2.def
  L5_2 = L5_2.id
  L5_2 = L5_2 ~= L1_2
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.animate_refresh_items
    L6_2(L7_2)
    L6_2 = L2_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.set_user_profile_data
    L8_2 = "cinema_last_id"
    L9_2 = L4_2.def
    L9_2 = L9_2.id
    L6_2(L7_2, L8_2, L9_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.update_window
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.update_resource_label
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_info_panel
  L6_2(L7_2)
end

L19_1.on_show = L20_1

function L20_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_info_panel
  L1_2(L2_2)
end

L19_1.on_show_modal = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_item_cells
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_resource_label
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_info_panel
  L1_2(L2_2)
end

L19_1.update_window = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.cinema
  return L1_2
end

L19_1.get_model = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_tickets
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.resource_panel
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L16_1.int_to_string
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L19_1.update_resource_label = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "info_lb"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["cinema.caption.info"]
  L4_2 = "\n"
  L5_2 = TRSTR
  L5_2 = L5_2["cinema.ticket.descr"]
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "video"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.video_ad
  L5_2 = L4_2
  L4_2 = L4_2.is_enabled
  L6_2 = "cinema"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L3_2.visible = true
    L4_2 = L1_2.model
    L4_2 = L4_2.video_ad
    L5_2 = A0_2.video_ad_tag
    L4_2 = L4_2[L5_2]
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_used_count
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_2.def
    L7_2 = L7_2.count
    if L6_2 < L7_2 then
      A0_2.video_timer = nil
      L8_2 = L10_1.video_ad
      L8_2 = L8_2.by_mechanics
      L9_2 = A0_2.video_ad_tag
      L8_2 = L8_2[L9_2]
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = "#{icon_camera}"
      L12_2 = " +"
      L13_2 = L8_2.reward_amount
      L14_2 = TRSTR
      L14_2 = L14_2.icon_cinema_tickets
      L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L3_2.caption = L9_2
    else
      A0_2.video_timer = true
      L9_2 = A0_2
      L8_2 = A0_2.get_video_time
      L8_2 = L8_2(L9_2)
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = "#{icon_camera}"
      L12_2 = " "
      L13_2 = L9_1.timediff_tostring
      L14_2 = L8_2
      L13_2 = L13_2(L14_2)
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L3_2.caption = L9_2
    end
    L8_2 = L1_2.video_ad
    L9_2 = L8_2
    L8_2 = L8_2.is_available
    L10_2 = "cinema"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L3_2.stateSelected = true
      A0_2._need_check_video_available = false
    else
      L3_2.stateSelected = false
      L8_2 = L6_2 < L7_2
      A0_2._need_check_video_available = L8_2
    end
  else
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "["
    L6_2 = A0_2.name
    L7_2 = "] video not enabled"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2(L5_2)
    L3_2.visible = false
  end
end

L19_1.update_info_panel = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_items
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
  L5_2 = A0_2
  L4_2 = A0_2.sort_items
  L4_2(L5_2)
end

L19_1.fill_data = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.items
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3._available
    if L2_3 then
      L2_3 = A1_3._available
      if L2_3 then
        L2_3 = A0_3._def
        L2_3 = L2_3.price
        L3_3 = A1_3._def
        L3_3 = L3_3.price
        L2_3 = L2_3 < L3_3
        return L2_3
    end
    else
      L2_3 = A0_3._available
      if not L2_3 then
        L2_3 = A1_3._available
        if not L2_3 then
          L2_3 = A0_3._def
          L2_3 = L2_3.level
          L3_3 = A1_3._def
          L3_3 = L3_3.level
          L2_3 = L2_3 < L3_3
          return L2_3
      end
      else
        L2_3 = A0_3._available
        return L2_3
      end
    end
  end
  
  L1_2(L2_2, L3_2)
end

L19_1.sort_items = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L15_1.get_reward_icon
  L4_2 = A2_2.type
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L11_1
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  else
    L4_2 = A2_2.type
    L5_2 = L3_1.extra_reward_type
    L5_2 = L5_2.pair_chest
    if L4_2 == L5_2 then
      L4_2 = L12_1
      L5_2 = A1_2
      L6_2 = A2_2
      return L4_2(L5_2, L6_2)
    else
      L4_2 = A2_2.type
      L5_2 = L3_1.extra_reward_type
      L5_2 = L5_2.skillpoints
      if L4_2 == L5_2 then
        L4_2 = L13_1
        L5_2 = A1_2
        L6_2 = A2_2
        return L4_2(L5_2, L6_2)
      else
        L4_2 = A2_2.type
        L5_2 = L3_1.extra_reward_type
        L5_2 = L5_2.perk
        if L4_2 == L5_2 then
          L4_2 = L14_1
          L5_2 = A1_2
          L6_2 = A2_2
          return L4_2(L5_2, L6_2)
        end
      end
    end
  end
end

L19_1.create_item = L20_1

function L20_1(A0_2)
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
          L12_3 = L17_1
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
        L12_3 = L17_1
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

L19_1.animate_refresh_items = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_panel
  if L1_2 then
    A0_2.resource_panel = nil
  end
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L19_1.on_close = L20_1

function L20_1(A0_2, A1_2, A2_2)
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

L19_1.on_item_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.video_ad_cinema_coins_reward
  if L2_2 then
    L2_2 = A1_2.video_ad_cinema_coins_reward
    L4_2 = A0_2
    L3_2 = A0_2.accept_video_ad_reward
    L5_2 = L2_2.cmd
    L6_2 = L2_2.drop
    L3_2(L4_2, L5_2, L6_2)
  else
    L2_2 = A1_2.video_ad_event
    if L2_2 then
      L2_2 = A1_2.video_ad_event
      if L2_2 == "video_did_close" then
        L3_2 = A0_2
        L2_2 = A0_2.update_info_panel
        L2_2(L3_2)
    end
    else
      L2_2 = A1_2.world_change
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.update_window
        L2_2(L3_2)
      end
    end
  end
end

L19_1.process_events = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.update_info_panel
  L3_2(L4_2)
  if A2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "video"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = A0_2.resource_panel
      if L4_2 then
        L4_2 = L8_1.play
        L5_2 = {}
        L5_2.modal = A0_2
        L6_2 = images
        L6_2 = L6_2.icons
        L6_2 = L6_2.currency
        L6_2 = L6_2.cinema_tickets
        L5_2.icon = L6_2
        L6_2 = L6_1.absolute_center
        L7_2 = L3_2
        L6_2 = L6_2(L7_2)
        L5_2.start_pos = L6_2
        L6_2 = L6_1.absolute_center
        L7_2 = A0_2.resource_panel
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = "icon"
        L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2, L9_2)
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
        L5_2.end_pos = L6_2
        L5_2.time = 0.8
        L5_2.start_scale = 1.5
        L5_2.end_scale = 1.1
        
        function L6_2()
          local L0_3, L1_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_resource_label
          L0_3(L1_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_content
          L0_3(L1_3)
        end
        
        L5_2.on_end = L6_2
        L4_2(L5_2)
      end
    end
    L5_2 = A2_2
    L4_2 = A2_2.free
    L4_2(L5_2)
    L4_2 = L2_1.instance
    L5_2 = L4_2.model
    L5_2 = L5_2.video_ad
    L5_2 = L5_2.cinema
    L6_2 = L5_2.def
    L6_2 = L6_2.reward_amount
    L8_2 = A0_2
    L7_2 = A0_2.get_model
    L7_2 = L7_2(L8_2)
    L9_2 = L7_2
    L8_2 = L7_2.get_tickets
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L10_2 = "video_adv"
    L9_2.type = "cinema_tickets"
    L9_2.amount = L6_2
    L9_2.value = L8_2
    L11_2 = A0_2.video_ad_tag
    L9_2.k1 = L11_2
    L11_2 = L2_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.get_vip_level
    L11_2 = L11_2(L12_2)
    L9_2.k3 = L11_2
    L9_2[1] = L10_2
    L10_2 = application
    L10_2 = L10_2.stat
    L11_2 = L10_2
    L10_2 = L10_2.send_event
    L12_2 = "gain"
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L19_1.accept_video_ad_reward = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L5_1.buy_cinema_item
  L3_2 = {}
  L4_2 = A1_2.slot_idx
  L3_2.item_id = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.update_resource_label
    L4_2(L5_2)
    L4_2 = {}
    L5_2 = "cimena"
    L6_2 = A0_2._action
    L6_2 = L6_2.def
    L6_2 = L6_2.id
    L4_2.k1 = L6_2
    L6_2 = A1_2.slot_idx
    L4_2.k2 = L6_2
    L6_2 = L3_1.extra_reward_type
    L6_2 = L6_2._tostring
    L7_2 = A1_2._def
    L7_2 = L7_2.type
    L6_2 = L6_2[L7_2]
    L4_2.k3 = L6_2
    L4_2[1] = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.get_model
    L5_2 = L5_2(L6_2)
    L7_2 = L5_2
    L6_2 = L5_2.get_tickets
    L6_2 = L6_2(L7_2)
    L7_2 = application
    L7_2 = L7_2.stat
    L8_2 = L7_2
    L7_2 = L7_2.spent
    L9_2 = {}
    L9_2.currency = "cinema_tickets"
    L10_2 = A1_2._def
    L10_2 = L10_2.price
    L9_2.amount = L10_2
    L9_2.mechanics = L4_2
    L9_2.value = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = A1_2._def
    L7_2 = L7_2.type
    L8_2 = L3_1.extra_reward_type
    L8_2 = L8_2.perk
    if L7_2 == L8_2 then
      L7_2 = application
      L7_2 = L7_2.stat
      L8_2 = L7_2
      L7_2 = L7_2.send_event
      L9_2 = "gain"
      L10_2 = L0_1.merge
      L11_2 = L4_2
      L12_2 = {}
      L13_2 = A1_2._def
      L13_2 = L13_2.tag
      L12_2.type = L13_2
      L13_2 = A1_2._def
      L13_2 = L13_2.amount
      L12_2.count = L13_2
      L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    else
      L7_2 = L7_1.stat_rewards
      L8_2 = L2_2.rewards
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
    end
    return L3_2
  end
end

L19_1.buy_cimena_item = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_data
    L8_2 = A0_2
    L6_2(L7_2, L8_2)
  end
end

L19_1.update_content = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    A0_2._time = 1
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
    L2_2 = A0_2._need_check_video_available
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_info_panel
      L2_2(L3_2)
    else
      L2_2 = A0_2.video_timer
      if L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.update_video_timer
        L2_2(L3_2)
      end
    end
  end
end

L19_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._action
  L4_2 = L4_2.end_at
  L4_2 = L4_2 - L2_2
  if 0 < L4_2 then
    L5_2 = L9_1.timediff_tostring
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L3_2.caption = L5_2
  else
    L3_2.caption = "---"
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
  end
end

L19_1.update_timer = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "video"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_video_time
  L2_2 = L2_2(L3_2)
  if L2_2 <= 0 then
    L4_2 = A0_2
    L3_2 = A0_2.update_info_panel
    L3_2(L4_2)
    return
  end
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = "#{icon_camera}"
  L6_2 = " "
  L7_2 = L9_1.timediff_tostring
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L1_2.caption = L3_2
end

L19_1.update_video_timer = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = A0_2.video_ad_tag
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = A0_2.video_ad_tag
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = A0_2.video_ad_tag
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    L5_2 = A0_2
    L4_2 = A0_2.update_info_panel
    L4_2(L5_2)
    L4_2 = L2_2.model
    L4_2 = L4_2.video_ad
    L5_2 = A0_2.video_ad_tag
    L4_2 = L4_2[L5_2]
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L7_2 = L4_2
    L6_2 = L4_2.get_used_count
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_2.def
    L7_2 = L7_2.count
    L8_2 = ""
    if L6_2 < L7_2 then
      L9_2 = TRSTR
      L8_2 = L9_2["video_offer.not_available"]
    else
      L10_2 = A0_2
      L9_2 = A0_2.get_video_time
      L9_2 = L9_2(L10_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["fortune.video.popup"]
      L13_2 = L9_1.timediff_tostring
      L14_2 = L9_2
      L13_2 = L13_2(L14_2)
      L11_2.time = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L8_2 = L10_2
    end
    L10_2 = A0_2
    L9_2 = A0_2.show_poppup
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L19_1.on_video_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L18_1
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

L19_1.show_poppup = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.video_ad
  L4_2 = A0_2.video_ad_tag
  L3_2 = L3_2[L4_2]
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_used_count
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2.def
  L6_2 = L6_2.count
  if L5_2 >= L6_2 then
    L8_2 = L2_2
    L7_2 = L2_2.get_begin_of_local_day
    L9_2 = L3_2.day_reset_time
    L9_2 = L9_2()
    L10_2 = L3_2.used_at
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L7_2 = L7_2 + 86400
    L1_2 = L7_2 - L4_2
    if L1_2 < 0 then
      L1_2 = 0
    end
  end
  return L1_2
end

L19_1.get_video_time = L20_1
return L19_1
