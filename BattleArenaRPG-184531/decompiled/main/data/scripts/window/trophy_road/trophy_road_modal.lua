local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.trophy_road.reward_item"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.commands"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.busy_indicator"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.trophy_road.reward_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.message_box"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.trophy_road.scroll_back"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.trophy_road.top_widget"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.trophy_road.acceleration_scroll"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L1_1
L17_1 = L17_1(L18_1)
L17_1.name = "trophy_road_modal"
L18_1 = "[trophy_road_modal]"
L19_1 = 100
L20_1 = 20
L21_1 = 1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/trophy_road/trophy_road_window.layout"
  A0_2.time = 1
  L1_2 = {}
  A0_2.reward_icon_anims = L1_2
end

L17_1._init = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.busy = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L1_2 = L1_2.rating
  A0_2.rating = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L1_2 = L1_2.max_rating
  A0_2.max_rating = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_next_rew
  L3_2 = A0_2.max_rating
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.next_reward = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road_rewards
  L2_2 = L1_2
  L1_2 = L1_2.get_last_arena_completed
  L1_2 = L1_2(L2_2)
  A0_2.last_arena_completed = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league
  L1_2 = L1_2(L2_2)
  A0_2.my_league = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road
  L3_2 = L1_2
  L2_2 = L1_2.get_id
  L2_2 = L2_2(L3_2)
  A0_2.current_id = L2_2
  L2_2 = L12_1
  L3_2 = A0_2.root
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.reward_popup = L2_2
  L2_2 = L7_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/season_battle/simple_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.timer_popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.create_top
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.scroll_to_current
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_bg
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2(L3_2)
end

L17_1.on_show = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L1_2 = L15_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2._top_widget = L1_2
  L1_2 = A0_2._top_widget
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L17_1.create_top = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2._scroll_back = L1_2
  L1_2 = A0_2._scroll_back
  L2_2 = L1_2
  L1_2 = L1_2.update
  L3_2 = 0
  L1_2(L2_2, L3_2)
end

L17_1.setup_bg = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road
  L3_2 = L1_2
  L2_2 = L1_2.need_rating_decrease
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L3_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.trophy_road
    L3_2 = L2_2
    L2_2 = L2_2.calc_new_arena_raiting
    L4_2 = A0_2.rating
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2
    L4_2 = "#ffffff"
    L5_2 = TRSTR
    L5_2 = L5_2.icon_sword
    L3_2 = L3_2 .. L4_2 .. L5_2
    return L3_2
  else
    L2_2 = ""
    return L2_2
  end
end

L17_1.get_next_rating = L22_1

function L22_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2(L2_2)
end

