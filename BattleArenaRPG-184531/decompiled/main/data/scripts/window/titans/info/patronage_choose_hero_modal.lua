local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_patronage_modal"
L10_1.parent_visible = true
L11_1 = 73
L12_1 = 5

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/titans/choose_patronage_wnd.layout"
  A0_2._titan = A1_2
  L3_2 = L10_1.get_available_heroes
  L4_2 = A0_2._titan
  L3_2 = L3_2(L4_2)
  A0_2.player_heroes = L3_2
  L3_2 = L0_1.copy
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  L3_2 = L3_2(L4_2)
  A0_2.patronage = L3_2
  L3_2 = A0_2._titan
  L4_2 = L3_2
  L3_2 = L3_2.get_max_linked_heroes
  L3_2 = L3_2(L4_2)
  A0_2._max_connect = L3_2
  L3_2 = L0_1.copy
  L4_2 = A0_2.patronage
  L3_2 = L3_2(L4_2)
  A0_2.old_patronage = L3_2
  A0_2.choosen_unit = nil
end

L10_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level
    if 0 < L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.can_linked_with_hero
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.dump
        L7_2 = L7_2(L8_2)
        L8_2 = L3_1.instance
        L8_2 = L8_2.available
        L9_2 = L8_2
        L8_2 = L8_2.get_hero_gs
        L10_2 = L6_2.id
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.gs = L8_2
        L8_2 = L6_2.parse_titan_connection
        L9_2 = L7_2
        L8_2 = L8_2(L9_2)
        L7_2.titans = L8_2
        L8_2 = {}
        L9_2 = ipairs
        L10_2 = L7_2.titans
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = L13_2.titan_id
          L8_2[L14_2] = true
        end
        L9_2 = A0_2.id
        L9_2 = L8_2[L9_2]
        if L9_2 then
          L7_2.old_choosen = true
        else
          L9_2 = L7_2.titans
          L9_2 = #L9_2
          L10_2 = L7_1.titans_settings
          L10_2 = L10_2.max_titans_for_unit
          L9_2 = L9_2 >= L10_2
          L7_2.locked = L9_2
        end
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L1_2
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.old_choosen
    L3_3 = A1_3.old_choosen
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.old_choosen
      return L2_3
    else
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      L2_3 = L2_3 > L3_3
      return L2_3
    end
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L10_1.get_available_heroes = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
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
  A0_2.popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.patronage
  if not L1_2 then
    L1_2 = {}
  end
  return L1_2
end

L10_1.get_patronage_list = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  A0_2.units = L1_2
  L1_2 = {}
  A0_2.lock_units = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.player_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.locked
    if L6_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2.lock_units
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    else
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A0_2.units
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
  L1_2 = next
  L2_2 = A0_2.lock_units
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  A0_2._need_not_available = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L10_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.setup_scroll_list_as_static_container
  L3_2 = L1_2
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = next
  L4_2 = A0_2.units
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  L2_2.visible = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.create_delegate
  L4_2 = L1_2
  L5_2 = A0_2.units
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "separator"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "not_available_units_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._need_not_available
  if L4_2 then
    L2_2.visible = true
    L3_2.visible = true
    L5_2 = A0_2
    L4_2 = A0_2.create_delegate
    L6_2 = L3_2
    L7_2 = A0_2.lock_units
    L4_2(L5_2, L6_2, L7_2)
  else
    L2_2.visible = false
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_area
  L4_2(L5_2)
end

L10_1.setup_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L11_1
  L3_2 = L12_1
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A0_2.units
  L5_2 = #L5_2
  L5_2 = L5_2 / L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2 * L2_2
  L6_2 = A0_2._need_not_available
  if L6_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "separator"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L6_2.position
    L8_2 = L8_2.left
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.position = L7_2
    L7_2 = L6_2.size
    L7_2 = L7_2.height
    L5_2 = L5_2 + L7_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "not_available_units_list"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L7_2.position
    L9_2 = L9_2.left
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L8_2 = math
    L8_2 = L8_2.ceil
    L9_2 = A0_2.lock_units
    L9_2 = #L9_2
    L9_2 = L9_2 / L3_2
    L8_2 = L8_2(L9_2)
    L9_2 = L2_2 * L8_2
    L9_2 = L5_2 + L9_2
    L5_2 = L9_2 + 8
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L1_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L2_2 + 20
  L10_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L1_2.canvasSize = L6_2
end

