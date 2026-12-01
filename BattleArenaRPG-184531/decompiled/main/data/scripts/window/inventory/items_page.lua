local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.selection_delegate"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.item_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.inventory.sell_item_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "window.inventory.base_page"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L11_1 = L0_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2._item_layout = "ui/inventory/cell_items.layout"
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "empty_message"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.empty"]
  L1_2.caption = L2_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_description_panel"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.root = L1_2
  L1_2 = L1_1.bindEvents
  L2_2 = A0_2.root
  L3_2 = A0_2.__index
  L4_2 = A0_2
  L5_2 = nil
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_items_list
  L1_2 = L1_2(L2_2)
  A0_2._list_w = L1_2
  L1_2 = A0_2._list_w
  L1_2.visible = true
  L2_2 = A0_2
  L1_2 = A0_2.get_items
  L1_2 = L1_2(L2_2)
  A0_2.items = L1_2
  L1_2 = A0_2._list_w
  L2_2 = A0_2.delegate
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.create_list_delegate
    L4_2 = A0_2.items
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    A0_2.delegate = L2_2
  else
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.reset
    L2_2(L3_2)
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.update_items
    L4_2 = A0_2.items
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._list_w
  L3_2 = A0_2.delegate
  L2_2.delegate = L3_2
  L2_2 = A0_2.selected_id
  if L2_2 then
    L2_2 = L0_1.ifind
    L3_2 = A0_2.items
    
    function L4_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.id
      L2_3 = A0_2.selected_id
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      goto lbl_64
    end
  end
  L2_2 = 1
  ::lbl_64::
  L3_2 = next
  L4_2 = A0_2.items
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2._list_w
    L4_2 = L2_2 - 1
    L3_2.page = L4_2
    L4_2 = A0_2
    L3_2 = A0_2.select_item
    L5_2 = A0_2.items
    L5_2 = L5_2[L2_2]
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._list_w
  L4_2 = L2_2 - 1
  L3_2.indexSelected = L4_2
  L3_2 = A0_2._list_w
  L4_2 = L3_2
  L3_2 = L3_2.redrawAllItems
  L3_2(L4_2)
  L3_2 = A0_2.root
  L3_2.visible = true
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.reset
    L1_2(L2_2)
  end
  L1_2 = A0_2._list_w
  L1_2.visible = false
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_hide = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "items_list"
  return L1_2(L2_2, L3_2)
end

L10_1.get_items_list = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = ipairs
  L4_2 = A0_2._category
  L4_2 = L4_2.collect
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L9_1.items
    L8_2 = L8_2.by_category
    L8_2 = L8_2[L7_2]
    L9_2 = ipairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = L2_2
      L14_2 = L2_2.get_items_count
      L16_2 = L13_2.id
      L14_2 = L14_2(L15_2, L16_2)
      if 0 < L14_2 then
        L15_2 = setmetatable
        L16_2 = {}
        L16_2.count = L14_2
        L17_2 = {}
        L17_2.__index = L13_2
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L1_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  L5_2 = L7_1.common_items_comp
  L3_2(L4_2, L5_2)
  return L1_2
end