L17_1.on_show_modal = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_baloon_popup = L22_1

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.stop_item_scroll
  L3_2(L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.trophy_road_rewards
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.reward_popup
  L5_2 = L4_2
  L4_2 = L4_2.show
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = {}
  L8_2.show_status = true
  L10_2 = L3_2
  L9_2 = L3_2.is_taken
  L9_2 = L9_2(L10_2)
  L8_2.is_taken = L9_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L17_1.show_reward_popup = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.current_id
  if not L2_2 then
    return
  end
  L2_2 = L6_1.trophy_road_seasons
  L2_2 = L2_2.by_id
  L3_2 = A0_2.current_id
  L3_2 = L3_2 + 1
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    return
  end
  L3_2 = L6_1.trophy_road_seasons
  L3_2 = L3_2.by_id
  L4_2 = A0_2.current_id
  L4_2 = L4_2 + 1
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.from
  L3_2 = L3_2 - 1
  L4_2 = L3_2 - L1_2
  if L4_2 < 0 then
    L4_2 = 0
  end
  L5_2 = TRSTR
  L5_2 = L5_2["trophy_road.text_info.timer_text"]
  L6_2 = "\n"
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["#{clock_battle_icon}"]
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L8_2 = "  "
  L9_2 = L5_1.timediff_tostring
  L10_2 = L4_2
  L9_2 = L9_2(L10_2)
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L7_2 = A0_2
  L6_2 = A0_2.get_next_rating
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2
  L8_2 = "    "
  L9_2 = L6_2
  L7_2 = L7_2 .. L8_2 .. L9_2
  return L7_2
end

L17_1.set_info_text = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.current_id
  if not L1_2 then
    return
  end
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = pairs
  L2_2 = L6_1.trophy_road_rewards
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.items
    L8_2 = L8_1
    L9_2 = A0_2
    L10_2 = L5_2
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_gui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_progress
  L1_2(L2_2)
end

L17_1.fill_data = L22_1

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "HScroll"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.scroll_w
  if not L2_2 then
    L2_2 = L1_2
  end
  A0_2.scroll_w = L2_2
  L2_2 = A0_2.scroll_w
  L3_2 = L2_2
  L2_2 = L2_2.scrollBegin
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2.scroll_w
    L0_3 = L0_3.scroll
    A0_2._scroll_move = L0_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.stop_item_scroll
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scroll_w
  L3_2 = L2_2
  L2_2 = L2_2.scrollComplete
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    A0_2._scroll_move = nil
    A0_2.go_to_rating = nil
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_raiting_go
    L4_3 = A0_3
    L5_3 = A1_3.left
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.items
  L2_2 = #L2_2
  L2_2 = 0 < L2_2
  L1_2.visible = L2_2
  L2_2 = {}
  L3_2 = A0_2.items
  L2_2.data = L3_2
  L2_2.window = A0_2
  L3_2 = A0_2.scroll_w
  L2_2.list = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.data
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.data
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = L8_1
      L5_3 = L4_3
      L4_3 = L4_3.update_widget
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L2_3 = L8_1
    L3_3 = L2_3
    L2_3 = L2_3.create_widget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = L2_3
    L3_3 = L2_3.findWidget
    L5_3 = "normal_reward"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L2_3
    L4_3 = L2_3.findWidget
    L6_3 = "big_reward"
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = L3_3
    L5_3 = L3_3.findWidget
    L7_3 = "reward_bg"
    L5_3 = L5_3(L6_3, L7_3)
    L7_3 = L3_3
    L6_3 = L3_3.findWidget
    L8_3 = "reward_button"
    L6_3 = L6_3(L7_3, L8_3)
    L8_3 = L4_3
    L7_3 = L4_3.findWidget
    L9_3 = "reward_bg"
    L7_3 = L7_3(L8_3, L9_3)
    L9_3 = L4_3
    L8_3 = L4_3.findWidget
    L10_3 = "reward_button"
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = L9_1.setup_button_click
    L10_3 = L5_3
    
    function L11_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_bg_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L9_3(L10_3, L11_3)
    L9_3 = L9_1.setup_button_click
    L10_3 = L6_3
    
    function L11_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_btn_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L9_3(L10_3, L11_3)
    L9_3 = L9_1.setup_button_click
    L10_3 = L7_3
    
    function L11_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_bg_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L9_3(L10_3, L11_3)
    L9_3 = L9_1.setup_button_click
    L10_3 = L8_3
    
    function L11_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.on_btn_click
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L9_3(L10_3, L11_3)
    return L2_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.getItemData
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "reward_bg"
    L4_3 = L4_3(L5_3, L6_3)
    if L3_3 then
      L5_3 = A0_3.window
      L6_3 = L5_3
      L5_3 = L5_3.show_reward_popup
      L7_3 = L4_3
      L8_3 = L3_3.def
      L5_3(L6_3, L7_3, L8_3)
    end
  end
  
  L2_2.on_bg_click = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.getIndexByWidget
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.getItemData
    L5_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "area"
    L4_3 = L4_3(L5_3, L6_3)
    if L3_3 then
      L5_3 = A0_3.window
      L6_3 = L5_3
      L5_3 = L5_3.on_take_reward_bnt
      L7_3 = L4_3
      L8_3 = L3_3.def
      L5_3(L6_3, L7_3, L8_3)
    end
  end
  
  L2_2.on_btn_click = L3_2
  L3_2 = A0_2.scroll_w
  L3_2.delegate = L2_2
end

L17_1.setup_gui = L22_1

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L19_1
  L3_2 = L6_1.trophy_road_rewards
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L3_2 = L3_2 - 1
  L2_2 = L2_2 * L3_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.rating_target
    if A0_2 < L8_2 then
      if L6_2 == 1 then
        L8_2 = L19_1
        L8_2 = L8_2 / 2
        L9_2 = L7_2.rating_target
        L9_2 = A0_2 / L9_2
        L8_2 = L8_2 * L9_2
        L9_2 = L8_2 * 100
        L9_2 = L9_2 / L2_2
        return L9_2
      end
      L8_2 = L19_1
      L9_2 = L6_2 - 1.5
      L8_2 = L8_2 * L9_2
      L9_2 = L7_2.rating_target
      L10_2 = L6_2 - 1
      L10_2 = A1_2[L10_2]
      L10_2 = L10_2.rating_target
      L9_2 = L9_2 - L10_2
      L10_2 = L6_2 - 1
      L10_2 = A1_2[L10_2]
      L10_2 = L10_2.rating_target
      L10_2 = A0_2 - L10_2
      L11_2 = L19_1
      L12_2 = L10_2 / L9_2
      L11_2 = L11_2 * L12_2
      L8_2 = L8_2 + L11_2
      L11_2 = L8_2 * 100
      L11_2 = L11_2 / L2_2
      return L11_2
    end
  end
  L3_2 = L19_1
  L4_2 = #A1_2
  L4_2 = L4_2 - 0.5
  L3_2 = L3_2 * L4_2
  L4_2 = #A1_2
  L4_2 = A1_2[L4_2]
  L4_2 = L4_2.rating_target
  if A0_2 > L4_2 then
    L4_2 = L3_2 * 100
    L4_2 = L4_2 / L2_2
    L4_2 = L4_2 + 1
    return L4_2
  end
  L4_2 = L3_2 * 100
  L4_2 = L4_2 / L2_2
  return L4_2
end

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "progress_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.canvasSize
  L3_2 = L3_2.width
  L3_2 = L3_2 - 2
  L4_2 = L2_2.size
  L4_2 = L4_2.height
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.size = L5_2
  L5_2 = L3_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.trophy_road
  L6_2 = L5_2
  L5_2 = L5_2.get_max_rating
  L5_2, L6_2 = L5_2(L6_2)
  L7_2 = {}
  L7_2.widget = L2_2
  L8_2 = L19_1
  L9_2 = L6_1.trophy_road_rewards
  L9_2 = L9_2.by_id_sorted
  L9_2 = #L9_2
  L9_2 = L9_2 - 1
  L8_2 = L8_2 * L9_2
  L7_2.length = L8_2
  L8_2 = L22_1
  L9_2 = L6_2
  L10_2 = A0_2.items
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.total_progress = L8_2
  L8_2 = L22_1
  L9_2 = L5_2
  L10_2 = A0_2.items
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.old_progress = L8_2
  L8_2 = L9_1.setup_progress_overlay_widget
  L9_2 = L7_2
  L8_2(L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "rating_popup"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = nil
  L10_2 = nil
  L11_2 = L6_1.trophy_road_rewards
  L11_2 = L11_2.by_id_sorted
  L11_2 = L11_2[1]
  L11_2 = L11_2.rating_target
  if L6_2 < L11_2 then
    L12_2 = L8_2
    L11_2 = L8_2.changeWidgetSkin
    L13_2 = "nx_common_main_gui_button"
    L11_2(L12_2, L13_2)
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L8_2.width
    L13_2 = 32
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.size = L11_2
    L12_2 = L8_2
    L11_2 = L8_2.findWidget
    L13_2 = "rating_lable"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = 4
    L14_2 = 4
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L9_2 = 2
    L10_2 = 4
  else
    L12_2 = L8_2
    L11_2 = L8_2.changeWidgetSkin
    L13_2 = "ng_common_popup_up_center"
    L11_2(L12_2, L13_2)
    L11_2 = math
    L11_2 = L11_2.max
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = L7_2.length
    L14_2 = L7_2.total_progress
    L13_2 = L13_2 * L14_2
    L13_2 = L13_2 / 100
    L14_2 = L19_1
    L14_2 = L14_2 / 2
    L13_2 = L13_2 - L14_2
    L12_2 = L12_2(L13_2)
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L9_2 = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L8_2.width
    L13_2 = 36
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.size = L11_2
    L12_2 = L8_2
    L11_2 = L8_2.findWidget
    L13_2 = "rating_lable"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = 4
    L14_2 = 7
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L10_2 = 0
  end
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = L9_2
  L13_2 = 144 + L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L8_2.position = L11_2
  L12_2 = L8_2
  L11_2 = L8_2.findWidget
  L13_2 = "rating_lable"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2["trophy_road.user_rating"]
  L13_2 = "#5cc6ff"
  L14_2 = L6_2
  L15_2 = "#ffffff"
  L16_2 = TRSTR
  L16_2 = L16_2.icon_sword
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
  L11_2.caption = L12_2
end

L17_1.setup_progress = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scroll_w
  L3_2 = L2_2
  L2_2 = L2_2.updateData
  L2_2(L3_2)
end

L17_1.update_data = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2._top_widget
  if L2_2 then
    L2_2 = A0_2.time
    if L2_2 <= 0 then
      L2_2 = A0_2.time
      L2_2 = L2_2 + 1
      A0_2.time = L2_2
      L2_2 = A0_2._top_widget
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = A0_2._animate_scroll_thread
  if L2_2 then
    L2_2 = A0_2._animate_scroll_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2._scroll_move
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_from_scroll
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_bg
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L17_1.update = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._scroll_back
  if L2_2 then
    L2_2 = A0_2._scroll_back
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L17_1.update_bg = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.timer_popup
  if L1_2 then
    L1_2 = A0_2.timer_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2._scroll_back
  if L1_2 then
    L1_2 = A0_2._scroll_back
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.on_close = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.stop_item_scroll
  L3_2(L4_2)
  L3_2 = A0_2._lock_update
  if L3_2 then
    return
  end
  L3_2 = L3_1.instance
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "window"
  L7_2 = {}
  L7_2.mechanics = "button_click"
  L7_2.k1 = "trophy_road"
  L7_2.k2 = "get_trophy_reward"
  L8_2 = A2_2.rating_target
  L7_2.k3 = L8_2
  L8_2 = L3_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.pvp_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_current_league
  L11_2 = L3_2
  L10_2 = L3_2.server_time
  L10_2, L11_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.type = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.trophy_road_rewards
  L6_2 = L4_2
  L5_2 = L4_2.get
  L7_2 = A2_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.is_complete
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.start_thread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.take_reward
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
end

L17_1.on_take_reward_bnt = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A0_2._lock_update = true
  L3_2 = A0_2.busy
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
  L3_2 = ui_event_sound
  L4_2 = "tap_gui"
  L3_2(L4_2)
  L3_2 = 0.1
  L4_2 = L10_1.take_trophy_road_reward
  L5_2 = {}
  L6_2 = A2_2.id
  L5_2.reward_id = L6_2
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "reward_container"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L6_2 = L3_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.execute_drop
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A2_2.reward_type
      L8_2 = L2_1.extra_reward_type
      L8_2 = L8_2.none
      if L7_2 == L8_2 then
        L7_2 = A2_2.reward_chest
        if L7_2 ~= "" then
          L8_2 = A0_2
          L7_2 = A0_2.take_chest_reward
          L9_2 = L5_2
          L10_2 = A2_2
          L11_2 = L4_2
          L12_2 = L6_2
          L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      end
      else
        L7_2 = A2_2.reward_type
        L8_2 = L2_1.extra_reward_type
        L8_2 = L8_2.pair_chest
        if L7_2 == L8_2 then
          L3_2 = 2
          L7_2 = L3_1.instance
          L8_2 = {}
          L9_2 = "trophy_road"
          L10_2 = A2_2.rating_target
          L8_2.k1 = L10_2
          L10_2 = L7_2.model
          L10_2 = L10_2.user
          L10_2 = L10_2.pvp_arena
          L11_2 = L10_2
          L10_2 = L10_2.get_current_league
          L13_2 = L7_2
          L12_2 = L7_2.server_time
          L12_2, L13_2 = L12_2(L13_2)
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L8_2.k2 = L10_2
          L8_2.type = "chest"
          L8_2.sub_type = "pair_chest"
          L10_2 = A2_2.reward_id
          L8_2.item = L10_2
          L8_2.count = 1
          L8_2.value = 1
          L8_2[1] = L9_2
          L9_2 = application
          L9_2 = L9_2.stat
          L10_2 = L9_2
          L9_2 = L9_2.send_event
          L11_2 = "gain"
          L12_2 = L8_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
      L7_2 = L3_1.instance
      L8_2 = next
      L9_2 = L4_2.rewards
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = {}
        L9_2 = "trophy_road"
        L10_2 = A2_2.rating_target
        L8_2.k1 = L10_2
        L10_2 = L7_2.model
        L10_2 = L10_2.user
        L10_2 = L10_2.pvp_arena
        L11_2 = L10_2
        L10_2 = L10_2.get_current_league
        L13_2 = L7_2
        L12_2 = L7_2.server_time
        L12_2, L13_2 = L12_2(L13_2)
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L8_2.k2 = L10_2
        L8_2[1] = L9_2
        L9_2 = L4_1.stat_rewards
        L10_2 = L4_2.rewards
        L11_2 = L8_2
        L12_2 = {}
        L12_2.mechanics = "trophy_road"
        L9_2(L10_2, L11_2, L12_2)
      end
      L8_2 = L9_1.drop_rewards
      L9_2 = L5_2
      L10_2 = L6_2
      L11_2 = A0_2.window
      L8_2(L9_2, L10_2, L11_2)
      L9_2 = L6_2
      L8_2 = L6_2.free
      L8_2(L9_2)
    end
  end
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.trophy_road_rewards
  L7_2 = L6_2
  L6_2 = L6_2.get_next_rew
  L8_2 = A0_2.max_rating
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.next_reward = L6_2
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.trophy_road_rewards
  L7_2 = L6_2
  L6_2 = L6_2.get_last_arena_completed
  L6_2 = L6_2(L7_2)
  A0_2.last_arena_completed = L6_2
  L6_2 = A0_2.busy
  L7_2 = L6_2
  L6_2 = L6_2.hide
  L6_2(L7_2)
  L6_2 = coroutine
  L6_2 = L6_2.yield
  L7_2 = L3_2
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_data
  L8_2 = true
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.animate_scroll_item
  L8_2 = A0_2.next_reward
  L8_2 = L8_2.id
  L9_2 = 30
  L10_2 = 2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  A0_2._lock_update = nil
end

L17_1.take_reward = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = {}
  L6_2 = A1_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A2_2.reward_extra
  if L7_2 then
    L7_2 = 0.5
    if L7_2 then
      goto lbl_15
    end
  end
  L7_2 = 0.3
  ::lbl_15::
  L6_2.scale = L7_2
  L6_2.chest_pos = L5_2
  L7_2 = A2_2.reward_chest
  L6_2.type = L7_2
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L7_2 = L7_2.league
  L6_2.league = L7_2
  L7_2 = require
  L8_2 = "window.trophy_road.trophy_road_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L6_2
  L10_2 = {}
  L11_2 = A3_2.rewards
  L10_2[1] = L11_2
  L11_2 = A4_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.wait_close
  L9_2(L10_2)
end

L17_1.take_chest_reward = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.find_current_reward
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.left
  L4_2 = L19_1
  L5_2 = L1_2.def
  L5_2 = L5_2.id
  L5_2 = L5_2 - 0.5
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2.width
  L4_2 = L4_2 / 2
  L3_2 = L3_2 - L4_2
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 0
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L2_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = L2_2.width
  L7_2 = L7_2 - L8_2
  L8_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = -L4_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.scrollPos = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.update_raiting_go
  L7_2 = L2_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L17_1.scroll_to_current = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road_rewards
  L2_2 = ipairs
  L3_2 = A0_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L1_2
    L7_2 = L1_2.get
    L9_2 = L6_2.def
    L9_2 = L9_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.rating_target
    L9_2 = A0_2.rating
    if L8_2 > L9_2 then
      L9_2 = L7_2
      L8_2 = L7_2.can_be_taken
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.is_taken
        L8_2 = L8_2(L9_2)
        if not L8_2 then
          return L6_2
      end
    end
    else
      L9_2 = L7_2
      L8_2 = L7_2.is_complete
      L8_2 = L8_2(L9_2)
      if L8_2 then
        return L6_2
      end
    end
  end
  L2_2 = A0_2.items
  L3_2 = A0_2.items
  L3_2 = #L3_2
  L2_2 = L2_2[L3_2]
  return L2_2
end

L17_1.find_current_reward = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road_rewards
  L2_2 = ipairs
  L3_2 = A0_2.items
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L1_2
    L7_2 = L1_2.get
    L9_2 = L6_2.def
    L9_2 = L9_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.rating_target
    L9_2 = A0_2.rating
    if L8_2 >= L9_2 then
      L9_2 = L7_2
      L8_2 = L7_2.can_be_taken
      L8_2 = L8_2(L9_2)
      if L8_2 then
        return L6_2
      end
    end
  end
  L2_2 = A0_2.items
  L3_2 = A0_2.items
  L3_2 = #L3_2
  L2_2 = L2_2[L3_2]
  return L2_2
end

L17_1.find_next_reward = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L18_1
  L3_2 = "process_events"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_active
  L1_2(L2_2)
end

L17_1.check_active = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road
  L3_2 = L1_2
  L2_2 = L1_2.get_id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.current_id
  if L3_2 == L2_2 then
  else
    L3_2 = L13_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["trophy_road.name"]
    L4_2.caption = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["trophy_road.season.mail.title"]
    L4_2.text = L5_2
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2.OK
    L5_2.text = L6_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L5_2.on = L6_2
    L4_2.ok = L5_2
    L3_2(L4_2)
  end
end

L17_1.check_active = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.size
  L3_2 = L3_2.width
  L3_2 = A2_2 - L3_2
  L4_2 = A2_2
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = L19_1
  L6_2 = L3_2 / L6_2
  L6_2 = -L6_2
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.ceil
  L7_2 = L19_1
  L7_2 = L4_2 / L7_2
  L7_2 = -L7_2
  L6_2 = L6_2(L7_2)
  L7_2 = L6_1.trophy_road_rewards
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L5_2]
  if L7_2 then
    L7_2 = L6_1.trophy_road_rewards
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L5_2]
    L7_2 = L7_2.rating_target
  end
  L8_2 = L6_1.trophy_road_rewards
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L6_2]
  if L8_2 then
    L8_2 = L6_1.trophy_road_rewards
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L6_2]
    L8_2 = L8_2.rating_target
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "go_to_rating"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "rating_popup"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2 or L11_2
  if L7_2 then
    L11_2 = A0_2.rating
    L11_2 = L7_2 < L11_2
  end
  L12_2 = L8_2 or L12_2
  if L8_2 then
    L12_2 = A0_2.rating
    L12_2 = L8_2 > L12_2
  end
  L13_2 = L11_2 or L13_2
  if not L11_2 then
    L13_2 = L12_2
  end
  L9_2.visible = L13_2
  L13_2 = L9_2.visible
  L13_2 = not L13_2
  L10_2.visible = L13_2
  L13_2 = L9_2.visible
  if L13_2 then
    L13_2 = 6
    if L12_2 then
      L14_2 = "ng_common_popup_left_center"
    end
    L14_2 = L11_2 or L14_2
    if not L14_2 and L11_2 then
      L14_2 = "ng_common_popup_right_center"
    end
    L15_2 = L13_2 or L15_2
    L15_2 = L11_2 or L15_2
    if (not L12_2 or not L13_2) and L11_2 then
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "_Main"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2 = L15_2.width
      L16_2 = L9_2.width
      L15_2 = L15_2 - L16_2
      L15_2 = L15_2 - L13_2
    end
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = L15_2
    L18_2 = L9_2.top
    L16_2 = L16_2(L17_2, L18_2)
    L9_2.position = L16_2
    L17_2 = L9_2
    L16_2 = L9_2.changeWidgetSkin
    L18_2 = L14_2
    L16_2(L17_2, L18_2)
  end
  L14_2 = L9_2
  L13_2 = L9_2.findWidget
  L15_2 = "rating_go_to_lable"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = TRSTR
  L14_2 = L14_2["trophy_road.user_rating"]
  L15_2 = "#5cc6ff"
  L16_2 = A0_2.rating
  L17_2 = "#ffffff"
  L18_2 = TRSTR
  L18_2 = L18_2.icon_sword
  L14_2 = L14_2 .. L15_2 .. L16_2 .. L17_2 .. L18_2
  L13_2.caption = L14_2
