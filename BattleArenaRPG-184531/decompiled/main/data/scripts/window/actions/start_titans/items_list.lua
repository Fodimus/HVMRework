local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.modal_base"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.start_titans.rewards_list_titans_item"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L3_1
L8_1 = L8_1(L9_1)
L8_1.parent_visible = true
L8_1.name = "start_titans_items_list"
L9_1 = 6
L10_1 = {}
L11_1 = {}
L12_1 = "titan_exp"
L13_1 = "titan_spark"
L14_1 = "titan_equip"
L15_1 = "titan_fragment"
L16_1 = "elemental_stone"
L17_1 = "titans_rune_spark"
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1
L11_1[4] = L15_1
L11_1[5] = L16_1
L11_1[6] = L17_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/titans/start_titans_items_list.layout"
  A0_2.action_name = "start_titans"
  A0_2._time = 0
  A0_2._items = A1_2
end

L8_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  A0_2.action_model = L2_2
  L2_2 = A0_2.action_model
  L3_2 = L2_2
  L2_2 = L2_2.get_data
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.action
  L3_2 = L3_2.active
  if not L3_2 or not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
end

L8_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L2_2 = A0_2.action_name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L8_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L10_1.collect
  L2_2 = A0_2._items
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2.elements = L2_2
  L2_2 = ipairs
  L3_2 = L11_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2[L6_2]
    if L7_2 then
      L8_2 = A0_2.elements
      L9_2 = A0_2.elements
      L9_2 = L9_2[L6_2]
      if not L9_2 then
        L9_2 = {}
      end
      L8_2[L6_2] = L9_2
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L6_1
        L14_2 = A0_2
        L15_2 = L12_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = A0_2.elements
        L15_2 = L15_2[L6_2]
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_list
  L2_2(L3_2)
end

