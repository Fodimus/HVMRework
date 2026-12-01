local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.selection_delegate"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.item_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.titan_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.titans.inventory.sell_item_modal"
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
L10_1 = require
L11_1 = "window.inventory.items_page"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L10_1
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = {}
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = A0_2._category
  L3_2 = L3_2.inventory
  L4_2 = ipairs
  L5_2 = A0_2._category
  L5_2 = L5_2.collect
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    if L3_2 == "items" then
      L10_2 = L9_1.items
      L10_2 = L10_2.by_category
      L9_2 = L10_2[L8_2]
    elseif L3_2 == "titans_items" then
      L10_2 = L9_1.titans_items
      L10_2 = L10_2.by_category
      L10_2 = L10_2[L8_2]
      L9_2 = L10_2 or L9_2
      if not L10_2 then
        L10_2 = {}
        L9_2 = L10_2
      end
    end
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = 0
      if L3_2 == "items" then
        L17_2 = L2_2
        L16_2 = L2_2.get_items_count
        L18_2 = L14_2.id
        L16_2 = L16_2(L17_2, L18_2)
        L15_2 = L16_2
      elseif L3_2 == "titans_items" then
        L17_2 = L2_2
        L16_2 = L2_2.get_titans_items_count
        L18_2 = L14_2.id
        L16_2 = L16_2(L17_2, L18_2)
        L15_2 = L16_2
      end
      if 0 < L15_2 then
        L16_2 = setmetatable
        L17_2 = {}
        L17_2.count = L15_2
        L18_2 = {}
        L18_2.__index = L14_2
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L1_2
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L1_2
  L6_2 = L7_1.common_titans_items_comp
  L4_2(L5_2, L6_2)
  return L1_2
end

L11_1.get_items = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L12_1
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
    L3_3 = L12_1.on_widget_created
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
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.page
    L3_3 = L3_3._category
    L3_3 = L3_3.inventory
    L4_3 = 0
    if L3_3 == "items" then
      L5_3 = L6_1.instance
      L5_3 = L5_3.model
      L5_3 = L5_3.inventory
      L6_3 = L5_3
      L5_3 = L5_3.get_items_count
      L7_3 = A2_3.id
      L5_3 = L5_3(L6_3, L7_3)
      L4_3 = L5_3
      L5_3 = L3_1.fill_layout
      L6_3 = A1_3
      L7_3 = {}
      L8_3 = A2_3.id
      L7_3.id = L8_3
      L7_3.amount = L4_3
      L5_3(L6_3, L7_3)
    elseif L3_3 == "titans_items" then
      L5_3 = L6_1.instance
      L5_3 = L5_3.model
      L5_3 = L5_3.inventory
      L6_3 = L5_3
      L5_3 = L5_3.get_titans_items_count
      L7_3 = A2_3.id
      L5_3 = L5_3(L6_3, L7_3)
      L4_3 = L5_3
      L5_3 = L4_1.fill_item_layout
      L6_3 = A1_3
      L7_3 = {}
      L8_3 = A2_3.id
      L7_3.id = L8_3
      L7_3.amount = L4_3
      L5_3(L6_3, L7_3)
    end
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

L11_1.create_list_delegate = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L4_2 = L3_2.category
  L5_2 = L8_1.item_category_types
  L5_2 = L5_2.titan_equip
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_description_with_stats
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.set_action_button_visibility
    L4_2(L5_2)
  else
    L4_2 = L3_2.category
    L5_2 = L8_1.item_category_types
    L5_2 = L5_2.titan_exp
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
      L5_2 = L5_2.titan_fragment
      if L4_2 == L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.setup_description
        L6_2 = A1_2
        L7_2 = TRSTR
        L7_2 = L7_2["inventory.craft"]
        L4_2(L5_2, L6_2, L7_2)
      else
        L5_2 = A0_2
        L4_2 = A0_2.setup_description
        L6_2 = A1_2
        L7_2 = nil
        L4_2(L5_2, L6_2, L7_2)
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_extra_description_fields
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._category
  L4_2 = L4_2.inventory
  if L4_2 == "titans_items" then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "item_name"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L7_1.get_titan_item_name
    L7_2 = A1_2.id
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L5_2 = L4_1.fill_item_layout
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "item"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.id
    L5_2(L6_2, L7_2)
  else
    L5_2 = L3_1.fill_layout
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "item"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.id
    L5_2(L6_2, L7_2)
    L5_2 = L9_1.items
    L5_2 = L5_2.by_id
    L6_2 = A1_2.id
    L5_2 = L5_2[L6_2]
    L5_2 = L5_2.category
    L6_2 = L8_1.item_category_types
    L6_2 = L6_2.titans_rune_spark
    if L5_2 == L6_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "item_name"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = TRSTR
      L6_2 = L6_2["action.titans_spark_pack.title"]
      L5_2.caption = L6_2
    else
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "item_name"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L7_1.get_item_name
      L7_2 = A1_2.id
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    end
  end
  L5_2 = A1_2.category
  L6_2 = L8_1.item_category_types
  L6_2 = L6_2.titan_soul_stone
  if L5_2 == L6_2 then
    L2_2.visible = false
  else
    L2_2.visible = true
    L5_2 = A1_2.sell_price
    L6_2 = TRSTR
    L6_2 = L6_2.icon_gold
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "item_price"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L2_1.int_to_string
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L9_2 = "#FFFFFF"
    L10_2 = L6_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.caption = L8_2
  end
end

L11_1.show_description = L13_1

function L13_1(A0_2, A1_2)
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
  L5_2 = A0_2._category
  L5_2 = L5_2.inventory
  if L5_2 == "titans_items" then
    L5_2 = L7_1.get_titan_item_descr
    L6_2 = A1_2.id
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  else
    L5_2 = L7_1.get_item_descr
    L6_2 = A1_2.id
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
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

L11_1._setup_description_item = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = 0
  L4_2 = A0_2._category
  L4_2 = L4_2.inventory
  if L4_2 == "titans_items" then
    L4_2 = L6_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.inventory
    L5_2 = L4_2
    L4_2 = L4_2.get_titans_items_count
    L6_2 = A1_2.id
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  else
    L4_2 = L6_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.inventory
    L5_2 = L4_2
    L4_2 = L4_2.get_items_count
    L6_2 = A1_2.id
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  L4_2 = L2_1.int_to_string
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L3_2 = L4_2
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
  L6_2.visible = false
  L7_2.visible = false
end

L11_1.fill_extra_description_fields = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.selected_item
  if L1_2 then
    L1_2 = L5_1
    L2_2 = A0_2.selected_item
    L3_2 = A0_2._category
    L3_2 = L3_2.inventory
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
end

L11_1.on_sell_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.selected_item
  if L1_2 then
    L1_2 = A0_2.selected_item
    L1_2 = L1_2.category
    L2_2 = L8_1.item_category_types
    L2_2 = L2_2.titan_exp
    if L1_2 == L2_2 then
      L2_2 = A0_2
      L1_2 = A0_2.start_thread
      
      function L3_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = require
        L1_3 = "window.titans.inventory.use_exp_modal"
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
      L2_2 = L2_2.titan_fragment
      if L1_2 == L2_2 then
        L1_2 = require
        L2_2 = "window.titans.inventory.craft_fragments_modal"
        L1_2 = L1_2(L2_2)
        L2_2 = L1_2
        L3_2 = A0_2.selected_item
        L2_2 = L2_2(L3_2)
        L3_2 = L2_2
        L2_2 = L2_2.show
        L2_2(L3_2)
      end
    end
  end
end

L11_1.on_item_action_MouseButtonClick = L13_1
return L11_1
