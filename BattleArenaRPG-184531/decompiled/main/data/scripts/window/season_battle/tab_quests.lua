local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_fill"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.season_battle.base_quest_item"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.season_battle.daily_quest_item"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.season_battle.static_quest_item"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L16_1 = require
L17_1 = "ui.tab_page_base"
L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1 = L16_1(L17_1)
L15_1 = L15_1(L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1)
L16_1 = "bp_quest"

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/season_battle/tab_quests.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "quests"
  L2_2 = {}
  A0_2.items = L2_2
end

L15_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L10_1
  L4_2 = L1_2
  L3_2 = L1_2.loadLayout
  L5_2 = "ui/season_battle/simple_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.notification_popup = L2_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.current_week
  L2_2 = L2_2(L3_2)
  A0_2.current_week = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_daily
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_completed
  L2_2(L3_2)
end

L15_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._take_thread
  if L1_2 then
    L1_2 = A0_2._take_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._take_thread = nil
  end
  L1_2 = L15_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L15_1.on_hide = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.state
  L4_2 = L2_1.quest_state
  L4_2 = L4_2.active
  if L3_2 == L4_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A1_2.active
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = L2_2.state
    L4_2 = L2_1.quest_state
    L4_2 = L4_2.complete
    if L3_2 == L4_2 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A1_2.complete
      L5_2 = A0_2
      L3_2(L4_2, L5_2)
    else
      L3_2 = L2_2.state
      L4_2 = L2_1.quest_state
      L4_2 = L4_2.taken
      if L3_2 == L4_2 then
        L3_2 = table
        L3_2 = L3_2.insert
        L4_2 = A1_2.taken
        L5_2 = A0_2
        L3_2(L4_2, L5_2)
      else
        L3_2 = L2_2.state
        L4_2 = L2_1.quest_state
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