L8_1.fill_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.class
  L3_2 = L5_1.scroll_list_with_popup_delegate
  L2_2 = L2_2(L3_2)
  L2_2.window = A0_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L2_2.baseclass
    L3_3 = L3_3._init
    L4_3 = A0_3
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
    A0_3.key = A1_3
  end
  
  L2_2._init = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.elements
    L2_3 = A0_3.key
    L1_3 = L1_3[L2_3]
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.elements
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.window
    L3_3 = L3_3.elements
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.elements
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    if not L4_3 then
      L5_3 = nil
      return L5_3
    end
    L5_3 = L5_1.setup_button_click
    L7_3 = L4_3
    L6_3 = L4_3.findWidget
    L8_3 = "cell_area"
    L6_3 = L6_3(L7_3, L8_3)
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = L3_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L5_3 = A2_3
    L4_3 = A2_3.updateWidget
    L6_3 = A1_3
    L4_3(L5_3, L6_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L3_3 = L2_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    if A1_3 then
      L3_3 = A1_3.window
      if L3_3 then
        L3_3 = A1_3.info
        if L3_3 then
          L3_3 = A0_3.window
          L3_3 = L3_3.containers
          L4_3 = A0_3.key
          L3_3 = L3_3[L4_3]
          L4_3 = L3_3
          L3_3 = L3_3.findSkinWidget
          L5_3 = "list"
          L3_3 = L3_3(L4_3, L5_3)
          L5_3 = L3_3
          L4_3 = L3_3.getWidgetByIndex
          L6_3 = A2_3
          L4_3 = L4_3(L5_3, L6_3)
          L6_3 = A1_3
          L5_3 = A1_3.get_popup_data
          L5_3 = L5_3(L6_3)
          if L5_3 then
            L6_3 = A1_3.window
            L7_3 = L6_3
            L6_3 = L6_3.on_reward_click
            L8_3 = L5_3
            L9_3 = L4_3
            L6_3(L7_3, L8_3, L9_3)
          end
        end
      end
    end
  end
  
  L2_2.onItemClick = L3_2
  L3_2 = {}
  A0_2.containers = L3_2
  L3_2 = ipairs
  L4_2 = L11_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.elements
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L8_2 = A0_2.elements
      L8_2 = L8_2[L7_2]
      L8_2 = L8_2[1]
      if L8_2 then
        L9_2 = L1_2
        L8_2 = L1_2.findWidget
        L10_2 = L7_2
        L11_2 = "_container"
        L10_2 = L10_2 .. L11_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L10_2 = L8_2
          L9_2 = L8_2.findSkinWidget
          L11_2 = "list"
          L9_2 = L9_2(L10_2, L11_2)
          L10_2 = L5_1.setup_scroll_list_as_static_container
          L11_2 = L9_2
          L10_2(L11_2)
          L10_2 = L2_2
          L11_2 = L7_2
          L12_2 = L9_2
          L10_2 = L10_2(L11_2, L12_2)
          L9_2.delegate = L10_2
          L10_2 = A0_2.containers
          L10_2[L7_2] = L8_2
          L8_2.visible = true
          L11_2 = L8_2
          L10_2 = L8_2.findSkinWidget
          L12_2 = "title"
          L10_2 = L10_2(L11_2, L12_2)
          L11_2 = TRSTR
          L12_2 = "start_titans.list_title."
          L13_2 = L7_2
          L12_2 = L12_2 .. L13_2
          L11_2 = L11_2[L12_2]
          L10_2.caption = L11_2
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.setup_window
  L3_2(L4_2)
end

L8_1.fill_list = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 2
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L11_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.containers
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = A0_2.elements
      L10_2 = L10_2[L8_2]
      L10_2 = #L10_2
      if 0 < L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.findSkinWidget
        L12_2 = "list"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L10_2.top
        L9_2.visible = true
        L12_2 = L10_2.itemSize
        L13_2 = math
        L13_2 = L13_2.ceil
        L14_2 = A0_2.elements
        L14_2 = L14_2[L8_2]
        L14_2 = #L14_2
        L15_2 = L9_1
        L14_2 = L14_2 / L15_2
        L13_2 = L13_2(L14_2)
        L13_2 = L13_2 * L12_2
        L13_2 = L13_2 + 4
        L14_2 = MyGUI
        L14_2 = L14_2.IntPoint
        L15_2 = L9_2.left
        L16_2 = L2_2
        L14_2 = L14_2(L15_2, L16_2)
        L9_2.position = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L9_2.size
        L15_2 = L15_2.width
        L16_2 = L11_2 + L13_2
        L16_2 = L16_2 + 4
        L14_2 = L14_2(L15_2, L16_2)
        L9_2.size = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L9_2.width
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L10_2.size = L14_2
        L14_2 = MyGUI
        L14_2 = L14_2.IntSize
        L15_2 = L9_2.width
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L10_2.canvasSize = L14_2
        L14_2 = L2_2 + L11_2
        L14_2 = L14_2 + L13_2
        L14_2 = L14_2 + L3_2
        L2_2 = L14_2 - 4
        L15_2 = L10_2
        L14_2 = L10_2.redrawAllItems
        L14_2(L15_2)
      else
        L9_2.visible = false
      end
    end
  end
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L1_2.canvasSize
  L5_2 = L5_2.width
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 20
  L8_2 = L2_2 - L3_2
  L8_2 = L8_2 + 2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L1_2.canvasSize = L4_2
end

L8_1.setup_window = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = A0_2._time
    L2_2 = L2_2 + 1
    A0_2._time = L2_2
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    L5_2 = L4_2 <= 0
    A0_2._need_close = L5_2
  end
  L2_2 = A0_2._need_close
  if L2_2 then
    L2_2 = A0_2._lock_update
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.close
      L2_2(L3_2)
    end
  end
end

L8_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.extra_reward_type
    L7_2 = L7_2._tostring
    L8_2 = L6_2.type
    L7_2 = L7_2[L8_2]
    if L7_2 == "titan_item" then
      L8_2 = L2_1.titans_items
      L8_2 = L8_2.by_id
      L9_2 = L6_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L1_1.item_category_types
      L9_2 = L9_2._tostring
      L10_2 = L8_2.category
      L7_2 = L9_2[L10_2]
    elseif L7_2 == "item" then
      L8_2 = L2_1.items
      L8_2 = L8_2.by_id
      L9_2 = L6_2.id
      L8_2 = L8_2[L9_2]
      L9_2 = L1_1.item_category_types
      L9_2 = L9_2._tostring
      L10_2 = L8_2.category
      L7_2 = L9_2[L10_2]
    else
      L8_2 = string
      L8_2 = L8_2.find
      L9_2 = L7_2
      L10_2 = "elemental_stone"
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L7_2 = "elemental_stone"
      end
    end
    if L7_2 then
      L8_2 = L1_2[L7_2]
      if not L8_2 then
        L8_2 = {}
        L1_2[L7_2] = L8_2
      end
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2[L7_2]
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  return L1_2
end

L10_1.collect = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A1_2 then
    return
  end
  L3_2 = A1_2.color
  if not L3_2 then
    L3_2 = ""
  end
  L4_2 = A1_2.title
  if not L4_2 then
    L4_2 = ""
  end
  L5_2 = A1_2.description
  if not L5_2 then
    L5_2 = ""
  end
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = [[

#ffffff]]
  L9_2 = L5_2
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
  L8_2 = A0_2
  L7_2 = A0_2.show_popup
  L9_2 = A2_2
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L8_1.on_reward_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L7_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.show_popup = L12_1
return L8_1
