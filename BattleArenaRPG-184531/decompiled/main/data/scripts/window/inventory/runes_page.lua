local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rune_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.inventory.sell_rune_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.rune.update_rune_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.rune_utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "window.inventory.base_page"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L11_1 = L0_1.class
L11_1 = L11_1()
L11_1.subitems = 4
L11_1.widgetType = 1
L11_1.size = 58

function L12_1(A0_2, A1_2, A2_2)
  A0_2.idx = A2_2
  A0_2.delegate = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2.delegate
  L4_2 = L4_2.line_layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.delegate
    L9_2 = L8_2
    L8_2 = L8_2.on_widget_created
    L10_2 = A1_2
    L11_2 = L7_2
    L12_2 = L6_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L11_1.createWidget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 1
  L3_2 = A0_2.subitems
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_item
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "subitem_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L6_2 then
      L8_2 = A0_2.idx
      L6_2.line_idx = L8_2
      L6_2.subitem_idx = L5_2
      L7_2.visible = true
      L8_2 = A0_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.is_selected
      L10_2 = L6_2
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.active = L8_2
      L8_2 = A0_2.delegate
      L9_2 = L8_2
      L8_2 = L8_2.update_item_layout
      L10_2 = L7_2
      L11_2 = L6_2
      L8_2(L9_2, L10_2, L11_2)
    else
      L7_2.visible = false
    end
  end
end

L11_1.updateWidget = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_rune
  L4_2 = A0_2.idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L11_1.get_item = L12_1
L10_1.line_layout = "ui/inventory/cell_runes.layout"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2.runes = L3_2
  L3_2 = {}
  A0_2._selection_items = L3_2
  A0_2.layout = "ui/inventory/rune_info_panel.layout"
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = next
  L2_2 = A0_2.runes
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L10_1.has_items = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L10_1.is_unlocked = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "runes_list"
  return L1_2(L2_2, L3_2)
end

L10_1.get_items_list = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  if not L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.LayoutManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.loadLayout
    L3_2 = A0_2.layout
    L4_2 = ""
    L5_2 = A0_2.window
    L5_2 = L5_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "bg_2"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
    L1_2 = L1_2[1]
    A0_2.root = L1_2
    L1_2 = L1_1.bindEvents
    L2_2 = A0_2.root
    L3_2 = A0_2.__index
    L4_2 = A0_2
    L5_2 = nil
    L6_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = A0_2.window
    L1_2 = L1_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "item_description_panel"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
  L1_2 = A0_2.root
  L1_2.visible = true
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.runes.empty_message"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_items_list
  L1_2 = L1_2(L2_2)
  A0_2._list_w = L1_2
  L1_2 = A0_2._list_w
  L1_2.visible = true
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.check_new_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  L1_2 = A0_2._list_w
  L1_2.delegate = A0_2
  L2_2 = A0_2
  L1_2 = A0_2.update_selection
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.used
  if L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_rune_count
  L4_2 = A1_2.id
  L5_2 = A1_2.level
  return L2_2(L3_2, L4_2, L5_2)
end

L10_1.get_item_count = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_item_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.fill_layout
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L6_2.amount = L3_2
  L7_2 = A2_2.level
  L6_2.level = L7_2
  L7_2 = {}
  L7_2.selected = true
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.used
  L5_2 = L2_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.rune_is_new
  L7_2 = A2_2.id
  L8_2 = A2_2.level
  L5_2 = not L5_2 and L5_2
  L4_2.visible = L5_2
end

L10_1.update_item_layout = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.has_new_rune
  return L1_2(L2_2)
end

L10_1.get_need_notification = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.update_items
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.check_new_rune
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_runes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L10_1.update_items = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "update_selection"
  L3_2 = A0_2._selected_item
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._selected_item
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.used
  end
  L3_2 = A0_2._selected_item
  if L3_2 then
    L3_2 = nil
    L4_2 = ipairs
    L5_2 = A0_2.runes
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.id
      L10_2 = A0_2._selected_item
      L10_2 = L10_2.id
      if L9_2 == L10_2 then
        L9_2 = L8_2.level
        L10_2 = A0_2._selected_item
        L10_2 = L10_2.level
        if L9_2 == L10_2 then
          L3_2 = L8_2
          break
        end
      end
    end
    A0_2._selected_item = L3_2
    L4_2 = log
    L4_2 = L4_2.debug
    L5_2 = "update_selection has selected"
    L6_2 = A0_2._selected_item
    L4_2(L5_2, L6_2)
  end
  L3_2 = A0_2._selected_item
  if not L3_2 then
    L3_2 = A0_2._selected_item
    if not L3_2 then
      L3_2 = A0_2.runes
      if L1_2 then
        L4_2 = A0_2.runes
        L4_2 = #L4_2
        if L4_2 then
          goto lbl_52
        end
      end
      L4_2 = 1
      ::lbl_52::
      L3_2 = L3_2[L4_2]
      A0_2._selected_item = L3_2
    end
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "update_selection not selected"
    L5_2 = A0_2._selected_item
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._selected_item
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_item_selected
    L5_2 = A0_2._selected_item
    L3_2(L4_2, L5_2)
  else
    L3_2 = assert
    L5_2 = A0_2
    L4_2 = A0_2.has_items
    L4_2 = L4_2(L5_2)
    L4_2 = not L4_2
    L3_2(L4_2)
    A0_2._selected_item = nil
  end
  L4_2 = A0_2
  L3_2 = A0_2.selection_hide_all
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = {}
  A0_2._selection_items = L3_2
