local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_item.content_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.money_get"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.icon"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L14_1 = 65
L15_1 = 138
L16_1 = 118
L17_1 = 80
L18_1 = {}
L19_1 = 81
L20_1 = 48
L21_1 = 13
L22_1 = 3
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L19_1 = {}
L20_1 = 52
L21_1 = 66
L22_1 = 68
L23_1 = 52
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L13_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2._craft_def = A3_2
  L4_2 = A0_2._window
  L4_2 = L4_2.err_msg_popup
  A0_2._popup = L4_2
end

L13_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.gold
  L2_2 = A0_2._craft_def
  L2_2 = L2_2.price
  L3_2 = L1_2 >= L2_2
  return L3_2
end

L13_1.has_money = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L3_1.instance
  L2_2 = ipairs
  L3_2 = A0_2._components
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2.model
    L7_2 = L7_2.inventory
    L8_2 = L7_2
    L7_2 = L7_2.get_items_count
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.layout
    L9_2 = L8_2
    L8_2 = L8_2.findSkinWidget
    L10_2 = "x_value"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2.format_item_amount
    L10_2 = L7_2
    L11_2 = L6_2.required
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.caption = L9_2
  end
  L2_2 = L1_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_craft_count
  L4_2 = A0_2._craft_def
  L4_2 = L4_2.item_id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_items_count
  L5_2 = A0_2._craft_def
  L5_2 = L5_2.item_id
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 + 1
  L4_2 = L1_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_craft_order_recursive
  L6_2 = A0_2._craft_def
  L6_2 = L6_2.item_id
  L7_2 = L3_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2, L7_2)
  if 0 < L2_2 then
    L9_2 = A0_2
    L8_2 = A0_2.has_money
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = " #ffffff"
      if L8_2 then
        goto lbl_54
      end
    end
    L8_2 = " "
    L9_2 = L4_1.colors
    L9_2 = L9_2.insufficient
    L8_2 = L8_2 .. L9_2
    ::lbl_54::
    L9_2 = L6_1.change_button_skin
    L10_2 = A0_2._craft_button
    L11_2 = "nx_common_green_button"
    L9_2(L10_2, L11_2)
    L9_2 = TRSTR
    L9_2 = L9_2.CRAFT_FOR
    if L5_2 < 0 then
      L10_2 = TRSTR
      L9_2 = L10_2.CRAFT
    end
    L10_2 = A0_2._craft_button
    L11_2 = L9_2
    L12_2 = L8_2
    L13_2 = L2_1.int_to_string
    L14_2 = L5_2
    L13_2 = L13_2(L14_2)
    L14_2 = "#ffffff"
    L15_2 = TRSTR
    L15_2 = L15_2.icon_gold
    L11_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
    L10_2.caption = L11_2
  else
    L8_2 = L6_1.change_button_skin
    L9_2 = A0_2._craft_button
    L10_2 = "nx_common_gray_button"
    L8_2(L9_2, L10_2)
    L8_2 = A0_2._craft_button
    L9_2 = TRSTR
    L9_2 = L9_2.CRAFT
    L8_2.caption = L9_2
  end
  L8_2 = L13_1.baseclass
  L8_2 = L8_2.update_info
  L9_2 = A0_2
  L8_2(L9_2)
end

