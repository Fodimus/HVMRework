local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L6_1 = "window.guild.festive_event.tab_top"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.festive_event.general_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.guild_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.challenge.all_rewards_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.season_battle.reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.highlighter"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = require
L13_1 = "ui.modal_base"
L12_1, L13_1, L14_1 = L12_1(L13_1)
L11_1 = L11_1(L12_1, L13_1, L14_1)
L11_1.name = "festive_top_wnd"
L12_1 = L6_1.show_error_msg
L11_1.show_error_msg = L12_1
L12_1 = L5_1.load_data
L11_1.load_data = L12_1
L12_1 = L5_1.get_top
L11_1.get_top = L12_1
L12_1 = L5_1.setup_header
L11_1.setup_header = L12_1
L12_1 = L5_1.update_header
L11_1.update_header = L12_1
L12_1 = L5_1.setup_list
L11_1.setup_list = L12_1
L12_1 = L5_1.on_element_click
L11_1.on_element_click = L12_1
L12_1 = L5_1.fill_list_rewards
L11_1.fill_list_rewards = L12_1
L12_1 = L5_1.get_rewards
L11_1.get_rewards = L12_1
L12_1 = L5_1.fill_element_layout
L11_1.fill_element_layout = L12_1
L12_1 = L5_1.animate_self_find
L11_1.animate_self_find = L12_1
L12_1 = L5_1.setup_league_info
L11_1.setup_league_info = L12_1
L12_1 = L5_1.create_bottom_views
L11_1.create_bottom_views = L12_1
L12_1 = {}
L12_1.halloween = "ui/guild/festive_event/halloween_top_squad_cell.layout"
L12_1.cyberd = "ui/guild/festive_event/common_top_squad_cell.layout"
L13_1 = {}
L13_1.halloween = "ui/guild/festive_event/halloween_top_modal.layout"
L13_1.cyberd = "ui/guild/festive_event/common_top_modal.layout"

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L2_1.festive_event
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  A0_2.season_def = L2_2
  L2_2 = A0_2.season_def
  if L2_2 then
    L2_2 = A0_2.season_def
    L2_2 = L2_2.reskin
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = "none"
  ::lbl_17::
  A0_2._reskin = L2_2
  L2_2 = A0_2._reskin
  L2_2 = L13_1[L2_2]
  if not L2_2 then
    L2_2 = L13_1.cyberd
  end
  A0_2.layout = L2_2
  A0_2.self_index = -1
  A0_2.self_place = "-"
  L2_2 = {}
  A0_2._bottom_players = L2_2
  L2_2 = A0_2._reskin
  L2_2 = L12_1[L2_2]
  if not L2_2 then
    L2_2 = L12_1.cyberd
  end
  A0_2.element_layout = L2_2
end

L11_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1.instance
  L2_2 = L1_2.guild
  if L2_2 then
    L2_2 = L1_2.guild
    L3_2 = L2_2
    L2_2 = L2_2.is_valid
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L7_1
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.get_guild_info_controller
      L2_2 = L2_2(L3_2)
      A0_2.guild_info_controller = L2_2
      L2_2 = A0_2.guild_info_controller
      L3_2 = L2_2
      L2_2 = L2_2.load_cached
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["tournament.top_tab.prev_season"]
  L2_2.caption = L3_2
  L2_2 = L8_1
  L3_2 = A0_2.root
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.all_rewards_popup = L2_2
  L2_2 = L9_1
  L3_2 = A0_2.root
  L4_2 = "festive"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.skin_popup = L2_2
  L2_2 = L1_1
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "busy"
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.busy = L2_2
  L2_2 = L3_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_header
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L11_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2
end

L11_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.guild_info_controller
  return L1_2
end

L11_1.get_guild_controller = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.festive_controller
  return L1_2
end

L11_1.get_event_controller = L14_1

function L14_1(A0_2)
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

L11_1.fill_data = L14_1

function L14_1(A0_2)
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
  L1_2 = A0_2.skin_popup
  if L1_2 then
    L1_2 = A0_2.skin_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_league_info
  L1_2(L2_2)
end

L11_1.on_data_loaded = L14_1

function L14_1(A0_2, ...)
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
    L1_2 = L4_1.instance
    L1_2 = L1_2.guild
    L2_2 = L1_2
    L1_2 = L1_2.is_joined
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.show_error_msg
      L3_2 = TRSTR
      L3_2 = L3_2["top.your_guild_isnt_in_top"]
      L1_2(L2_2, L3_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.show_error_msg
      L3_2 = TRSTR
      L3_2 = L3_2["top.no_guild"]
      L1_2(L2_2, L3_2)
    end
  end
end

L11_1.on_find_MouseButtonClick = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.animate_scroll_item_no_hilight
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

L11_1.animate_self_find = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_event_controller
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.check_data
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A0_2.popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild.load_error.challenge"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_guild_controller
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "window.guild.festive_event.members_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
end

L11_1.on_members_MouseButtonClick = L14_1
return L11_1
