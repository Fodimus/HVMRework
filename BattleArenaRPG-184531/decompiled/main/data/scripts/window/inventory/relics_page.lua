local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.relic_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.hero_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.inventory.use_relic_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.inventory.sell_relic_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = require
L13_1 = "window.inventory.base_page"
L12_1, L13_1, L14_1, L15_1, L16_1, L17_1 = L12_1(L13_1)
L11_1 = L11_1(L12_1, L13_1, L14_1, L15_1, L16_1, L17_1)
L12_1 = L0_1.class
L12_1 = L12_1()

function L13_1(A0_2, A1_2)
  A0_2.widgetType = 2
  A0_2.size = 20
  A0_2.caption = A1_2
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "nx_label_h3_ol"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = A1_2.size
  L9_2 = L9_2.width
  L10_2 = A1_2.size
  L10_2 = L10_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2.parse
  L8_2 = "Center"
  L7_2 = L7_2(L8_2)
  L8_2 = "text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2.caption
  L2_2.caption = L3_2
  return L2_2
end

L12_1.createWidget = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.updateWidget = L13_1
L13_1 = L0_1.class
L14_1 = L12_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.widgetType = 3
end

L13_1._init = L14_1
L14_1 = L0_1.class
L14_1 = L14_1()
L14_1.subitems = 4
L14_1.widgetType = 1
L14_1.size = 58

function L15_1(A0_2, A1_2, A2_2)
  A0_2.idx = A2_2
  A0_2.delegate = A1_2
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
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

L14_1.createWidget = L15_1

function L15_1(A0_2, A1_2)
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

L14_1.updateWidget = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_relic
  L4_2 = A0_2.idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L14_1.get_item = L15_1
L15_1 = L0_1.class
L16_1 = L14_1
L15_1 = L15_1(L16_1)
L15_1.used = true

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L15_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.group_idx = A3_2
end

L15_1._init = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_used_relic
  L4_2 = A0_2.group_idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L15_1.get_item = L16_1
L16_1 = L0_1.class
L17_1 = L14_1
L16_1 = L16_1(L17_1)
L16_1.used = true

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L16_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.group_idx = A3_2
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_used_socket_relic
  L4_2 = A0_2.group_idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L16_1.get_item = L17_1
L11_1.line_layout = "ui/inventory/cell_relics.layout"

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2.relics = L3_2
  L3_2 = {}
  A0_2.used_relics = L3_2
  L3_2 = {}
  A0_2.used_socket_relics = L3_2
  L3_2 = {}
  A0_2._selection_items = L3_2
end

L11_1._init = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.relics
  L1_2 = L1_2[1]
  if not L1_2 then
    L1_2 = A0_2.used_relics
    L1_2 = L1_2[1]
    if not L1_2 then
      L1_2 = A0_2.used_socket_relics
      L1_2 = L1_2[1]
    end
  end
  return L1_2
end

L11_1.has_items = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.relics_unlocked
  return L1_2(L2_2)
end

L11_1.is_unlocked = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "relics_list"
  return L1_2(L2_2, L3_2)
end

