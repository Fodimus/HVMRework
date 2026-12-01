local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.commands"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.hero_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.inventory.units_tap_helper"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.item_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.unit_utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.tab_bar"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.pet_cell"
L15_1 = L15_1(L16_1)

function L16_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = false
    L3_3 = A1_3.unit_type
    if L3_3 then
      L3_3 = A1_3.unit_type
      L4_3 = L5_1.unit_type
      L5_3 = A0_2
      L4_3 = L4_3[L5_3]
      if L3_3 == L4_3 then
        L2_3 = true
      end
    end
    return L2_3
  end
  
  return L1_2
end

L17_1 = L1_1.class
L18_1 = L2_1
L17_1 = L17_1(L18_1)
L17_1.parent_visible = true
L17_1.name = "use_exp"

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L17_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/inventory/use_exp_window.layout"
  L3_2 = A1_2.id
  A0_2.item_id = L3_2
  L3_2 = L4_1.get_item_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  A0_2.item_name = L3_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_items_count
  L5_2 = A0_2.item_id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.item_amount = L3_2
  A0_2.selected_hero_id = A2_2
  A0_2.selected_index = 0
  L3_2 = L5_1.item_category_types
  L3_2 = L3_2.exp
  A0_2._item_category = L3_2
  L3_2 = L4_1.get_filter_tabs
  L4_2 = {}
  L5_2 = "hero"
  L6_2 = "pet"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L16_1
  L6_2 = "type"
  L7_2 = "filter_"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  A0_2.tabs = L3_2
  if A2_2 then
    L3_2 = L0_1.units
    L3_2 = L3_2.by_id
    L3_2 = L3_2[A2_2]
    L4_2 = L3_2.unit_type
    L5_2 = L5_1.unit_type
    L5_2 = L5_2.pet
    if L4_2 == L5_2 then
      L4_2 = A0_2.tabs
      L4_2 = L4_2.filter_pet
      if L4_2 then
        goto lbl_50
      end
    end
    L4_2 = A0_2.tabs
    L4_2 = L4_2.filter_hero
    ::lbl_50::
    A0_2.active_filter = L4_2
  else
    L3_2 = A0_2.tabs
    L3_2 = L3_2.filter_hero
    A0_2.active_filter = L3_2
  end
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L14_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.active_filter
  L5_2 = L5_2.name
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
  L1_2 = {}
  A0_2.item_used = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes_list
  L1_2(L2_2)
  L1_2 = L11_1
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
  A0_2.no_items_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L12_1.fill_layout
  L3_2 = L1_2
  L4_2 = A0_2.item_id
  L2_2(L3_2, L4_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.show_pet
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = "inventory.to_use_pet_exp_format"
    if L1_2 then
      goto lbl_9
    end
  end
  L1_2 = "inventory.to_use_exp_format"
  ::lbl_9::
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2[L1_2]
  L6_2 = A0_2.item_name
  L4_2.item_name = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
end

L17_1.update_header = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.no_items_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L17_1.on_close = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.absoluteRect
  if A3_2 then
    L6_2 = A3_2.absoluteRect
    L7_2 = L6_2.top
    L8_2 = L5_2.bottom
    if not (L7_2 > L8_2) then
      L7_2 = L6_2.bottom
      L8_2 = L5_2.top
      if not (L7_2 < L8_2) then
        L7_2 = L6_2.left
        L8_2 = L5_2.right
        if not (L7_2 > L8_2) then
          L7_2 = L6_2.right
          L8_2 = L5_2.left
          if not (L7_2 < L8_2) then
            goto lbl_25
          end
        end
      end
    end
    L5_2 = A1_2.absoluteRect
  end
  ::lbl_25::
  L6_2 = A0_2.no_items_popup
  L7_2 = L6_2
  L6_2 = L6_2.show
  L8_2 = A0_2.no_items_popup
  L9_2 = L8_2
  L8_2 = L8_2.get_baloon_pos
  L10_2 = L5_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
end

L17_1.show_popup = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.idx
  if L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "heroes_list"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.getWidgetByIndex
    L6_2 = A1_2.idx
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A1_2.def
    L5_2 = L5_2.unit_type
    L6_2 = L5_1.unit_type
    L6_2 = L6_2.hero
    if L5_2 == L6_2 then
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.findWidget
        L7_2 = "hero_root"
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          goto lbl_25
        end
      end
      L5_2 = nil
      ::lbl_25::
      A1_2.widget = L5_2
    else
      if L4_2 then
        L6_2 = L4_2
        L5_2 = L4_2.findWidget
        L7_2 = "pet_root"
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          goto lbl_35
        end
      end
      L5_2 = nil
      ::lbl_35::
      A1_2.widget = L5_2
    end
  else
    A1_2.widget = nil
  end
  L4_2 = A1_2
  L3_2 = A1_2.update
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L17_1.update_data = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.pets
  L5_2 = L3_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = pairs
  L7_2 = L0_1.units
  L7_2 = L7_2.by_id
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L13_1.is_unit_active
    L12_2 = L10_2
    L13_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L10_2.unit_type
      L12_2 = L5_1.unit_type
      L12_2 = L12_2.hero
      if L11_2 == L12_2 then
        L11_2 = L10_2.id
        L11_2 = L3_2[L11_2]
        L13_2 = L11_2
        L12_2 = L11_2.is_unlocked
        L12_2 = L12_2(L13_2)
        if L12_2 then
          L12_2 = L8_1.update_exp
          L13_2 = A0_2
          L12_2 = L12_2(L13_2)
          L14_2 = L12_2
          L13_2 = L12_2.set_actual
          L15_2 = L11_2
          L13_2(L14_2, L15_2)
          L12_2.def = L10_2
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L1_2
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      else
        L11_2 = L10_2.unit_type
        L12_2 = L5_1.unit_type
        L12_2 = L12_2.pet
        if L11_2 == L12_2 then
          L11_2 = L10_2.id
          L11_2 = L4_2[L11_2]
          L13_2 = L11_2
          L12_2 = L11_2.is_unlocked
          L12_2 = L12_2(L13_2)
          if L12_2 then
            L12_2 = L15_1.update_exp
            L13_2 = A0_2
            L12_2 = L12_2(L13_2)
            L14_2 = L12_2
            L13_2 = L12_2.set_actual
            L15_2 = L11_2
            L13_2(L14_2, L15_2)
            L12_2.def = L10_2
            L13_2 = table
            L13_2 = L13_2.insert
            L14_2 = L2_2
            L15_2 = L12_2
            L13_2(L14_2, L15_2)
          end
        end
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L1_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L2_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L9_2 - 1
    L10_2.idx = L11_2
    L11_2 = L10_2.id
    L12_2 = A0_2.selected_hero_id
    if L11_2 == L12_2 then
      L11_2 = L10_2.idx
      A0_2.selected_index = L11_2
    end
  end
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L9_2 - 1
    L10_2.idx = L11_2
    L11_2 = L10_2.id
    L12_2 = A0_2.selected_hero_id
    if L11_2 == L12_2 then
      L11_2 = L10_2.idx
      A0_2.selected_index = L11_2
    end
  end
  A0_2.heroes = L1_2
  A0_2.pets = L2_2
end

L17_1.fill_heroes = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L2_2 = L10_1
  L3_2 = A0_2
  L4_2 = L1_2
  L5_2 = {}
  L6_2 = L5_1.unit_type
  L6_2 = L6_2.hero
  L7_2 = A0_2.heroes
  L5_2[L6_2] = L7_2
  L6_2 = L5_1.unit_type
  L6_2 = L6_2.pet
  L7_2 = A0_2.pets
  L5_2[L6_2] = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.show_pet
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L5_1.unit_type
    L6_2 = L6_2.pet
    if L6_2 then
      goto lbl_28
    end
  end
  L6_2 = L5_1.unit_type
  L6_2 = L6_2.hero
  ::lbl_28::
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L1_2.delegate = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "heroes_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.moveToPage
  L5_2 = A0_2.selected_index
  L3_2(L4_2, L5_2)
  A0_2._tap_helper = L2_2
end

L17_1.fill_heroes_list = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = A3_2 or L5_2
  if not A3_2 then
    L5_2 = 1
  end
  L6_2 = A0_2.item_amount
  L4_2 = L4_2(L5_2, L6_2)
  A3_2 = L4_2
  if 0 < A3_2 then
    if A2_2 then
      L5_2 = A2_2
      L4_2 = A2_2.is_target_max
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = A0_2._tap_helper
        L5_2 = L4_2
        L4_2 = L4_2.stop_using
        L4_2(L5_2)
        L5_2 = A0_2
        L4_2 = A0_2.show_popup
        L6_2 = A1_2
        L7_2 = TRSTR
        L7_2 = L7_2["inventory.MAXIMUM"]
        L8_2 = A0_2.root
        L9_2 = L8_2
        L8_2 = L8_2.findWidget
        L10_2 = "heroes_list"
        L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
        return
      end
      L4_2 = A2_2.def
      L4_2 = L4_2.unit_type
      L5_2 = L5_1.unit_type
      L5_2 = L5_2.hero
      if L4_2 == L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.use_exp_item
        L6_2 = A2_2
        L7_2 = A1_2
        L8_2 = A3_2
        L4_2(L5_2, L6_2, L7_2, L8_2)
      else
        L4_2 = A2_2.def
        L4_2 = L4_2.unit_type
        L5_2 = L5_1.unit_type
        L5_2 = L5_2.pet
        if L4_2 == L5_2 then
          L5_2 = A0_2
          L4_2 = A0_2.use_exp_pet_item
          L6_2 = A2_2
          L7_2 = A1_2
          L8_2 = A3_2
          L4_2(L5_2, L6_2, L7_2, L8_2)
        end
      end
    else
      L4_2 = A0_2._tap_helper
      L5_2 = L4_2
      L4_2 = L4_2.stop_using
      L4_2(L5_2)
    end
  else
    L4_2 = A0_2._tap_helper
    L5_2 = L4_2
    L4_2 = L4_2.stop_using
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.show_item_ended
    L4_2(L5_2)
  end
end

L17_1.use_item = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2._tap_helper
  L5_2 = L4_2
  L4_2 = L4_2.stop_using
  L4_2(L5_2)
  L4_2 = A0_2.item_amount
  if 0 < L4_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_target_max
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_popup
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["inventory.MAXIMUM"]
      L8_2 = A0_2.root
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "heroes_list"
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2, L10_2)
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
      return
    end
    L4_2 = L3_1.instance
    L5_2 = nil
    L6_2 = A2_2.def
    L6_2 = L6_2.unit_type
    L7_2 = L5_1.unit_type
    L7_2 = L7_2.hero
    if L6_2 == L7_2 then
      L6_2 = L4_2.model
      L6_2 = L6_2.heroes
      L7_2 = A2_2.id
      L6_2 = L6_2[L7_2]
      L7_2 = L0_1.hero_levels
      L7_2 = L7_2.by_level
      L8_2 = L6_2.level
      L7_2 = L7_2[L8_2]
      L8_2 = L7_2.exp
      L9_2 = L6_2.exp
      L8_2 = L8_2 - L9_2
      L8_2 = L8_2 + 1
      L9_2 = L0_1.items
      L9_2 = L9_2.by_id
      L10_2 = A0_2.item_id
      L9_2 = L9_2[L10_2]
      L10_2 = math
      L10_2 = L10_2.ceil
      L11_2 = L9_2.exp
      L11_2 = L8_2 / L11_2
      L10_2 = L10_2(L11_2)
      L11_2 = math
      L11_2 = L11_2.min
      L12_2 = A0_2.item_amount
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = A0_2
      L12_2 = A0_2.use_exp_item
      L14_2 = A2_2
      L15_2 = A1_2
      L16_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L5_2 = L12_2
      L5_2 = L5_2 and L10_2 > L11_2 or L5_2
    else
      L6_2 = A2_2.def
      L6_2 = L6_2.unit_type
      L7_2 = L5_1.unit_type
      L7_2 = L7_2.pet
      if L6_2 == L7_2 then
        L6_2 = L4_2.model
        L6_2 = L6_2.pets
        L7_2 = A2_2.id
        L6_2 = L6_2[L7_2]
        L7_2 = L0_1.pets_levels
        L7_2 = L7_2.by_level
        L8_2 = L6_2.level
        L7_2 = L7_2[L8_2]
        L8_2 = L7_2.exp
        L9_2 = L6_2.exp
        L8_2 = L8_2 - L9_2
        L8_2 = L8_2 + 1
        L9_2 = L0_1.items
        L9_2 = L9_2.by_id
        L10_2 = A0_2.item_id
        L9_2 = L9_2[L10_2]
        L10_2 = math
        L10_2 = L10_2.ceil
        L11_2 = L9_2.exp
        L11_2 = L8_2 / L11_2
        L10_2 = L10_2(L11_2)
        L11_2 = math
        L11_2 = L11_2.min
        L12_2 = A0_2.item_amount
        L13_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2)
        L13_2 = A0_2
        L12_2 = A0_2.use_exp_pet_item
        L14_2 = A2_2
        L15_2 = A1_2
        L16_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
        L5_2 = L12_2
        L5_2 = L5_2 and L10_2 > L11_2 or L5_2
      end
    end
    if L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.show_item_ended
      L6_2(L7_2)
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2.show_item_ended
    L4_2(L5_2)
  end