end

L17_1.update_raiting_go = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L5_2 = A0_2.find_next_reward
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L6_2.item = L5_2
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = L5_2.def
    L7_2 = L7_2.id
  end
  L6_2.index = L7_2
  L6_2.offset = A2_2
  L6_2.speed_up = A3_2
  L7_2 = L21_1
  L6_2.max_time = L7_2
  L6_2.deviation = A4_2
  L7_2 = L16_1.animate_scroll_item
  L8_2 = A0_2
  L9_2 = A0_2.scroll_w
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
end

L17_1.animate_scroll_item = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.update_raiting_go
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.on_end_scroll = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rating_popup"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.position
  L2_2 = L2_2.left
  L3_2 = A0_2.scroll_w
  L4_2 = L3_2.left
  L5_2 = L3_2.width
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L5_2 = L19_1
  L5_2 = L5_2 / 2
  L4_2 = L4_2 - L5_2
  L5_2 = A0_2.go_to_rating
  if not L5_2 then
    A0_2.go_to_rating = true
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = L2_2 - L4_2
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.find_next_reward
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    L7_2 = L7_2 - 2
    if L7_2 < 0 then
      L7_2 = 0
    end
    L9_2 = L3_2
    L8_2 = L3_2.getPageScroll
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L4_2 = L8_2 - L5_2
    L9_2 = A0_2
    L8_2 = A0_2.animate_scroll_item
    L10_2 = nil
    L11_2 = L4_2
    L12_2 = 1
    L13_2 = 10
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.stop_item_scroll
    L5_2(L6_2)
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = L2_2 - L4_2
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = -L5_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L5_2
    L8_2 = 0
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.scrollPos = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.update_raiting_go
    L8_2 = L3_2
    L9_2 = L5_2
    L6_2(L7_2, L8_2, L9_2)
    A0_2.go_to_rating = nil
  end