function L18_1(...)
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L0_2 = {}
  L1_2 = {}
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = ...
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
  L1_2[14] = L15_2
  L2_2 = 4
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L0_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  return L0_2
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_daily_quests
  L3_2 = L2_2
  L2_2 = L2_2.get_visible_quests
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.season_static_quests
  L5_2 = L4_2
  L4_2 = L4_2.get_visible_quests
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = {}
  L5_2.active = L6_2
  L6_2 = {}
  L5_2.complete = L6_2
  L6_2 = {}
  L5_2.taken = L6_2
  L6_2 = {}
  L7_2 = {}
  L6_2.active = L7_2
  L7_2 = {}
  L6_2.complete = L7_2
  L7_2 = {}
  L6_2.inactive = L7_2
  L7_2 = {}
  L6_2.taken = L7_2
  L7_2 = pairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L17_1
    L13_2 = L13_1
    L14_2 = A0_2
    L15_2 = L11_2
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L5_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = {}
  L8_2 = L3_1.instance
  L8_2 = L8_2.video_ad
  L9_2 = L8_2
  L8_2 = L8_2.is_enabled
  L10_2 = L16_1
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 and L3_2 then
    L8_2 = L1_1.season_battle_settings
    L8_2 = L8_2.daily_quests_count
    L9_2 = L3_2.state
    L10_2 = L2_1.quest_state
    L10_2 = L10_2.active
    if L9_2 == L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L5_2.active
      L11_2 = L13_1
      L12_2 = A0_2
      L13_2 = L3_2
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    else
      L9_2 = L3_2.state
      L10_2 = L2_1.quest_state
      L10_2 = L10_2.complete
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L5_2.complete
        L11_2 = 1
        L12_2 = L13_1
        L13_2 = A0_2
        L14_2 = L3_2
        L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L12_2(L13_2, L14_2)
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      else
        L9_2 = L3_2.state
        L10_2 = L2_1.quest_state
        L10_2 = L10_2.taken
        if L9_2 == L10_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L5_2.taken
          L11_2 = 1
          L12_2 = L13_1
          L13_2 = A0_2
          L14_2 = L3_2
          L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L12_2(L13_2, L14_2)
          L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        end
      end
    end
    L9_2 = 0
    L10_2 = false
    L11_2 = ipairs
    L12_2 = {}
    L13_2 = L5_2.complete
    L14_2 = L5_2.active
    L15_2 = L5_2.taken
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L12_2[3] = L15_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = ipairs
      L17_2 = L15_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = L1_1.season_battle_settings
        L21_2 = L21_2.daily_quests_count
        if L9_2 < L21_2 then
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L7_2
          L23_2 = L20_2
          L21_2(L22_2, L23_2)
          L21_2 = L20_2.id
          L22_2 = L3_2.id
          if L21_2 == L22_2 then
            L10_2 = true
          end
        end
        L9_2 = L9_2 + 1
      end
    end
    if not L10_2 then
      L11_2 = L3_2.state
      L12_2 = L2_1.quest_state
      L12_2 = L12_2.active
      if L11_2 == L12_2 and L3_2 then
        goto lbl_141
        L11_2 = L3_2 or L11_2
      end
    end
    L11_2 = nil
    ::lbl_141::
    A0_2._video_quest = L11_2
  end
  L8_2 = pairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L17_1
    L14_2 = L14_1
    L15_2 = A0_2
    L16_2 = L12_2.model
    L17_2 = L12_2.category
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L6_2
    L13_2(L14_2, L15_2)
  end
  L8_2 = L3_1.instance
  L9_2 = L8_2.model
  L9_2 = L9_2.season_battle
  L10_2 = L9_2
  L9_2 = L9_2.get_season_info
  L9_2 = L9_2(L10_2)
  L10_2 = L9_2.weeks
  L11_2 = L9_2.weeks
  L11_2 = #L11_2
  L10_2 = L10_2[L11_2]
  L10_2 = L10_2.id
  L11_2 = {}
  L12_2 = #L7_2
  L12_2 = L7_2 or L12_2
  if not (0 < L12_2) or not L7_2 then
    L12_2 = L18_1
    L13_2 = L5_2.complete
    L14_2 = L5_2.active
    L15_2 = L5_2.taken
    L12_2 = L12_2(L13_2, L14_2, L15_2)
  end
  L11_2.daily = L12_2
  L12_2 = L18_1
  L13_2 = L6_2.complete
  L14_2 = L6_2.active
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.static = L12_2
  L12_2 = A0_2.current_week
  L12_2 = L12_2.id
  if L10_2 > L12_2 then
    L12_2 = L18_1
    L13_2 = L6_2.inactive
    L12_2 = L12_2(L13_2)
    if L12_2 then
      goto lbl_193
    end
  end
  L12_2 = {}
  ::lbl_193::
  L11_2.future = L12_2
  L12_2 = L18_1
  L13_2 = L6_2.taken
  L12_2 = L12_2(L13_2)
  L11_2.taken = L12_2
  A0_2.items = L11_2
end

L15_1.fill_data = L19_1
L19_1 = {}
L20_1 = "daily"
L21_1 = "static"
L22_1 = "future"
L23_1 = "taken"
L19_1[1] = L20_1
L19_1[2] = L21_1
L19_1[3] = L22_1
L19_1[4] = L23_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L1_2 = L0_1.class
  L2_2 = L8_1.scroll_list_with_popup_delegate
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
  L2_2 = {}
  A0_2.lists = L2_2
  L2_2 = {}
  A0_2.containers = L2_2
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L19_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L11_2 = "_container"
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.findWidget
    L11_2 = "list"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_1.setup_scroll_list_as_static_container
    L11_2 = L9_2
    L10_2(L11_2)
    L10_2 = L1_2
    L11_2 = L7_2
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.delegate = L10_2
    L10_2 = A0_2.items
    L10_2 = L10_2[L7_2]
    L10_2 = #L10_2
    L10_2 = 0 < L10_2
    L8_2.visible = L10_2
    L10_2 = A0_2.lists
    L10_2[L7_2] = L9_2
    L10_2 = A0_2.containers
    L10_2[L7_2] = L8_2
    L10_2 = A0_2.items
    L10_2 = L10_2[L7_2]
    L10_2 = #L10_2
    L2_2 = L2_2 + L10_2
  end
  L3_2 = A0_2.scrollPos
  if not L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.IntPoint
    L4_2 = 0
    L5_2 = 0
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.scrollPos = L3_2
  end
  L3_2 = A0_2.area
  L4_2 = A0_2.scrollPos
  L3_2.scrollPos = L4_2
  L3_2 = A0_2.area
  L4_2 = L3_2
  L3_2 = L3_2.scrollComplete
  
  function L5_2(A0_3, A1_3)
    A0_2.scrollPos = A1_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "empty_message"
  L3_2 = L3_2(L4_2, L5_2)
  if L2_2 == 0 then
    L4_2 = TRSTR
    L4_2 = L4_2["quests.empty"]
    L3_2.caption = L4_2
    L3_2.visible = true
  else
    L3_2.visible = false
  end
