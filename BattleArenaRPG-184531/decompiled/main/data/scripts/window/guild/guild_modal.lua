local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.busy_indicator"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.manage.guild_info_controller"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.tab_bar"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "guild_modal"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/guild_modal.layout"
  L2_2 = L5_1
  L3_2 = A0_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.guild
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.guild_info_controller = L2_2
  L2_2 = require
  L3_2 = "window.guild.guild_tab_chat"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.guild
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.chat_tab = L2_2
  L2_2 = require
  L3_2 = "window.guild.guild_tab_manage"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.guild_tab = L2_2
  L2_2 = require
  L3_2 = "window.guild.guild_tab_mercenary"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.camp_tab = L2_2
  L2_2 = require
  L3_2 = "window.guild.guild_tab_events"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.guild
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.events_tab = L2_2
  L2_2 = {}
  L3_2 = A0_2.chat_tab
  L2_2.chat = L3_2
  L3_2 = A0_2.guild_tab
  L2_2.guild = L3_2
  L3_2 = A0_2.camp_tab
  L2_2.camp = L3_2
  L3_2 = A0_2.events_tab
  L2_2.events = L3_2
  A0_2.tabs = L2_2
  A0_2.page_to_activate = A1_2
  A0_2.time = 0
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.guild_info_controller
  return L1_2
end

L8_1.get_guild_info_controller = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.scene
  L1_2 = L1_2.scene_popup
  if L1_2 then
    L1_2 = A0_2.scene
    L1_2 = L1_2.scene_popup
    L1_2 = L1_2._popup
    L1_2 = L1_2.is_showed
    if L1_2 then
      L1_2 = A0_2.scene
      L1_2 = L1_2.scene_popup
      L1_2 = L1_2.mechanics
      if L1_2 == "guild" then
        L1_2 = A0_2.scene
        L1_2 = L1_2.scene_popup
        L1_2 = L1_2._popup
        L2_2 = L1_2
        L1_2 = L1_2.hide
        L1_2(L2_2)
      end
    end
  end
end

