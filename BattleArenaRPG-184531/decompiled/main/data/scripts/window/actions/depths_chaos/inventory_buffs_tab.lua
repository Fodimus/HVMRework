local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.tab_page_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L5_1.subitems = 4
L5_1.widgetType = 1
L5_1.size = 58

function L6_1(A0_2, A1_2, A2_2)
  A0_2.idx = A2_2
  A0_2.delegate = A1_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.createWidget = L6_1

function L6_1(A0_2, A1_2)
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

L5_1.updateWidget = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.delegate
  L3_2 = L2_2
  L2_2 = L2_2.get_battle_buff
  L4_2 = A0_2.idx
  L5_2 = A0_2.subitems
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 + A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.get_item = L6_1
L4_1.line_layout = "ui/actions/depths_chaos/inventory_cell_buff.layout"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2.battle_buffs = L3_2
  L3_2 = {}
  A0_2._selection_items = L3_2
  A0_2.layout = "ui/actions/depths_chaos/buff_inventory_tab.layout"
end

L4_1._init = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle_buffs
  L1_2 = L1_2[1]
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L4_1.has_items = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "buffs_list"
  return L1_2(L2_2, L3_2)
end

L4_1.get_items_list = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.container
  if not L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "container"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.container = L1_2
  end
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_items_list
  L1_2 = L1_2(L2_2)
  A0_2._list_w = L1_2
  L1_2 = A0_2._list_w
  L1_2.visible = true
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2(L2_2)
  L1_2 = A0_2._list_w
  L1_2.delegate = A0_2
  L2_2 = A0_2
  L1_2 = A0_2.update_selection
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_selected_item
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_empty_not
  L1_2(L2_2)
end

L4_1.on_show = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L4_1.fill_buff_layout
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "notification"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
end

L4_1.update_item_layout = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.get_need_notification = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._list_w
  L1_2.visible = false
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.on_hide = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_inventory_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs = L1_2
  L1_2 = A0_2.battle_buffs
  L1_2 = #L1_2
  A0_2._buffs_count = L1_2
  L1_2 = math
  L1_2 = L1_2.ceil
  L2_2 = A0_2._buffs_count
  L3_2 = L5_1.subitems
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L5_1
    L9_2 = A0_2
    L10_2 = L5_2 - 1
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L4_1.fill_battle_buffs = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.def
  L2_2 = L2_2.value
  L3_2 = A1_2.def
  L3_2 = L3_2.value
  L2_2 = L2_2 > L3_2
  return L2_2
end

L4_1.battle_buffs_comp = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_battle_buffs
  L4_2 = L2_2
  L3_2 = L2_2.get_all
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = {}
    L13_2 = L9_2.def
    L12_2.def = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  L7_2 = L4_1.battle_buffs_comp
  L5_2(L6_2, L7_2)
  return L4_2
end

L4_1.get_inventory_buffs = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.battle_buffs
  L2_2 = L2_2[A1_2]
  return L2_2
end

L4_1.get_battle_buff = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._selected_item = A1_2
  L2_2 = L4_1.fill_buff_layout
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "buff"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "description_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.add
  if not L3_2 then
    L3_2 = "%"
    if L3_2 then
      goto lbl_21
    end
  end
  L3_2 = ""
  ::lbl_21::
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["depths_chaos.battle_buffs_descr"]
  L7_2 = TRSTR
  L8_2 = "ATTR_"
  L9_2 = A1_2.def
  L9_2 = L9_2.passive_attr
  L8_2 = L8_2 .. L9_2
  L7_2 = L7_2[L8_2]
  L5_2.attr = L7_2
  L7_2 = L2_1.colors
  L7_2 = L7_2.attrib_base
  L8_2 = A1_2.def
  L8_2 = L8_2.value
  L9_2 = L3_2
  L10_2 = "#ffffff"
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2.value = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
  L4_2 = L2_2.textSize
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2.width
  L7_2 = L4_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.size = L5_2
end

L4_1.on_item_selected = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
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

L4_1.on_widget_created = L6_1

function L6_1(A0_2, A1_2, A2_2)
  A1_2.active = A2_2
end

L4_1._set_item_selected = L6_1

function L6_1(A0_2, A1_2, A2_2)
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

L4_1.start_hiding = L6_1

function L6_1(A0_2, A1_2)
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

L4_1.selection_hide_all = L6_1

function L6_1(A0_2, A1_2)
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

L4_1.get_widget_by_item = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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

L4_1.on_mouse_pressed = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L4_1.on_mouse_released = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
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

L4_1.on_mouse_click = L6_1

function L6_1(A0_2, A1_2, A2_2)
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

L4_1.add_selection_show = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._selected_item
  if A1_2 == L2_2 then
    L2_2 = true
    return L2_2
  else
    L2_2 = A0_2._selection_items
    L2_2 = L2_2[A1_2]
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.is_selected = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.selection_hide_all
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L4_1.onBeginScroll = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected_item
  if not L1_2 then
    L1_2 = A0_2.battle_buffs
    L1_2 = L1_2[1]
    A0_2._selected_item = L1_2
  end
  L1_2 = A0_2._selected_item
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_item_selected
    L3_2 = A0_2._selected_item
    L1_2(L2_2, L3_2)
  end
end

L4_1.update_selection = L6_1

function L6_1(A0_2)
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

L4_1.update_selected_item = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "normal_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/depths_chaos/buffs_icons/"
  L6_2 = A1_2.def
  L6_2 = L6_2.passive_attr
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "normal_frame"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = true
    L4_2.colour = "#ffd700"
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "x_value"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A1_2.mult
    if L6_2 then
      L6_2 = A1_2.mult
      if 1 < L6_2 then
        L5_2.visible = true
        L6_2 = A1_2.mult
        L5_2.caption = L6_2
    end
    else
      L5_2.visible = false
    end
  end
end

L4_1.fill_buff_layout = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.has_items
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "buff_empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not L1_2
  L2_2.visible = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_1"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg_2"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = L1_2
end

L4_1.update_empty_not = L6_1
return L4_1
