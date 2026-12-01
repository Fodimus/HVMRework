local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.titan_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = 20
L9_1 = 2
L10_1 = 50

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A0_2._container = nil
  A0_2._window = A1_2
  L3_2 = L3_1.titans_items
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2._window
  L4_2 = L4_2.err_msg_popup
  A0_2._popup = L4_2
  A0_2._def = L3_2
  L4_2 = A2_2.required
  A0_2._required = L4_2
end

L7_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._def
  L2_2 = L2_2.id
  L3_2 = A1_2.id
  L2_2 = L2_2 == L3_2
  return L2_2
end

L7_1.is_same = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2._container
    L1_2(L2_2, L3_2)
  end
end

L7_1.destroy = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = assert
  L3_2 = A0_2._container
  L3_2 = not L3_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.createWidgetS
  L4_2 = MyGUI
  L4_2 = L4_2.WidgetStyle
  L4_2 = L4_2.Overlapped
  L5_2 = "AnimatedWidget"
  L6_2 = "PanelEmpty"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 0
  L9_2 = 0
  L10_2 = 213
  L11_2 = 209
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2()
  L9_2 = ""
  L10_2 = ""
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._container = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_item_path
  L4_2 = A0_2._window
  L5_2 = L4_2
  L4_2 = L4_2.get_item_path
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_item_path
  L2_2(L3_2)
end

L7_1.build = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_item_path
  L1_2(L2_2)
end

L7_1.update_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  A0_2._item_path = L2_2
  L2_2 = #A1_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/hero_get_item/small_item_arrows.layout"
    L11_2 = ""
    L12_2 = A0_2._container
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = L8_2[1]
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "item_container"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_1.setup_button_click
    L11_2 = L9_2
    
    function L12_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2._window
      L1_3 = L0_3
      L0_3 = L0_3.pop_path_to
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L10_2(L11_2, L12_2)
    L10_2 = L8_2.position
    L11_2 = L8_1
    L12_2 = L10_1
    L13_2 = L6_2 - 1
    L12_2 = L12_2 * L13_2
    L11_2 = L11_2 + L12_2
    L10_2.left = L11_2
    L11_2 = L9_1
    L10_2.top = L11_2
    L8_2.position = L10_2
    L11_2 = L2_1.fill_item_layout
    L12_2 = L9_2
    L13_2 = L7_2.id
    L11_2(L12_2, L13_2)
    L12_2 = L8_2
    L11_2 = L8_2.findWidget
    L13_2 = "arrow_down"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L6_2 == L2_2
    L11_2.visible = L12_2
    L12_2 = L8_2
    L11_2 = L8_2.findWidget
    L13_2 = "arrow_right"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L6_2 ~= L2_2
    L11_2.visible = L12_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2._item_path
    L13_2 = {}
    L13_2.layout = L8_2
    L13_2.item_data = L7_2
    L11_2(L12_2, L13_2)
  end
end

L7_1.fill_item_path = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = ipairs
  L2_2 = A0_2._item_path
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "count_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L8_2 = L7_2
    L7_2 = L7_2.get_titans_items_count
    L9_2 = L5_2.item_data
    L9_2 = L9_2.id
    L7_2 = L7_2(L8_2, L9_2)
    if L4_2 == 1 then
      L8_2 = L4_1.int_to_string
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L6_2.caption = L8_2
    else
      L8_2 = L7_1.format_item_amount
      L9_2 = L7_2
      L10_2 = L5_2.item_data
      L10_2 = L10_2.required
      if not L10_2 then
        L10_2 = 1
      end
      L8_2 = L8_2(L9_2, L10_2)
      L6_2.caption = L8_2
    end
  end
end

L7_1.update_item_path = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 <= A0_2 then
    L2_2 = L4_1.int_to_string
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = "/"
    L4_2 = L4_1.int_to_string
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L2_2 = L2_2 .. L3_2 .. L4_2
    return L2_2
  else
    L2_2 = L6_1.colors
    L2_2 = L2_2.insufficient
    L3_2 = L4_1.int_to_string
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L4_2 = "#ffffff"
    L5_2 = "/"
    L6_2 = L4_1.int_to_string
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2 .. L6_2
    return L2_2
  end
end

L7_1.format_item_amount = L11_1
return L7_1
