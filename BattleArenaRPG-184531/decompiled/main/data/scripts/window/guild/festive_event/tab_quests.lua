local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.festive_event.quest_item"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.festive_event.trophy_road"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.time"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.tab_page_base"
L10_1, L11_1, L12_1, L13_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1)
L10_1 = 86
L9_1.name = "quests"
L11_1 = {}
L11_1.halloween = "ui/guild/festive_event/halloween_quests_tab.layout"
L11_1.cyberd = "ui/guild/festive_event/common_quests_tab.layout"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2._reskin
  A0_2._reskin = L2_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A0_2._reskin
  L5_2 = L11_1[L5_2]
  if not L5_2 then
    L5_2 = L11_1.cyberd
  end
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2.items = L2_2
end

L9_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.trophy_road = L1_2
  L1_2 = A0_2.trophy_road
  L2_2 = L1_2
  L1_2 = L1_2.update_visual
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "back_image"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/festive_event/"
  L5_2 = A0_2._reskin
  L6_2 = "/window_bg.nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_bp_panel_skins
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "trophy"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "trophy_panel_skin"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.changeWidgetSkin
      L6_2 = L1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L9_1.create_ui_elements = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.show_pass_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.wait_quests = 0
  A0_2.hide_quests = 0
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update
  L3_2 = 0
  L1_2(L2_2, L3_2)
  A0_2._lock = nil
end

L9_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._anim_thread
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._anim_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._anim_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._anim_thread = nil
  end
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_hide = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.festive_quests
  return L1_2
end

L9_1.get_model = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.visible_quests
  if not L2_2 or A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.get_visible_quests
    L2_2 = L2_2(L3_2)
    L3_2 = {}
    A0_2.visible_quests = L3_2
    L3_2 = pairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.visible_quests
      L10_2 = L5_1
      L11_2 = A0_2
      L12_2 = L7_2
      L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
    L3_2 = table
    L3_2 = L3_2.sort
    L4_2 = A0_2.visible_quests
    
    function L5_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3._idx
      L3_3 = A1_3._idx
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L3_2(L4_2, L5_2)
  end
  L2_2 = A0_2.visible_quests
  A0_2.items = L2_2
end

L9_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L6_2 = "festive_element."
  L7_2 = A0_2.window
  L7_2 = L7_2._reskin
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_cards_click = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L6_2 = "festive_event.scores."
  L7_2 = A0_2.window
  L7_2 = L7_2._reskin
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L2_2(L3_2, L4_2, L5_2)
end