end

L17_1.on_go_to_rating_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._animate_scroll_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._animate_scroll_thread
    L1_2(L2_2, L3_2)
    A0_2._animate_scroll_thread = nil
  end
end

L17_1.stop_item_scroll = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L6_1.pvp_arena_leagues
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = ipairs
  L4_2 = A0_2.items
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.rating_target
    L9_2 = L2_2.rating_in
    if L8_2 > L9_2 then
      return L7_2
    end
  end
  L3_2 = A0_2.items
  L4_2 = A0_2.items
  L4_2 = #L4_2
  L3_2 = L3_2[L4_2]
  return L3_2
end

L17_1.find_first_arena_reward = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.scroll_w
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = L1_2.scroll
  L4_2 = A0_2._scroll_move
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L20_1
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_raiting_go
    L4_2 = L1_2
    L5_2 = L1_2.scroll
    L5_2 = -L5_2
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = L1_2.scroll
    A0_2._scroll_move = L2_2
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = L20_1
    L3_2 = L3_2 + 5
    L4_2 = L19_1
    L4_2 = L4_2 / 2
    L2_2 = L2_2(L3_2, L4_2)
    L20_1 = L2_2
  end
end

L17_1.update_from_scroll = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.current_id
  if not L2_2 then
    return
  end
  L2_2 = L6_1.trophy_road_seasons
  L2_2 = L2_2.by_id
  L3_2 = A0_2.current_id
  L3_2 = L3_2 + 1
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    return
  end
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.from
  L4_2 = L4_2 - 1
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["trophy_road.timer_popup.time"]
  L8_2 = "#5cc6ff"
  L9_2 = L5_1.timediff_tostring
  L10_2 = L4_2 - L3_2
  L9_2 = L9_2(L10_2)
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.time = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.trophy_road
  L8_2 = L6_2
  L7_2 = L6_2.need_rating_decrease
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = L3_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.trophy_road
    L8_2 = L7_2
    L7_2 = L7_2.calc_new_arena_raiting
    L9_2 = A0_2.rating
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L5_2
    L9_2 = "\n"
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["trophy_road.top.next_season_info"]
    L13_2 = "#5cc6ff"
    L14_2 = L7_2
    L15_2 = "#ffffff"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L11_2.rating = L13_2
    L13_2 = A0_2.my_league
    L11_2.arena = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L5_2 = L8_2 .. L9_2 .. L10_2
  end
  L7_2 = A0_2.timer_popup
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L10_2 = L5_2
  L7_2(L8_2, L9_2, L10_2)
end

L17_1.on_top_obj_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L3_2 = L3_2.rating
  L4_2 = A1_2.rating_target
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L17_1.get_popup_progress = L23_1

function L23_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2.icon_sword
  return L1_2
end

L17_1.get_popup_progress_icon = L23_1
return L17_1
