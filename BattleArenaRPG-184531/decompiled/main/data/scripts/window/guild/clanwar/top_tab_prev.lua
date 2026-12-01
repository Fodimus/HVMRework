local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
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
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.clanwar.top_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.clanwar.group_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.challenge.all_rewards_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.guild_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.highlighter"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = require
L12_1 = "ui.modal_base"
L11_1, L12_1 = L11_1(L12_1)
L10_1 = L10_1(L11_1, L12_1)
L10_1.name = "clanwar_top_wnd"
L11_1 = L5_1.load_data
L10_1.load_data = L11_1
L11_1 = L5_1.fill_data
L10_1.fill_data = L11_1
L11_1 = L5_1.setup_header
L10_1.setup_header = L11_1
L11_1 = L5_1.setup_list
L10_1.setup_list = L11_1
L11_1 = L5_1.on_element_click
L10_1.on_element_click = L11_1
L11_1 = L5_1.update_cell
L10_1.update_cell = L11_1
L11_1 = L5_1.fill_list_rewards
L10_1.fill_list_rewards = L11_1
L11_1 = L5_1.get_rewards
L10_1.get_rewards = L11_1
L11_1 = L5_1.fill_element_layout
L10_1.fill_element_layout = L11_1
L11_1 = L5_1.animate_self_find
L10_1.animate_self_find = L11_1
L11_1 = L6_1.show_error_msg
L10_1.show_error_msg = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = param
  if not L1_2 then
    L1_2 = {}
  end
  A0_2.layout = "ui/guild/clanwar/top_tab_prev.layout"
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L2_2 = {}
  A0_2._bottom_players = L2_2
  A0_2.element_layout = "ui/guild/clanwar/prev_top_squad_cell.layout"
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["tournament.top_tab.prev_season"]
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
  L1_2 = L3_1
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
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.on_show_modal = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_last_season_top
  L1_2, L2_2 = L1_2(L2_2)
  if not L1_2 then
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "not res in get_last_season_top"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_1.clanwar_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  A0_2.season = L3_2
  return L1_2
end

L10_1.get_top = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._loading_thread
  if L1_2 then
    L1_2 = A0_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._loading_thread
    L1_2(L2_2, L3_2)
    A0_2._loading_thread = nil
  end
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

L10_1.fill_data = L11_1

function L11_1(A0_2)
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
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_league_info
  L1_2(L2_2)
end

L10_1.on_data_loaded = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = images
  L2_2 = L2_2.icons
  L2_2 = L2_2.challenge
  L3_2 = "league_"
  L4_2 = A0_2.league
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "challenge.league."
  L4_2 = A0_2.league
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
end

L10_1.setup_league_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.self_index
  if L2_2 then
    L2_2 = A0_2.self_index
    if L2_2 ~= -1 then
      L3_2 = L1_2
      L2_2 = L1_2.findWidget
      L4_2 = "place"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = TRSTR
      L3_2 = L3_2["tournament.user_place_lable"]
      L4_2 = " "
      L5_2 = A0_2.self_index
      L3_2 = L3_2 .. L4_2 .. L5_2
      L2_2.caption = L3_2
      L2_2 = A0_2.elements
      L3_2 = A0_2.self_index
      L2_2 = L2_2[L3_2]
      L3_2 = L8_1.fill_layout
      L4_2 = L1_2
      L5_2 = L2_2
      L6_2 = true
      L3_2(L4_2, L5_2, L6_2)
  end
  else
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = "place"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["tournament.user_place_lable"]
    L4_2 = " -"
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
    L2_2 = L4_1.instance
    L2_2 = L2_2.guild
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.is_joined
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = L2_2.self_guild_info
        if L3_2 then
          L3_2 = L8_1.fill_layout
          L4_2 = L1_2
          L5_2 = L2_2.self_guild_info
          L6_2 = true
          L3_2(L4_2, L5_2, L6_2)
        end
      end
    end
  end
end

L10_1.setup_header = L11_1

function L11_1(A0_2, ...)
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

L10_1.on_find_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L9_1.animate_scroll_item
  L2_2 = A0_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.self_index
  L5_2 = nil
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L10_1.animate_self_find = L11_1
return L10_1