L13_1.update_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2._craft_def
  L2_2 = L1_2.components
  L2_2 = #L2_2
  L3_2 = {}
  A0_2._components = L3_2
  L3_2 = A0_2._container
  L4_2 = 1
  L5_2 = L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = {}
    L9_2 = L1_2.components
    L9_2 = L9_2[L7_2]
    L9_2 = L9_2.id
    L8_2.id = L9_2
    L9_2 = L1_2.components
    L9_2 = L9_2[L7_2]
    L9_2 = L9_2.count
    L8_2.required = L9_2
    L9_2 = MyGUI
    L9_2 = L9_2.LayoutManager
    L9_2 = L9_2.getInstancePtr
    L9_2 = L9_2()
    L10_2 = L9_2
    L9_2 = L9_2.loadLayout
    L11_2 = "ui/items/item_medium.layout"
    L12_2 = ""
    L13_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L9_2[1]
    L8_2.layout = L9_2
    L9_2 = L8_2.layout
    L9_2.inheritsPick = false
    L9_2 = L8_2.layout
    L10_2 = {}
    L11_2 = L18_1[L2_2]
    L12_2 = L19_1[L2_2]
    L13_2 = L7_2 - 1
    L12_2 = L12_2 * L13_2
    L11_2 = L11_2 + L12_2
    L12_2 = L15_1
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.position = L10_2
    L9_2 = L5_1.fill_layout
    L10_2 = L8_2.layout
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L6_1.setup_button_click
    L10_2 = L8_2.layout
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L3_1.instance
      L0_3 = L0_3.model
      L0_3 = L0_3.inventory
      L1_3 = L0_3
      L0_3 = L0_3.get_items_count
      L2_3 = L8_2.id
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = A0_2._window
      L2_3 = L1_3
      L1_3 = L1_3.push_path
      L3_3 = {}
      L4_3 = L8_2.id
      L3_3.id = L4_3
      L4_3 = L8_2.required
      L3_3.required = L4_3
      L3_3.has = L0_3
      L1_3(L2_3, L3_3)
    end
    
    L9_2(L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2._components
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L13_1.build_components = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.build
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "craft"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._craft_button = L2_2
  L2_2 = A0_2._craft_button
  L2_2.visible = true
  L2_2 = A0_2._craft_button
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonPressed
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_craft_pressed
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._craft_button
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_craft_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._craft_def
  L3_2 = L2_2.components
  L3_2 = #L3_2
  if L3_2 == 1 then
    L4_2 = A0_2._container
    L5_2 = L4_2
    L4_2 = L4_2.createWidget
    L6_2 = "Widget"
    L7_2 = "ng_common_arrow_up"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = 94
    L10_2 = L16_1
    L11_2 = 24
    L12_2 = 10
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L9_2 = L9_2()
    L10_2 = "container"
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  elseif L3_2 == 2 then
    L4_2 = A0_2._container
    L5_2 = L4_2
    L4_2 = L4_2.createWidget
    L6_2 = "Widget"
    L7_2 = "ng_common_root_2"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = 71
    L10_2 = L17_1
    L11_2 = 71
    L12_2 = 88
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L9_2 = L9_2()
    L10_2 = "container"
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2.colour = "#b0b0b0"
  elseif L3_2 == 3 then
    L4_2 = A0_2._container
    L5_2 = L4_2
    L4_2 = L4_2.createWidget
    L6_2 = "Widget"
    L7_2 = "ng_common_root_3"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = 36
    L10_2 = L17_1
    L11_2 = 139
    L12_2 = 88
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L9_2 = L9_2()
    L10_2 = "container"
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2.colour = "#b0b0b0"
  else
    L4_2 = A0_2._container
    L5_2 = L4_2
    L4_2 = L4_2.createWidget
    L6_2 = "Widget"
    L7_2 = "ng_common_root_4"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = 17
    L10_2 = L17_1
    L11_2 = 159
    L12_2 = 88
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L9_2 = L9_2()
    L10_2 = "container"
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L4_2.colour = "#b0b0b0"
  end
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.createWidgetS
  L6_2 = MyGUI
  L6_2 = L6_2.WidgetStyle
  L6_2 = L6_2.Overlapped
  L7_2 = "ItemWidget"
  L8_2 = "nx_item_51x46"
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = 81
  L11_2 = L14_1
  L12_2 = 51
  L13_2 = 44
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = MyGUI
  L10_2 = L10_2.Align
  L10_2 = L10_2()
  L11_2 = ""
  L12_2 = "root"
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  A0_2.recipe_main_icon = L4_2
  L5_2 = L5_1.fill_layout
  L6_2 = L4_2
  L7_2 = A0_2._def
  L7_2 = L7_2.id
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "x_value"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.caption = "x1"
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = 2
  L8_2 = 25
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 39
  L8_2 = 19
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.build_components
  L6_2(L7_2)
end

L13_1.build = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_craft_count
  L4_2 = A0_2._craft_def
  L4_2 = L4_2.item_id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 == 0 then
    L3_2 = A0_2._popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2.not_enough_components
    L3_2(L4_2, L5_2, L6_2)
    return
  end
end

L13_1.on_craft_pressed = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L3_1.instance
  L4_2 = ipairs
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.item_id
    L10_2 = A0_2._craft_def
    L10_2 = L10_2.item_id
    if L9_2 ~= L10_2 then
      L9_2 = L12_1.craft_item
      L10_2 = {}
      L11_2 = L8_2.item_id
      L10_2.item_id = L11_2
      L11_2 = L8_2.count
      L10_2.count = L11_2
      L9_2 = L9_2(L10_2)
      L11_2 = L3_2
      L10_2 = L3_2.execute
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = true
  return L4_2
end

L13_1.prepare_equip = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L3_1.instance
  L3_2 = A0_2._craft_def
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gold
  L5_2 = L2_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_items_count
  L7_2 = A0_2._craft_def
  L7_2 = L7_2.item_id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2.model
  L6_2 = L6_2.inventory
  L7_2 = L6_2
  L6_2 = L6_2.get_craft_order_recursive_sorted
  L8_2 = A0_2._craft_def
  L8_2 = L8_2.item_id
  L9_2 = L5_2 + 1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    return
  end
  if L4_2 < L7_2 then
    L10_2 = L7_1.need_more_gold
    L11_2 = {}
    L10_2(L11_2)
    return
  end
  L10_2 = L2_2.model
  L10_2 = L10_2.inventory
  L11_2 = L10_2
  L10_2 = L10_2.can_craft_direct
  L12_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 and not (0 < L5_2) and not L6_2 then
    return
  end
  L11_2 = A0_2
  L10_2 = A0_2.prepare_equip
  L12_2 = L7_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if not L10_2 then
    return
  end
  L11_2 = A0_2
  L10_2 = A0_2.do_craft_item
  L12_2 = L3_2
  L10_2(L11_2, L12_2)
end

L13_1.on_craft_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = L12_1.craft_item
  L3_2 = {}
  L4_2 = A1_2.item_id
  L3_2.item_id = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = {}
  L5_2 = "craft"
  L6_2 = A1_2.item_id
  L4_2.craft = L6_2
  L4_2[1] = L5_2
  L5_2 = ipairs
  L6_2 = A1_2.components
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = {}
    L13_2 = L9_2.id
    L12_2.id = L13_2
    L13_2 = L9_2.count
    L12_2.amount = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = L4_1.spent_items_stat
  L6_2 = L3_2
  L7_2 = {}
  L8_2 = "craft"
  L9_2 = A1_2.item_id
  L7_2.k1 = L9_2
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L4_1.stat_rewards
  L6_2 = {}
  L7_2 = {}
  L8_2 = L11_1.reward_type
  L8_2 = L8_2.item
  L7_2.type = L8_2
  L7_2.amount = 1
  L8_2 = A1_2.item_id
  L7_2.id = L8_2
  L6_2[1] = L7_2
  L7_2 = "craft"
  L5_2(L6_2, L7_2)
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.spent
  L7_2 = {}
  L7_2.currency = "gold"
  L8_2 = A1_2.price
  L7_2.amount = L8_2
  L8_2 = {}
  L9_2 = "craft"
  L10_2 = A1_2.item_id
  L8_2.k1 = L10_2
  L8_2[1] = L9_2
  L7_2.mechanics = L8_2
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.resources
  L8_2 = L8_2.gold
  L7_2.value = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.recipe_main_icon
  L5_2 = L5_2.absolutePosition
  L6_2 = L5_2.left
  L7_2 = A0_2.recipe_main_icon
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L5_2.left = L6_2
  L6_2 = L5_2.top
  L7_2 = A0_2.recipe_main_icon
  L7_2 = L7_2.height
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L5_2.top = L6_2
  L6_2 = 0.3
  L7_2 = 0.1
  L8_2 = ipairs
  L9_2 = A0_2._components
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.layout
    L13_2 = L13_2.absolutePosition
    L14_2 = L12_2.layout
    L14_2 = L14_2.size
    L15_2 = L6_1.widget_to_sprite
    L16_2 = L12_2.layout
    L15_2 = L15_2(L16_2)
    L16_2 = L8_1.play
    L17_2 = {}
    L18_2 = {}
    L19_2 = L13_2.left
    L20_2 = L14_2.width
    L20_2 = L20_2 / 2
    L19_2 = L19_2 + L20_2
    L20_2 = L13_2.top
    L21_2 = L14_2.height
    L21_2 = L21_2 / 2
    L20_2 = L20_2 + L21_2
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.start_pos = L18_2
    L18_2 = {}
    L19_2 = L5_2.left
    L20_2 = L5_2.top
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.end_pos = L18_2
    L17_2.icon = L15_2
    L18_2 = A0_2._window
    L17_2.modal = L18_2
    L17_2.count = 1
    L17_2.time = L6_2
    L17_2.fade = false
    L17_2.hide_time = L7_2
    L18_2 = {}
    L19_2 = 20
    L20_2 = -10
    L18_2[1] = L19_2
    L18_2[2] = L20_2
    L17_2.delta = L18_2
    L16_2(L17_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.build_components
  L8_2(L9_2)
  L8_2 = A0_2._container
  L8_2 = L8_2.Thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.pause
    L1_3 = L6_2
    L2_3 = L7_2
    L1_3 = L1_3 - L2_3
    L0_3(L1_3)
    L0_3 = L9_1.animate_widget
    L1_3 = A0_2.recipe_main_icon
    L0_3(L1_3)
    L0_3 = A0_2._window
    L0_3 = L0_3.top_list
    L0_3 = #L0_3
    if L0_3 == 1 then
      L0_3 = A0_2._window
      L1_3 = L0_3
      L0_3 = L0_3.animate_items_count
      L0_3(L1_3)
    end
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.on_item_get
    L0_3(L1_3)
  end
  
  L8_2(L9_2, L10_2)
end

L13_1.do_craft_item = L20_1
return L13_1