L10_1.get_items = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L11_1
  L3_2 = L3_2()
  L3_2.list = A2_2
  L3_2.items = A1_2
  L3_2.page = A0_2
  L4_2 = A0_2.window
  L3_2.window = L4_2
  L3_2.play_sound = false
  L4_2 = L0_1.nil_if_empty
  L6_2 = A2_2
  L5_2 = A2_2.getUserString
  L7_2 = "PressSound"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.press_sound = L4_2
  L4_2 = L0_1.nil_if_empty
  L6_2 = A2_2
  L5_2 = A2_2.getUserString
  L7_2 = "ClickSound"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2.click_sound = L4_2
  L4_2 = A0_2._item_layout
  L3_2.item_layout = L4_2
  
  function L4_2(A0_3, A1_3)
    A0_3.items = A1_3
  end
  
  L3_2.update_items = L4_2
  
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
    L3_3 = A1_3
    L2_3 = A1_3.setUserString
    L4_3 = "Cursor"
    L5_3 = "HAND"
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = A0_3.item_layout
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    if not L2_3 then
      L3_3 = nil
      return L3_3
    end
    L3_3 = L11_1.on_widget_created
    L4_3 = A0_3
    L5_3 = A1_3
    L3_3(L4_3, L5_3)
    L3_3 = L2_3[1]
    L4_3 = A0_3.press_sound
    if L4_3 then
      L5_3 = A1_3
      L4_3 = A1_3.eventMouseButtonPressed
      
      function L6_3()
        local L0_4, L1_4
        L0_4 = ui_event_sound
        L1_4 = A0_3.press_sound
        L0_4(L1_4)
      end
      
      L4_3(L5_3, L6_3)
    end
    return L3_3
  end
  
  L3_2.createWidget = L4_2
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = L6_1.instance
    L3_3 = L3_3.model
    L3_3 = L3_3.inventory
    L4_3 = L3_3
    L3_3 = L3_3.get_items_count
    L5_3 = A2_3.id
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L4_1.fill_layout
    L5_3 = A1_3
    L6_3 = {}
    L7_3 = A2_3.id
    L6_3.id = L7_3
    L6_3.amount = L3_3
    L4_3(L5_3, L6_3)
  end
  
  L3_2.update_widget = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.page
    L3_3 = L2_3
    L2_3 = L2_3.select_item
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L3_2.select_item = L4_2
  
  function L4_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.play_sound
    if L1_3 then
      L1_3 = ui_event_sound
      L2_3 = A0_3.click_sound
      L1_3(L2_3)
    else
      L3_2.play_sound = true
    end
    L1_3 = A0_3.baseclass
    L1_3 = L1_3.onSelectionChanged
    L2_3 = A0_3
    L3_3 = ...
    L1_3(L2_3, L3_3)
  end
  
  L3_2.onSelectionChanged = L4_2
  
  function L4_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L3_2.play_sound = false
    L1_3 = A0_3.baseclass
    L1_3 = L1_3.reset
    L2_3 = A0_3
    L3_3 = ...
    L1_3(L2_3, L3_3)
  end
  
  L3_2.reset = L4_2
  return L3_2
end

L10_1.create_list_delegate = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.items
  if L1_2 then
    L1_2 = next
    L2_2 = A0_2.items
    L1_2 = L1_2(L2_2)
    L1_2 = not L1_2
    L1_2 = not L1_2
  end
  return L1_2
end

L10_1.has_items = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.items
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.insert_item = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.reset
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_items
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L2_2[L8_2] = L7_2
  end
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L8_2 = L2_2[L8_2]
    if not L8_2 then
      L10_2 = A0_2
      L9_2 = A0_2.insert_item
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = pairs
      L10_2 = L7_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L8_2[L12_2] = L13_2
      end
      L9_2 = L7_2.id
      L2_2[L9_2] = nil
    end
  end
  L3_2 = A0_2.selected_item
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = assert
    L10_2 = L0_1.indexof
    L11_2 = A0_2.items
    L12_2 = L8_2
    L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L10_2 = table
    L10_2 = L10_2.remove
    L11_2 = A0_2.items
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    if L3_2 == L8_2 then
      L10_2 = A0_2.items
      L10_2 = L10_2[L9_2]
      L3_2 = L10_2 or L3_2
      if not L10_2 then
        L10_2 = A0_2.items
        L11_2 = A0_2.items
        L11_2 = #L11_2
        L3_2 = L10_2[L11_2]
      end
    end
  end
  L4_2 = A0_2._list_w
  L6_2 = L4_2
  L5_2 = L4_2.updateData
  L5_2(L6_2)
  L5_2 = L0_1.indexof
  L6_2 = A0_2.items
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L5_2 - 1
    L4_2.indexSelected = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.redrawAllItems
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.select_item
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
end