L11_1.get_items_list = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  if not L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.LayoutManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.loadLayout
    L3_2 = "ui/inventory/relic_info_panel.layout"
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
    L2_2 = A0_2
    L1_2 = A0_2.create_ui_elements
    L1_2(L2_2)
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
  L2_2 = L2_2["inventory.relics.empty_message"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_items_list
  L1_2 = L1_2(L2_2)
  A0_2._list_w = L1_2
  L1_2 = A0_2._list_w
  L1_2.visible = true
  L2_2 = A0_2
  L1_2 = A0_2.fill_relics
  L1_2(L2_2)
  L1_2 = A0_2._list_w
  L1_2.delegate = A0_2
  L2_2 = A0_2
  L1_2 = A0_2.on_show_add
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selection
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L11_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2
end

L11_1.on_show_add = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.used
  if L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_relic_count
  L4_2 = A1_2.id
  L5_2 = A1_2.tag
  return L2_2(L3_2, L4_2, L5_2)
end

L11_1.get_item_count = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_item_count
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1.fill_layout
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = A2_2.id
  L6_2.id = L7_2
  L6_2.amount = L3_2
  L7_2 = A2_2.tag
  L6_2.tag = L7_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "notification"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.instance
  L5_2 = L5_2.available
  L6_2 = L5_2
  L5_2 = L5_2.relic_is_new
  L7_2 = A2_2.id
  L8_2 = A2_2.tag
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.visible = L5_2
end

L11_1.update_item_layout = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.has_new_relic
  return L1_2(L2_2)
end

L11_1.get_need_notification = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_items
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_relics
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
end

L11_1.update_items = L17_1

function L17_1(A0_2)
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
    L4_2 = A0_2._selected_item
    L4_2 = L4_2.used
    if L4_2 then
      L4_2 = ipairs
      L5_2 = A0_2.used_relics
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.id
        L10_2 = A0_2._selected_item
        L10_2 = L10_2.id
        if L9_2 == L10_2 then
          L9_2 = L8_2.hero_id
          L10_2 = A0_2._selected_item
          L10_2 = L10_2.hero_id
          if L9_2 == L10_2 then
            L3_2 = L8_2
            break
          end
        end
      end
    else
      L4_2 = ipairs
      L5_2 = A0_2.relics
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.id
        L10_2 = A0_2._selected_item
        L10_2 = L10_2.id
        if L9_2 == L10_2 then
          L9_2 = L8_2.tag
          L10_2 = A0_2._selected_item
          L10_2 = L10_2.tag
          if L9_2 == L10_2 then
            L3_2 = L8_2
            break
          end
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
    if L2_2 then
      L3_2 = A0_2.used_relics
      L4_2 = A0_2.used_relics
      L4_2 = #L4_2
      L3_2 = L3_2[L4_2]
      A0_2._selected_item = L3_2
    end
    L3_2 = A0_2._selected_item
    if not L3_2 then
      L3_2 = A0_2.relics
      if L1_2 then
        L4_2 = A0_2.relics
        L4_2 = #L4_2
        if L4_2 then
          goto lbl_82
        end
      end
      L4_2 = 1
      ::lbl_82::
      L3_2 = L3_2[L4_2]
      A0_2._selected_item = L3_2
    end
    L3_2 = A0_2._selected_item
    if not L3_2 then
      L3_2 = A0_2.used_relics
      if L1_2 then
        L4_2 = A0_2.used_relics
        L4_2 = #L4_2
        if L4_2 then
          goto lbl_95
        end
      end
      L4_2 = 1
      ::lbl_95::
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

L11_1.update_selection = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._list_w
  L1_2.visible = false
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_hide = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_inventory_relics
  L1_2 = L1_2(L2_2)
  A0_2.relics = L1_2
  L1_2 = math
  L1_2 = L1_2.ceil
  L2_2 = A0_2.relics
  L2_2 = #L2_2
  L3_2 = L14_1.subitems
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L14_1
    L9_2 = A0_2
    L10_2 = L5_2 - 1
    L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_used_relics
  L2_2, L3_2 = L2_2(L3_2)
  A0_2.used_socket_relics = L3_2
  A0_2.used_relics = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.used_relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L6_2.used = true
  end
  L2_2 = ipairs
  L3_2 = A0_2.used_socket_relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L6_2.used = true
  end
  L2_2 = A0_2.used_relics
  L2_2 = L2_2[1]
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.items
    L4_2 = L12_1
    L5_2 = TRSTR
    L5_2 = L5_2["relic.inuse"]
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = math
    L2_2 = L2_2.ceil
    L3_2 = A0_2.used_relics
    L3_2 = #L3_2
    L4_2 = L14_1.subitems
    L3_2 = L3_2 / L4_2
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
    L2_2 = A0_2.items
    L2_2 = #L2_2
    L3_2 = 1
    L4_2 = L1_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.items
      L9_2 = L15_1
      L10_2 = A0_2
      L11_2 = L2_2 + L6_2
      L11_2 = L11_2 - 1
      L12_2 = L6_2 - 1
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
  L2_2 = A0_2.used_socket_relics
  L2_2 = L2_2[1]
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A0_2.items
    L4_2 = L13_1
    L5_2 = TRSTR
    L5_2 = L5_2["relic.socket_inuse"]
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L2_2 = math
    L2_2 = L2_2.ceil
    L3_2 = A0_2.used_socket_relics
    L3_2 = #L3_2
    L4_2 = L14_1.subitems
    L3_2 = L3_2 / L4_2
    L2_2 = L2_2(L3_2)
    L1_2 = L2_2
    L2_2 = A0_2.items
    L2_2 = #L2_2
    L3_2 = 1
    L4_2 = L1_2
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.items
      L9_2 = L16_1
      L10_2 = A0_2
      L11_2 = L2_2 + L6_2
      L11_2 = L11_2 - 1
      L12_2 = L6_2 - 1
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2, L12_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  end
end

L11_1.fill_relics = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_relics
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

L11_1.update_relics = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L10_1.relics_destroy
  L2_2 = L2_2.by_id
  L3_2 = A1_2.def
  L3_2 = L3_2.quality
  if not L3_2 then
    L3_2 = 1
  end
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.item_def
    L4_2 = {}
    L5_2 = L2_2.amount
    L4_2.amount = L5_2
    L5_2 = TRSTR
    L6_2 = "icon_relic_core_"
    L7_2 = L3_2.quality
    L6_2 = L6_2 .. L7_2
    L5_2 = L5_2[L6_2]
    L4_2.icon = L5_2
    A1_2.core_def = L4_2
  else
    A1_2.core_def = nil
  end
end

L11_1.add_core_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_relics
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L5_2 = L4_1.common_relic_comp
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.add_core_info
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  return L2_2
end

L11_1.get_inventory_relics = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.available
  L2_2 = L1_2
  L1_2 = L1_2.get_used_relics
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.slot_id
    if L9_2 == 0 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  L6_2 = L4_1.common_relic_comp
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  L6_2 = L4_1.common_relic_comp
  L4_2(L5_2, L6_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L11_1.get_used_relics = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.relics
  L2_2 = L2_2[A1_2]
  return L2_2
end

L11_1.get_relic = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.used_relics
  L2_2 = L2_2[A1_2]
  return L2_2
end

L11_1.get_used_relic = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.used_socket_relics
  L2_2 = L2_2[A1_2]
  return L2_2
end

L11_1.get_used_socket_relic = L17_1

function L17_1(A0_2, A1_2)
  if A0_2 then
    A0_2.visible = A1_2
  end
end

L11_1.set_widget_visible = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2._selected_item = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.get_relic_name
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = L5_1.fill_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "relic"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L5_2 = A1_2.tag
  L4_2.tag = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_relic_count
  L5_2 = A1_2.id
  L6_2 = A1_2.tag
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_count"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.int_to_string
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_tag"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.get_relic_usage
  L6_2 = A1_2.tag
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.get_relic_descr
  L6_2 = A1_2.id
  L5_2 = L5_2(L6_2)
  L6_2 = [[


]]
  L7_2 = "#0fe7ff"
  L8_2 = L4_1.get_relic_effect_descr
  L9_2 = A1_2.id
  L8_2 = L8_2(L9_2)
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "item_use"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_deuse"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L11_1.set_widget_visible
  L8_2 = L6_2
  L9_2 = false
  L7_2(L8_2, L9_2)
  L7_2 = A1_2.used
  if L7_2 then
    L7_2 = L11_1.set_widget_visible
    L8_2 = L2_2
    L9_2 = false
    L7_2(L8_2, L9_2)
    L4_2.visible = false
    L7_2 = L11_1.set_widget_visible
    L8_2 = L5_2
    L9_2 = true
    L7_2(L8_2, L9_2)
    if L6_2 then
      L6_2.visible = true
      L7_2 = L3_1.instance
      L7_2 = L7_2.model
      L7_2 = L7_2.heroes
      L8_2 = A1_2.hero_id
      L7_2 = L7_2[L8_2]
      L8_2 = L7_2
      L7_2 = L7_2.dump
      L7_2 = L7_2(L8_2)
      L8_2 = L6_1.fill_layout
      L10_2 = L6_2
      L9_2 = L6_2.findWidget
      L11_2 = "hero_cell"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  else
    L7_2 = L3_1.instance
    L7_2 = L7_2.available
    L8_2 = L7_2
    L7_2 = L7_2.reset_relic_new
    L9_2 = A1_2.id
    L10_2 = A1_2.tag
    L7_2(L8_2, L9_2, L10_2)
    if L2_2 then
      L2_2.visible = true
      L7_2 = A1_2.def
      L7_2 = L7_2.sell_price
      L8_2 = TRSTR
      L8_2 = L8_2.icon_relic_coins
      L9_2 = A1_2.core_def
      if L9_2 then
        L9_2 = L7_1.int_to_string
        L10_2 = L7_2
        L9_2 = L9_2(L10_2)
        L10_2 = "#FFFFFF"
        L11_2 = L8_2
        L9_2 = L9_2 .. L10_2 .. L11_2
        L10_2 = L9_2
        L11_2 = " #0fe7ff"
        L12_2 = A1_2.core_def
        L12_2 = L12_2.amount
        L13_2 = "#FFFFFF"
        L14_2 = A1_2.core_def
        L14_2 = L14_2.icon
        L9_2 = L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
        L11_2 = L2_2
        L10_2 = L2_2.findWidget
        L12_2 = "item_price"
        L10_2 = L10_2(L11_2, L12_2)
        L10_2.caption = L9_2
      else
        L10_2 = L2_2
        L9_2 = L2_2.findWidget
        L11_2 = "item_price"
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L7_1.int_to_string
        L11_2 = L7_2
        L10_2 = L10_2(L11_2)
        L11_2 = "#FFFFFF"
        L12_2 = L8_2
        L10_2 = L10_2 .. L11_2 .. L12_2
        L9_2.caption = L10_2
      end
    end
    L4_2.visible = true
    L4_2.stateSelected = true
    L7_2 = L11_1.set_widget_visible
    L8_2 = L5_2
    L9_2 = false
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.window
    L8_2 = L7_2
    L7_2 = L7_2.update_notifications
    L7_2(L8_2)
    L7_2 = A0_2.window
    L7_2 = L7_2.scene
    if L7_2 then
      L7_2 = A0_2.window
      L7_2 = L7_2.scene
      L7_2 = L7_2.update_new
      if L7_2 then
        L7_2 = A0_2.window
        L7_2 = L7_2.scene
        L8_2 = L7_2
        L7_2 = L7_2.update_new
        L7_2(L8_2)
      end
    end
  end
end

L11_1.on_item_selected = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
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

L11_1.on_widget_created = L17_1

function L17_1(A0_2, A1_2, A2_2)
  A1_2.active = A2_2
end

L11_1._set_item_selected = L17_1

function L17_1(A0_2, A1_2, A2_2)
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

L11_1.start_hiding = L17_1

function L17_1(A0_2, A1_2)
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

L11_1.selection_hide_all = L17_1

function L17_1(A0_2, A1_2)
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

L11_1.get_widget_by_item = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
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

L11_1.on_mouse_pressed = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L11_1.on_mouse_released = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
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

L11_1.on_mouse_click = L17_1

function L17_1(A0_2, A1_2, A2_2)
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

L11_1.add_selection_show = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.selection_hide_all
  L5_2 = true
  L3_2(L4_2, L5_2)
end

L11_1.on_mouse_released = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._selected_item
  L2_2 = A0_2._selection_items
  L2_2 = A1_2 == L2_2 or L2_2
  return L2_2
end

L11_1.is_selected = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.selection_hide_all
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L11_1.onBeginScroll = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L1_2 = L9_1
    L2_2 = A0_2._selected_item
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L11_1.on_sell_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1
  L3_2 = A0_2._selected_item
  L4_2 = A0_2.window
  L4_2 = L4_2.selected_hero_id
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L11_1.do_use_item = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.do_use_item
    L3_2 = A0_2._selected_item
    L1_2(L2_2, L3_2)
  end
end

L11_1.on_item_use_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L1_2 = A0_2._selected_item
    L1_2 = L1_2.hero_id
    if L1_2 then
      L1_2 = A0_2._selected_item
      L1_2 = L1_2.slot_id
      if not L1_2 then
        L1_2 = 0
      end
      if L1_2 == 0 then
        L2_2 = L2_1.use_relic
        L3_2 = {}
        L4_2 = A0_2._selected_item
        L4_2 = L4_2.hero_id
        L3_2.hero_id = L4_2
        L3_2.relic_id = nil
        L4_2 = A0_2._selected_item
        L4_2 = L4_2.slot_id
        L3_2.slot_id = L4_2
        L2_2 = L2_2(L3_2)
        L3_2 = L3_1.instance
        L4_2 = L3_2
        L3_2 = L3_2.execute
        L5_2 = L2_2
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          L3_2 = {}
          L4_2 = "unequip_hero"
          L5_2 = A0_2.hero_id
          L3_2.k1 = L5_2
          L5_2 = A0_2._selected_item
          L5_2 = L5_2.slot_id
          L3_2.k2 = L5_2
          L3_2[1] = L4_2
          L4_2 = application
          L4_2 = L4_2.stat
          L5_2 = L4_2
          L4_2 = L4_2.receive
          L6_2 = {}
          L6_2.currency = "items"
          L6_2.amount = 1
          L6_2.mechanics = L3_2
          L8_2 = A0_2
          L7_2 = A0_2.get_item_count
          L9_2 = A0_2._selected_item
          L7_2 = L7_2(L8_2, L9_2)
          L6_2.value = L7_2
          L7_2 = A0_2._selected_item
          L7_2 = L7_2.id
          L6_2.item_id = L7_2
          L6_2.currency_sub_type = "relic"
          L4_2(L5_2, L6_2)
          L4_2 = A0_2.window
          L5_2 = L4_2
          L4_2 = L4_2.update_items
          L4_2(L5_2)
        end
      else
        L3_2 = A0_2
        L2_2 = A0_2.show_unit_wnd
        L4_2 = A0_2._selected_item
        L4_2 = L4_2.hero_id
        L5_2 = L1_2
        L2_2(L3_2, L4_2, L5_2)
      end
    end
  end
end

L11_1.on_item_deuse_MouseButtonClick = L17_1

function L17_1(A0_2)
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

L11_1.update_selected_item = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = require
  L4_2 = "window.hero_info.hero_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = {}
  L6_2 = A1_2
  L5_2[1] = L6_2
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.on_socket_relic_click
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L11_1.show_unit_wnd = L17_1
return L11_1