end

L10_1.update_selection = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._list_w
  L1_2.visible = false
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_hide = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_inventory_runes
  L1_2 = L1_2(L2_2)
  A0_2.runes = L1_2
  L1_2 = math
  L1_2 = L1_2.ceil
  L2_2 = A0_2.runes
  L2_2 = #L2_2
  L3_2 = L11_1.subitems
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L11_1
    L9_2 = A0_2
    L10_2 = L5_2 - 1
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L10_1.fill_runes = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_runes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selection
  L1_2(L2_2)
  L1_2 = A0_2._list_w
  L2_2 = L1_2
  L1_2 = L1_2.updateData
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L10_1.update_runes = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L5_2 = L3_1.common_rune_comp
  L3_2(L4_2, L5_2)
  return L2_2
end

L10_1.get_inventory_runes = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.runes
  L2_2 = L2_2[A1_2]
  return L2_2
end

L10_1.get_rune = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2._selected_item = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_rune_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L4_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "rune"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.level
  L4_2.level = L5_2
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_rune_count
  L5_2 = A1_2.id
  L6_2 = A1_2.level
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.quality
  L5_2 = L8_1.runes_rank_up
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L5_2 = L5_2.max_level
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_count"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.int_to_string
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_level"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.level
  L8_2 = "/"
  L9_2 = L5_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "description_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.get_rune_descr
  L8_2 = {}
  L9_2 = A1_2.id
  L8_2.id = L9_2
  L9_2 = A1_2.level
  L8_2.level = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_update"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.instance
  L7_2 = L7_2.available
  L8_2 = L7_2
  L7_2 = L7_2.reset_rune_new
  L9_2 = A1_2.id
  L10_2 = A1_2.level
  L7_2(L8_2, L9_2, L10_2)
  L2_2.visible = true
  L6_2.visible = true
  L6_2.stateSelected = true
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "rune_spark"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L8_1
  L9_2 = L8_2
  L8_2 = L8_2.get_spark_id
  L10_2 = A1_2.def
  L10_2 = L10_2.quality
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1.get_rune_icon
  L10_2 = "bottle_"
  L11_2 = L8_2
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2(L10_2)
  L7_2.image = L9_2
  L9_2 = L9_1.calc_spark_refund
  L10_2 = A1_2.level
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "item_price"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = TRSTR
  L11_2 = L11_2["tournament_canceled.alert.text_reward"]
  L12_2 = "#0fe7ff "
  L13_2 = L9_2
  L14_2 = " #ffffff"
  L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
  L10_2.caption = L11_2
  L10_2 = A0_2.window
  L11_2 = L10_2
  L10_2 = L10_2.update_notifications
  L10_2(L11_2)
  L10_2 = A0_2.window
  L10_2 = L10_2.scene
  if L10_2 then
    L10_2 = A0_2.window
    L10_2 = L10_2.scene
    L10_2 = L10_2.update_new
    if L10_2 then
      L10_2 = A0_2.window
      L10_2 = L10_2.scene
      L11_2 = L10_2
      L10_2 = L10_2.update_new
      L10_2(L11_2)
    end
  end
end