L10_1.update_items = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.selected_item = A1_2
  if A1_2 then
    L2_2 = A1_2.id
    A0_2.selected_id = L2_2
  else
    A0_2.selected_id = nil
  end
  L3_2 = A0_2
  L2_2 = A0_2.show_description
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.select_item = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.get_item_name
  L5_2 = A1_2.id
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A1_2
  L4_2 = L3_2.category
  L5_2 = L8_1.item_category_types
  L5_2 = L5_2.parts
  if L4_2 ~= L5_2 then
    L4_2 = L3_2.category
    L5_2 = L8_1.item_category_types
    L5_2 = L5_2.synthetics
    if L4_2 ~= L5_2 then
      goto lbl_33
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_description_with_stats
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_action_button_visibility
  L4_2(L5_2)
  goto lbl_76
  ::lbl_33::
  L4_2 = L3_2.category
  L5_2 = L8_1.item_category_types
  L5_2 = L5_2.exp
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_description
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["inventory.use"]
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = L3_2.category
    L5_2 = L8_1.item_category_types
    L5_2 = L5_2.fragment
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.setup_description
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["inventory.craft"]
      L4_2(L5_2, L6_2, L7_2)
    else
      L4_2 = L3_2.category
      L5_2 = L8_1.item_category_types
      L5_2 = L5_2.common_soul_stone
      if L4_2 ~= L5_2 then
        L4_2 = L3_2.category
        L5_2 = L8_1.item_category_types
        L5_2 = L5_2.legend_common_soul_stone
        if L4_2 ~= L5_2 then
          goto lbl_72
        end
      end
      L5_2 = A0_2
      L4_2 = A0_2.setup_description
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["quantum_converter.choose.btn"]
      L8_2 = "Center"
      L4_2(L5_2, L6_2, L7_2, L8_2)
      goto lbl_76
      ::lbl_72::
      L5_2 = A0_2
      L4_2 = A0_2.setup_description
      L6_2 = A1_2
      L7_2 = nil
      L4_2(L5_2, L6_2, L7_2)
    end
  end
  ::lbl_76::
  L5_2 = A0_2
  L4_2 = A0_2.fill_extra_description_fields
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = L4_1.fill_layout
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.id
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.category
  L5_2 = L8_1.item_category_types
  L5_2 = L5_2.soul_stone
  if L4_2 ~= L5_2 then
    L4_2 = A1_2.category
    L5_2 = L8_1.item_category_types
    L5_2 = L5_2.common_soul_stone
    if L4_2 ~= L5_2 then
      L4_2 = A1_2.category
      L5_2 = L8_1.item_category_types
      L5_2 = L5_2.legend_common_soul_stone
      if L4_2 ~= L5_2 then
        L4_2 = A1_2.category
        L5_2 = L8_1.item_category_types
        L5_2 = L5_2.pet_soul_stone
        if L4_2 ~= L5_2 then
          goto lbl_108
        end
      end
    end
  end
  L2_2.visible = false
  goto lbl_123
  ::lbl_108::
  L2_2.visible = true
  L4_2 = A1_2.sell_price
  L5_2 = TRSTR
  L5_2 = L5_2.icon_gold
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_price"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.int_to_string
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L8_2 = "#FFFFFF"
  L9_2 = L5_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.caption = L7_2
  ::lbl_123::
end

L10_1.show_description = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "improve_list"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "description"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.get_item_descr
  L6_2 = A1_2.id
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = L4_2.textSize
  L5_2 = L5_2.height
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L3_2.width
  L7_2 = L7_2 - 13
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.size = L6_2
  L6_2 = L5_2 + 10
  L7_2 = L3_2.canvasSize
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L3_2.height
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.height = L8_2
  L3_2.canvasSize = L7_2
end

L10_1._setup_description_item = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2.set_action_button_visibility
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2._setup_description_item
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L10_1.setup_description = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L3_2 = L3_1.int_to_string
  L4_2 = L6_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_items_count
  L6_2 = A1_2.id
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "item_count"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "item_count_text"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.visible = true
  L5_2.visible = true
  L4_2.caption = L3_2
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "item_tag"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "item_tag_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.tag
  if L8_2 then
    L8_2 = A1_2.tag
    if L8_2 ~= "" then
      L6_2.visible = true
      L7_2.visible = true
      L8_2 = TRSTR
      L8_2 = L8_2["hero.ability.title"]
      L6_2.caption = L8_2
      L8_2 = TRSTR
      L9_2 = "hero.abilities."
      L10_2 = A1_2.tag
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L7_2.caption = L8_2
  end
  else
    L6_2.visible = false
    L7_2.visible = false
  end
end

L10_1.fill_extra_description_fields = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    A1_2 = "Origin"
  end
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L2_2 = L2_2.parse
  L4_2 = A0_2
  L3_2 = A0_2.getUserString
  L5_2 = A1_2
  L6_2 = "Size"
  L5_2 = L5_2 .. L6_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L3_2 = L3_2.parse
  L5_2 = A0_2
  L4_2 = A0_2.getUserString
  L6_2 = A1_2
  L7_2 = "Pos"
  L6_2 = L6_2 .. L7_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L6_2 = L3_2.top
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = A0_2.height
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.size = L4_2
end