end

L15_1.setup_ui = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._lock_update
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.fill_data
    L1_2(L2_2)
    L1_2 = 0
    L2_2 = 10
    L3_2 = 86
    L4_2 = ipairs
    L5_2 = L19_1
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.containers
      L9_2 = L9_2[L8_2]
      L10_2 = A0_2.lists
      L10_2 = L10_2[L8_2]
      L11_2 = A0_2.items
      L11_2 = L11_2[L8_2]
      L11_2 = #L11_2
      if 0 < L11_2 then
        L11_2 = math
        L11_2 = L11_2.floor
        L12_2 = A0_2.items
        L12_2 = L12_2[L8_2]
        L12_2 = #L12_2
        L12_2 = L12_2 + 1
        L12_2 = L12_2 / 2
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2 * L3_2
        L11_2 = L11_2 + 2
        L12_2 = 0
        L14_2 = L9_2
        L13_2 = L9_2.findWidget
        L15_2 = "group_caption"
        L13_2 = L13_2(L14_2, L15_2)
        if L13_2 then
          L14_2 = L13_2.left
          L15_2 = L13_2.textSize
          L15_2 = L15_2.width
          L14_2 = L14_2 + L15_2
          L12_2 = L14_2 + 2
        end
        L14_2 = math
        L14_2 = L14_2.max
        L15_2 = L11_2
        L16_2 = L12_2
        L14_2 = L14_2(L15_2, L16_2)
        L11_2 = L14_2
        L14_2 = {}
        L15_2 = L11_2
        L16_2 = L10_2.height
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L10_2.size = L14_2
        L14_2 = L10_2.size
        L10_2.canvasSize = L14_2
        L14_2 = {}
        L15_2 = L1_2
        L16_2 = L9_2.top
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L9_2.position = L14_2
        L14_2 = {}
        L15_2 = L11_2
        L16_2 = L9_2.height
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L9_2.size = L14_2
        L14_2 = L1_2 + L11_2
        L1_2 = L14_2 + L2_2
        L15_2 = L10_2
        L14_2 = L10_2.redrawAllItems
        L14_2(L15_2)
      end
    end
    L4_2 = A0_2.area
    L5_2 = {}
    L6_2 = math
    L6_2 = L6_2.max
    L7_2 = 20
    L8_2 = L1_2 - L2_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.area
    L7_2 = L7_2.canvasSize
    L7_2 = L7_2.height
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.canvasSize = L5_2
  end
end

