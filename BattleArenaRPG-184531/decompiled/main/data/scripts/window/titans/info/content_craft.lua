local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.titans.info.content_base"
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
L6_1 = "ui.titan_cell"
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
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L13_1 = 65
L14_1 = 138
L15_1 = 118
L16_1 = 81

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.ds
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_titan_craft_item_for_fragment
  L5_2 = A0_2._def
  L5_2 = L5_2.fragment_id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._craft_def = L3_2
end

L12_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L12_1.baseclass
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
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.createWidget
  L4_2 = "Widget"
  L5_2 = "ng_common_arrow_up"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 94
  L8_2 = L15_1
  L9_2 = 24
  L10_2 = 10
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2()
  L8_2 = "container"
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.createWidgetS
  L4_2 = MyGUI
  L4_2 = L4_2.WidgetStyle
  L4_2 = L4_2.Overlapped
  L5_2 = "ItemWidget"
  L6_2 = "nx_item_51x46"
  L7_2 = MyGUI
  L7_2 = L7_2.IntCoord
  L8_2 = 81
  L9_2 = L13_1
  L10_2 = 51
  L11_2 = 44
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = MyGUI
  L8_2 = L8_2.Align
  L8_2 = L8_2()
  L9_2 = ""
  L10_2 = "root"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2.recipe_main_icon = L2_2
  L3_2 = L5_1.fill_item_layout
  L4_2 = L2_2
  L5_2 = A0_2._def
  L5_2 = L5_2.id
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "x_value"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = "x1"
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 2
  L6_2 = 25
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 39
  L6_2 = 19
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.build_components
  L4_2(L5_2)
end

L12_1.build = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._craft_def
  L1_2 = L1_2.info
  L1_2 = L1_2.price
  L2_2 = A0_2._craft_def
  L2_2 = L2_2.info
  L2_2 = L2_2.need_fragments
  L1_2 = L1_2 * L2_2
  return L1_2
end

L12_1.get_price = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.gold
  L3_2 = A0_2
  L2_2 = A0_2.get_price
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2 >= L2_2
  return L3_2
end

L12_1.has_money = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = true
  L2_2 = ipairs
  L3_2 = A0_2._components
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L3_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.inventory
    L8_2 = L7_2
    L7_2 = L7_2.get_titans_items_count
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.layout
    L9_2 = L8_2
    L8_2 = L8_2.findSkinWidget
    L10_2 = "x_value"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1.format_item_amount
    L10_2 = L7_2
    L11_2 = L6_2.required
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.caption = L9_2
    L8_2 = L6_2.required
    if L7_2 < L8_2 then
      L1_2 = false
    end
  end
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.has_money
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = " #ffffff"
      if L2_2 then
        goto lbl_40
      end
    end
    L2_2 = " "
    L3_2 = L4_1.colors
    L3_2 = L3_2.insufficient
    L2_2 = L2_2 .. L3_2
    ::lbl_40::
    L3_2 = L6_1.change_button_skin
    L4_2 = A0_2._craft_button
    L5_2 = "nx_common_green_button"
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._craft_button
    L4_2 = TRSTR
    L4_2 = L4_2.CRAFT
    L5_2 = L2_2
    L6_2 = L2_1.int_to_string
    L8_2 = A0_2
    L7_2 = A0_2.get_price
    L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    L7_2 = "#ffffff"
    L8_2 = TRSTR
    L8_2 = L8_2.icon_gold
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
    L3_2.caption = L4_2
  else
    L2_2 = L6_1.change_button_skin
    L3_2 = A0_2._craft_button
    L4_2 = "nx_common_gray_button"
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._craft_button
    L3_2 = TRSTR
    L3_2 = L3_2.CRAFT
    L2_2.caption = L3_2
  end
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.update_info
  L3_2 = A0_2
  L2_2(L3_2)
end