L10_1.set_action_button_size = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "item_action"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2 ~= nil
  if L4_2 then
    L3_2.caption = A1_2
  end
  L5_2 = L10_1.set_action_button_size
  L6_2 = L3_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
  L5_2 = L3_2.visible
  if L5_2 == L4_2 then
    return
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "descriptoin_content"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.size
  if L4_2 then
    L3_2.visible = true
    L7_2 = L6_2.height
    L8_2 = L3_2.height
    L7_2 = L7_2 - L8_2
    L6_2.height = L7_2
  else
    L3_2.visible = false
    L7_2 = L6_2.height
    L8_2 = L3_2.height
    L7_2 = L7_2 + L8_2
    L6_2.height = L7_2
  end
  L5_2.size = L6_2
end

L10_1.set_action_button_visibility = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L9_2 = A7_2
  L8_2 = A7_2.createWidget
  L10_2 = "TextWidget"
  L11_2 = A5_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntCoord
  L13_2 = A1_2
  L14_2 = A2_2
  L15_2 = A3_2
  L16_2 = A4_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L13_2 = MyGUI
  L13_2 = L13_2.Align
  L13_2 = L13_2()
  L14_2 = A6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L8_2
  L9_2 = L8_2.setProperty
  L11_2 = "TextAlign"
  L12_2 = "Left VCenter"
  L9_2(L10_2, L11_2, L12_2)
  return L8_2
end

L10_1.create_text = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A1_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "improve_list"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "description"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L5_2 = {}
  L6_2 = A1_2.item_level
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = ipairs
  L8_2 = L7_1.attrib_names
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_2[L11_2]
    if not L12_2 then
      L12_2 = 0
    end
    L13_2 = "INC_"
    L14_2 = L11_2
    L13_2 = L13_2 .. L14_2
    L13_2 = L2_2[L13_2]
    if not L13_2 then
      L13_2 = 0
    end
    L13_2 = L13_2 * L6_2
    if L12_2 ~= 0 or L13_2 ~= 0 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L5_2
      L16_2 = {}
      L16_2.base = L12_2
      L16_2.add = L13_2
      L17_2 = TRSTR
      L18_2 = "ATTR_"
      L19_2 = L11_2
      L18_2 = L18_2 .. L19_2
      L17_2 = L17_2[L18_2]
      L16_2.name = L17_2
      L14_2(L15_2, L16_2)
    end
  end
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = "improvement_label_"
    L13_2 = L10_2
    L12_2 = L12_2 .. L13_2
    L13_2 = "improvement_value_label"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L15_2 = L3_2
    L14_2 = L3_2.findWidget
    L16_2 = L12_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = nil
    if L14_2 then
      L17_2 = L3_2
      L16_2 = L3_2.findWidget
      L18_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2)
      L15_2 = L16_2
      L14_2.visible = true
      L15_2.visible = true
    else
      L17_2 = A0_2
      L16_2 = A0_2.create_text
      L18_2 = 10
      L19_2 = L10_2 - 1
      L19_2 = L19_2 * 18
      L19_2 = 4 + L19_2
      L20_2 = 125
      L21_2 = 18
      L22_2 = "nx_label_h3"
      L23_2 = L12_2
      L24_2 = L3_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L14_2 = L16_2
      L17_2 = A0_2
      L16_2 = A0_2.create_text
      L18_2 = 150
      L19_2 = L10_2 - 1
      L19_2 = L19_2 * 18
      L19_2 = 4 + L19_2
      L20_2 = 35
      L21_2 = 18
      L22_2 = "nx_label_h3_blue"
      L23_2 = L13_2
      L24_2 = L3_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L15_2 = L16_2
    end
    L16_2 = L11_2.name
    L14_2.caption = L16_2
    L16_2 = L7_1.colors
    L16_2 = L16_2.attrib_base
    L17_2 = "+"
    L18_2 = L3_1.int_to_string
    L19_2 = L11_2.base
    L18_2 = L18_2(L19_2)
    L16_2 = L16_2 .. L17_2 .. L18_2
    L15_2.caption = L16_2
    L16_2 = L11_2.add
    if L16_2 ~= 0 then
      L16_2 = L7_1.colors
      L16_2 = L16_2.attrib_base
      L17_2 = "+"
      L18_2 = L3_1.int_to_string
      L19_2 = L11_2.base
      L18_2 = L18_2(L19_2)
      L19_2 = L7_1.colors
      L19_2 = L19_2.attrib_add
      L20_2 = "+"
      L21_2 = L3_1.int_to_string
      L22_2 = L11_2.add
      L21_2 = L21_2(L22_2)
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
      L15_2.caption = L16_2
    end
  end
  L7_2 = #L5_2
  while true do
    L7_2 = L7_2 + 1
    L8_2 = "improvement_label_"
    L9_2 = L7_2
    L8_2 = L8_2 .. L9_2
    L10_2 = L3_2
    L9_2 = L3_2.findWidget
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = "improvement_value_label"
      L11_2 = L7_2
      L10_2 = L10_2 .. L11_2
      L12_2 = L3_2
      L11_2 = L3_2.findWidget
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      value = L11_2
      L9_2.visible = false
      L11_2 = value
      L11_2.visible = false
    else
      break
    end
  end
  L8_2 = #L5_2
  L8_2 = L8_2 * 18
  L8_2 = L8_2 + 8
  L9_2 = L3_2.canvasSize
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L3_2.height
  L12_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.height = L10_2
  L3_2.canvasSize = L9_2
