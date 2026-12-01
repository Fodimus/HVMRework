local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.busy_indicator"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.guild.events.base"
L10_1, L11_1, L12_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1)
L9_1.name = "festive_event"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._layout = "ui/guild/festive_cell.layout"
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._time = 0
  L2_2 = L1_1.instance
  L2_2 = L2_2.festive_controller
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

L9_1._init = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.has_cell
  L5_2 = L9_1.name
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L9_1.had_event
  L4_2 = A2_2
  L3_2 = not L3_2 and L3_2
  return L3_2
end

L9_1.need_create = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2._container = A1_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.load_ui
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "finish_busy"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.busy = L3_2
  L3_2 = L4_1
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "place_busy"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.place_busy = L3_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = require
    L2_3 = "client.actions.special_actions"
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3.festive_event
    L4_3 = L2_3
    L3_3 = L2_3.on_click
    L3_3(L4_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "members"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_my_guild
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_members_modal
      L1_3(L2_3)
    end
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "results"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_my_guild
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_last_season_top
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "take_reward"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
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
  
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1.load_ui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.festive_event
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
  L5_2 = L3_2.start_at
  if not L5_2 then
    L5_2 = 0
  end
  if L4_2 <= L5_2 then
    L5_2 = L3_2.state
    L6_2 = L2_1.challenge_action_state
    L6_2 = L6_2.disabled
    L5_2 = L5_2 ~= L6_2
    return L5_2
  end
end

L9_1.had_event = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.load_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_gui
  L1_2(L2_2)
  L1_2 = true
  return L1_2
end

L9_1.update_data = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2._container
    L3_2 = L3_2.size
  end
  L4_2 = L9_1.baseclass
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

L9_1.resize = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "festive_cell_container"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.findWidget
    L4_2 = "events_list"
    L2_2 = L2_2(L3_2, L4_2)
  end
  return L2_2
end

L9_1.get_container = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L3_2.is_my = L2_2
  L3_2.guild = A1_2
  L4_2 = A0_2._window
  L4_2 = L4_2.guild_info_controller
  L4_2 = L4_2.guild
  L4_2 = L4_2.model
  L3_2.guild_model = L4_2
  L4_2 = A0_2._window
  L4_2 = L4_2.guild_info_controller
  L3_2.guild_info_controller = L4_2
  A0_2.data = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_gui
  L3_2(L4_2)
end

L9_1.setup = L10_1

function L10_1(A0_2)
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

L9_1.hide_elements = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._controller
  L1_2 = L1_2._current_action
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.state
  L4_2 = L2_1.challenge_action_state
  L4_2 = L4_2.active
  L3_2 = L3_2 == L4_2
  L2_2.enabled = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.hide_elements
  L3_2(L4_2)
  L3_2 = L1_2.state
  L4_2 = L2_1.challenge_action_state
  L4_2 = L4_2.anonce
  if L3_2 == L4_2 then
    L4_2 = A0_2
    L3_2 = A0_2.fill_anonce_gui
    L5_2 = L1_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = L1_2.state
    L4_2 = L2_1.challenge_action_state
    L4_2 = L4_2.active
    if L3_2 == L4_2 then
      L4_2 = A0_2
      L3_2 = A0_2.fill_active_gui
      L5_2 = L1_2
      L3_2(L4_2, L5_2)
      L3_2 = A0_2._controller
      L3_2 = L3_2._load_guild_data
      if L3_2 then
        L3_2 = A0_2._wait_active_season
        if not L3_2 then
          L3_2 = Sandbox
          L3_2 = L3_2.LuaThread
          
          function L4_2()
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
          
          L3_2 = L3_2(L4_2)
          A0_2._wait_active_season = L3_2
          L3_2 = A0_2._window
          L3_2 = L3_2.thread
          L4_2 = L3_2
          L3_2 = L3_2.AddThread
          L5_2 = A0_2._wait_active_season
          L3_2(L4_2, L5_2)
        end
      else
        L4_2 = A0_2
        L3_2 = A0_2.load_top_data
        L5_2 = L1_2
        L3_2(L4_2, L5_2)
      end
    else
      L3_2 = L1_2.state
      L4_2 = L2_1.challenge_action_state
      L4_2 = L4_2.finished
      if L3_2 == L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.fill_finished_gui
        L5_2 = L1_2
        L3_2(L4_2, L5_2)
        L4_2 = A0_2
        L3_2 = A0_2.load_finished_data
        L5_2 = L1_2
        L3_2(L4_2, L5_2)
      end
    end
  end
end

L9_1.setup_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._layout
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.warning
    L3_2 = "fill_active_gui called but layout is nil; skipping"
    L2_2(L3_2)
    return
  end
  L2_2 = A1_2.def
  L2_2 = L2_2.reskin
  L4_2 = A0_2
  L3_2 = A0_2.is_my_guild
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "festive_event."
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event_descr"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "action.festive_event_"
  L7_2 = L2_2
  L8_2 = ".text"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.load_anim
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "event_timer"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.w = L5_2
  L4_2.key = "challenge.time_left"
  L5_2 = A1_2.end_at
  L4_2.end_at = L5_2
  A0_2._timer = L4_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "members"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  L4_2 = A0_2.compact_mode
  if L4_2 then
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "members"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "event"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntPoint
    L6_2 = 140
    L7_2 = 14
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.position = L5_2
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "event_name"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = 80
    L7_2 = 14
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "event_name"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.setProperty
    L6_2 = "TextAlign"
    L7_2 = "Left VCenter"
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2._layout
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "event_descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = 80
    L7_2 = 24
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
    L4_2 = A0_2.place
    if L4_2 then
      L4_2 = A0_2.scores
      if L4_2 then
        L4_2 = A0_2._controller
        L5_2 = L4_2
        L4_2 = L4_2.cacl_level
        L6_2 = A0_2.scores
        L4_2 = L4_2(L5_2, L6_2)
        if not L4_2 then
          L4_2 = "-"
        end
        L5_2 = A0_2._layout
        L6_2 = L5_2
        L5_2 = L5_2.findWidget
        L7_2 = "event_descr"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = TRSTR
        L6_2 = L6_2["guild_boss.boss_place"]
        L7_2 = " "
        L8_2 = A0_2.place
        L9_2 = "\n"
        L10_2 = TRSTR
        L10_2 = L10_2["festive_event.rating_title.halloween"]
        L11_2 = " "
        L12_2 = L4_2
        L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
        L5_2.caption = L6_2
    end
    else
      L4_2 = A0_2._layout
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "event_descr"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.caption = ""
    end
  end
end

L9_1.fill_active_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
  L2_2 = A0_2._loaded_active_season
  if not L2_2 then
    L2_2 = A0_2.compact_mode
    if L2_2 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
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
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = A0_2.place_busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2._controller
    L1_3 = L0_3
    L0_3 = L0_3.load_group_top
    L2_3 = A0_2.data
    L2_3 = L2_3.guild
    L2_3 = L2_3.id
    L3_3 = A1_2.def
    L3_3 = L3_3.id
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
    if L0_3 then
      L2_3 = ipairs
      L3_3 = L1_3.festive_group
      if not L3_3 then
        L3_3 = {}
      end
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = L6_3.id
        L8_3 = A0_2.data
        L8_3 = L8_3.guild
        L8_3 = L8_3.id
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
  
  L2_2 = L2_2(L3_2)
  A0_2._loaded_active_season = L2_2
  L2_2 = A0_2._window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._loaded_active_season
  L2_2(L3_2, L4_2)
end

L9_1.load_top_data = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.def
  L2_2 = L2_2.reskin
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "action.festive_event_"
  L6_2 = L2_2
  L7_2 = ".title"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L5_2 = "action.festive_event_"
  L6_2 = L2_2
  L7_2 = ".text"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.load_anim
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "event_timer"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.w = L4_2
  L3_2.key = "challenge.start_through_format"
  L4_2 = A1_2.start_at
  L3_2.end_at = L4_2
  A0_2._timer = L3_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "excepted"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 280
  L6_2 = 24
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
end

L9_1.fill_anonce_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.prev_def
  L2_2 = L2_2.reskin
  L4_2 = A0_2
  L3_2 = A0_2.is_my_guild
  L3_2 = L3_2(L4_2)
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
  L7_2 = "action.festive_event_"
  L8_2 = L2_2
  L9_2 = ".title"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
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
  L6_2 = A0_2.load_anim
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
  L6_2 = L1_1.instance
  L8_2 = L6_2
  L7_2 = L6_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L6_2.model
  L8_2 = L8_2.actions
  L8_2 = L8_2.festive_event
  L9_2 = L8_2
  L8_2 = L8_2.can_take_savings
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if L3_2 then
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "members"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = not L8_2
    L9_2.visible = L10_2
    if L8_2 then
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "results"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "take_reward"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = true
    else
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "results"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = true
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "take_reward"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
    end
  else
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "results"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "members"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
  end
  L9_2 = {}
  L10_2 = A0_2._layout
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "event_timer"
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.w = L10_2
  L9_2.key = "fest_event.will_be_removed"
  L10_2 = A1_2.collect_reward_end
  if not L10_2 then
    L10_2 = 0
  end
  L9_2.end_at = L10_2
  A0_2._timer = L9_2
  L9_2 = A0_2.compact_mode
  if L9_2 then
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "take_reward"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 144
    L12_2 = 18
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "take_reward"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 80
    L12_2 = 24
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = 82
    L11_2 = L5_2.height
    L9_2 = L9_2(L10_2, L11_2)
    L5_2.size = L9_2
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "event_descr"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2
    L9_2 = L9_2.setProperty
    L11_2 = "WordWrap"
    L12_2 = "false"
    L9_2(L10_2, L11_2, L12_2)
  end
end

L9_1.fill_finished_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = "idle_1"
  if A0_2 and A0_2 ~= 0 then
    L3_2 = nil
    L4_2 = ipairs
    L5_2 = L8_1.festive_event_progress
    L5_2 = L5_2.by_level_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.progress
      if A0_2 >= L9_2 then
        L3_2 = L8_2
      else
        break
      end
    end
    if L3_2 then
      L4_2 = 1
      if A1_2 then
        L5_2 = A1_2._current_action
        if L5_2 then
          L5_2 = A1_2._current_action
          L5_2 = L5_2.def
          L4_2 = L5_2.max_anim_state
        end
      end
      L5_2 = math
      L5_2 = L5_2.min
      L6_2 = L3_2.anim_state
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = "idle_"
      L7_2 = L5_2
      L2_2 = L6_2 .. L7_2
    end
  end
  return L2_2
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._chest_anim
  if L1_2 then
    L1_2 = L10_1
    L2_2 = A0_2.scores
    L3_2 = A0_2._controller
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = A0_2._chest_anim
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = L1_2
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  end
end

L9_1.update_chest_anim = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.place
  if not L2_2 then
    L2_2 = A0_2._loaded_finished_season
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L3_2 = A0_2
  L2_2 = A0_2.update_guild_data
  L2_2(L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2._controller
    L1_3 = L0_3
    L0_3 = L0_3.get_finished_season_top
    L2_3 = A0_2.data
    L2_3 = L2_3.guild
    L2_3 = L2_3.id
    L3_3 = A1_2.def
    L3_3 = L3_3.id
    L0_3 = L0_3(L1_3, L2_3, L3_3)
    if L0_3 then
      L1_3 = ipairs
      L2_3 = L0_3 or L2_3
      if not L0_3 then
        L2_3 = {}
      end
      L1_3, L2_3, L3_3 = L1_3(L2_3)
      for L4_3, L5_3 in L1_3, L2_3, L3_3 do
        L6_3 = L5_3.id
        L7_3 = A0_2.data
        L7_3 = L7_3.guild
        L7_3 = L7_3.id
        if L6_3 == L7_3 then
          L6_3 = L5_3.place
          A0_2.place = L6_3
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
  
  L2_2 = L2_2(L3_2)
  A0_2._loaded_finished_season = L2_2
  L2_2 = A0_2._window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2._loaded_finished_season
  L2_2(L3_2, L4_2)
end

L9_1.load_finished_data = L11_1
L11_1 = {}
L12_1 = {}
L12_1.x = 0
L12_1.y = 4
L11_1.cyberd = L12_1
L12_1 = {}
L12_1.x = 0
L12_1.y = 2
L11_1.christmas = L12_1
L12_1 = {}
L12_1.x = 0
L12_1.y = -2
L11_1.nyear = L12_1
L12_1 = {}
L12_1.x = 0
L12_1.y = 12
L11_1.lunar = L12_1
L12_1 = {}
L12_1.x = 0
L12_1.y = 4
L11_1.patrick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scene_w"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.object
  if not L3_2 then
    L3_2 = Sandbox
    L3_2 = L3_2.Container
    L3_2 = L3_2()
    L4_2 = L5_1.load_skeleton_animation
    L5_2 = {}
    L5_2.scale = 0.35
    L6_2 = "/gamedata/art/festive_"
    L7_2 = A1_2
    L8_2 = ".nxa"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.skelet = L6_2
    L5_2.shared = true
    L4_2 = L4_2(L5_2)
    L2_2.object = L3_2
    L6_2 = L3_2
    L5_2 = L3_2.AddObject
    L7_2 = L4_2.container
    L5_2(L6_2, L7_2)
    L5_2 = L11_1[A1_2]
    if L5_2 then
      L7_2 = L3_2
      L6_2 = L3_2.GetTransformModificator
      L6_2 = L6_2(L7_2)
      L7_2 = Sandbox
      L7_2 = L7_2.Vector2f
      L8_2 = L5_2.x
      L9_2 = L5_2.y
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.Translate = L7_2
    end
    L6_2 = A0_2._window
    L6_2 = L6_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    L8_2 = L4_2.controller
    L6_2(L7_2, L8_2)
    L6_2 = L4_2.controller
    L7_2 = L6_2
    L6_2 = L6_2.StartAnimation
    L8_2 = "Shadow"
    L9_2 = 0
    L6_2(L7_2, L8_2, L9_2)
  end
end

L9_1.load_anim = L12_1

function L12_1(A0_2, A1_2)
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

L9_1.update = L12_1

function L12_1(A0_2)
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
          L7_2 = L3_1.timediff_tostring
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

L9_1.timer_update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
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

L9_1.on_hide = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2._controller
  L2_2 = L2_2._current_action
  if not L2_2 then
    return
  end
  L3_2 = require
  L4_2 = "window.guild.festive_event.results_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = A0_2._controller
  L5_2 = L5_2._season_id
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L9_1.show_last_season_top = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._window
  L2_2 = L2_2.guild_info_controller
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.check_data
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2._window
    L3_2 = L2_2
    L2_2 = L2_2.show_notification_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["guild.load_error.challenge"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = require
  L3_2 = "window.guild.festive_event.members_modal_common"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2._window
  L4_2 = L4_2.guild_info_controller
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L9_1.show_members_modal = L12_1

function L12_1(A0_2)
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

L9_1.update_guild_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2._controller
  L2_2 = L2_2.level
  if not L2_2 then
    L3_2 = A0_2._window
    L4_2 = L3_2
    L3_2 = L3_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild.load_error.challenge"]
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = L1_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.festive_event
  L6_2 = L5_2
  L5_2 = L5_2.can_take_savings
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = L6_1.open_festive_savings
  L7_2 = {}
  L7_2.level = L2_2
  L6_2 = L6_2(L7_2)
  L7_2 = L1_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = {}
    L9_2 = "festive_chest"
    L10_2 = A0_2._controller
    L10_2 = L10_2._season_id
    L8_2.k1 = L10_2
    L8_2.k2 = L2_2
    L8_2[1] = L9_2
    L9_2 = L7_1.stat_rewards
    L10_2 = L6_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = require
    L10_2 = "window.guild.festive_event.rewards_modal"
    L9_2 = L9_2(L10_2)
    L10_2 = L6_2
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.show
    L10_2(L11_2)
  end
end

L9_1.take_final_reward = L12_1
return L9_1
