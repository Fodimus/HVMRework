local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.busy_indicator"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.fortune.top_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.fortune.fortune_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.challenge.all_rewards_popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "ui.modal_base"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.name = "fortune_top_wnd"
L8_1 = L3_1.load_data
L7_1.load_data = L8_1
L8_1 = L3_1.fill_data
L7_1.fill_data = L8_1
L8_1 = L3_1.setup_header
L7_1.setup_header = L8_1
L8_1 = L3_1.update_header
L7_1.update_header = L8_1
L8_1 = L3_1.get_top
L7_1.get_top = L8_1
L8_1 = L3_1.on_data_loaded
L7_1.on_data_loaded = L8_1
L8_1 = L3_1.setup_list
L7_1.setup_list = L8_1
L8_1 = L3_1.on_element_click
L7_1.on_element_click = L8_1
L8_1 = L3_1.update_cell
L7_1.update_cell = L8_1
L8_1 = L3_1.fill_list_rewards
L7_1.fill_list_rewards = L8_1
L8_1 = L3_1.get_rewards
L7_1.get_rewards = L8_1
L8_1 = L3_1.fill_element_layout
L7_1.fill_element_layout = L8_1
L8_1 = L3_1.animate_self_find
L7_1.animate_self_find = L8_1
L8_1 = L3_1.parse_data
L7_1.parse_data = L8_1
L8_1 = L3_1.create_bottom_views
L7_1.create_bottom_views = L8_1
L8_1 = L3_1.setup_bottom_heroes
L7_1.setup_bottom_heroes = L8_1
L8_1 = L3_1.setup_league_info
L7_1.setup_league_info = L8_1
L8_1 = L3_1.has_leagues
L7_1.has_leagues = L8_1
L8_1 = L3_1.on_league_MouseButtonClick
L7_1.on_league_MouseButtonClick = L8_1
L8_1 = L5_1.show_error_msg
L7_1.show_error_msg = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = {}
  end
  A0_2.layout = "ui/tournament/top_tab_prev.layout"
  A0_2.self_index = -1
  A0_2.self_place = "-"
  A0_2.season_id = A1_2
  L4_2 = L3_2.not_active
  A0_2.not_active = L4_2
  L4_2 = {}
  A0_2._bottom_players = L4_2
  A0_2.element_layout = "ui/tournament/top_prev_player_cell.layout"
  L5_2 = A0_2
  L4_2 = A0_2.has_leagues
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = L3_2.league
    if L4_2 then
      goto lbl_25
    end
  end
  L4_2 = 1
  ::lbl_25::
  A0_2.league = L4_2
  L4_2 = A0_2.league
  A0_2.my_league = L4_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L6_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.all_rewards_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.not_active
  if L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["trophy_road.extra_completed"]
    if L2_2 then
      goto lbl_23
    end
  end
  L2_2 = TRSTR
  L2_2 = L2_2["tournament.top_tab.prev_season"]
  ::lbl_23::
  L1_2.caption = L2_2
  L1_2 = L1_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L1_2 = L2_1.fortune_action
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  A0_2.season_def = L1_2
  L1_2 = A0_2.season_def
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
    return
  end
  L1_2 = L4_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["fortune.top_tab.info_text"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWindowButtonWidget
  L3_2 = "next"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.league
  L3_2 = A0_2
  L2_2 = A0_2.has_leagues
  L2_2 = L2_2 ~= 1 and L2_2
  L1_2.visible = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWindowButtonWidget
  L3_2 = "prev"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.league
  L3_2 = L2_1.fortune_leagues
  L3_2 = L3_2.by_id
  L3_2 = #L3_2
  L3_2 = A0_2
  L2_2 = A0_2.has_leagues
  L2_2 = L2_2 ~= L3_2 and L2_2
  L1_2.visible = L2_2
end

L7_1.setup_btns_visability = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.fortune_leagues
  L1_2 = L1_2.by_id
  L1_2 = #L1_2
  L2_2 = A0_2.league
  if L1_2 > L2_2 then
    L2_2 = A0_2.league
    L2_2 = L2_2 + 1
    A0_2.league = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
  end
end

L7_1.on_window_prev_pressed = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = 1
  L2_2 = A0_2.league
  if L1_2 < L2_2 then
    L2_2 = A0_2.league
    L2_2 = L2_2 - 1
    A0_2.league = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
  end
end

L7_1.on_window_next_pressed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._loading_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._loading_thread
    L1_2(L2_2, L3_2)
    A0_2._loading_thread = nil
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.has_leagues
  L2_2 = L2_2(L3_2)
  L1_2.visible = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_btns_visability
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.has_leagues
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_league_info
    L1_2(L2_2)
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "info_text"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = 66
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "info_text"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2.position
    L4_2 = L4_2.top
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.position = L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_user_panel
  L1_2(L2_2)
  L1_2 = A0_2.elements
  if not L1_2 then
    L1_2 = {}
  end
  A0_2.elements = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    
    function L2_3()
      local L0_4, L1_4
      L0_4 = A0_2.closed
      return L0_4
    end
    
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    A0_2._loading_thread = nil
    if not L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_error_msg
      L3_3 = TRSTR
      L3_3 = L3_3["top.load_error.fortune_top_tab"]
      L1_3(L2_3, L3_3)
    else
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.setup_list
      L1_3(L2_3)
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "scroll_w"
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L3_3 = L1_3
        L2_3 = L1_3.updateData
        L2_3(L3_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.on_data_loaded
      L2_3(L3_3)
    end
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._loading_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._loading_thread
  L1_2(L2_2, L3_2)
end

L7_1.fill_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.my_league
  L2_2 = A0_2.league
  L1_2 = L1_2 == L2_2
  return L1_2
end

L7_1.is_my_league = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "bg"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "league_header"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "user_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "scroll_w"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_my_league
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 or L6_2
  if not L5_2 or not L3_2 then
    L6_2 = L2_2
  end
  L7_2 = L6_2.position
  L7_2 = L7_2.top
  L8_2 = L6_2.size
  L8_2 = L8_2.height
  L7_2 = L7_2 + L8_2
  L3_2.visible = L5_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L4_2.position
  L9_2 = L9_2.left
  L10_2 = L7_2 - 1
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.position = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L4_2.size
  L9_2 = L9_2.width
  L10_2 = L1_2.size
  L10_2 = L10_2.height
  L10_2 = L10_2 - L7_2
  L10_2 = L10_2 - 10
  L8_2 = L8_2(L9_2, L10_2)
  L4_2.size = L8_2
end

L7_1.update_user_panel = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.all_rewards_popup
  if L1_2 then
    L1_2 = A0_2.all_rewards_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.self_index
  if L1_2 then
    L1_2 = A0_2.self_index
    if 0 < L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.animate_self_find
      L1_2(L2_2)
  end
  else
    L2_2 = A0_2
    L1_2 = A0_2.show_error_msg
    L3_2 = TRSTR
    L3_2 = L3_2["top.you_isnt_in_top"]
    L1_2(L2_2, L3_2)
  end
end

L7_1.on_find_MouseButtonClick = L8_1
return L7_1