end

L10_1.setup_description_with_stats = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.selected_item
  if L1_2 then
    L1_2 = L5_1
    L2_2 = A0_2.selected_item
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L10_1.on_sell_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.selected_item
  if L1_2 then
    L1_2 = A0_2.selected_item
    L1_2 = L1_2.category
    L2_2 = L8_1.item_category_types
    L2_2 = L2_2.exp
    if L1_2 == L2_2 then
      L2_2 = A0_2
      L1_2 = A0_2.start_thread
      
      function L3_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = require
        L1_3 = "window.inventory.use_exp_modal"
        L0_3 = L0_3(L1_3)
        L1_3 = L0_3
        L2_3 = A0_2.selected_item
        L3_3 = A0_2.window
        L3_3 = L3_3.selected_hero_id
        L1_3 = L1_3(L2_3, L3_3)
        L3_3 = L1_3
        L2_3 = L1_3.show
        L2_3(L3_3)
        L3_3 = L1_3
        L2_3 = L1_3.wait_close
        L2_3(L3_3)
      end
      
      L1_2(L2_2, L3_2)
    else
      L1_2 = A0_2.selected_item
      L1_2 = L1_2.category
      L2_2 = L8_1.item_category_types
      L2_2 = L2_2.fragment
      if L1_2 == L2_2 then
        L1_2 = require
        L2_2 = "window.inventory.craft_fragments_modal"
        L1_2 = L1_2(L2_2)
        L2_2 = L1_2
        L3_2 = A0_2.selected_item
        L2_2 = L2_2(L3_2)
        L3_2 = L2_2
        L2_2 = L2_2.show
        L2_2(L3_2)
      else
        L1_2 = A0_2.selected_item
        L1_2 = L1_2.category
        L2_2 = L8_1.item_category_types
        L2_2 = L2_2.common_soul_stone
        if L1_2 ~= L2_2 then
          L1_2 = A0_2.selected_item
          L1_2 = L1_2.category
          L2_2 = L8_1.item_category_types
          L2_2 = L2_2.legend_common_soul_stone
          if L1_2 ~= L2_2 then
            goto lbl_49
          end
        end
        L1_2 = require
        L2_2 = "window.inventory.select_heroes"
        L1_2 = L1_2(L2_2)
        L2_2 = L1_2
        L3_2 = A0_2.selected_item
        L2_2 = L2_2(L3_2)
        L4_2 = L2_2
        L3_2 = L2_2.show
        L3_2(L4_2)
      end
    end
  end
  ::lbl_49::
end

L10_1.on_item_action_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.selected_item
  if L1_2 then
    L1_2 = A0_2.selected_item
    L1_2 = L1_2.id
  end
  return L1_2
end

L10_1.get_selected_item_id = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.ifind
  L3_2 = A0_2.items
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.id
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2._list_w
    if L3_2 then
      L3_2 = A0_2._list_w
      L4_2 = L3_2
      L3_2 = L3_2.getWidgetByIndex
      L5_2 = L2_2 - 1
      L3_2 = L3_2(L4_2, L5_2)
    end
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L10_1.get_item_widget_with_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L10_1.is_unlocked = L12_1
return L10_1
