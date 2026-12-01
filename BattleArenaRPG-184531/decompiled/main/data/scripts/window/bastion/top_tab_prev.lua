local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L4_1 = "window.bastion.top_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.bastion.bastion_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.challenge.all_rewards_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = require
L10_1 = "ui.modal_base"
L9_1, L10_1 = L9_1(L10_1)
L8_1 = L8_1(L9_1, L10_1)
L8_1.name = "bastion_top_wnd"
L9_1 = L3_1.load_data
L8_1.load_data = L9_1
L9_1 = L3_1.fill_data
L8_1.fill_data = L9_1
L9_1 = L3_1.setup_header
L8_1.setup_header = L9_1
L9_1 = L3_1.update_header
L8_1.update_header = L9_1
L9_1 = L3_1.get_top
L8_1.get_top = L9_1
L9_1 = L3_1.on_data_loaded
L8_1.on_data_loaded = L9_1
L9_1 = L3_1.setup_list
L8_1.setup_list = L9_1
L9_1 = L3_1.on_element_click
L8_1.on_element_click = L9_1
L9_1 = L3_1.update_cell
L8_1.update_cell = L9_1
L9_1 = L3_1.fill_list_rewards
L8_1.fill_list_rewards = L9_1
L9_1 = L3_1.get_rewards
L8_1.get_rewards = L9_1
L9_1 = L3_1.fill_element_layout
L8_1.fill_element_layout = L9_1
L9_1 = L3_1.animate_self_find
L8_1.animate_self_find = L9_1
L9_1 = L3_1.parse_data
L8_1.parse_data = L9_1
L9_1 = L3_1.create_bottom_views
L8_1.create_bottom_views = L9_1
L9_1 = L3_1.setup_bottom_heroes
L8_1.setup_bottom_heroes = L9_1
L9_1 = L3_1.setup_league_info
L8_1.setup_league_info = L9_1
L9_1 = L3_1.has_leagues
L8_1.has_leagues = L9_1
L9_1 = L3_1.on_league_MouseButtonClick
L8_1.on_league_MouseButtonClick = L9_1
L9_1 = L5_1.show_error_msg
L8_1.show_error_msg = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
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
  L4_2 = L2_1.bastion_seasons
  L4_2 = L4_2.by_id
  L5_2 = A0_2.season_id
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L4_2 = L2_1.bastion_seasons
    L4_2 = L4_2.by_id
    L5_2 = A0_2.season_id
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.reskin
  end
  if L4_2 and L4_2 ~= "" then
    L5_2 = L4_2
    L6_2 = "_"
    L4_2 = L5_2 .. L6_2
  end
  A0_2.reskin = L4_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.not_active
  if L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["bastion.advisor.finish"]
    if L2_2 then
      goto lbl_18
    end
  end
  L2_2 = TRSTR
  L2_2 = L2_2["tournament.top_tab.prev_season"]
  ::lbl_18::
  L1_2.caption = L2_2
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.all_rewards_popup = L1_2
  L1_2 = L1_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L1_2 = L2_1.bastion_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  A0_2.season_def = L1_2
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
  L3_2 = L1_2
  L2_2 = L1_2.setProperty
  L4_2 = "WordWrap"
  L5_2 = "true"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = TRSTR
  L2_2 = L2_2["bastion.top_tab.info_text"]
  L1_2.caption = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_header
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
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
  L3_2 = L2_1.bastion_leagues
  L3_2 = L3_2.by_id
  L3_2 = #L3_2
  L3_2 = A0_2
  L2_2 = A0_2.has_leagues
  L2_2 = L2_2 ~= L3_2 and L2_2
  L1_2.visible = L2_2
end

L8_1.setup_btns_visability = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.bastion_leagues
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

L8_1.on_window_prev_pressed = L9_1

function L9_1(A0_2)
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

L8_1.on_window_next_pressed = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.on_show_modal = L9_1

function L9_1(A0_2)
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
      L3_3 = L3_3["top.load_error.tournament_top_tab"]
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

L8_1.fill_data = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.instance
  L2_2 = 1
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_leagues
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2.not_active
    if L4_2 then
      L4_2 = L1_2.bastion
      L5_2 = L4_2
      L4_2 = L4_2.get_league
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        goto lbl_23
        L2_2 = L4_2 or L2_2
      end
    end
    L4_2 = L1_2.bastion
    L5_2 = L4_2
    L4_2 = L4_2.get_prev_league
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2 = L4_2
  end
  ::lbl_23::
  L4_2 = A0_2.league
  L4_2 = L2_2 == L4_2
  return L4_2
end

L8_1.is_my_league = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L5_2 = L6_1.instance
  L7_2 = A0_2
  L6_2 = A0_2.is_my_league
  L6_2 = L6_2(L7_2)
  L7_2 = L3_2 or L7_2
  if not L6_2 or not L3_2 then
    L7_2 = L2_2
  end
  L8_2 = L7_2.position
  L8_2 = L8_2.top
  L9_2 = L7_2.size
  L9_2 = L9_2.height
  L8_2 = L8_2 + L9_2
  L3_2.visible = L6_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L4_2.position
  L10_2 = L10_2.left
  L11_2 = L8_2 - 1
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.position = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L4_2.size
  L10_2 = L10_2.width
  L11_2 = L1_2.size
  L11_2 = L11_2.height
  L11_2 = L11_2 - L8_2
  L11_2 = L11_2 - 10
  L9_2 = L9_2(L10_2, L11_2)
  L4_2.size = L9_2
end

L8_1.update_user_panel = L9_1

function L9_1(A0_2)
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
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1.on_close = L9_1

function L9_1(A0_2, ...)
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

L8_1.on_find_MouseButtonClick = L9_1
return L8_1