end

L17_1.add_level = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "show_item_ended"
  L1_2(L2_2)
  L1_2 = A0_2._tap_helper
  L2_2 = L1_2
  L1_2 = L1_2.stop_using
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.has_items_in_category
  L4_2 = A0_2._item_category
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L6_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["inventory.item_ended_select_another"]
    L3_2.text = L4_2
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2.GO_TO
    L4_2.text = L5_2
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L4_2.on = L5_2
    L3_2.ok = L4_2
    L4_2 = {}
    L4_2.red = true
    L3_2.cancel = L4_2
    L2_2(L3_2)
  else
    L2_2 = L6_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["inventory.item_ended"]
    L3_2.text = L4_2
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2.CLOSE
    L4_2.text = L5_2
    
    function L5_2()
      local L0_3, L1_3
      A0_2.return_to_origin = true
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L4_2.on = L5_2
    L3_2.ok = L4_2
    L4_2 = {}
    L4_2.red = true
    L3_2.cancel = L4_2
    L2_2(L3_2)
  end
end

L17_1.show_item_ended = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._tap_helper
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_pet
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.pets
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A0_2
      L7_2 = A0_2.update_data
      L9_2 = L6_2
      L10_2 = A1_2
      L7_2(L8_2, L9_2, L10_2)
    end
  else
    L2_2 = ipairs
    L3_2 = A0_2.heroes
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A0_2
      L7_2 = A0_2.update_data
      L9_2 = L6_2
      L10_2 = A1_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L17_1.update = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = A0_2.active_filter
  L1_2 = L1_2.tag
  L1_2 = L1_2 == "pet"
  return L1_2