L15_1.update_content = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L15_1.get_need_notification = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  A0_2._lock_update = true
  L3_2 = A1_2.category
  if L3_2 == "daily" then
    L3_2 = L4_1.take_season_daily_quest
    L4_2 = {}
    L5_2 = A1_2.id
    L4_2.id = L5_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = L4_1.take_season_quest
  L4_2 = {}
  L5_2 = A1_2.id
  L4_2.id = L5_2
  L3_2 = L3_2(L4_2)
  ::lbl_17::
  if L3_2 then
    L4_2 = L3_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A1_2.category
      if L5_2 == "daily" then
        L5_2 = "daily"
        if L5_2 then
          goto lbl_32
        end
      end
      L5_2 = "static"
      ::lbl_32::
      L6_2 = L3_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.season_battle
      L7_2 = L6_2
      L6_2 = L6_2.current_week
      L6_2 = L6_2(L7_2)
      L8_2 = A1_2
      L7_2 = A1_2.get_info
      L7_2 = L7_2(L8_2)
      L9_2 = L7_2
      L8_2 = L7_2.get_variant_def
      L8_2 = L8_2(L9_2)
      L9_2 = {}
      L10_2 = "battle_pass"
      L9_2.k1 = L5_2
      L11_2 = A1_2.def
      L11_2 = L11_2.progress_type
      L9_2.k2 = L11_2
      L11_2 = A1_2.category
      L9_2.k3 = L11_2
      L11_2 = L6_2.season_id
      L9_2.type = L11_2
      L11_2 = L6_2.id
      L9_2.sub_type = L11_2
      L11_2 = A1_2.id
      L9_2.item = L11_2
      L11_2 = L8_2.level_from
      L9_2.value = L11_2
      L9_2.count = 1
      L9_2[1] = L10_2
      L10_2 = application
      L10_2 = L10_2.stat
      L11_2 = L10_2
      L10_2 = L10_2.send_event
      L12_2 = "quests_complete"
      L13_2 = L9_2
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = {}
      L11_2 = "battle_pass"
      L10_2.k1 = L5_2
      L12_2 = A1_2.def
      L12_2 = L12_2.progress_type
      L10_2.k2 = L12_2
      L12_2 = A1_2.category
      L10_2.k3 = L12_2
      L12_2 = L6_2.season_id
      L10_2.type = L12_2
      L12_2 = L6_2.id
      L10_2.sub_type = L12_2
      L10_2.item = "battle_pass_progress"
      L12_2 = L5_1.get_stat_battle_pass_level
      L12_2 = L12_2()
      L10_2.n1 = L12_2
      L12_2 = L8_2.reward_amount
      L10_2.count = L12_2
      L12_2 = L3_1.instance
      L12_2 = L12_2.model
      L12_2 = L12_2.season_battle
      L12_2 = L12_2.state
      L12_2 = L12_2.progress
      L10_2.value = L12_2
      L10_2[1] = L11_2
      L11_2 = application
      L11_2 = L11_2.stat
      L12_2 = L11_2
      L11_2 = L11_2.send_event
      L13_2 = "gain"
      L14_2 = L10_2
      L11_2(L12_2, L13_2, L14_2)
      L12_2 = A2_2
      L11_2 = A2_2.findWidget
      L13_2 = "reward_container"
      L11_2 = L11_2(L12_2, L13_2)
      L13_2 = L11_2
      L12_2 = L11_2.getChildAt
      L14_2 = 0
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L8_1.absolute_center
      L14_2 = L12_2
      L13_2 = L13_2(L14_2)
      L14_2 = A0_2.window
      L15_2 = L14_2
      L14_2 = L14_2.drop_progress
      L16_2 = L13_2
      L18_2 = L7_2
      L17_2 = L7_2.get_reward_amount
      L17_2, L18_2 = L17_2(L18_2)
      L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = ui_event_sound
      L15_2 = "tap_gui"
      L14_2(L15_2)
      L15_2 = L4_2
      L14_2 = L4_2.free
      L14_2(L15_2)
    end
  end
  A0_2._lock_update = false
end

L15_1.get_reward = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.update_at
  if L2_2 then
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.update_at
    if L2_2 > L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_daily
      L3_2(L4_2)
    end
  end
  L2_2 = A0_2.update_notification_popup
  if L2_2 then
    L2_2 = A0_2.time
    if not L2_2 then
      L2_2 = 0
    end
    L2_2 = L2_2 - A1_2
    A0_2.time = L2_2
    L2_2 = A0_2.time
    if L2_2 < 0 then
      L2_2 = A0_2.time
      L2_2 = L2_2 + 1
      A0_2.time = L2_2
      L3_2 = A0_2
      L2_2 = A0_2.update_notification_popup
      L2_2(L3_2)
    end
  end
