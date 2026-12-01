local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L6_1 = "window.actions.military_missions.quest_item"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.military_missions.pass_panel"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.tab_page_base"
L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
L10_1 = 86

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/actions/military_missions/tab_quests.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "quests"
  L2_2 = {}
  A0_2.items = L2_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.reward_popup
  if not L1_2 then
    L1_2 = L7_1
    L2_2 = A0_2.root
    L3_2 = "military_missions"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.reward_popup = L1_2
  end
  A0_2.wait_quests = 0
  L1_2 = A0_2.pass_info_block
  if not L1_2 then
    L1_2 = L6_1
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2.pass_info_block = L1_2
    L1_2 = A0_2.pass_info_block
    L2_2 = L1_2
    L1_2 = L1_2.set_root_position
    L3_2 = {}
    L4_2 = 0
    L5_2 = 5
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L9_1.on_show = L11_1

function L11_1(A0_2)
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

L9_1.on_hide = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.military_quests
  return L1_2
end

L9_1.get_model = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.state
  L4_2 = L1_1.quest_state
  L4_2 = L4_2.active
  if L3_2 == L4_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A1_2.active
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = L2_2.state
    L4_2 = L1_1.quest_state
    L4_2 = L4_2.complete
    if L3_2 == L4_2 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A1_2.complete
      L5_2 = A0_2
      L3_2(L4_2, L5_2)
    else
      L3_2 = L2_2.state
      L4_2 = L1_1.quest_state
      L4_2 = L4_2.taken
      if L3_2 == L4_2 then
        L3_2 = table
        L3_2 = L3_2.insert
        L4_2 = A1_2.taken
        L5_2 = A0_2
        L3_2(L4_2, L5_2)
      else
        L3_2 = L2_2.state
        L4_2 = L1_1.quest_state
        L4_2 = L4_2.inactive
        if L3_2 == L4_2 then
          L4_2 = L2_2
          L3_2 = L2_2.check_achieve
          L5_2 = A0_2.category
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 then
            L3_2 = table
            L3_2 = L3_2.insert
            L4_2 = A1_2.inactive
            L5_2 = A0_2
            L3_2(L4_2, L5_2)
          end
        end
      end
    end
  end
end

function L12_1(...)
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L0_2 = {}
  L1_2 = {}
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = ...
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L1_2[4] = L5_2
  L1_2[5] = L6_2
  L1_2[6] = L7_2
  L1_2[7] = L8_2
  L1_2[8] = L9_2
  L1_2[9] = L10_2
  L1_2[10] = L11_2
  L1_2[11] = L12_2
  L1_2[12] = L13_2
  L1_2[13] = L14_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L0_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  return L0_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = A0_2.visible_quests
  if not L2_2 then
    L2_2 = L1_2.model
    L2_2 = L2_2.military_quests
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
  end
  L2_2 = {}
  L3_2 = {}
  L2_2.active = L3_2
  L3_2 = {}
  L2_2.complete = L3_2
  L3_2 = {}
  L2_2.taken = L3_2
  L3_2 = pairs
  L4_2 = A0_2.visible_quests
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L11_1
    L9_2 = L7_2
    L10_2 = L2_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = {}
  L4_2 = L12_1
  L5_2 = L2_2.complete
  L6_2 = L2_2.active
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.active = L4_2
  L4_2 = L12_1
  L5_2 = L2_2.taken
  L4_2 = L4_2(L5_2)
  L3_2.taken = L4_2
  A0_2.items = L3_2
end

L9_1.fill_data = L13_1
L13_1 = {}
L14_1 = "active"
L15_1 = "taken"
L13_1[1] = L14_1
L13_1[2] = L15_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.class
  L2_2 = L4_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3._init
    L4_3 = A0_3
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
    A0_3.key = A1_3
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L2_3 = A0_3.key
    L1_3 = L1_3[L2_3]
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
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
    L5_3 = A0_3.key
    L6_3 = A2_3 + 1
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L1_2.onItemClick = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A0_3.key
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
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
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3.window
      L1_4 = L0_4
      L0_4 = L0_4.on_item_take_click
      L2_4 = A0_3.key
      L3_4 = A2_3
      L3_4 = L3_4 + 1
      L0_4(L1_4, L2_4, L3_4)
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