L8_1.hide_guild_popup = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.load_cached
  L1_2(L2_2)
  L8_1.show_sound = "tap_aliance"
  L1_2 = A0_2.page_to_activate
  if not L1_2 then
    A0_2.page_to_activate = "chat"
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.page_container = L1_2
  L1_2 = L6_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.page_to_activate
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = A0_2.tab_bar
  L2_2 = A0_2.tab_bar
  L2_2 = L2_2.activate
  L1_2.orig_activate = L2_2
  L1_2 = A0_2.tab_bar
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.active_tab
    if L2_3 then
      L2_3 = A0_2.active_tab
      L2_3 = L2_3.ask_close
      if L2_3 then
        L2_3 = A0_2.active_tab
        L3_3 = L2_3
        L2_3 = L2_3.ask_close
        
        function L4_3()
          local L0_4, L1_4, L2_4
          L0_4 = A0_2.tab_bar
          L0_4 = L0_4.orig_activate
          L1_4 = A0_2.tab_bar
          L2_4 = A1_3
          L0_4(L1_4, L2_4)
        end
        
        L2_3(L3_3, L4_3)
    end
    else
      L2_3 = A0_2.tab_bar
      L2_3 = L2_3.orig_activate
      L3_3 = A0_2.tab_bar
      L4_3 = A1_3
      L2_3(L3_3, L4_3)
    end
  end
  
  L1_2.activate = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.hide_guild_popup
  L1_2(L2_2)
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.update_guild_info
  L1_2(L2_2)
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_online_users
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.on_show_modal
  L2_2()
  L2_2 = A0_2.active_tab
  if L2_2 then
    L2_2 = A0_2.active_tab
    L2_2 = L2_2.on_show_modal
    if L2_2 then
      L2_2 = A0_2.active_tab
      L3_2 = L2_2
      L2_2 = L2_2.on_show_modal
      L2_2(L3_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_online_users
  L2_2(L3_2)
  L2_2 = A0_2.guild_info_controller
  L3_2 = L2_2
  L2_2 = L2_2.update_guild_info
  L2_2(L3_2)
end

L8_1.on_show_modal = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.active_tab
  L1_2 = L1_2.ask_close
  if L1_2 then
    L1_2 = A0_2.active_tab
    L2_2 = L1_2
    L1_2 = L1_2.ask_close
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L1_2(L2_2, L3_2)
  else
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L8_1.on_window_close_pressed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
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

L8_1.on_close = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.page_container
  A1_2.container = L3_2
  A0_2.active_tab = A1_2
end

L8_1.on_tab_change = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.update_guild_info
  L1_2(L2_2)
end

L8_1.on_tab_changed = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.active_tab
  L2_2 = A0_2.tabs
  L2_2 = L2_2.chat
  if L1_2 ~= L2_2 then
    return
  end
  L1_2 = A0_2.screen_visible_rect
  if not L1_2 then
    return
  end
  L1_2 = A0_2.keyboard_focus_widget
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.center_root
    L1_2(L2_2)
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.modal_moved_up
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "post_button"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L3_2 = L3_2 * 0.5
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2.tabs
    L1_2 = L1_2.chat
    L1_2 = L1_2.scroll_w
    L2_2 = L1_2
    L1_2 = L1_2.scrollToLast
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L8_1.check_need_move = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active_tab
  L2_2 = L2_2.update
  if L2_2 then
    L2_2 = A0_2.active_tab
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.active_tab
  L2_2 = L2_2.tab_name
  if L2_2 ~= "chat" then
    L2_2 = A0_2.chat_tab
    L3_2 = L2_2
    L2_2 = L2_2.inactive_chat_update
    L2_2(L3_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_online_users
    L2_2(L3_2)
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = A0_2.tab_bar
    L3_2 = L2_2
    L2_2 = L2_2.update_notifications
    L2_2(L3_2)
  end
end

L8_1.update = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.count_online
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "online_counter"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["chat.online_users"]
  L5_2.online_counter = L1_2
  L5_2.members_count = L2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L8_1.update_online_users = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.guild_world_changed
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.debug
      L3_2 = "[guild_modal]"
      L4_2 = "process_events"
      L5_2 = "guild_world_changed"
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = A1_2.changes
      if L2_2 then
        L3_2 = string
        L3_2 = L3_2.find
        L4_2 = L2_2
        L5_2 = "main/resources/activity_points"
        L6_2 = 1
        L7_2 = true
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
        if L3_2 then
          L3_2 = log
          L3_2 = L3_2.info
          L4_2 = "[guild_modal]"
          L5_2 = "mark need update activity cache"
          L3_2(L4_2, L5_2)
          L3_2 = A0_2.guild_info_controller
          L4_2 = L3_2
          L3_2 = L3_2.reset_cached_info
          L5_2 = "activity"
          L3_2(L4_2, L5_2)
        end
      end
      L3_2 = A0_2.guild_info_controller
      L4_2 = L3_2
      L3_2 = L3_2.update_guild_info
      L3_2(L4_2)
    end
  end
  L2_2 = A0_2.active_tab
  L2_2 = L2_2.process_events
  if L2_2 then
    L2_2 = A0_2.active_tab
    L3_2 = L2_2
    L2_2 = L2_2.process_events
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.process_events = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.busy = L1_2
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.root
    L1_2.visible = false
  end
  L1_2 = A0_2.busy
  if L1_2 then
    L1_2 = A0_2.busy
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  end
  L1_2 = false
  return L1_2
end

L8_1.on_start_loading = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.active_tab
  if L1_2 then
    L1_2 = A0_2.active_tab
    L1_2 = L1_2.root
    L1_2.visible = true
  end
  L1_2 = A0_2.busy
  if L1_2 then
    L1_2 = A0_2.busy
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L8_1.on_finish_loading = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[guild_modal]"
  L4_2 = "fill_guild_info"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.active_tab
  if L2_2 then
    L2_2 = A0_2.active_tab
    L2_2 = L2_2.fill_guild_info
    if L2_2 then
      L2_2 = A0_2.active_tab
      L3_2 = L2_2
      L2_2 = L2_2.fill_guild_info
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L8_1.fill_guild_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.unlock_require
  L3_2 = "guild"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L4_2 = L2_1.show
    L5_2 = {}
    L5_2.caption = ""
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["stageselect.available_on_level"]
    L7_2.level = L3_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.text = L6_2
    L5_2.sound = "tap_gui"
    L4_2(L5_2)
    return
  end
  L4_2 = L8_1.show_window
  L5_2 = A0_2
  L4_2(L5_2)
end

L8_1.check_and_show_window = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.pending_join_request
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L2_1.show
    L2_2 = {}
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["guild.wait_accept_join_request"]
    L6_2 = L3_1.instance
    L7_2 = L6_2
    L6_2 = L6_2.get_guild_name
    L6_2 = L6_2(L7_2)
    L4_2.squad_name = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L2_2.text = L3_2
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2.OK
    L3_2.text = L4_2
    L2_2.ok = L3_2
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2["guild.cancel_join_request"]
    L3_2.text = L4_2
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = L3_1.instance
      L0_3 = L0_3.guild
      L1_3 = L0_3
      L0_3 = L0_3.is_joined
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        L0_3 = L5_1.cancel_join_request
        L0_3()
      end
    end
    
    L3_2.on = L4_2
    L3_2.red = true
    L2_2.cancel = L3_2
    L2_2.outside = "ok"
    L1_2(L2_2)
  else
    L1_2 = L3_1.instance
    L1_2 = L1_2.guild
    L2_2 = L1_2
    L1_2 = L1_2.is_joined
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = L8_1
      L2_2 = A0_2
      L1_2 = L1_2(L2_2)
      L3_2 = L1_2
      L2_2 = L1_2.show
      L2_2(L3_2)
    else
      L1_2 = require
      L2_2 = "window.guild.guild_join_modal"
      L1_2 = L1_2(L2_2)
      L1_2 = L1_2()
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    end
  end
end

L8_1.show_window = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.active_tab
  L2_2 = L2_2.ask_close
  if L2_2 then
    L2_2 = A0_2.active_tab
    L3_2 = L2_2
    L2_2 = L2_2.ask_close
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2
    L2_2()
  end
end

L8_1.boss_click = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.show_notification_popup = L9_1
return L8_1