end

L15_1.update = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.absoluteLeft
  L3_2 = L3_2 - A2_2
  L4_2 = 200
  L5_2 = 0.5
  while 5 < L3_2 and 0 < L5_2 do
    L6_2 = A0_2.scrollPos
    L7_2 = coroutine
    L7_2 = L7_2.yield
    L7_2 = L7_2()
    L5_2 = L5_2 - L7_2
    L8_2 = L4_2 * L7_2
    if L3_2 < L8_2 then
      L8_2 = L3_2
    end
    L9_2 = L6_2.left
    L9_2 = L9_2 - L8_2
    L6_2.left = L9_2
    L9_2 = A0_2.area
    L9_2.scrollPos = L6_2
    L9_2 = A1_2.absoluteLeft
    L3_2 = L9_2 - A2_2
  end
  ax_time = 0.5
  while L3_2 < -5 and 0 < L5_2 do
    L6_2 = A0_2.scrollPos
    L7_2 = coroutine
    L7_2 = L7_2.yield
    L7_2 = L7_2()
    L8_2 = L4_2 * L7_2
    L5_2 = L5_2 - L7_2
    L9_2 = -L3_2
    if L8_2 > L9_2 then
      L8_2 = -L3_2
    end
    L9_2 = L6_2.left
    L9_2 = L9_2 + L8_2
    L6_2.left = L9_2
    L9_2 = A0_2.area
    L9_2.scrollPos = L6_2
    L9_2 = A1_2.absoluteLeft
    L3_2 = L9_2 - A2_2
  end
end

L15_1.move_scroll = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = "daily"
  L3_2 = "static"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = A0_2._take_thread
  if L2_2 then
    L2_2 = A0_2._take_thread
    L3_2 = L2_2
    L2_2 = L2_2.Clear
    L2_2(L3_2)
  end
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3
    L0_3 = L0_1.pause
    L1_3 = 0.2
    L0_3(L1_3)
    L0_3 = false
    A0_2._lock_update = true
    L1_3 = A0_2.area
    L1_3.manualScroll = false
    L1_3 = ipairs
    L2_3 = L1_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = A0_2.lists
      L6_3 = L6_3[L5_3]
      L7_3 = A0_2.items
      L7_3 = L7_3[L5_3]
      L8_3 = ipairs
      L9_3 = L7_3
      L8_3, L9_3, L10_3 = L8_3(L9_3)
      for L11_3, L12_3 in L8_3, L9_3, L10_3 do
        L14_3 = L12_3
        L13_3 = L12_3.get_info
        L13_3 = L13_3(L14_3)
        L14_3 = L13_3.state
        L15_3 = L2_1.quest_state
        L15_3 = L15_3.complete
        if L14_3 == L15_3 then
          L15_3 = L6_3
          L14_3 = L6_3.getWidgetByIndex
          L16_3 = L11_3 - 1
          L14_3 = L14_3(L15_3, L16_3)
          if L14_3 then
            L15_3 = A0_2.area
            L15_3 = L15_3.absoluteLeft
            L16_3 = A0_2.area
            L16_3 = L16_3.width
            L16_3 = L16_3 * 0.5
            L15_3 = L15_3 + L16_3
            L16_3 = L14_3.width
            L16_3 = L16_3 * 0.5
            L15_3 = L15_3 - L16_3
            L16_3 = A0_2
            L17_3 = L16_3
            L16_3 = L16_3.move_scroll
            L18_3 = L14_3
            L19_3 = L15_3
            L16_3(L17_3, L18_3, L19_3)
            if L5_3 == "daily" then
              L16_3 = A0_2._video_quest
              if L16_3 then
                L17_3 = L12_3
                L16_3 = L12_3.animate_pick
                L18_3 = A0_2.window
                L19_3 = L14_3
                L20_3 = A0_2._video_quest
                L16_3(L17_3, L18_3, L19_3, L20_3)
                A0_2._video_quest = nil
            end
            else
              L17_3 = L12_3
              L16_3 = L12_3.animate_pick
              L18_3 = A0_2.window
              L19_3 = L14_3
              L16_3(L17_3, L18_3, L19_3)
            end
            L16_3 = A0_2
            L17_3 = L16_3
            L16_3 = L16_3.get_reward
            L18_3 = L12_3
            L19_3 = L14_3
            L16_3(L17_3, L18_3, L19_3)
            L0_3 = true
            L16_3 = L0_1.pause
            L17_3 = 0.8
            L16_3(L17_3)
          end
        end
      end
    end
    A0_2._lock_update = false
    L1_3 = A0_2.area
    L1_3.manualScroll = true
    if L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_content
      L1_3(L2_3)
    end
  end
  
  L2_2 = L2_2(L3_2)
  A0_2._take_thread = L2_2
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._take_thread
  L2_2(L3_2, L4_2)