L9_1.on_scores_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.class
  L2_2 = L4_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L1_2.baseclass
    L2_3 = L2_3._init
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.item_click
    L5_3 = A2_3 + 1
    L3_3(L4_3, L5_3)
  end
  
  L1_2.onItemClick = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A2_3 + 1
    L3_3 = L3_3[L4_3]
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    if not L4_3 then
      L5_3 = nil
      return L5_3
    end
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "cell_area"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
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
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "take_button"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3.window
      L1_4 = L0_4
      L0_4 = L0_4.on_item_take_click
      L2_4 = A2_3
      L2_4 = L2_4 + 1
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "restart_button"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3.window
      L1_4 = L0_4
      L0_4 = L0_4.on_item_restart_click
      L2_4 = A2_3
      L2_4 = L2_4 + 1
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "cards_icon"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4
      L1_4 = A0_3.window
      L2_4 = L1_4
      L1_4 = L1_4.on_cards_click
      L3_4 = A0_4
      L4_4 = A2_3
      L4_4 = L4_4 + 1
      L1_4(L2_4, L3_4, L4_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "scores_icon"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4
      L1_4 = A0_3.window
      L2_4 = L1_4
      L1_4 = L1_4.on_scores_click
      L3_4 = A0_4
      L4_4 = A2_3
      L4_4 = L4_4 + 1
      L1_4(L2_4, L3_4, L4_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L5_3 = A2_3
    L4_3 = A2_3.updateWidget
    L6_3 = A1_3
    L4_3(L5_3, L6_3)
  end
  
  L1_2.updateWidget = L2_2
  return L1_2
end

L9_1.create_delegate = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_delegate
  L1_2 = L1_2(L2_2)
  A0_2.list = nil
  A0_2.items_container = nil
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "active_container"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.setup_scroll_list_as_static_container
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = L1_2
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L3_2.delegate = L4_2
  L4_2 = A0_2.items
  L4_2 = #L4_2
  L4_2 = 0 < L4_2
  L2_2.visible = L4_2
  A0_2.list = L3_2
  A0_2.items_container = L2_2
end

L9_1.setup_ui = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.list
  L3_2 = L1_2
  L2_2 = L1_2.updateData
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.redrawAllItems
  L2_2(L3_2)
  L2_2 = A0_2.items_container
  L3_2 = A0_2.items
  L3_2 = #L3_2
  L3_2 = 0 < L3_2
  L2_2.visible = L3_2
end

L9_1.update_ui = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.area
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "lists_cont"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = 10
  L4_2 = A0_2.items_container
  L5_2 = A0_2.list
  L6_2 = A0_2.items
  L6_2 = #L6_2
  if 0 < L6_2 then
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = A0_2.items
    L7_2 = #L7_2
    L7_2 = L7_2 + 1
    L7_2 = L7_2 / 2
    L6_2 = L6_2(L7_2)
    L7_2 = L10_1
    L6_2 = L6_2 * L7_2
    L6_2 = L6_2 + 2
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "group_caption"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L4_2
    L8_2 = L4_2.findWidget
    L10_2 = "timer_caption"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L7_2.left
    L11_2 = L7_2.textSize
    L11_2 = L11_2.width
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 + 4
    L11_2 = L8_2.top
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L8_2.caption = ""
    L9_2 = L7_2.textSize
    L9_2 = L9_2.width
    L9_2 = L9_2 + 6
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = L9_2
    L12_2 = L6_2
    L10_2 = L10_2(L11_2, L12_2)
    L6_2 = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L6_2
    L12_2 = L5_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L5_2.size = L10_2
    L10_2 = L5_2.size
    L5_2.canvasSize = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = L2_2
    L12_2 = L4_2.top
    L10_2 = L10_2(L11_2, L12_2)
    L4_2.position = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L6_2
    L12_2 = L4_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L4_2.size = L10_2
    L10_2 = L2_2 + L6_2
    L2_2 = L10_2 + L3_2
    L11_2 = L5_2
    L10_2 = L5_2.redrawAllItems
    L10_2(L11_2)
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L2_2 - L3_2
  L8_2 = L1_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = 0
  L8_2 = L1_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.position = L6_2
  L6_2 = A0_2.area
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L2_2 - L3_2
  L9_2 = A0_2.area
  L9_2 = L9_2.canvasSize
  L9_2 = L9_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.canvasSize = L7_2
  L6_2 = A0_2.root
  L6_2 = L6_2.width
  L7_2 = A0_2.area
  L7_2 = L7_2.canvasSize
  L7_2 = L7_2.width
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 * 0.5
  if 6 < L6_2 then
    L7_2 = A0_2.area
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L6_2
    L10_2 = A0_2.area
    L10_2 = L10_2.top
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L7_2 = A0_2.area
    L7_2.manualScroll = false
  end
  L7_2 = A0_2.trophy_road
  L8_2 = L7_2
  L7_2 = L7_2.update_visual
  L7_2(L8_2)
end

L9_1.update_content = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.list
  L3_2 = L2_2
  L2_2 = L2_2.getWidgetByIndex
  L4_2 = A1_2 - 1
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.items
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_popup_data
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_quest_popup
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "image"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L9_1.item_click = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.list
  L3_2 = L2_2
  L2_2 = L2_2.getWidgetByIndex
  L4_2 = A1_2 - 1
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.items
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_model
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.is_complete
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "take_button"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["shop.item_locked"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.try_take_quest
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = L3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L9_1.on_item_take_click = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = "festive_quest_complete"
  L5_2 = A0_2.season_id
  L3_2.k1 = L5_2
  L5_2 = A0_2.quest_id
  L3_2.k2 = L5_2
  L5_2 = A0_2.variant
  L3_2.k3 = L5_2
  L3_2[1] = L4_2
  L4_2 = L6_1.stat_rewards
  L5_2 = A1_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  if A2_2 and 0 < A2_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "gain"
    L7_2 = L0_1.merge
    L8_2 = L3_2
    L9_2 = {}
    L9_2.type = "festive_progress"
    L10_2 = A0_2.progress
    L9_2.value = L10_2
    L9_2.count = A2_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A2_2
  L4_2 = A2_2.get_info
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.need_reset
  L10_2 = L5_2
  L9_2 = L5_2.server_time
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  if not L7_2 then
    L7_2 = L3_1.take_festive_quest
    L8_2 = {}
    L9_2 = L4_2.id
    L8_2.id = L9_2
    L7_2 = L7_2(L8_2)
    L9_2 = L5_2
    L8_2 = L5_2.execute_drop
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = A0_2.thread
      L10_2 = L9_2
      L9_2 = L9_2.AddThread
      
      function L11_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L0_3 = A0_2.window
        L0_3 = L0_3.action_info
        L1_3 = {}
        L2_3 = L0_3.def
        L2_3 = L2_3.id
        L1_3.season_id = L2_3
        L2_3 = L4_2.id
        L1_3.quest_id = L2_3
        L2_3 = L4_2.variant
        L1_3.variant = L2_3
        L2_3 = L5_2.model
        L2_3 = L2_3.actions
        L2_3 = L2_3.festive_event
        L3_3 = L2_3
        L2_3 = L2_3.get_current_progress
        L2_3 = L2_3(L3_3)
        L1_3.progress = L2_3
        L2_3 = L12_1
        L3_3 = L1_3
        L4_3 = L7_2.rewards
        if not L4_3 then
          L4_3 = {}
        end
        L5_3 = L7_2.festive_road_progress
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = L7_2.festive_items
        if L2_3 then
          L2_3 = L7_2.festive_items
          L2_3 = L2_3[1]
          if L2_3 then
            L2_3 = A0_2.window
            L2_3 = L2_3._controller
            L3_3 = L2_3
            L2_3 = L2_3.can_join
            L2_3, L3_3 = L2_3(L3_3)
            if L2_3 then
              L4_3 = require
              L5_3 = "window.guild.festive_event.elements_opening_modal"
              L4_3 = L4_3(L5_3)
              L5_3 = L4_3
              L6_3 = L7_2.festive_items
              L7_3 = L8_2
              L8_3 = false
              L9_3 = A0_2._reskin
              L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
              L7_3 = L5_3
              L6_3 = L5_3.show
              L6_3(L7_3)
              L7_3 = L5_3
              L6_3 = L5_3.wait_close
              L6_3(L7_3)
            end
          end
        end
        L2_3 = L7_2.festive_road_progress
        if L2_3 then
          L2_3 = L7_2.festive_road_progress
          if 0 < L2_3 then
            L2_3 = A0_2.window
            L3_3 = L2_3
            L2_3 = L2_3.show_progress_drop
            L4_3 = L7_2.festive_road_progress
            L5_3 = A1_2
            L6_3 = A0_2.trophy_road
            L7_3 = L6_3
            L6_3 = L6_3.get_progress_widget
            L6_3, L7_3, L8_3, L9_3 = L6_3(L7_3)
            L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
          end
        end
        L2_3 = L8_2
        L3_3 = L2_3
        L2_3 = L2_3.free
        L2_3(L3_3)
        L2_3 = A3_2
        L3_3 = L2_3
        L2_3 = L2_3.anim_update
        L4_3 = A1_2
        L2_3(L3_3, L4_3)
      end
      
      L9_2(L10_2, L11_2)
    end
  end
end

L9_1.try_take_quest = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.list
  L3_2 = L2_2
  L2_2 = L2_2.getWidgetByIndex
  L4_2 = A1_2 - 1
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.items
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    return
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.state
  L6_2 = L1_1.quest_state
  L6_2 = L6_2.taken
  if L5_2 ~= L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L8_2 = L2_2
    L7_2 = L2_2.findWidget
    L9_2 = "restart_button"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["shop.item_locked"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.try_restart_quest
  L7_2 = L2_2
  L8_2 = L4_2
  L9_2 = L3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L9_1.on_item_restart_click = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A2_2
  L4_2 = A2_2.get_info
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L6_2 = L3_1.restart_festive_quest
  L7_2 = {}
  L8_2 = L4_2.id
  L7_2.id = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.thread
    L9_2 = L8_2
    L8_2 = L8_2.AddThread
    
    function L10_2()
      local L0_3, L1_3, L2_3
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.free
      L0_3(L1_3)
      L0_3 = A3_2
      L1_3 = L0_3
      L0_3 = L0_3.hide_anim
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
      L0_3 = A0_2._anim_thread
      if not L0_3 then
        L0_3 = Sandbox
        L0_3 = L0_3.LuaThread
        
        function L1_3()
          local L0_4, L1_4, L2_4
          A0_2._lock = true
          while true do
            L0_4 = A0_2.wait_quests
            if not (0 < L0_4) then
              L0_4 = A0_2.hide_quests
              if not (0 < L0_4) then
                break
              end
            end
            L0_4 = coroutine
            L0_4 = L0_4.yield
            L1_4 = 0.2
            L0_4(L1_4)
          end
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.fill_data
          L2_4 = true
          L0_4(L1_4, L2_4)
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.update_ui
          L0_4(L1_4)
          L0_4 = A3_2
          L1_4 = L0_4
          L0_4 = L0_4.show_anim
          L2_4 = A1_2
          L0_4(L1_4, L2_4)
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.update_content
          L0_4(L1_4)
          A0_2._lock = nil
          A0_2._anim_thread = nil
        end
        
        L0_3 = L0_3(L1_3)
        A0_2._anim_thread = L0_3
        L0_3 = A0_2.window
        L0_3 = L0_3.thread
        L1_3 = L0_3
        L0_3 = L0_3.AddThread
        L2_3 = A0_2._anim_thread
        L0_3(L1_3, L2_3)
      end
    end
    
    L8_2(L9_2, L10_2)
  end
end

L9_1.try_restart_quest = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.need_notification
    L1_2 = L1_2(L2_2)
  end
  L2_2 = L1_2 or L2_2
  if not L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.has_complete
    L2_2 = L2_2(L3_2)
  end
  return L2_2
end

L9_1.get_need_notification = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._lock
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L9_1.on_show_modal = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_quest_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_quest_popup = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_pass_bnt_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_daily_timer
  L2_2(L3_2)
end

L9_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = nil
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "active_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "empty_timer"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.visible
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.findWidget
    L8_2 = "timer_caption"
    L6_2 = L6_2(L7_2, L8_2)
    L3_2 = L6_2
    L5_2.visible = false
  else
    L3_2 = L5_2
    L5_2.visible = true
  end
  L7_2 = L1_2
  L6_2 = L1_2.get_reset_time
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 - L7_2
  if L6_2 <= 0 then
    L6_2 = 0
  end
  L7_2 = L8_1.timediff_tostring
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L3_2.caption = L7_2
end

L9_1.update_daily_timer = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._anim_thread
  if L1_2 then
    L1_2 = A0_2.window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._anim_thread
    L1_2(L2_2, L3_2)
    L1_2 = A0_2._anim_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._anim_thread = nil
    A0_2._lock = nil
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = A0_2.list
    L1_3 = ipairs
    L2_3 = A0_2.items
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L7_3 = L0_3
      L6_3 = L0_3.getWidgetByIndex
      L8_3 = L4_3 - 1
      L6_3 = L6_3(L7_3, L8_3)
      L8_3 = L5_3
      L7_3 = L5_3.hide_anim
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
    end
    L1_3 = coroutine
    L1_3 = L1_3.yield
    L2_3 = 0.2
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_data
    L3_3 = true
    L1_3(L2_3, L3_3)
    L1_3 = ipairs
    L2_3 = A0_2.items
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L7_3 = L0_3
      L6_3 = L0_3.getWidgetByIndex
      L8_3 = L4_3 - 1
      L6_3 = L6_3(L7_3, L8_3)
      L8_3 = L5_3
      L7_3 = L5_3.hide
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
    end
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_ui
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.update_content
    L1_3(L2_3)
    L1_3 = ipairs
    L2_3 = A0_2.items
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L7_3 = L0_3
      L6_3 = L0_3.getWidgetByIndex
      L8_3 = L4_3 - 1
      L6_3 = L6_3(L7_3, L8_3)
      L8_3 = L5_3
      L7_3 = L5_3.show_anim
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
    end
    A0_2._anim_thread = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._anim_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._anim_thread
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.update_dots
  L1_2(L2_2)
end

L9_1.update_daily_quests = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == "update_festive_daily_quests" then
      L8_2 = A0_2
      L7_2 = A0_2.update_daily_quests
      L7_2(L8_2)
    end
  end
end

L9_1.process_events = L13_1
return L9_1
