local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.busy_indicator"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.treasure.tab_top"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.treasure.general_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.challenge.all_rewards_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = require
L8_1 = "ui.modal_base"
L7_1, L8_1 = L7_1(L8_1)
L6_1 = L6_1(L7_1, L8_1)
L6_1.name = "treasure_old_top_wnd"
L7_1 = L2_1.get_event_group
L6_1.get_event_group = L7_1
L7_1 = L2_1.load_data
L6_1.load_data = L7_1
L7_1 = L2_1.fill_list
L6_1.fill_list = L7_1
L7_1 = L2_1.setup_gui
L6_1.setup_gui = L7_1
L7_1 = L2_1.setup_league_panel
L6_1.setup_league_panel = L7_1
L7_1 = L2_1.setup_list
L6_1.setup_list = L7_1
L7_1 = L2_1.create_list_widget
L6_1.create_list_widget = L7_1
L7_1 = L2_1.load_cell_layout
L6_1.load_cell_layout = L7_1
L7_1 = L2_1.update_list_widget
L6_1.update_list_widget = L7_1
L7_1 = L2_1.get_rewards
L6_1.get_rewards = L7_1
L7_1 = L2_1.update_cell
L6_1.update_cell = L7_1
L7_1 = L2_1.on_info_click
L6_1.on_info_click = L7_1
L7_1 = L2_1.show_info
L6_1.show_info = L7_1
L7_1 = L2_1.fill_list_rewards
L6_1.fill_list_rewards = L7_1
L7_1 = L2_1.animate_self_find
L6_1.animate_self_find = L7_1
L7_1 = L2_1.prepare_gui
L6_1.prepare_gui = L7_1
L7_1 = L4_1.show_error_msg
L6_1.show_error_msg = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/treasure/top_tab_prev.layout"
  A0_2.self_index = -1
  A0_2.element_layout = "ui/treasure/player_cell.layout"
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
  L1_2 = L5_1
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
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "Caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["treasure.reward_mail.title"]
  L1_2.caption = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.prepare_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_data
  L2_2(L3_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._loading_thread
  if L1_2 then
    return
  end
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    L0_3, L1_3 = L0_3(L1_3)
    L2_3 = A0_2.busy
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    A0_2._loading_thread = nil
    if L0_3 then
      L2_3 = L1_3.current_treasure
      if L2_3 then
        goto lbl_38
      end
    end
    if L0_3 then
      L2_3 = TRSTR
      L2_3 = L2_3["guild_challenge.you_are_not_in_current_game"]
      if L2_3 then
        goto lbl_24
      end
    end
    L2_3 = TRSTR
    L2_3 = L2_3["top.load_error.player"]
    ::lbl_24::
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.show_error_msg
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
    L3_3 = log
    L3_3 = L3_3.info
    L4_3 = "not current_treasure in get_treasure_group: "
    L5_3 = L0_1.tostringf
    L6_3 = L1_3
    L5_3 = L5_3(L6_3)
    L6_3 = "res: "
    L7_3 = L0_3
    L3_3(L4_3, L5_3, L6_3, L7_3)
    goto lbl_55
    ::lbl_38::
    L2_3 = A0_2.closed
    if L2_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.fill_list
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.setup_gui
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.setup_list
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.setup_league_panel
    L2_3(L3_3)
    ::lbl_55::
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._loading_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._loading_thread
  L1_2(L2_2, L3_2)
end

L6_1.get_data = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gathered_info"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L6_1.create_gathered_info = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  if L1_2 then
    L1_2 = A0_2.error_msg_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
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
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_close = L7_1

function L7_1(A0_2, ...)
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

L6_1.on_find_MouseButtonClick = L7_1
return L6_1