end

L15_1.check_completed = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.get_season_info
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = ipairs
  L4_2 = L2_2.weeks
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.quests
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.id
      if L13_2 == A1_2 then
        return L7_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L15_1.find_quest_week = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L5_2 = L4_2.get_info
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_video_quest
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L6_2 = L5_2.state
    L7_2 = L2_1.quest_state
    L7_2 = L7_2.active
    if L6_2 == L7_2 then
      L7_2 = A0_2
      L6_2 = A0_2.view_video
      L8_2 = L3_2
      L9_2 = L4_2
      L6_2(L7_2, L8_2, L9_2)
  end
  else
    L7_2 = A0_2
    L6_2 = A0_2.show_popup
    L8_2 = L3_2
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

L15_1.item_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.video_ad
  L4_2 = L3_2
  L3_2 = L3_2.is_available
  L5_2 = L16_1
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "option_click"
    L7_2 = {}
    L7_2.mechanics = "video_adv"
    L8_2 = L16_1
    L7_2.k1 = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L2_2.video_ad
    L5_2 = L4_2
    L4_2 = L4_2.show_ad
    L6_2 = L16_1
    L7_2 = {}
    L4_2(L5_2, L6_2, L7_2)
  else
    A0_2.update_notification_popup = nil
    L4_2 = A0_2.notification_popup
    L5_2 = L4_2
    L4_2 = L4_2.show_on_widget
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["video_offer.not_available"]
    L4_2(L5_2, L6_2, L7_2)
  end
end