L9_1.create_delegate = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_delegate
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  A0_2.lists = L2_2
  L2_2 = {}
  A0_2.containers = L2_2
  L2_2 = ipairs
  L3_2 = L13_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L10_2 = "_container"
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "list"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L4_1.setup_scroll_list_as_static_container
    L10_2 = L8_2
    L9_2(L10_2)
    L9_2 = L1_2
    L10_2 = L6_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.delegate = L9_2
    L9_2 = A0_2.items
    L9_2 = L9_2[L6_2]
    L9_2 = #L9_2
    L9_2 = 0 < L9_2
    L7_2.visible = L9_2
    L9_2 = A0_2.lists
    L9_2[L6_2] = L8_2
    L9_2 = A0_2.containers
    L9_2[L6_2] = L7_2
  end
end

L9_1.setup_ui = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L13_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.lists
    L6_2 = L6_2[L5_2]
    L8_2 = L6_2
    L7_2 = L6_2.updateData
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.redrawAllItems
    L7_2(L8_2)
    L7_2 = A0_2.containers
    L7_2 = L7_2[L5_2]
    L8_2 = A0_2.items
    L8_2 = L8_2[L5_2]
    L8_2 = #L8_2
    L8_2 = 0 < L8_2
    L7_2.visible = L8_2
  end
end

L9_1.update_ui = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.area
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "lists_cont"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.pass_info_block
  L3_2 = L2_2
  L2_2 = L2_2.get_offset
  L2_2 = L2_2(L3_2)
  L3_2 = 0
  L4_2 = 10
  L5_2 = ipairs
  L6_2 = L13_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.containers
    L10_2 = L10_2[L9_2]
    L11_2 = A0_2.lists
    L11_2 = L11_2[L9_2]
    L12_2 = A0_2.items
    L12_2 = L12_2[L9_2]
    L12_2 = #L12_2
    if 0 < L12_2 then
      L12_2 = math
      L12_2 = L12_2.floor
      L13_2 = A0_2.items
      L13_2 = L13_2[L9_2]
      L13_2 = #L13_2
      L13_2 = L13_2 + 1
      L13_2 = L13_2 / 2
      L12_2 = L12_2(L13_2)
      L13_2 = L10_1
      L12_2 = L12_2 * L13_2
      L12_2 = L12_2 + 2
      L14_2 = L10_2
      L13_2 = L10_2.findWidget
      L15_2 = "group_caption"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L13_2.textSize
      L14_2 = L14_2.width
      L14_2 = L14_2 + 6
      L15_2 = math
      L15_2 = L15_2.max
      L16_2 = L14_2
      L17_2 = L12_2
      L15_2 = L15_2(L16_2, L17_2)
      L12_2 = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L12_2
      L17_2 = L11_2.height
      L15_2 = L15_2(L16_2, L17_2)
      L11_2.size = L15_2
      L15_2 = L11_2.size
      L11_2.canvasSize = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntPoint
      L16_2 = L3_2
      L17_2 = L10_2.top
      L15_2 = L15_2(L16_2, L17_2)
      L10_2.position = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L12_2
      L17_2 = L10_2.height
      L15_2 = L15_2(L16_2, L17_2)
      L10_2.size = L15_2
      L15_2 = L3_2 + L12_2
      L3_2 = L15_2 + L4_2
      L16_2 = L11_2
      L15_2 = L11_2.redrawAllItems
      L15_2(L16_2)
    end
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2 - L4_2
  L7_2 = L1_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.size = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L2_2
  L7_2 = L1_2.top
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.position = L5_2
  L5_2 = A0_2.area
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L2_2 + L3_2
  L7_2 = L7_2 - L4_2
  L8_2 = A0_2.area
  L8_2 = L8_2.canvasSize
  L8_2 = L8_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.canvasSize = L6_2
end

L9_1.update_content = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.lists
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2
  L3_2 = L3_2.getWidgetByIndex
  L5_2 = A2_2 - 1
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.items
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L4_2 = A0_2.items
    L4_2 = L4_2[A1_2]
    L4_2 = L4_2[A2_2]
  end
  if not L4_2 then
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_popup_text
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_popup
    L9_2 = L3_2
    L8_2 = L3_2.findWidget
    L10_2 = "image"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L9_1.item_click = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.lists
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2
  L3_2 = L3_2.getWidgetByIndex
  L5_2 = A2_2 - 1
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.items
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L4_2 = A0_2.items
    L4_2 = L4_2[A1_2]
    L4_2 = L4_2[A2_2]
  end
  if not L4_2 then
    return
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_complete
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_popup
    L9_2 = L3_2
    L8_2 = L3_2.findWidget
    L10_2 = "take_button"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L9_2 = L9_2["shop.item_locked"]
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.try_take_quest
  L8_2 = L3_2
  L9_2 = L5_2
  L10_2 = L4_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end