L12_1.update_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._craft_def
  L2_2 = {}
  A0_2._components = L2_2
  L2_2 = A0_2._container
  L3_2 = {}
  L4_2 = A0_2._def
  L4_2 = L4_2.fragment_id
  L3_2.id = L4_2
  L4_2 = L1_2.info
  L4_2 = L4_2.need_fragments
  L3_2.required = L4_2
  L3_2.level = 0
  L3_2.star = 0
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/items/item_medium.layout"
  L7_2 = ""
  L8_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2.layout = L4_2
  L4_2 = L3_2.layout
  L4_2.inheritsPick = false
  L4_2 = L3_2.layout
  L5_2 = {}
  L6_2 = L16_1
  L7_2 = L14_1
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = L5_1.fill_item_layout
  L5_2 = L3_2.layout
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L6_1.setup_button_click
  L5_2 = L3_2.layout
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L3_1.instance
    L0_3 = L0_3.model
    L0_3 = L0_3.inventory
    L1_3 = L0_3
    L0_3 = L0_3.get_titans_items_count
    L2_3 = L3_2.id
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = {}
    L2_3 = L3_2.id
    L1_3.id = L2_3
    L1_3.level = 0
    L1_3.star = 0
    L1_3.has = L0_3
    L2_3 = L3_2.required
    L1_3.required = L2_3
    L2_3 = A0_2._window
    L3_3 = L2_3
    L2_3 = L2_3.push_path
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2._components
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L12_1.build_components = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_price
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gold
  if L2_2 > L3_2 then
    L4_2 = L7_1.need_more_gold
    L5_2 = {}
    L5_2.cost = L2_2
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2._craft_def
  L4_2 = L4_2.info
  L4_2 = L4_2.need_fragments
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_titans_items_count
  L7_2 = A0_2._def
  L7_2 = L7_2.fragment_id
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 > L5_2 then
    L6_2 = A0_2._popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2.not_enough_components
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.do_craft_item
  L6_2(L7_2)
end

L12_1.on_craft_click = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = L11_1.titan_craft_item
  L2_2 = {}
  L3_2 = A0_2._def
  L3_2 = L3_2.id
  L2_2.item_id = L3_2
  L2_2.count = 1
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L1_2.craft_data
  L3_2 = L4_1.spent_titan_items_stat
  L4_2 = {}
  L5_2 = {}
  L6_2 = L2_2.fragment_id
  L5_2.id = L6_2
  L6_2 = L2_2.fragment_amount
  L5_2.amount = L6_2
  L4_2[1] = L5_2
  L5_2 = {}
  L6_2 = "craft"
  L7_2 = L2_2.id
  L5_2.k1 = L7_2
  L5_2[1] = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1.stat_rewards
  L4_2 = {}
  L5_2 = {}
  L6_2 = L10_1.reward_type
  L6_2 = L6_2.titan_item
  L5_2.type = L6_2
  L6_2 = L2_2.amount
  L5_2.amount = L6_2
  L6_2 = L2_2.id
  L5_2.id = L6_2
  L4_2[1] = L5_2
  L5_2 = "craft"
  L3_2(L4_2, L5_2)
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.spent
  L5_2 = {}
  L5_2.currency = "gold"
  L6_2 = L2_2.price
  L5_2.amount = L6_2
  L6_2 = {}
  L7_2 = "craft"
  L8_2 = L2_2.id
  L6_2.k1 = L8_2
  L6_2[1] = L7_2
  L5_2.mechanics = L6_2
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gold
  L5_2.value = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.recipe_main_icon
  L3_2 = L3_2.absolutePosition
  L4_2 = L3_2.left
  L5_2 = A0_2.recipe_main_icon
  L5_2 = L5_2.width
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L3_2.left = L4_2
  L4_2 = L3_2.top
  L5_2 = A0_2.recipe_main_icon
  L5_2 = L5_2.height
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L3_2.top = L4_2
  L4_2 = 0.3
  L5_2 = 0.1
  L6_2 = ipairs
  L7_2 = A0_2._components
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.layout
    L11_2 = L11_2.absolutePosition
    L12_2 = L10_2.layout
    L12_2 = L12_2.size
    L13_2 = L6_1.widget_to_sprite
    L14_2 = L10_2.layout
    L13_2 = L13_2(L14_2)
    L14_2 = L8_1.play
    L15_2 = {}
    L16_2 = {}
    L17_2 = L11_2.left
    L18_2 = L12_2.width
    L18_2 = L18_2 / 2
    L17_2 = L17_2 + L18_2
    L18_2 = L11_2.top
    L19_2 = L12_2.height
    L19_2 = L19_2 / 2
    L18_2 = L18_2 + L19_2
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.start_pos = L16_2
    L16_2 = {}
    L17_2 = L3_2.left
    L18_2 = L3_2.top
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.end_pos = L16_2
    L15_2.icon = L13_2
    L16_2 = A0_2._window
    L15_2.modal = L16_2
    L15_2.count = 1
    L15_2.time = L4_2
    L15_2.fade = false
    L15_2.hide_time = L5_2
    L16_2 = {}
    L17_2 = 20
    L18_2 = -10
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.delta = L16_2
    L14_2(L15_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.build_components
  L6_2(L7_2)
  L6_2 = A0_2._container
  L6_2 = L6_2.Thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.pause
    L1_3 = L4_2
    L2_3 = L5_2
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
  
  L6_2(L7_2, L8_2)
end

L12_1.do_craft_item = L17_1
return L12_1