L15_1.view_video = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A2_2
  L3_2 = A2_2.get_info
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.state
  L6_2 = L3_2
  L5_2 = L3_2.get_progress_target
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_reward_amount
  L6_2 = L6_2(L7_2)
  L7_2 = nil
  L8_2 = L2_1.quest_state
  L8_2 = L8_2.active
  if L4_2 == L8_2 then
    L8_2 = TRSTR
    L8_2 = L8_2.icon_season_progress
    L9_2 = L7_1.int_to_string
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L6_2
    L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    L8_2 = L8_2 .. L9_2
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L12_2 = "season_quest."
    L13_2 = A2_2.id
    L14_2 = ".descr"
    L12_2 = L12_2 .. L13_2 .. L14_2
    L11_2 = L11_2[L12_2]
    L12_2 = L7_1.int_to_string
    L13_2 = L5_2
    L12_2 = L12_2(L13_2)
    L10_2.progress_target = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = [[


]]
    L11_2 = "#0FE7FF"
    L12_2 = TRSTR
    L12_2 = L12_2["season_battle.reward_label"]
    L13_2 = "#FFFFFF"
    L14_2 = L8_2
    L7_2 = L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2 .. L14_2
  else
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.taken
    if L4_2 == L8_2 then
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L11_2 = "season_quest."
      L12_2 = A2_2.id
      L13_2 = ".descr"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2 = L10_2[L11_2]
      L11_2 = L7_1.int_to_string
      L12_2 = L5_2
      L11_2 = L11_2(L12_2)
      L9_2.progress_target = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L9_2 = [[


]]
      L10_2 = "#0FE7FF"
      L11_2 = TRSTR
      L11_2 = L11_2["season_battle.reward_taken"]
      L7_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
    else
      L8_2 = L2_1.quest_state
      L8_2 = L8_2.inactive
      if L4_2 == L8_2 then
        L9_2 = A0_2
        L8_2 = A0_2.find_quest_week
        L10_2 = A2_2.id
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = L8_2.start_at
        L10_2 = L8_2.id
        L11_2 = A0_2.current_week
        L11_2 = L11_2.id
        if L10_2 <= L11_2 then
          L10_2 = A0_2.current_week
          L10_2 = L10_2.next
          if L10_2 then
            L10_2 = A0_2.current_week
            L10_2 = L10_2.next
            L9_2 = L10_2.start_at
          else
            L10_2 = A0_2.notification_popup
            L11_2 = L10_2
            L10_2 = L10_2.hide
            L10_2(L11_2)
            return
          end
        end
        L10_2 = L6_1.timediff_tostring
        L11_2 = L3_1.instance
        L12_2 = L11_2
        L11_2 = L11_2.server_time
        L11_2 = L11_2(L12_2)
        L11_2 = L9_2 - L11_2
        L10_2 = L10_2(L11_2)
        L11_2 = L0_1.format
        L12_2 = {}
        L13_2 = TRSTR
        L13_2 = L13_2["season_battle.available_soon"]
        L12_2.time_left = L10_2
        L12_2[1] = L13_2
        L11_2 = L11_2(L12_2)
        L7_2 = L11_2
      else
        L8_2 = A0_2.notification_popup
        L9_2 = L8_2
        L8_2 = L8_2.hide
        L8_2(L9_2)
        return
      end
    end
  end
  A0_2.update_notification_popup = nil
  L8_2 = A2_2.category
  if L8_2 == "daily" then
    L8_2 = L3_1.instance
    L10_2 = L8_2
    L9_2 = L8_2.server_time
    L9_2 = L9_2(L10_2)
    L10_2 = L8_2.model
    L10_2 = L10_2.season_battle
    L11_2 = L10_2
    L10_2 = L10_2.get_daily_quests_refresh_time
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      function L11_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
        
        L1_3 = L8_2
        L2_3 = L1_3
        L1_3 = L1_3.server_time
        L1_3 = L1_3(L2_3)
        L2_3 = L10_2
        L2_3 = L2_3 - L1_3
        L3_3 = L7_2
        if 0 < L2_3 then
          L4_3 = L7_2
          L5_3 = "\n"
          L6_3 = L0_1.format
          L7_3 = {}
          L8_3 = TRSTR
          L8_3 = L8_3["exercises.update_after"]
          L9_3 = "#0FE7FF"
          L10_3 = L6_1.timediff_tostring
          L11_3 = L2_3
          L10_3 = L10_3(L11_3)
          L11_3 = "#FFFFFF"
          L9_3 = L9_3 .. L10_3 .. L11_3
          L7_3.time = L9_3
          L7_3[1] = L8_3
          L6_3 = L6_3(L7_3)
          L3_3 = L4_3 .. L5_3 .. L6_3
        end
        L4_3 = A0_3.notification_popup
        L5_3 = L4_3
        L4_3 = L4_3.setup_text
        L6_3 = L3_3
        L4_3(L5_3, L6_3)
      end
      
      A0_2.update_notification_popup = L11_2
    end
  else
    L8_2 = L2_1.quest_state
    L8_2 = L8_2.inactive
    if L4_2 == L8_2 then
      function L8_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        
        L2_3 = A0_3
        L1_3 = A0_3.find_quest_week
        L3_3 = A2_2.id
        L1_3 = L1_3(L2_3, L3_3)
        L2_3 = L1_3.start_at
        L3_3 = L1_3.id
        L4_3 = A0_3.current_week
        L4_3 = L4_3.id
        if L3_3 <= L4_3 then
          L3_3 = A0_3.current_week
          L3_3 = L3_3.next
          if L3_3 then
            L3_3 = A0_3.current_week
            L3_3 = L3_3.next
            L2_3 = L3_3.start_at
          else
            L3_3 = A0_3.notification_popup
            L4_3 = L3_3
            L3_3 = L3_3.hide
            L3_3(L4_3)
            return
          end
        end
        L3_3 = L6_1.timediff_tostring
        L4_3 = L3_1.instance
        L5_3 = L4_3
        L4_3 = L4_3.server_time
        L4_3 = L4_3(L5_3)
        L4_3 = L2_3 - L4_3
        L3_3 = L3_3(L4_3)
        L4_3 = A0_3.notification_popup
        L5_3 = L4_3
        L4_3 = L4_3.setup_text
        L6_3 = L0_1.format
        L7_3 = {}
        L8_3 = TRSTR
        L8_3 = L8_3["season_battle.available_soon"]
        L7_3.time_left = L3_3
        L7_3[1] = L8_3
        L6_3, L7_3, L8_3 = L6_3(L7_3)
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
      
      A0_2.update_notification_popup = L8_2
    end
  end
  L8_2 = A0_2.notification_popup
  L9_2 = L8_2
  L8_2 = L8_2.show_on_widget
  L10_2 = A1_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A0_2.update_notification_popup
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.update_notification_popup
    L8_2(L9_2)
    A0_2.time = 1
  end
