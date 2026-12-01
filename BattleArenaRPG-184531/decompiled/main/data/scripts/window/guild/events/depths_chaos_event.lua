local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.busy_indicator"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = require
L9_1 = "window.guild.events.base"
L8_1, L9_1 = L8_1(L9_1)
L7_1 = L7_1(L8_1, L9_1)
L7_1.name = "depths_chaos_event"

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._layout = "ui/guild/festive_cell.layout"
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._time = 0
  L2_2 = L1_1.instance
  L2_2 = L2_2.depths_chaos_event_controller
  A0_2._controller = L2_2
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.load_info
  L2_2(L3_2)
  L2_2 = A0_2._window
  L3_2 = L2_2
  L2_2 = L2_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2._controller
    L1_3 = L0_3
    L0_3 = L0_3.is_loaded
    L0_3 = L0_3(L1_3)
    if not L0_3 then
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.reset_data
      L0_3(L1_3)
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.load_guild_info
      L0_3(L1_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.has_cell
  L5_2 = L7_1.name
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L7_1.had_event
  L4_2 = A2_2
  L3_2 = not L3_2 and L3_2
  return L3_2
end

L7_1.need_create = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._container = A1_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2.load_ui
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L3_1
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "finish_busy"
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.busy = L3_2
  L3_2 = L3_1
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "place_busy"
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.place_busy = L3_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scene_w"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntCoord
  L5_2 = 5
  L6_2 = 1
  L7_2 = 52
  L8_2 = 52
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L3_2.coord = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/guild/depths_chaos_event_portrait.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "event_icon"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2._event_icon = L5_2
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "event"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_my_guild
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L1_3 = A0_2._window
    L1_3 = L1_3.chat_tab
    if L1_3 then
      L1_3 = A0_2._window
      L1_3 = L1_3.chat_tab
      L1_3 = L1_3._duel_button_active
      if L1_3 then
        L1_3 = A0_2._window
        L2_3 = L1_3
        L1_3 = L1_3.show_notification_popup
        L3_3 = A0_2._layout
        L4_3 = TRSTR
        L4_3 = L4_3["guild.load_error.duel"]
        L1_3(L2_3, L3_3, L4_3)
    end
    else
      L1_3 = require
      L2_3 = "window.actions.depths_chaos.event_modal"
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3()
      L2_3 = L1_3
      L1_3 = L1_3.show
      L1_3(L2_3)
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "members"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_members_modal
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "results"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_my_guild
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L1_3 = A0_2._window
      L1_3 = L1_3.chat_tab
      if L1_3 then
        L1_3 = A0_2._window
        L1_3 = L1_3.chat_tab
        L1_3 = L1_3._duel_button_active
        if L1_3 then
          L1_3 = A0_2._window
          L2_3 = L1_3
          L1_3 = L1_3.show_notification_popup
          L3_3 = A0_2._layout
          L4_3 = TRSTR
          L4_3 = L4_3["guild.load_error.duel"]
          L1_3(L2_3, L3_3, L4_3)
      end
      else
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_last_season_top
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "take_reward"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonClick
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_my_guild
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.take_final_reward
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
  end
  
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L7_1.load_ui = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_my_guild
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2._controller
  L1_2 = L1_2._current_action
  if L1_2 then
    L2_2 = L1_2.prev_def
    if L2_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.results_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.prev_def
  L3_2 = L3_2.id
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L7_1.show_last_season_top = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._window
  L2_2 = L2_2.guild_info_controller
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_my_guild
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = A0_2._window
  L2_2 = L2_2.chat_tab
  if L2_2 then
    L2_2 = A0_2._window
    L2_2 = L2_2.chat_tab
    L2_2 = L2_2._duel_button_active
    if L2_2 then
      L2_2 = A0_2._window
      L3_2 = L2_2
      L2_2 = L2_2.show_notification_popup
      L4_2 = A0_2._layout
      L5_2 = TRSTR
      L5_2 = L5_2["guild.load_error.duel"]
      L2_2(L3_2, L4_2, L5_2)
      return
    end
  end
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.load_info
  L2_2(L3_2)
  L2_2 = A0_2._controller
  L2_2 = L2_2._current_action
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L2_2.active
    if L3_2 then
      L3_2 = L2_2.current_season
      if L3_2 then
        goto lbl_40
      end
    end
    L3_2 = L2_2.prev_def
  end
  ::lbl_40::
  if L3_2 then
    L4_2 = A0_2._controller
    L5_2 = L4_2
    L4_2 = L4_2.check_data
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_54
    end
  end
  L4_2 = A0_2._window
  L5_2 = L4_2
  L4_2 = L4_2.show_notification_popup
  L6_2 = A1_2
  L7_2 = TRSTR
  L7_2 = L7_2["guild.load_error.challenge"]
  L4_2(L5_2, L6_2, L7_2)
  do return end
  ::lbl_54::
  L4_2 = require
  L5_2 = "window.actions.depths_chaos.event_members_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._window
  L5_2 = L5_2.guild_info_controller
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.show
  L4_2(L5_2)
end

L7_1.show_members_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_event
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.created_at
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.active
  if L5_2 then
    L5_2 = L3_2.start_at
    L5_2 = L4_2 <= L5_2
    return L5_2
  end
  L5_2 = L3_2.prev_def
  if L5_2 then
    L5_2 = L3_2.prev_def
    L5_2 = L5_2.from
    L5_2 = L4_2 <= L5_2
    return L5_2
  end
  L5_2 = false
  return L5_2
end

L7_1.had_event = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.load_info
  L1_2(L2_2)
  L1_2 = A0_2._controller
  L1_2 = L1_2._current_action
  if L1_2 then
    L2_2 = L1_2.active
    if L2_2 then
      goto lbl_16
    end
    L2_2 = L1_2.prev_def
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_16::
  L3_2 = A0_2
  L2_2 = A0_2.setup_gui
  L2_2(L3_2)
  L2_2 = true
  return L2_2
end

L7_1.update_data = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2._container
    L3_2 = L3_2.size
  end
  L4_2 = L7_1.baseclass
  L4_2 = L4_2.resize
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.compact_mode = A2_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_gui
  L4_2(L5_2)
end

L7_1.resize = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "depths_chaos_event_cell_container"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "events_list"
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L7_1.get_container = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.is_my_guild
  L3_2 = L3_2(L4_2)
  L2_2.is_my = L3_2
  L2_2.guild = A1_2
  L3_2 = A0_2._window
  L3_2 = L3_2.guild_info_controller
  L3_2 = L3_2.guild
  L3_2 = L3_2.model
  L2_2.guild_model = L3_2
  L3_2 = A0_2._window
  L3_2 = L3_2.guild_info_controller
  L2_2.guild_info_controller = L3_2
  A0_2.data = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_gui
  L2_2(L3_2)
end

L7_1.setup = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "excepted"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "event"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "members"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "results"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "take_reward"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.origin_pos
  if not L1_2 then
    L1_2 = {}
    A0_2.origin_pos = L1_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "event"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.event = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "results"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.results = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "take_reward"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.take_reward = L2_2
  end
  L1_2 = A0_2.origin_size
  if not L1_2 then
    L1_2 = {}
    A0_2.origin_size = L1_2
    L1_2 = A0_2.origin_size
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "event_name"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.size
    L1_2.event_name = L2_2
    L1_2 = A0_2.origin_size
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "event_descr"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.size
    L1_2.event_descr = L2_2
    L1_2 = A0_2.origin_size
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "results"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.size
    L1_2.results = L2_2
    L1_2 = A0_2.origin_size
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "take_reward"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.size
    L1_2.take_reward = L2_2
  end
  L1_2 = pairs
  L2_2 = A0_2.origin_pos
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.position = L5_2
  end
  L1_2 = pairs
  L2_2 = A0_2.origin_size
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.size = L5_2
  end
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "event_name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.setProperty
  L3_2 = "TextAlign"
  L4_2 = "Left Top"
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "event_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.setProperty
  L3_2 = "WordWrap"
  L4_2 = "true"
  L1_2(L2_2, L3_2, L4_2)
end

L7_1.hide_elements = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.update_guild_data
  L1_2(L2_2)
  L1_2 = A0_2._controller
  L1_2 = L1_2._current_action
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.active
    if L2_2 then
      L2_2 = L1_2.current_season
      if L2_2 then
        goto lbl_14
      end
    end
    L2_2 = L1_2.prev_def
  end
  ::lbl_14::
  if L2_2 then
    L3_2 = L2_2.id
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = nil
  ::lbl_20::
  L4_2 = A0_2.data
  if L4_2 then
    L4_2 = A0_2.data
    L4_2 = L4_2.guild
    if L4_2 then
      L4_2 = A0_2.data
      L4_2 = L4_2.guild
      L4_2 = L4_2.id
      if L4_2 then
        goto lbl_33
      end
    end
  end
  L4_2 = nil
  ::lbl_33::
  L5_2 = A0_2._season_id
  if L5_2 == L3_2 then
    L5_2 = A0_2._guild_id
    if L5_2 == L4_2 then
      goto lbl_46
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.on_hide
  L5_2(L6_2)
  A0_2.scores = nil
  A0_2.place = nil
  A0_2._finished_season_id = nil
  A0_2._season_id = L3_2
  A0_2._guild_id = L4_2
  ::lbl_46::
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_2 or L6_2
  if L1_2 then
    L6_2 = L1_2.active
  end
  L5_2.enabled = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.hide_elements
  L5_2(L6_2)
  if L1_2 then
    L5_2 = L1_2.active
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.fill_active_gui
      L7_2 = L1_2
      L5_2(L6_2, L7_2)
      L5_2 = A0_2._controller
      L5_2 = L5_2._load_guild_data
      if L5_2 then
        L5_2 = A0_2._wait_active_season
        if not L5_2 then
          L5_2 = Sandbox
          L5_2 = L5_2.LuaThread
          
          function L6_2()
            local L0_3, L1_3, L2_3
            L0_3 = A0_2.place_busy
            L1_3 = L0_3
            L0_3 = L0_3.show
            L0_3(L1_3)
            while true do
              L0_3 = A0_2._controller
              L1_3 = L0_3
              L0_3 = L0_3.is_loaded
              L0_3 = L0_3(L1_3)
              if L0_3 then
                break
              end
              L0_3 = coroutine
              L0_3 = L0_3.yield
              L0_3()
            end
            L0_3 = A0_2.place_busy
            L1_3 = L0_3
            L0_3 = L0_3.hide
            L0_3(L1_3)
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.load_top_data
            L2_3 = L1_2
            L0_3(L1_3, L2_3)
            A0_2._wait_active_season = nil
          end
          
          L5_2 = L5_2(L6_2)
          A0_2._wait_active_season = L5_2
          L5_2 = A0_2._window
          L5_2 = L5_2.thread
          L6_2 = L5_2
          L5_2 = L5_2.AddThread
          L7_2 = A0_2._wait_active_season
          L5_2(L6_2, L7_2)
        end
      else
        L6_2 = A0_2
        L5_2 = A0_2.load_top_data
        L7_2 = L1_2
        L5_2(L6_2, L7_2)
      end
  end
  elseif L1_2 then
    L5_2 = L1_2.prev_def
    if L5_2 then
      L5_2 = A0_2._finished_season_id
      L6_2 = L1_2.prev_def
      L6_2 = L6_2.id
      if L5_2 ~= L6_2 then
        A0_2.scores = nil
        A0_2.place = nil
        L5_2 = L1_2.prev_def
        L5_2 = L5_2.id
        A0_2._finished_season_id = L5_2
      end
      L6_2 = A0_2
      L5_2 = A0_2.fill_finished_gui
      L7_2 = L1_2
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.load_finished_data
      L7_2 = L1_2
      L5_2(L6_2, L7_2)
    end
  end
end

L7_1.setup_gui = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L1_1.instance
  L3_2 = A1_2.prev_def
  if not L3_2 then
    return
  end
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "event_descr"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["depths_chaos_event.event_title"]
  L4_2.caption = L6_2
  L6_2 = TRSTR
  L6_2 = L6_2["action.festive_event_finished.text"]
  L5_2.caption = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 210
  L8_2 = L4_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 210
  L8_2 = L5_2.height
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.load_event_portrait
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.scores
  if L6_2 then
    L6_2 = A0_2._controller
    L7_2 = L6_2
    L6_2 = L6_2.cacl_level
    L8_2 = A0_2.scores
    L6_2 = L6_2(L7_2, L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.is_my_guild
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = L2_2.model
    L7_2 = L7_2.depths_chaos_event
    L8_2 = L7_2
    L7_2 = L7_2.can_take_savings
    L10_2 = L2_2
    L9_2 = L2_2.server_time
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.is_my_guild
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "members"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = not L7_2
    L8_2.visible = L9_2
    if L7_2 and L6_2 then
      L8_2 = A0_2._layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "results"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L8_2 = A0_2._layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "take_reward"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
    else
      L8_2 = A0_2._layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "results"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
      L8_2 = A0_2._layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "take_reward"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
    end
  else
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "results"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "members"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  L8_2 = {}
  L9_2 = A0_2._layout
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "event_timer"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.w = L9_2
  L8_2.key = "fest_event.will_be_removed"
  L9_2 = A1_2.collect_reward_end
  L8_2.end_at = L9_2
  A0_2._timer = L8_2
  L8_2 = A0_2._layout
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "event_timer"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = true
  L8_2 = A0_2.compact_mode
  if L8_2 then
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "members"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "results"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 144
    L11_2 = 18
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "results"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = 80
    L11_2 = 24
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "take_reward"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 144
    L11_2 = 18
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "take_reward"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = 80
    L11_2 = 24
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = 80
    L10_2 = L4_2.height
    L8_2 = L8_2(L9_2, L10_2)
    L4_2.size = L8_2
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = 82
    L10_2 = L5_2.height
    L8_2 = L8_2(L9_2, L10_2)
    L5_2.size = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.setProperty
    L10_2 = "WordWrap"
    L11_2 = "false"
    L8_2(L9_2, L10_2, L11_2)
  end
end

L7_1.fill_finished_gui = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.scores
  if not L2_2 then
    L2_2 = A0_2._loaded_finished_season
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = A1_2.prev_def
  L2_2 = L2_2.id
  L3_2 = A0_2._guild_id
  L4_2 = Sandbox
  L4_2 = L4_2.LuaThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2._controller
    L1_3 = L0_3
    L0_3 = L0_3.get_finished_season_top
    L2_3 = L3_2
    L3_3 = L2_2
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    L1_3 = A0_2._season_id
    L2_3 = L2_2
    if L1_3 == L2_3 then
      L1_3 = A0_2._guild_id
      L2_3 = L3_2
      if L1_3 == L2_3 then
        goto lbl_18
      end
    end
    do return end
    ::lbl_18::
    if L0_3 then
      L1_3 = ipairs
      L2_3 = L0_3
      L1_3, L2_3, L3_3 = L1_3(L2_3)
      for L4_3, L5_3 in L1_3, L2_3, L3_3 do
        L6_3 = L5_3.id
        L7_3 = L3_2
        if L6_3 == L7_3 then
          L6_3 = L5_3.scores
          if not L6_3 then
            L6_3 = 0
          end
          A0_2.scores = L6_3
          break
        end
      end
    end
    L1_3 = A0_2.busy
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.fill_finished_gui
    L3_3 = A1_2
    L1_3(L2_3, L3_3)
    A0_2._loaded_finished_season = nil
  end
  
  L4_2 = L4_2(L5_2)
  A0_2._loaded_finished_season = L4_2
  L4_2 = A0_2._window
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2._loaded_finished_season
  L4_2(L5_2, L6_2)
end

L7_1.load_finished_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.instance
  L3_2 = A0_2.scores
  if not L3_2 then
    L3_2 = A0_2._window
    L4_2 = L3_2
    L3_2 = L3_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild.load_error.challenge"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = A0_2._controller
  L4_2 = L3_2
  L3_2 = L3_2.cacl_level
  L5_2 = A0_2.scores
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos_event
  L5_2 = L4_2
  L4_2 = L4_2.can_take_savings
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L4_2 then
    return
  end
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos_event
  L4_2 = L4_2.state
  L4_2 = L4_2.participation_id
  L5_2 = L5_1.open_depths_chaos_event_savings
  L6_2 = {}
  L6_2.level = L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.execute_drop
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_1.stat_rewards
    L8_2 = L5_2.rewards
    L9_2 = {}
    L10_2 = "depths_chaos_event"
    L9_2.k1 = L4_2
    L9_2.k2 = L3_2
    L9_2[1] = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = require
    L8_2 = "window.guild.festive_event.rewards_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L5_2
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.fill_finished_gui
    L10_2 = A0_2._controller
    L10_2 = L10_2._current_action
    L8_2(L9_2, L10_2)
  end
end

L7_1.take_final_reward = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["depths_chaos_event.event_title"]
  L3_2.caption = L4_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["depths_chaos_event.event_descr"]
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.load_event_portrait
  L5_2 = A1_2.current_season
  L3_2(L4_2, L5_2)
  L3_2 = {}
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event_timer"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.w = L4_2
  L3_2.key = "challenge.time_left"
  L4_2 = A1_2.end_at
  L3_2.end_at = L4_2
  A0_2._timer = L3_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_timer"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "members"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = A0_2.compact_mode
  if L3_2 then
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "members"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "event"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = 140
    L6_2 = 14
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "event_name"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = 80
    L6_2 = 14
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.size = L4_2
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "event_name"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.setProperty
    L5_2 = "TextAlign"
    L6_2 = "Left VCenter"
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "event_descr"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = 80
    L6_2 = 24
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.size = L4_2
    L3_2 = A0_2.place
    if L3_2 then
      L3_2 = A0_2.scores
      if L3_2 then
        L3_2 = A0_2.scores
        if L3_2 ~= 0 then
          L3_2 = A0_2._controller
          L4_2 = L3_2
          L3_2 = L3_2.cacl_level
          L5_2 = A0_2.scores
          L3_2 = L3_2(L4_2, L5_2)
          if not L3_2 then
            L3_2 = "-"
          end
          L4_2 = A0_2._layout
          L5_2 = L4_2
          L4_2 = L4_2.findWidget
          L6_2 = "event_descr"
          L4_2 = L4_2(L5_2, L6_2)
          L5_2 = TRSTR
          L5_2 = L5_2["guild_boss.boss_place"]
          L6_2 = " "
          L7_2 = A0_2.place
          L8_2 = "\n"
          L9_2 = L0_1.format
          L10_2 = {}
          L11_2 = TRSTR
          L11_2 = L11_2["depths_chaos_event.guild_level"]
          L10_2.level = L3_2
          L10_2[1] = L11_2
          L9_2 = L9_2(L10_2)
          L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
          L4_2.caption = L5_2
      end
    end
    else
      L3_2 = A0_2._layout
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "event_descr"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.caption = ""
    end
  end
end

L7_1.fill_active_gui = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.is_current_guild_data
  L4_2 = A0_2._guild_id
  L5_2 = A0_2._season_id
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L2_2 = A0_2._controller
    L3_2 = L2_2
    L2_2 = L2_2.is_loaded
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A0_2._controller
      L2_2 = L2_2.points
      A0_2.scores = L2_2
      L2_2 = A0_2._controller
      L2_2 = L2_2.top_place
      A0_2.place = L2_2
    end
  end
  L2_2 = A0_2._loaded_active_season
  if not L2_2 then
    L2_2 = A0_2.compact_mode
    if L2_2 then
      goto lbl_26
    end
  end
  do return end
  ::lbl_26::
  L2_2 = A0_2.place
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_active_gui
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_guild_data
  L2_2(L3_2)
  L2_2 = A0_2._guild_id
  L3_2 = A0_2._season_id
  L4_2 = Sandbox
  L4_2 = L4_2.LuaThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = A0_2.place_busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2._controller
    L1_3 = L0_3
    L0_3 = L0_3.load_group_top
    L2_3 = L2_2
    L3_3 = L3_2
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
    L2_3 = A0_2._season_id
    L3_3 = L3_2
    if L2_3 == L3_3 then
      L2_3 = A0_2._guild_id
      L3_3 = L2_2
      if L2_3 == L3_3 then
        goto lbl_18
      end
    end
    do return end
    ::lbl_18::
    if L0_3 then
      L2_3 = ipairs
      L3_3 = L1_3.depths_chaos_event_guild_top
      if not L3_3 then
        L3_3 = {}
      end
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = L6_3.id
        L8_3 = L2_2
        if L7_3 == L8_3 then
          L7_3 = L6_3.place
          A0_2.place = L7_3
          L7_3 = L6_3.scores
          if not L7_3 then
            L7_3 = 0
          end
          A0_2.scores = L7_3
          break
        end
      end
    end
    L2_3 = A0_2.place_busy
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.fill_active_gui
    L4_3 = A1_2
    L2_3(L3_3, L4_3)
    A0_2._loaded_active_season = nil
  end
  
  L4_2 = L4_2(L5_2)
  A0_2._loaded_active_season = L4_2
  L4_2 = A0_2._window
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2._loaded_active_season
  L4_2(L5_2, L6_2)
end

L7_1.load_top_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.get_event_avatar
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._event_icon
  L4_2 = L4_1.get_avatar_image
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L3_2.image = L4_2
end

L7_1.load_event_portrait = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._need_update_data
  if L2_2 then
    L2_2 = A0_2._loaded_active_season
    if not L2_2 then
      A0_2._need_update_data = nil
      L3_2 = A0_2
      L2_2 = A0_2.update_data
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
    L3_2 = A0_2
    L2_2 = A0_2.timer_update
    L2_2(L3_2)
  end
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._timer
  if L2_2 then
    L2_2 = A0_2._timer
    L2_2 = L2_2.w
    if L2_2 then
      L2_2 = A0_2._timer
      L2_2 = L2_2.key
      if L2_2 then
        L2_2 = A0_2._timer
        L2_2 = L2_2.end_at
        if L2_2 then
          L2_2 = A0_2._timer
          L2_2 = L2_2.end_at
          L2_2 = L2_2 - L1_2
          if L2_2 <= 0 then
            L2_2 = 0
            A0_2._need_update_data = true
          end
          L3_2 = A0_2._timer
          L3_2 = L3_2.w
          L4_2 = L0_1.format
          L5_2 = {}
          L6_2 = TRSTR
          L7_2 = A0_2._timer
          L7_2 = L7_2.key
          L6_2 = L6_2[L7_2]
          L7_2 = L2_1.timediff_tostring
          L8_2 = L2_2
          L7_2 = L7_2(L8_2)
          L5_2.time = L7_2
          L5_2[1] = L6_2
          L4_2 = L4_2(L5_2)
          L3_2.caption = L4_2
        end
      end
    end
  end
end

L7_1.timer_update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._loaded_finished_season
  if L1_2 then
    L1_2 = A0_2._window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._loaded_finished_season
    L1_2(L2_2, L3_2)
    A0_2._loaded_finished_season = nil
  end
  L1_2 = A0_2._loaded_active_season
  if L1_2 then
    L1_2 = A0_2._window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._loaded_active_season
    L1_2(L2_2, L3_2)
    A0_2._loaded_active_season = nil
  end
  L1_2 = A0_2._wait_active_season
  if L1_2 then
    L1_2 = A0_2._window
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2._wait_active_season
    L1_2(L2_2, L3_2)
    A0_2._wait_active_season = nil
  end
  L1_2 = A0_2.place_busy
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.busy
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L7_1.on_hide = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.data
  if L1_2 then
    L1_2 = A0_2._window
    L1_2 = L1_2.guild_info_controller
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = A0_2.data
  L2_2 = A0_2._window
  L2_2 = L2_2.guild_info_controller
  L2_2 = L2_2.guild
  L1_2.guild = L2_2
end

L7_1.update_guild_data = L8_1
return L7_1