L10_1.on_item_selected = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A2_2
  L4_2 = A2_2.eventMouseButtonPressed
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_pressed
    L6_3 = A1_2
    L7_3 = A2_2
    L8_3 = A3_2
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.eventMouseButtonReleased
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_released
    L6_3 = A1_2
    L7_3 = A2_2
    L8_3 = A3_2
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L4_2 = A2_2.eventMouseButtonClick
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_click
    L6_3 = A1_2
    L7_3 = A2_2
    L8_3 = A3_2
    L4_3(L5_3, L6_3, L7_3, L8_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.selection_hide_all
    L6_3 = true
    L4_3(L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2._set_item_selected
  L6_2 = A2_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.on_widget_created = L12_1

function L12_1(A0_2, A1_2, A2_2)
  A1_2.active = A2_2
end

L10_1._set_item_selected = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._selection_items
  L3_2[A2_2] = nil
  if not A1_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2._set_item_selected
  L5_2 = A1_2
  L6_2 = false
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.start_hiding = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = pairs
  L3_2 = A0_2._selection_items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if A1_2 then
      L7_2 = A0_2._selected_item
      if L5_2 == L7_2 then
        goto lbl_17
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.get_widget_by_item
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.start_hiding
    L10_2 = L7_2
    L11_2 = L5_2
    L8_2(L9_2, L10_2, L11_2)
    ::lbl_17::
  end
  if A1_2 then
    L2_2 = A0_2._selected_item
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.add_selection_show
      L4_2 = A0_2._selected_item
      L6_2 = A0_2
      L5_2 = A0_2.get_widget_by_item
      L7_2 = A0_2._selected_item
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2, L7_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L10_1.selection_hide_all = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.line_idx
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2._list_w
  L4_2 = L3_2
  L3_2 = L3_2.getWidgetByIndex
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = nil
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "subitem_"
  L7_2 = A1_2.subitem_idx
  L6_2 = L6_2 .. L7_2
  return L4_2(L5_2, L6_2)
end

L10_1.get_widget_by_item = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = print
  L5_2 = "on_mouse_pressed"
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = false
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._list_w
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.ITEM_NONE
  if L4_2 ~= L5_2 then
    L5_2 = A0_2.items
    L6_2 = L4_2 + 1
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.get_item
      L8_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = A0_2
      L7_2 = A0_2.add_selection_show
      L9_2 = L6_2
      L10_2 = A2_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

L10_1.on_mouse_pressed = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L10_1.on_mouse_released = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2._list_w
  L5_2 = L4_2
  L4_2 = L4_2.getIndexByWidget
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.ITEM_NONE
  if L4_2 ~= L5_2 then
    L5_2 = A0_2.items
    L6_2 = L4_2 + 1
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.get_item
      L8_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L8_2 = A0_2
        L7_2 = A0_2.on_item_selected
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
        L8_2 = A0_2
        L7_2 = A0_2.update_selected_item
        L7_2(L8_2)
      end
    end
  end
end

L10_1.on_mouse_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._selection_items
  L3_2[A1_2] = true
  if not A2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2._set_item_selected
  L5_2 = A2_2
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
end

L10_1.add_selection_show = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.selection_hide_all
  L5_2 = true
  L3_2(L4_2, L5_2)
end

L10_1.on_mouse_released = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._selected_item
  L2_2 = A0_2._selection_items
  L2_2 = A1_2 == L2_2 or L2_2
  return L2_2
end

L10_1.is_selected = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.selection_hide_all
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L10_1.onBeginScroll = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L1_2 = L6_1
    L2_2 = A0_2._selected_item
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L10_1.on_sell_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L7_1
    L1_3 = A0_2._selected_item
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3._changes
    if L1_3 then
      L1_3 = L0_3._rune_data
      if L1_3 then
        L1_3 = A0_2._selected_item
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.get_widget_by_item
          L3_3 = A0_2._selected_item
          L1_3 = L1_3(L2_3, L3_3)
          if L1_3 then
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.start_hiding
            L4_3 = L1_3
            L5_3 = A0_2._selected_item
            L2_3(L3_3, L4_3, L5_3)
          end
        end
        L1_3 = L0_3._rune_data
        L2_3 = ipairs
        L3_3 = A0_2.runes
        L2_3, L3_3, L4_3 = L2_3(L3_3)
        for L5_3, L6_3 in L2_3, L3_3, L4_3 do
          L7_3 = L6_3.id
          L8_3 = L1_3.id
          if L7_3 == L8_3 then
            L7_3 = L6_3.level
            L8_3 = L1_3.level
            if L7_3 == L8_3 then
              A0_2._selected_item = L6_3
              break
            end
          end
        end
      end
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_selection
    L1_3(L2_3)
  end
  
  L2_2(L3_2, L4_2)
end

L10_1.do_update_item = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.start_thread
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.start_thread = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.do_update_item
    L3_2 = A0_2._selected_item
    L1_2(L2_2, L3_2)
  end
end

L10_1.on_item_update_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._selected_item
  if not L1_2 then
    return
  end
  L1_2 = A0_2._selected_item
  L1_2 = L1_2.line_idx
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2._list_w
  L3_2 = L2_2
  L2_2 = L2_2.redrawItemAt
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L10_1.update_selected_item = L12_1
return L10_1