end

L15_1.show_popup = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L15_1.update_quests = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.need_update_daily_quests
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    A0_2.update_at = nil
    L3_2 = L4_1.season_update_daily_quests
    L4_2 = {}
    L3_2 = L3_2(L4_2)
    L5_2 = L1_2
    L4_2 = L1_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = A0_2.notification_popup
      if L4_2 then
        L4_2 = A0_2.notification_popup
        L5_2 = L4_2
        L4_2 = L4_2.hide
        L4_2(L5_2)
      end
      A0_2.update_notification_popup = nil
      L5_2 = A0_2
      L4_2 = A0_2.update_quests
      L4_2(L5_2)
    end
  end
  L3_2 = L1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.get_daily_quests_refresh_time
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 and L2_2 < L3_2 then
    L4_2 = A0_2.update_at
    if L4_2 then
      L4_2 = A0_2.update_at
      if not (L3_2 < L4_2) then
        goto lbl_45
      end
    end
    A0_2.update_at = L3_2
  end
  ::lbl_45::
end

L15_1.update_daily = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_battle
  L3_2 = L2_2
  L2_2 = L2_2.current_week
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.video_ad_bp_quest_reward
  if not L3_2 then
    L3_2 = A1_2.video_ad_event
    if L3_2 then
      L3_2 = A1_2.video_ad_event
      L3_2 = L3_2 == "video_did_close"
    end
  end
  L4_2 = false
  if L2_2 then
    L5_2 = A0_2.current_week
    if L5_2 then
      L5_2 = A0_2.current_week
      if L2_2 ~= L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.update_quests
        L5_2(L6_2)
        A0_2.current_week = L2_2
        L4_2 = true
      end
    end
  end
  L5_2 = A1_2.video_ad_bp_quest_reward
  if not L5_2 then
    L5_2 = A1_2.video_ad_event
    if not L5_2 then
      goto lbl_45
    end
    L5_2 = A1_2.video_ad_event
    if L5_2 ~= "video_did_close" then
      goto lbl_45
    end
  end
  if not L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.update_quests
    L5_2(L6_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_completed
  L5_2(L6_2)
  ::lbl_45::
end

L15_1.process_events = L20_1
return L15_1
