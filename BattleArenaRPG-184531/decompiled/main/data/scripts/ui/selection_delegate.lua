local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = 0.25
L4_1 = 0.5
L5_1 = 1
L6_1 = 1.3
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2)
  local L1_2
  L1_2 = {}
  A0_2._selection_items = L1_2
  L1_2 = MyGUI
  L1_2 = L1_2.ITEM_NONE
  A0_2._selected_index = L1_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.list
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.selection_hide_all
    L4_2 = false
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.list
    L3_2 = L2_2
    L2_2 = L2_2.getIndexByWidget
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.ITEM_NONE
    if L2_2 ~= L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.add_selection_show
      L5_2 = A1_2
      L6_2 = L2_2
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L7_1.on_mouse_pressed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.list
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.selection_hide_all
    L4_2 = true
    L2_2(L3_2, L4_2)
  end
end

L7_1.on_mouse_released = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.select_item
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  A0_2._selected_index = A2_2
  L3_2 = A0_2.list
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.selection_hide_all
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end

L7_1.onSelectionChanged = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.list
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.selection_hide_all
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L7_1.onBeginScroll = L8_1

function L8_1(A0_2, A1_2, A2_2)
end

L7_1.update_widget = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.select_item = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "item_container"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
  end
  if L3_2 then
    L3_2.active = A2_2
  end
  return L3_2
end

L7_1._set_item_selected = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A3_2.update
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2._set_item_selected
  L6_2 = A1_2
  L7_2 = A0_2._selection_items
  L8_2 = A3_2.index
  L7_2 = L7_2[L8_2]
  L4_2(L5_2, L6_2, L7_2)
end

L7_1.updateWidget = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A1_2
  L2_2 = A1_2.eventMouseButtonPressed
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_pressed
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.eventMouseButtonReleased
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_released
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2._set_item_selected
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.on_widget_created = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._selection_items
  L3_2[A2_2] = true
  if not A1_2 then
    return
  end
  L3_2 = A0_2.list
  L3_2.indexTop = A2_2
  L4_2 = A0_2
  L3_2 = A0_2._set_item_selected
  L5_2 = A1_2
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
end

L7_1.add_selection_show = L8_1

function L8_1(A0_2, A1_2, A2_2)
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

L7_1.start_hiding = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = pairs
  L3_2 = A0_2._selection_items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if A1_2 then
      L7_2 = A0_2._selected_index
      if L5_2 == L7_2 then
        goto lbl_18
      end
    end
    L7_2 = A0_2.list
    L8_2 = L7_2
    L7_2 = L7_2.getWidgetByIndex
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.start_hiding
    L10_2 = L7_2
    L11_2 = L5_2
    L8_2(L9_2, L10_2, L11_2)
    ::lbl_18::
  end
  if A1_2 then
    L2_2 = A0_2._selected_index
    L3_2 = MyGUI
    L3_2 = L3_2.ITEM_NONE
    if L2_2 ~= L3_2 then
      L2_2 = A0_2.list
      L3_2 = L2_2
      L2_2 = L2_2.getWidgetByIndex
      L4_2 = A0_2._selected_index
      L2_2 = L2_2(L3_2, L4_2)
      L4_2 = A0_2
      L3_2 = A0_2.add_selection_show
      L5_2 = L2_2
      L6_2 = A0_2._selected_index
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L7_1.selection_hide_all = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2._selection_items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.list
    L7_2 = L6_2
    L6_2 = L6_2.getWidgetByIndex
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2._set_item_selected
      L9_2 = L6_2
      L10_2 = false
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = L7_2
      L7_2 = L7_2.resetSelection
      L7_2(L8_2)
    end
  end
  L1_2 = MyGUI
  L1_2 = L1_2.ITEM_NONE
  A0_2._selected_index = L1_2
  L1_2 = {}
  A0_2._selection_items = L1_2
end

L7_1.reset = L8_1
return L7_1