end

L17_1.show_pet = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.active_filter = A1_2
  L2_2 = A0_2._tap_helper
  if L2_2 then
    L2_2 = A0_2._tap_helper
    L3_2 = L2_2
    L2_2 = L2_2.set_type
    L4_2 = L5_1.unit_type
    L5_2 = A1_2.tag
    L4_2 = L4_2[L5_2]
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.container
    L3_2 = L2_2
    L2_2 = L2_2.updateData
    L2_2(L3_2)
    L2_2 = A0_2.container
    L2_2.scroll = 0
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_header
  L2_2(L3_2)
  L2_2 = true
  return L2_2
end

L17_1.on_tab_change = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_items_count
  L6_2 = A0_2.item_id
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.item_amount = L4_2
  L4_2 = A0_2.item_amount
  if 0 < L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "header"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L1_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.use_exp_format"]
    L8_2 = A0_2.item_name
    L6_2.item_name = L8_2
    L8_2 = A0_2.item_amount
    L6_2.amount = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "header"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L1_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.spend_use_exp_format"]
    L8_2 = A0_2.item_name
    L6_2.item_name = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
  L4_2 = A1_2.added_exp
  if L4_2 and A2_2 then
    L4_2 = L9_1.play
    L5_2 = {}
    L5_2.modal = A0_2
    L7_2 = A2_2
    L6_2 = A2_2.findWidget
    L8_2 = "progress"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.widget = L6_2
    L6_2 = "+"
    L7_2 = tostring
    L8_2 = A1_2.added_exp
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2.text = L6_2
    L6_2 = images
    L6_2 = L6_2.icons
    L6_2 = L6_2.currency
    L6_2 = L6_2.exp_blue
    L5_2.icon = L6_2
    L5_2.color = "#e8f60e"
    L4_2(L5_2)
  end