L10_1.update_area = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L0_1.class
  L4_2 = L6_1.scroll_list_with_popup_delegate
  L3_2 = L3_2(L4_2)
  L3_2.items = A2_2
  L3_2.window = A0_2
  L3_2._list = A1_2
  
  function L4_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L3_2.getItemsCount = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L3_2.getItemData = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/pets/hero_owner_choose_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    L4_3 = L2_3
    L3_3 = L2_3.findWidget
    L5_3 = "free_cell_lb"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.visible = false
    L4_3 = L2_3
    L3_3 = L2_3.findWidget
    L5_3 = "free_cell"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.visible = false
    return L2_3
  end
  
  L3_2.createWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L5_3 = A1_3
    L4_3 = A1_3.findSkinWidget
    L6_3 = "hero_cell"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.visible = true
    L5_3 = A2_3.locked
    if L5_3 then
      L5_3 = L4_1.fill_layout
      L6_3 = L4_3
      L7_3 = A2_3
      L8_3 = {}
      L8_3.disabled = true
      L5_3(L6_3, L7_3, L8_3)
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "hero_choose_tick"
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.visible = false
    else
      L5_3 = A2_3.is_choosen
      if not L5_3 then
        L5_3 = A2_3.old_choosen
        if not L5_3 then
          goto lbl_40
        end
      end
      L5_3 = L4_1.fill_layout
      L6_3 = L4_3
      L7_3 = A2_3
      L8_3 = {}
      L8_3.disabled = true
      L5_3(L6_3, L7_3, L8_3)
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "hero_choose_tick"
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.visible = true
      goto lbl_50
      ::lbl_40::
      L5_3 = L4_1.fill_layout
      L6_3 = L4_3
      L7_3 = A2_3
      L8_3 = {}
      L8_3.disabled = false
      L5_3(L6_3, L7_3, L8_3)
      L6_3 = A1_3
      L5_3 = A1_3.findWidget
      L7_3 = "hero_choose_tick"
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.visible = false
    end
    ::lbl_50::
  end
  
  L3_2.updateWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A1_2
    L4_3 = L3_3
    L3_3 = L3_3.getWidgetByIndex
    L5_3 = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A1_3.locked
    if L4_3 then
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["titan_info.max_patronage"]
      L7_3 = L7_1.titans_settings
      L7_3 = L7_3.max_titans_for_unit
      L5_3.count = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L5_3 = A0_3.window
      L5_3 = L5_3.popup
      L6_3 = L5_3
      L5_3 = L5_3.show_on_widget
      L7_3 = L3_3
      L8_3 = L4_3
      L5_3(L6_3, L7_3, L8_3)
    else
      L4_3 = A1_3.old_choosen
      if L4_3 then
        L4_3 = A0_3.window
        L4_3 = L4_3.popup
        L5_3 = L4_3
        L4_3 = L4_3.show_on_widget
        L6_3 = L3_3
        L7_3 = TRSTR
        L7_3 = L7_3["titan_info.patronage_skill.need_cancel"]
        L4_3(L5_3, L6_3, L7_3)
      else
        L4_3 = A1_3.is_choosen
        if L4_3 then
          L4_3 = A0_3.window
          L5_3 = L4_3
          L4_3 = L4_3.clear_patronage
          L4_3(L5_3)
          L4_3 = A1_2
          L5_3 = L4_3
          L4_3 = L4_3.updateData
          L4_3(L5_3)
        else
          L4_3 = A0_3.window
          L5_3 = L4_3
          L4_3 = L4_3.try_add_to_patronage
          L6_3 = A1_3
          L7_3 = L3_3
          L4_3(L5_3, L6_3, L7_3)
          L4_3 = A1_2
          L5_3 = L4_3
          L4_3 = L4_3.updateData
          L4_3(L5_3)
        end
      end
    end
  end
  
  L3_2.onItemClick = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.popup
    if L1_3 then
      L1_3 = A0_3.window
      L1_3 = L1_3.popup
      L2_3 = L1_3
      L1_3 = L1_3.hide
      L1_3(L2_3)
    end
  end
  
  L3_2.onBeginScroll = L4_2
  A1_2.delegate = L3_2
  L4_2 = L11_1
  L5_2 = L12_1
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = #A2_2
  L7_2 = L7_2 / L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A1_2.size
  L8_2 = L8_2.width
  L9_2 = L6_2 * L4_2
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A1_2.size
  L8_2 = L8_2.width
  L9_2 = L6_2 * L4_2
  L7_2 = L7_2(L8_2, L9_2)
  A1_2.canvasSize = L7_2
end

L10_1.create_delegate = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_window_close_pressed = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.patronage
  L3_2 = #L3_2
  L4_2 = A0_2._max_connect
  if L3_2 >= L4_2 then
    L3_2 = A0_2.popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["titan_info.patronage_skill.choosed_max"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A0_2.choosen_unit
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.clear_patronage
    L3_2(L4_2)
  end
  A1_2.is_choosen = true
  A0_2.choosen_unit = A1_2
end

L10_1.try_add_to_patronage = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.id
    L7_2 = A0_2.choosen_unit
    L7_2 = L7_2.id
    if L6_2 == L7_2 then
      L5_2.is_choosen = nil
    end
  end
  A0_2.choosen_unit = nil
end

L10_1.clear_patronage = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.show_confirm
    
    function L1_3()
      local L0_4, L1_4, L2_4
      A0_2.accepted = true
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.close
      L2_4 = {}
      L2_4.sound = "tap_gui"
      L0_4(L1_4, L2_4)
    end
    
    function L2_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2
      L1_4 = L0_4
      L0_4 = L0_4.close
      L2_4 = {}
      L0_4(L1_4, L2_4)
    end
    
    L3_3 = A0_2.choosen_unit
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.on_apply_MouseButtonPressed = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["titan_info.patronage_skill.alert.change"]
    L6_2 = L7_1.titans_settings
    L6_2 = L6_2.change_patronage_price
    L7_2 = TRSTR
    L7_2 = L7_2.icon_gems
    L6_2 = L6_2 .. L7_2
    L4_2.cost = L6_2
    L6_2 = L8_1.get_hero_name
    L7_2 = A2_2.id
    L6_2 = L6_2(L7_2)
    L4_2.hero = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L4_2 = TRSTR
    L4_2 = L4_2["titan_info.patronage_skill.alert.title"]
    L5_2 = L2_1.show_and_wait
    L6_2 = {}
    L6_2.caption = L4_2
    L6_2.text = L3_2
    L6_2.fade_top = true
    L7_2 = {}
    L7_2.mute = true
    L6_2.ok = L7_2
    L7_2 = {}
    L7_2.red = true
    L6_2.cancel = L7_2
    L5_2 = L5_2(L6_2)
    if L5_2 == "ok" then
      if A0_2 then
        L5_2 = A0_2
        L5_2()
      end
      L5_2 = true
      return L5_2
    end
  else
    if A1_2 then
      L3_2 = A1_2
      L3_2()
    end
    L3_2 = true
    return L3_2
  end
end

L10_1.show_confirm = L13_1
return L10_1
