local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.busy_indicator"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.clanwar.prepear.divisions_separation"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.clanwar.group_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "window.guild.events.base"
L10_1, L11_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1)
L9_1.name = "clanwar"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._layout = "ui/guild/clanwar_cell.layout"
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._time = 0
  L2_2 = L2_1.instance
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.update_season_info
  L2_2(L3_2)
end

L9_1._init = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.has_cell
  L5_2 = L9_1.name
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L9_1.had_wars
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
  L3_2 = L5_1
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "busy"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.busy = L3_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "map"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_division_map
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "divisions"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup_divisions
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "raid"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_opponent_map
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "group"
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
      L1_3 = L1_3.update_guild_data
      L1_3(L2_3)
      L1_3 = L7_1
      L2_3 = "top"
      L3_3 = A0_2.data
      L3_3 = L3_3.guild
      L1_3 = L1_3(L2_3, L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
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
    L1_3 = L1_3.show_last_season_top
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L9_1.load_ui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.check_commander
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L9_1.get_last_war
  L2_2 = L2_2()
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.created_at
  L4_2 = L2_2.from
  L5_2 = L3_2 or L5_2
  L5_2 = L4_2 or L5_2
  L5_2 = L3_2 and L4_2 and L3_2 < L4_2
  return L5_2
end

L9_1.had_wars = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.model
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.clanwar_approved
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.action_update
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.state
    L5_2 = L3_1.clanwar_state
    L5_2 = L5_2.prepare
    if L4_2 ~= L5_2 then
      L4_2 = L1_2 or L4_2
      if L1_2 then
        L4_2 = not L2_2
      end
      return L4_2
    end
  end
  L4_2 = true
  return L4_2
end

L9_1.is_approved = L10_1

function L10_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = L2_1.instance
  L2_2 = L0_2
  L1_2 = L0_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L0_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get_without_level_limit
  L4_2 = "clanwar"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    return L3_2
  else
    L3_2 = L2_2.state
    L4_2 = L3_1.clanwar_state
    L4_2 = L4_2.anonce
    if L3_2 == L4_2 then
      L3_2 = L1_1
      L4_2 = L3_2
      L3_2 = L3_2.get_event_season
      L5_2 = L2_2.start_at
      L6_2 = "clanwar"
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = L1_1.clanwar_seasons
      L4_2 = L4_2.by_id
      L4_2 = L4_2[L3_2]
      return L4_2
    end
  end
  L3_2 = L2_2.last_finished_season
  if L3_2 then
    L3_2 = L2_2.last_finished_season
    return L3_2
  end
end

L9_1.get_last_war = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.update_season_info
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
  L4_2 = "clanwar_cell_container"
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
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_my_guild
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L9_1.get_last_war
  L6_2 = L6_2()
  L5_2.season_def = L6_2
  L5_2.guild = A1_2
  L6_2 = A0_2._window
  L6_2 = L6_2.guild_info_controller
  L6_2 = L6_2.guild
  L6_2 = L6_2.model
  L5_2.guild_model = L6_2
  L6_2 = A0_2._window
  L6_2 = L6_2.guild_info_controller
  L5_2.guild_info_controller = L6_2
  A0_2.data = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_gui
  L5_2(L6_2)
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
  L3_2 = "map"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "divisions"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "raid"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "group"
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
  L3_2 = "alert"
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
    L4_2 = "map"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.map = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "divisions"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.divisions = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "group"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.group = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "raid"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.raid = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "event_descr"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.event_descr = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "event_name"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.event_name = L2_2
    L1_2 = A0_2.origin_pos
    L2_2 = A0_2._layout
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "alert"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.position
    L1_2.alert = L2_2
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
    L4_2 = "alert"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2 = L2_2.size
    L1_2.alert = L2_2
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
  L3_2 = "event_descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.setProperty
  L3_2 = "TextAlign"
  L4_2 = "Left VCenter"
  L1_2(L2_2, L3_2, L4_2)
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
end

L9_1.hide_elements = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.get_action_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2.state
  L6_2 = L3_1.clanwar_state
  L6_2 = L6_2.prepare
  L5_2 = L5_2 == L6_2
  L4_2.enabled = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.hide_elements
  L5_2(L6_2)
  L5_2 = L3_2.state
  L6_2 = L3_1.clanwar_state
  L6_2 = L6_2.anonce
  if L5_2 == L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.fill_anonce_gui
    L7_2 = L3_2
    L5_2(L6_2, L7_2)
  else
    L5_2 = L3_2.state
    L6_2 = L3_1.clanwar_state
    L6_2 = L6_2.prepare
    if L5_2 == L6_2 then
      L6_2 = A0_2
      L5_2 = A0_2.fill_prepear_gui
      L7_2 = L3_2
      L5_2(L6_2, L7_2)
    else
      L5_2 = L3_2.state
      L6_2 = L3_1.clanwar_state
      L6_2 = L6_2.group_search
      if L5_2 == L6_2 then
        L6_2 = A0_2
        L5_2 = A0_2.fill_group_search_gui
        L7_2 = L3_2
        L5_2(L6_2, L7_2)
      else
        L5_2 = L3_2.state
        L6_2 = L3_1.clanwar_state
        L6_2 = L6_2.battle
        if L5_2 == L6_2 then
          L6_2 = A0_2
          L5_2 = A0_2.fill_battle_gui
          L7_2 = L3_2
          L5_2(L6_2, L7_2)
        else
          L5_2 = L3_2.state
          L6_2 = L3_1.clanwar_state
          L6_2 = L6_2.finished
          if L5_2 == L6_2 then
            L6_2 = A0_2
            L5_2 = A0_2.fill_finished_gui
            L7_2 = L3_2
            L5_2(L6_2, L7_2)
            L6_2 = A0_2
            L5_2 = A0_2.load_finished_data
            L5_2(L6_2)
          end
        end
      end
    end
  end
end

L9_1.setup_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_my_guild
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.data
  L5_2 = L5_2.guild_model
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.clanwar_approved
  L7_2 = L3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2._layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "event_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = 60
  L10_2 = 2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = A0_2
  L7_2 = A0_2.load_anim
  L7_2(L8_2)
  if L5_2 then
    L7_2 = A1_2.phase
    if L7_2 and not L6_2 then
      L7_2 = {}
      L8_2 = A0_2._layout
      L9_2 = L8_2
      L8_2 = L8_2.findWidget
      L10_2 = "event_timer"
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.w = L8_2
      L7_2.key = "challenge.time_left"
      L8_2 = A1_2.next_state
      L7_2.end_at = L8_2
      A0_2._timer = L7_2
      L7_2 = L2_2.guild
      L7_2 = L7_2.model
      L7_2 = L7_2.clanwar
      L8_2 = L7_2
      L7_2 = L7_2.has_enemy_for_attack
      L9_2 = A1_2.phase
      L10_2 = L3_2
      L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "raid"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = L4_2
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "raid"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.stateSelected = L7_2
      L9_2 = A0_2._layout
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "event_name"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["action.clanwar.battle_phase"]
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L9_2.caption = L10_2
      L9_2 = L2_2.model
      L9_2 = L9_2.clanwar
      L10_2 = L9_2.attack
      L10_2 = L10_2.max
      if L10_2 == 0 then
        L10_2 = A0_2._layout
        L11_2 = L10_2
        L10_2 = L10_2.findWidget
        L12_2 = "event_descr"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = TRSTR
        L11_2 = L11_2["action.clanwar.battle_no_join"]
        L10_2.caption = L11_2
      else
        L10_2 = L0_1.format
        L11_2 = {}
        L12_2 = TRSTR
        L12_2 = L12_2["action.clanwar.battle_attacks_1"]
        L13_2 = A1_2.phase
        L11_2.phase = L13_2
        L13_2 = L1_1.clanwar_settings
        L13_2 = L13_2.battles_count
        L11_2.all_phase = L13_2
        L11_2[1] = L12_2
        L10_2 = L10_2(L11_2)
        if L4_2 then
          L12_2 = L9_2
          L11_2 = L9_2.have_bonuse_attack
          L13_2 = A1_2.phase
          L11_2 = L11_2(L12_2, L13_2)
          if L11_2 then
            L12_2 = "#67EF54"
            if L12_2 then
              goto lbl_105
            end
          end
          L12_2 = "#ffffff"
          ::lbl_105::
          L13_2 = L0_1.format
          L14_2 = {}
          L15_2 = TRSTR
          L15_2 = L15_2["action.clanwar.battle_attacks_2"]
          L16_2 = L12_2
          L18_2 = L9_2
          L17_2 = L9_2.get_attacks
          L19_2 = A1_2.phase
          L17_2 = L17_2(L18_2, L19_2)
          L18_2 = "#ffffff"
          L16_2 = L16_2 .. L17_2 .. L18_2
          L14_2.attacks = L16_2
          L14_2[1] = L15_2
          L13_2 = L13_2(L14_2)
          L14_2 = L10_2
          L15_2 = "\n"
          L16_2 = L13_2
          L10_2 = L14_2 .. L15_2 .. L16_2
        end
        L11_2 = A0_2._layout
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "event_descr"
        L11_2 = L11_2(L12_2, L13_2)
        L11_2.caption = L10_2
      end
      L10_2 = A0_2._layout
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "group"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.visible = true
      L10_2 = A0_2._layout
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "group"
      L10_2 = L10_2(L11_2, L12_2)
      L10_2.stateSelected = L4_2
  end
  else
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "bg"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.enabled = false
    A0_2._timer = nil
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "raid"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "group"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "event_name"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["action.clanwar.no_approved_title"]
    L7_2.caption = L8_2
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "event_descr"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["action.clanwar.no_approved_text"]
    L7_2.caption = L8_2
  end
  L7_2 = A0_2.compact_mode
  if L7_2 then
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "event_name"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = 80
    L10_2 = 24
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.size = L8_2
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "event_descr"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = 80
    L10_2 = 24
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.size = L8_2
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "raid"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = 140
    L10_2 = 6
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "group"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = 140
    L10_2 = 6
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    if L5_2 then
      L7_2 = A1_2.phase
      if L7_2 and not L6_2 then
        L7_2 = L2_2.guild
        L7_2 = L7_2.model
        L7_2 = L7_2.clanwar
        L8_2 = L7_2
        L7_2 = L7_2.has_enemy_for_attack
        L9_2 = A1_2.phase
        L10_2 = L3_2
        L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
        L9_2 = A0_2._layout
        L10_2 = L9_2
        L9_2 = L9_2.findWidget
        L11_2 = "raid"
        L9_2 = L9_2(L10_2, L11_2)
        L9_2.visible = L7_2
        L9_2 = A0_2._layout
        L10_2 = L9_2
        L9_2 = L9_2.findWidget
        L11_2 = "group"
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = not L7_2
        L9_2.visible = L10_2
      end
    end
  end
end

L9_1.fill_battle_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.data
  L3_2 = L3_2.guild_model
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.clanwar_approved
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "map"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.load_anim
  L6_2(L7_2)
  if L3_2 and not L4_2 then
    L6_2 = {}
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "event_timer"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.w = L7_2
    L6_2.key = "challenge.start_through_format"
    L7_2 = A1_2.next_state
    L6_2.end_at = L7_2
    A0_2._timer = L6_2
    L5_2.visible = L2_2
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = 366
    L8_2 = L5_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
    L5_2.stateSelected = L2_2
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["action.clanwar.group_search_title"]
    L6_2.caption = L7_2
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_descr"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["action.clanwar.group_search_text"]
    L6_2.caption = L7_2
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_descr"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
  else
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "bg"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = false
    A0_2._timer = nil
    L5_2.visible = false
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["action.clanwar.no_approved_title"]
    L6_2.caption = L7_2
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_descr"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["action.clanwar.no_approved_text"]
    L6_2.caption = L7_2
  end
  L6_2 = A0_2.compact_mode
  if L6_2 then
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_name"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = 80
    L9_2 = 12
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.size = L7_2
    L6_2 = A0_2._layout
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "event_descr"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = 80
    L9_2 = 24
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.size = L7_2
  end
end

L9_1.fill_group_search_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["action.clanwar.prepear_title"]
  L3_2.caption = L4_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["action.clanwar.prepear_text"]
  L3_2.caption = L4_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 210
  L6_2 = 24
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.data
  L4_2 = L4_2.guild_model
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.clanwar_approved
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = not L4_2
  if L4_2 then
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "alert"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "event_descr"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.setProperty
    L7_2 = "TextAlign"
    L8_2 = "Left Top"
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "event_descr"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = 60
    L8_2 = 18
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "event_descr"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = 210
    L8_2 = 12
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
  else
    L5_2 = A0_2._layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "alert"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.load_anim
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "event_timer"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.w = L6_2
  L5_2.key = "challenge.time_left"
  L6_2 = A1_2.next_state
  L5_2.end_at = L6_2
  A0_2._timer = L5_2
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "map"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "divisions"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = true
  L5_2 = L2_2 or L5_2
  if L2_2 then
    L5_2 = A0_2.data
    L5_2 = L5_2.guild_model
    L5_2 = L5_2.clanwar_divisions
    L6_2 = L5_2
    L5_2 = L5_2.divisions_is_ready
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
  end
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "map"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.stateSelected = L5_2
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "divisions"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.stateSelected = L2_2
  L6_2 = A0_2.compact_mode
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.have_access_to_edit
    L6_2 = not L5_2 and L6_2
    if L6_2 then
      L7_2 = "divisions"
      if L7_2 then
        goto lbl_134
      end
    end
    L7_2 = "map"
    ::lbl_134::
    if L6_2 then
      L8_2 = "map"
      if L8_2 then
        goto lbl_140
      end
    end
    L8_2 = "divisions"
    ::lbl_140::
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "event_descr"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 140
    L12_2 = 6
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "event_name"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 80
    if L4_2 then
      L12_2 = 28
      if L12_2 then
        goto lbl_173
      end
    end
    L12_2 = 36
    ::lbl_173::
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "event_name"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2
    L9_2 = L9_2.setProperty
    L11_2 = "TextAlign"
    L12_2 = "Left VCenter"
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "alert"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 160
    L12_2 = 8
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "alert"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 60
    L12_2 = 32
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
  end
end

L9_1.fill_prepear_gui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_my_guild
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L2_1.instance
    L2_2 = L2_2.clanwar
    L3_2 = L2_2
    L2_2 = L2_2.have_access_to_edit
    L2_2 = L2_2(L3_2)
  end
  return L2_2
end

L9_1.have_access_to_edit = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "event_name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["action.clanwar.title"]
  L2_2.caption = L3_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "event_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L3_2 = L3_2["action.clanwar.text"]
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.load_anim
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_timer"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.w = L3_2
  L2_2.key = "challenge.start_through_format"
  L3_2 = A1_2.start_at
  L2_2.end_at = L3_2
  A0_2._timer = L2_2
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "excepted"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L2_2 = A0_2._layout
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "event_descr"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = 280
  L5_2 = 24
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
end

L9_1.fill_anonce_gui = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2._timer = nil
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["action.clanwar.title"]
  L3_2.caption = L4_2
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "event_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["action.clanwar.finished_title"]
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.load_anim
  L3_2(L4_2)
  L3_2 = A1_2.completed_view_time
  L4_2 = L2_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = nil
  L7_2 = A1_2.last_finished_season
  if L7_2 then
    L7_2 = A1_2.last_finished_season
    L7_2 = L7_2.id
    L8_2 = A0_2.data
    L8_2 = L8_2.guild_model
    L8_2 = L8_2.clanwar
    L9_2 = L8_2
    L8_2 = L8_2.get_clanwar_approve_season
    L8_2 = L8_2(L9_2)
    L6_2 = L8_2 == L7_2
  end
  if not L6_2 then
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "results"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  elseif L2_2 then
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "results"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L3_2 or L8_2
    L8_2 = L3_2 and L3_2 >= L5_2
    L7_2.visible = L8_2
  else
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "results"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  end
  L7_2 = A0_2.place
  if L7_2 then
    L7_2 = A0_2.place
    if L7_2 ~= 0 then
      L7_2 = A0_2._layout
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "event_timer"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L0_1.format
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2["action.clanwar.finished_text"]
      L11_2 = A0_2.place
      L9_2.place = L11_2
      L9_2[1] = L10_2
      L8_2 = L8_2(L9_2)
      L7_2.caption = L8_2
  end
  else
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "event_timer"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = ""
  end
end

L9_1.fill_finished_gui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.place
  if not L1_2 then
    L1_2 = A0_2._loaded_finished_season
    if not L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = A0_2
  L1_2 = A0_2.update_guild_data
  L1_2(L2_2)
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_1.instance
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.is_my_guild
    L1_3 = L1_3(L2_3)
    if L1_3 then
      L2_3 = L0_3.clanwar
      L3_3 = L2_3
      L2_3 = L2_3.get_my_place_finished_season
      L2_3 = L2_3(L3_3)
      A0_2.place = L2_3
    else
      L2_3 = L0_3.clanwar
      L3_3 = L2_3
      L2_3 = L2_3.get_opponent_place_finished_season
      L4_3 = A0_2.data
      L4_3 = L4_3.guild
      L2_3 = L2_3(L3_3, L4_3)
      A0_2.place = L2_3
    end
    L2_3 = A0_2.busy
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = L0_3.clanwar
    L3_3 = L2_3
    L2_3 = L2_3.action_update
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.fill_finished_gui
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
    A0_2._loaded_finished_season = nil
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._loaded_finished_season = L1_2
  L1_2 = A0_2._window
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._loaded_finished_season
  L1_2(L2_2, L3_2)
end

L9_1.load_finished_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.object
  if not L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    L3_2 = L8_1.load_skeleton_animation
    L4_2 = {}
    L4_2.scale = 0.3
    L4_2.skelet = "/images/scenes/main/map/guild.nxa"
    L3_2 = L3_2(L4_2)
    L1_2.object = L2_2
    L5_2 = L2_2
    L4_2 = L2_2.AddObject
    L6_2 = L3_2.container
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._window
    L4_2 = L4_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    L6_2 = L3_2.controller
    L4_2(L5_2, L6_2)
    L4_2 = L3_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "Loop_Alliance"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
  end
end

L9_1.load_anim = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._need_update_data
  if L2_2 then
    A0_2._need_update_data = nil
    L3_2 = A0_2
    L2_2 = A0_2.update_data
    L2_2(L3_2)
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

L9_1.update = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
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
          L7_2 = L4_1.timediff_tostring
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

L9_1.timer_update = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.on_close = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.on_hide = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_guild_data
  L2_2(L3_2)
  L2_2 = A0_2._window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L6_1
    L1_3 = A0_2.data
    L1_3 = L1_3.guild
    L2_3 = A0_2.data
    L2_3 = L2_3.guild
    L2_3 = L2_3.model
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.setup
    L3_3 = A0_2.data
    L3_3 = L3_3.guild
    L1_3(L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.setup_divisions = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.get_action_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.state
  L7_2 = L3_1.clanwar_state
  L7_2 = L7_2.prepare
  if L6_2 == L7_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_defend_map
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  else
    L6_2 = L5_2.state
    L7_2 = L3_1.clanwar_state
    L7_2 = L7_2.group_search
    if L6_2 == L7_2 then
      L6_2 = A0_2.data
      L6_2 = L6_2.guild_model
      L6_2 = L6_2.clanwar
      L7_2 = L6_2
      L6_2 = L6_2.clanwar_approved
      L8_2 = L4_2
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      if L6_2 and not L7_2 then
        L9_2 = A0_2
        L8_2 = A0_2.show_defend_map
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
      end
    else
      L6_2 = L5_2.state
      L7_2 = L3_1.clanwar_state
      L7_2 = L7_2.battle
      if L6_2 == L7_2 then
      end
    end
  end
end

L9_1.show_division_map = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.get_action_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.state
  L7_2 = L3_1.clanwar_state
  L7_2 = L7_2.battle
  if L6_2 == L7_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_enemy_map
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
end

L9_1.show_opponent_map = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.data
  L5_2 = L5_2.guild_model
  L6_2 = L5_2.clanwar_divisions
  L7_2 = L6_2
  L6_2 = L6_2.divisions_is_ready
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    if L2_2 then
      L6_2 = A0_2._window
      L7_2 = L6_2
      L6_2 = L6_2.show_notification_popup
      L8_2 = A1_2
      L9_2 = TRSTR
      L9_2 = L9_2["clanwar.need_setup_divisions"]
      L6_2(L7_2, L8_2, L9_2)
    else
      L6_2 = A0_2._window
      L7_2 = L6_2
      L6_2 = L6_2.show_notification_popup
      L8_2 = A1_2
      L9_2 = TRSTR
      L9_2 = L9_2["clanwar.guild_need_defend"]
      L6_2(L7_2, L8_2, L9_2)
    end
    return
  end
  if L2_2 then
    L6_2 = L3_2.clanwar
    L7_2 = L6_2
    L6_2 = L6_2.show_my_scene
    L6_2(L7_2)
  end
end

L9_1.show_defend_map = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.data
  L5_2 = L5_2.guild_model
  L6_2 = L3_2.clanwar
  L7_2 = L6_2
  L6_2 = L6_2.get_action_info
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.has_enemy_for_attack
  L9_2 = L6_2.phase
  L10_2 = L4_2
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
  if not L7_2 then
    L9_2 = A0_2._window
    L10_2 = L9_2
    L9_2 = L9_2.show_notification_popup
    L11_2 = A1_2
    L12_2 = TRSTR
    L13_2 = "clanwar.enemy_division_alert."
    L14_2 = L8_2
    L13_2 = L13_2 .. L14_2
    L12_2 = L12_2[L13_2]
    L9_2(L10_2, L11_2, L12_2)
    return
  end
  if L2_2 then
    L9_2 = L3_2.clanwar
    L10_2 = L9_2
    L9_2 = L9_2.show_enemy_scene
    L9_2(L10_2)
  end
end

L9_1.show_enemy_map = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.guild.clanwar.top_tab_prev"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L9_1.show_last_season_top = L10_1

function L10_1(A0_2)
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

L9_1.update_guild_data = L10_1
return L9_1