end

L17_1.visual_on_item_used = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L3_1.instance
  L5_2 = L7_1.use_item
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.hero_id = L7_2
  L6_2.equipment_position_id = 0
  L7_2 = A0_2.item_id
  L6_2.item_id = L7_2
  L6_2.item_count = A3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.execute
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L6_2 = L4_2.model
  L6_2 = L6_2.heroes
  L7_2 = A1_2.id
  L6_2 = L6_2[L7_2]
  L7_2 = {}
  L8_2 = "use_exp"
  L9_2 = A1_2.id
  L7_2.k1 = L9_2
  L9_2 = L6_2.level
  L7_2.k2 = L9_2
  L9_2 = L6_2.rank
  L7_2.k3 = L9_2
  L7_2[1] = L8_2
  L8_2 = L4_1.spent_items_stat
  L9_2 = {}
  L10_2 = {}
  L11_2 = A0_2.item_id
  L10_2.id = L11_2
  L10_2.amount = A3_2
  L9_2[1] = L10_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = ui_event_sound
  L9_2 = "use_exp"
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.visual_on_item_used
  L10_2 = L5_2
  L12_2 = A2_2
  L11_2 = A2_2.findWidget
  L13_2 = "hero_root"
  L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = A1_2
  L8_2 = A1_2.set_target
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2._tap_helper
  L8_2 = L8_2.list_w
  L9_2 = L8_2
  L8_2 = L8_2.redrawItemAt
  L10_2 = A1_2.idx
  L8_2(L9_2, L10_2)
  L8_2 = true
  return L8_2
