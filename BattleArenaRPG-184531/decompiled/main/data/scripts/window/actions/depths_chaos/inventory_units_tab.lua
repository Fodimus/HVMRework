local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.depths_chaos.team_hero_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.tab_page_base"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L6_1
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L8_1.subitems = 6
L8_1.widgetType = 1
L8_1.size = 75

function L9_1(A0_2, A1_2, A2_2)
  A0_2.idx = A2_2
  A0_2.delegate = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.createWidget = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.updateWidget = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.get_item = L9_1
L7_1.line_layout = "ui/actions/depths_chaos/inventory_cell_units.layout"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  A0_2.battle_units = L3_2
  L3_2 = {}
  A0_2._selection_items = L3_2
  A0_2.layout = "ui/actions/depths_chaos/units_inventory_tab.layout"
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle_units
  L1_2 = L1_2[1]
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L7_1.has_items = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "units_list"
  return L1_2(L2_2, L3_2)
end

L7_1.get_items_list = L9_1

function L9_1(A0_2)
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
  L1_2 = L7_1.baseclass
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
  L1_2 = A0_2.fill_battle_units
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

L7_1.on_show = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.fill_hero_layout
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "notification"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
end

L7_1.update_item_layout = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L7_1.get_need_notification = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2._list_w
  L1_2.visible = false
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_hide = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_battle_units
  L1_2 = L1_2(L2_2)
  A0_2.battle_units = L1_2
  L1_2 = A0_2.battle_units
  L1_2 = #L1_2
  A0_2._units_count = L1_2
  L1_2 = math
  L1_2 = L1_2.ceil
  L2_2 = A0_2._units_count
  L3_2 = L8_1.subitems
  L2_2 = L2_2 / L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L8_1
    L9_2 = A0_2
    L10_2 = L5_2 - 1
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L7_1.fill_battle_units = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.type
  L3_2 = A1_2.type
  if L2_2 == L3_2 then
    L2_2 = A0_2.id
    L3_2 = A1_2.id
    L2_2 = L2_2 < L3_2
    return L2_2
  else
    L2_2 = A0_2.type
    L3_2 = L2_1.unit_type
    L3_2 = L3_2.mercenary
    L2_2 = L2_2 ~= L3_2
    return L2_2
  end
end

L7_1.battle_units_comp = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.depths_chaos_mercenary
  L5_2 = L3_2
  L4_2 = L3_2.dump_all
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_1.unit_type
    L10_2 = L10_2.mercenary
    L9_2.type = L10_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L1_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L2_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.get_user_squad
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L3_1.units
    L12_2 = L12_2.by_id
    L13_2 = L11_2.id
    L12_2 = L12_2[L13_2]
    L13_2 = L12_2.unit_type
    L14_2 = L2_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 ~= L14_2 then
      L13_2 = L2_1.unit_type
      L13_2 = L13_2.hero
      L11_2.type = L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L1_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L1_2
  L9_2 = L7_1.battle_units_comp
  L7_2(L8_2, L9_2)
  return L1_2
end

L7_1.get_battle_units = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.battle_units
  L2_2 = L2_2[A1_2]
  return L2_2
end

L7_1.get_battle_buff = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2._selected_item = A1_2
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.owner
  if not L3_2 then
    L3_2 = {}
    L4_2 = L1_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.get_user_name
    L4_2 = L4_2(L5_2)
    L3_2.name = L4_2
  end
  L2_2.owner = L3_2
  L3_2 = L5_1
  L4_2 = {}
  L5_2 = L2_2
  L4_2[1] = L5_2
  L5_2 = L2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L5_2 = {}
  L5_2.mute = true
  L3_2(L4_2, L5_2)
end

L7_1.on_item_selected = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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

L7_1.on_widget_created = L9_1

function L9_1(A0_2, A1_2, A2_2)
  A1_2.active = A2_2
end

L7_1._set_item_selected = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L7_1.start_hiding = L9_1

function L9_1(A0_2, A1_2)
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

L7_1.selection_hide_all = L9_1

function L9_1(A0_2, A1_2)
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

L7_1.get_widget_by_item = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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

L7_1.on_mouse_pressed = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.selection_hide_all
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L7_1.on_mouse_released = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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

L7_1.on_mouse_click = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L7_1.add_selection_show = L9_1

function L9_1(A0_2, A1_2)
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

L7_1.is_selected = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.selection_hide_all
  L3_2 = true
  L1_2(L2_2, L3_2)
end

L7_1.onBeginScroll = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected_item
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_item_selected
    L3_2 = A0_2._selected_item
    L1_2(L2_2, L3_2)
  end
end

L7_1.update_selection = L9_1

function L9_1(A0_2)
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

L7_1.update_selected_item = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.fill_layout
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = {}
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.is_dead
  if L3_2 then
    L3_2 = L4_1.set_dead
    L4_2 = L2_2
    L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "season_hero"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = images
    L4_2 = L4_2.icons
    L4_2 = L4_2.depths_chaos_season_hero
    L3_2.image = L4_2
    L4_2 = A1_2.is_season
    L3_2.visible = L4_2
    L4_2 = A1_2.is_dead
    if L4_2 then
      L3_2.colour = "#808080"
    else
      L3_2.colour = "#ffffff"
    end
  end
end

L7_1.fill_hero_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.has_items
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "units_empty_message"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = not L1_2
  L2_2.visible = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = L1_2
end

L7_1.update_empty_not = L9_1
return L7_1