L9_1.on_item_take_click = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = "military_missions_complete"
  L5_2 = A0_2.season_id
  L3_2.k1 = L5_2
  L5_2 = A0_2.quest_id
  L3_2.k2 = L5_2
  L5_2 = A0_2.variant
  L3_2.k3 = L5_2
  L3_2[1] = L4_2
  L4_2 = L8_1.stat_rewards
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
    L9_2.type = "glory"
    L10_2 = A0_2.progress
    L9_2.value = L10_2
    L9_2.count = A2_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A2_2
  L4_2 = A2_2.get_info
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L6_2 = L3_1.take_military_missions
  L7_2 = {}
  L8_2 = L4_2.id
  L7_2.id = L8_2
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.window
    L8_2 = L8_2._action
    L9_2 = {}
    L10_2 = L8_2.def
    L10_2 = L10_2.id
    L9_2.season_id = L10_2
    L10_2 = L4_2.id
    L9_2.quest_id = L10_2
    L10_2 = L4_2.variant
    L9_2.variant = L10_2
    L10_2 = L5_2.model
    L10_2 = L10_2.actions
    L10_2 = L10_2.military_missions
    L11_2 = L10_2
    L10_2 = L10_2.get_current_progress
    L10_2 = L10_2(L11_2)
    L9_2.progress = L10_2
    L10_2 = L14_1
    L11_2 = L9_2
    L12_2 = L6_2.rewards
    L13_2 = L6_2.military_road_progress
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L6_2.military_road_progress
    if L10_2 then
      L10_2 = L6_2.military_road_progress
      if 0 < L10_2 then
        L10_2 = A0_2.window
        L11_2 = L10_2
        L10_2 = L10_2.show_progress_drop
        L12_2 = L6_2.military_road_progress
        L13_2 = A1_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
    L10_2 = L4_1.drop_rewards_widget
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "reward_container"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L7_2
    L10_2(L11_2, L12_2)
    L11_2 = L7_2
    L10_2 = L7_2.free
    L10_2(L11_2)
    L11_2 = A3_2
    L10_2 = A3_2.anim_update
    L12_2 = A1_2
    L10_2(L11_2, L12_2)
    L11_2 = A2_2
    L10_2 = A2_2.get_info
    L10_2 = L10_2(L11_2)
    L4_2 = L10_2
    L10_2 = L4_2.state
    L11_2 = L1_1.quest_state
    L11_2 = L11_2.taken
    if L10_2 == L11_2 then
      L10_2 = A0_2._anim_thread
      if not L10_2 then
        L10_2 = Sandbox
        L10_2 = L10_2.LuaThread
        
        function L11_2()
          local L0_3, L1_3
          while true do
            L0_3 = A0_2.wait_quests
            if not (0 < L0_3) then
              break
            end
            L0_3 = coroutine
            L0_3 = L0_3.yield
            L1_3 = 0.2
            L0_3(L1_3)
          end
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.fill_data
          L0_3(L1_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_ui
          L0_3(L1_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_content
          L0_3(L1_3)
          A0_2._anim_thread = nil
        end
        
        L10_2 = L10_2(L11_2)
        A0_2._anim_thread = L10_2
        L10_2 = A0_2.window
        L10_2 = L10_2.thread
        L11_2 = L10_2
        L10_2 = L10_2.AddThread
        L12_2 = A0_2._anim_thread
        L10_2(L11_2, L12_2)
      end
    end
  end
end

L9_1.try_take_quest = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.has_complete
  return L1_2(L2_2)
end

L9_1.get_need_notification = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L9_1.on_close = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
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

L9_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pass_info_block
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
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

L9_1.on_buy_pass = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_window
  L1_2(L2_2)
end

L9_1.show_pass_modal = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.buy_pass
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.buy_pass = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_notification_popup = L15_1
return L9_1