end

L17_1.use_exp_item = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L3_1.instance
  L5_2 = {}
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = A0_2.item_id
  L8_2.id = L9_2
  L8_2.c = A3_2
  L6_2(L7_2, L8_2)
  L6_2 = L7_1.use_pet_item
  L7_2 = {}
  L8_2 = A1_2.id
  L7_2.pet_id = L8_2
  L7_2.items_to_use = L5_2
  L6_2 = L6_2(L7_2)
  L8_2 = L4_2
  L7_2 = L4_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = L4_2.model
  L7_2 = L7_2.pets
  L8_2 = A1_2.id
  L7_2 = L7_2[L8_2]
  L8_2 = {}
  L9_2 = "use_exp"
  L10_2 = tostring
  L11_2 = A1_2.id
  L10_2 = L10_2(L11_2)
  L8_2.k1 = L10_2
  L10_2 = tostring
  L11_2 = L7_2.level
  L10_2 = L10_2(L11_2)
  L8_2.k2 = L10_2
  L10_2 = tostring
  L11_2 = L7_2.rank
  L10_2 = L10_2(L11_2)
  L8_2.k3 = L10_2
  L8_2[1] = L9_2
  L9_2 = L4_1.spent_items_stat
  L10_2 = {}
  L11_2 = {}
  L12_2 = A0_2.item_id
  L11_2.id = L12_2
  L11_2.amount = A3_2
  L10_2[1] = L11_2
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L9_2 = ui_event_sound
  L10_2 = "use_exp"
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.visual_on_item_used
  L11_2 = L6_2
  L13_2 = A2_2
  L12_2 = A2_2.findWidget
  L14_2 = "pet_root"
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = A1_2
  L9_2 = A1_2.set_target
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L9_2 = A0_2._tap_helper
  L9_2 = L9_2.list_w
  L10_2 = L9_2
  L9_2 = L9_2.redrawItemAt
  L11_2 = A1_2.idx
  L9_2(L10_2, L11_2)
  L9_2 = true
  return L9_2
end

L17_1.use_exp_pet_item = L18_1
return L17_1
