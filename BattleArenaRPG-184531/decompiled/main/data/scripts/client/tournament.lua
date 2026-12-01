local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "loader.protocol"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = 10
L9_1 = "[tournament]"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._ctx = A1_2
  A0_2._request_players_count = 0
  A0_2._tournament_id = nil
  L2_2 = A1_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.subscribe_global_events
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = require
  L3_2 = "client.tournament_popup_controller"
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.tournament_popup = L2_2
end

L7_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_requested
  L1_2 = L1_2(L2_2)
  if L1_2 then
    A0_2._request_players_count = 1
  end
end

L7_1.on_state_loaded = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._state
  if L1_2 then
    L1_2 = A0_2._state
    L1_2 = L1_2 == "active"
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_id
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L7_1.is_active = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._state
  if L1_2 then
    L1_2 = A0_2._state
    L1_2 = L1_2 == "completed"
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.is_completed
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L7_1.is_completed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_completed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2._sf_complete
  end
  return L1_2
end

L7_1.is_server_completed = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L9_1
  L3_2 = "reset"
  L1_2(L2_2, L3_2)
  A0_2._opponents = nil
  A0_2._tournament_id = nil
  A0_2._sf_complete = nil
  A0_2._last_state = nil
  A0_2._absent_showed = nil
  L2_2 = A0_2
  L1_2 = A0_2.set_state
  L3_2 = nil
  L1_2(L2_2, L3_2)
end

L7_1.reset = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._state = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._tournament_id
    L4_2 = A0_2
    L3_2 = A0_2.get_active_id
    L3_2 = L3_2(L4_2)
    if L2_2 ~= L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_info
      L2_2(L3_2)
    end
  end
  L2_2 = L6_1.current_scene
  if L2_2 then
    L2_2 = L6_1.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.process_events
    L4_2 = {}
    L4_2.tournament_state_changed = true
    L2_2(L3_2, L4_2)
  end
end

L7_1.set_state = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._last_state
  return L1_2
end

L7_1.get_last_state = L10_1

function L10_1(A0_2, A1_2)
  A0_2._last_state = A1_2
end

L7_1.set_last_state = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._opponents
  if L1_2 then
    L1_2 = A0_2._opponents
    L1_2 = #L1_2
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.is_requested
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._request_players_count
    return L1_2
  end
  L1_2 = 0
  return L1_2
end

L7_1.get_players_count = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._opponents
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.uid
    L7_2 = A0_2._ctx
    L7_2 = L7_2.user_id
    if L6_2 == L7_2 then
      L6_2 = L5_2.place
      return L6_2
    end
  end
  L1_2 = 0
  return L1_2
end

L7_1.get_my_place = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_phase_num
  L2_2 = L2_2(L3_2)
  if L2_2 == 1 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_my_place
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2 < L3_2
  return L4_2
end

L7_1.compare_place = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2._opponents
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.uid
    if L7_2 == A1_2 then
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L7_1.get_player = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.user_id
  if A1_2 == L2_2 then
    L2_2 = "me"
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_battle
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = "none"
    return L4_2
  end
  L4_2 = L3_2.state
  L5_2 = L2_1.tournament_battle_state
  L5_2 = L5_2.finished
  if L4_2 == L5_2 then
    L5_2 = L3_2.scores
    if 0 < L5_2 then
      L5_2 = "win"
      if L5_2 then
        goto lbl_28
      end
    end
    L5_2 = "lose"
    ::lbl_28::
    return L5_2
  end
  L5_2 = "unknown"
  return L5_2
end

L7_1.get_player_status = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_active_phase
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = false
    L6_2 = "finished"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.get_phase_battle
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = false
    L8_2 = "already_attacked"
    return L7_2, L8_2
  end
  if L2_2 < L4_2 then
    L7_2 = false
    L8_2 = "before"
    return L7_2, L8_2
  end
  L7_2 = L2_2 - L4_2
  L8_2 = L3_1.tournament_settings
  L8_2 = L8_2.phase_battle_time
  L7_2 = L7_2 >= L8_2
  if L7_2 then
    L8_2 = false
    L9_2 = "timeout"
    return L8_2, L9_2
  end
  L8_2 = true
  return L8_2
end

L7_1.can_attack = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._opponents
  return L1_2
end

L7_1.get_players = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_type_def
  return L1_2(L2_2)
end

L7_1.get_active_type_def = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_id
  return L1_2(L2_2)
end

L7_1.get_active_id = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
  end
  L3_2 = A0_2._phase
  if L3_2 then
    L3_2 = L3_1.tournament_settings
    L3_2 = L3_2.phase_battle_time
    L4_2 = L3_1.tournament_settings
    L4_2 = L4_2.phase_wait_time
    L3_2 = L3_2 + L4_2
    L4_2 = A0_2._phase
    L5_2 = A0_2._phase_started
    while true do
      L6_2 = L2_2 - L5_2
      if not (L3_2 < L6_2) then
        break
      end
      L4_2 = L4_2 + 1
      L5_2 = L5_2 + L3_2
      L6_2 = L3_1.tournament_settings
      L6_2 = L6_2.phases
      if L4_2 > L6_2 then
        L6_2 = nil
        L7_2 = nil
        return L6_2, L7_2
      end
    end
    L6_2 = L4_2
    L7_2 = L5_2
    return L6_2, L7_2
  end
  L3_2 = nil
  L4_2 = nil
  return L3_2, L4_2
end

L7_1.get_active_phase = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._phase
  return L1_2
end

L7_1.get_server_phase = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_phase
  L1_2, L2_2 = L1_2(L2_2)
  return L1_2
end

L7_1.get_active_phase_num = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._state
  if L1_2 then
    L1_2 = A0_2._state
    if L1_2 ~= "requested" then
      L1_2 = false
      return L1_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_type_def
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  L1_2 = not L1_2
  return L1_2
end

L7_1.is_requested = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.tournament
  return L1_2
end

L7_1.get_model = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = false
    L3_2 = "already_active"
    return L2_2, L3_2
  else
    L3_2 = A0_2
    L2_2 = A0_2.is_requested
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = false
      L3_2 = "already_requested"
      return L2_2, L3_2
    else
      L3_2 = A0_2
      L2_2 = A0_2.get_current_season_id
      L4_2 = A0_2._ctx
      L5_2 = L4_2
      L4_2 = L4_2.server_time
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      if not L2_2 then
        L2_2 = false
        L3_2 = "season_finished"
        return L2_2, L3_2
      end
    end
  end
  L2_2 = L1_1.tournament_request_join
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.exec_sync_command
  L5_2 = L2_2
  L6_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 and L4_2 then
    L5_2 = L3_1.tournament_types
    L5_2 = L5_2.by_id
    L6_2 = A1_2.type_id
    L5_2 = L5_2[L6_2]
    L6_2 = {}
    L6_2.mechanics = "tournament"
    L6_2.k1 = "tournament_start"
    L7_2 = L3_1
    L8_2 = L7_2
    L7_2 = L7_2.get_tournament_season
    L9_2 = A0_2._ctx
    L10_2 = L9_2
    L9_2 = L9_2.server_time
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L6_2.k3 = L7_2
    L7_2 = nil
    L8_2 = L5_2.type
    if L8_2 ~= "tickets" then
      L8_2 = L5_2.type
      if L8_2 ~= "multy_tickets" then
        L8_2 = L5_2.type
        if L8_2 ~= "champion_tickets" then
          goto lbl_69
        end
      end
    end
    L8_2 = A0_2._ctx
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L7_2 = L8_2.tournament_tickets
    goto lbl_83
    ::lbl_69::
    L8_2 = L5_2.type
    if L8_2 ~= "energy" then
      L8_2 = L5_2.type
      if L8_2 ~= "multy_energy" then
        L8_2 = L5_2.type
        if L8_2 ~= "champion_energy" then
          goto lbl_83
        end
      end
    end
    L8_2 = A0_2._ctx
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.resources
    L7_2 = L8_2.energy
    ::lbl_83::
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.spent
    L10_2 = {}
    L11_2 = L5_2.type
    if L11_2 == "tickets" then
      L11_2 = "tournament_tickets"
      if L11_2 then
        goto lbl_94
      end
    end
    L11_2 = L5_2.type
    ::lbl_94::
    L10_2.currency = L11_2
    L11_2 = L5_2.join_cost
    L10_2.amount = L11_2
    L10_2.mechanics = L6_2
    L10_2.value = L7_2
    L8_2(L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.reset
    L8_2(L9_2)
    if L4_2 then
      L8_2 = L4_2.tournament_members_estimate
      if L8_2 then
        L8_2 = L4_2.tournament_members_estimate
        A0_2._request_players_count = L8_2
      end
    end
    L9_2 = A0_2
    L8_2 = A0_2.update_info
    L8_2(L9_2)
    L8_2 = true
    return L8_2
  else
    if L4_2 then
      L5_2 = type
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      if L5_2 == "table" then
        L5_2 = L4_2.is_server_err
        if L5_2 then
          L5_2 = log
          L5_2 = L5_2.error
          L6_2 = L9_1
          L7_2 = "tournament_request_join failed"
          L8_2 = L4_2.code
          L5_2(L6_2, L7_2, L8_2)
          L5_2 = L4_2.code
          if L5_2 == "has_request" then
            L5_2 = log
            L5_2 = L5_2.info
            L6_2 = L9_1
            L7_2 = "tournament try tournament_leave"
            L5_2(L6_2, L7_2)
            L6_2 = A0_2
            L5_2 = A0_2.exec_leave_cmd
            L5_2(L6_2)
            L5_2 = false
            L6_2 = L4_2.code
            return L5_2, L6_2
          else
            L5_2 = L4_2.code
            if L5_2 == "tournament_active" then
              A0_2._need_info = true
              L5_2 = false
              L6_2 = L4_2.code
              return L5_2, L6_2
            end
          end
        end
        L5_2 = false
        L6_2 = "unknown"
        return L5_2, L6_2
    end
    else
      L5_2 = false
      L6_2 = "unknown"
      return L5_2, L6_2
    end
  end
end

L7_1.request_join = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "group_search"
  L4_2 = {}
  L4_2.mechanics = "tournament"
  L4_2.k1 = "cancel"
  L5_2 = A0_2._ctx
  L5_2 = L5_2.model
  L5_2 = L5_2.tournament
  L6_2 = L5_2
  L5_2 = L5_2.get_request_lifetime
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2 = L5_2 * 1000
  L4_2.count = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L7_1.send_cancel_stat = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "group_search"
  L5_2 = {}
  L5_2.mechanics = "tournament"
  L5_2.k1 = "error"
  L5_2.k2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.send_find_err_stat = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._opponents
  A0_2._opponents = A1_2
  if L2_2 then
    L3_2 = A0_2._opponents
    if L3_2 then
      L3_2 = {}
      L4_2 = ipairs
      L5_2 = L2_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.uid
        L3_2[L9_2] = L8_2
      end
      L4_2 = ipairs
      L5_2 = A0_2._opponents
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.uid
        L9_2 = L3_2[L9_2]
        if L9_2 then
          L10_2 = L9_2.heroes
          L8_2.heroes = L10_2
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.sort_opponents
  L3_2(L4_2)
end

L7_1.set_opponents = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._phase
  L4_2 = A0_2
  L3_2 = A0_2.set_opponents
  L5_2 = A1_2.tournament_opponents
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.status
  if L3_2 then
    L3_2 = A1_2.status
    if L3_2 == "active" then
      L3_2 = A1_2.phase_num
      A0_2._phase = L3_2
      L3_2 = A1_2.phase_started_at
      A0_2._phase_started = L3_2
  end
  else
    A0_2._phase = nil
    A0_2._phase_started = nil
  end
  L3_2 = A1_2.tournament_id
  A0_2._tournament_id = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.set_state
  L5_2 = A1_2.status
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.tournament_popup
  L4_2 = L3_2
  L3_2 = L3_2.on_changed
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L7_1.set_info = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._tournament_id
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._state
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = L9_1
    L3_2 = "empty state"
    L1_2(L2_2, L3_2)
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._state
  if L1_2 == "active" then
    L1_2 = A0_2._phase
    if not L1_2 then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = L9_1
      L3_2 = "empty phase"
      L1_2(L2_2, L3_2)
      L1_2 = false
      return L1_2
    end
    L1_2 = A0_2._opponents
    if not L1_2 then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = L9_1
      L3_2 = "empty opponents"
      L1_2(L2_2, L3_2)
      L1_2 = false
      return L1_2
    end
    L1_2 = L3_1.tournament_settings
    L1_2 = L1_2.phase_battle_time
    L1_2 = L1_2 + 5
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2._phase_started
    L3_2 = L3_2 + L1_2
    if L2_2 > L3_2 then
      L2_2 = log
      L2_2 = L2_2.debug
      L3_2 = L9_1
      L4_2 = "phase timeout"
      L2_2(L3_2, L4_2)
      L2_2 = false
      return L2_2
    end
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = L9_1
    L4_2 = "has_actual_info"
    L5_2 = "active"
    L2_2(L3_2, L4_2, L5_2)
  else
    L1_2 = A0_2._state
    if L1_2 == "completed" then
      L2_2 = A0_2
      L1_2 = A0_2.get_model
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.is_completed
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        L1_2 = log
        L1_2 = L1_2.debug
        L2_2 = L9_1
        L3_2 = "different with logick"
        L1_2(L2_2, L3_2)
        L1_2 = false
        return L1_2
      end
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = L9_1
      L3_2 = "has_actual_info"
      L4_2 = "completed"
      L1_2(L2_2, L3_2, L4_2)
    end
  end
  L1_2 = true
  return L1_2
end

L7_1.has_actual_info = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L8_2 = L3_1.units
    L8_2 = L8_2.by_id
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L4_1.normalize
      L12_2 = L8_2.id
      L13_2 = L6_2
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
  return L1_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A2_2 then
    L3_2 = A1_2.tournament_squad
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = A1_2.pvp_arena_squad
  ::lbl_7::
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = L9_1
    L6_2 = "dnt has tournament_squad"
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = ipairs
  L5_2 = A0_2._opponents
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.uid
    L10_2 = A1_2.uid
    if L9_2 == L10_2 then
      L9_2 = A1_2.name
      L8_2.name = L9_2
      L9_2 = L10_1
      L10_2 = L3_2.heroes
      L9_2 = L9_2(L10_2)
      L8_2.heroes = L9_2
    end
  end
end

L7_1.update_player_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_requested
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    L2_2 = "dnt_requested"
    return L1_2, L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.exec_leave_cmd
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 and L2_2 then
    L3_2 = A0_2.tournament_popup
    L4_2 = L3_2
    L3_2 = L3_2.clear_message
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  else
    L3_2 = false
    L4_2 = "unknown"
    return L3_2, L4_2
  end
end

L7_1.cancel_request = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L1_2.cmd = "tournament_leave"
  L2_2 = {}
  L1_2.params = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L1_2.at = L2_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.exec_server_command
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L7_1.exec_leave_cmd = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_id
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L2_2.cmd = "tournament_get_info"
  L3_2 = {}
  L3_2.tournament_id = L1_2
  L2_2.params = L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2.at = L3_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.exec_server_command
  L5_2 = L2_2
  L6_2 = nil
  L7_2 = nil
  L8_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.process_server_response
  L7_2 = {}
  L8_2 = L2_2.cmd
  L7_2.name = L8_2
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L4_2 = L6_2
  L3_2 = L5_2
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = L9_1
  L7_2 = "tournament_get_info"
  L8_2 = L3_2
  L9_2 = L0_1.tostring
  L10_2 = L4_2
  L9_2, L10_2 = L9_2(L10_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if L3_2 and L4_2 then
    L5_2 = L4_2.tournament
    if L5_2 then
      L5_2 = L4_2.tournament
      L6_2 = L5_2.tournament_id
      if L6_2 == L1_2 then
        L7_2 = A0_2
        L6_2 = A0_2.set_info
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
    end
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = L9_1
    L7_2 = "tournament info loaded"
    L5_2(L6_2, L7_2)
    A0_2._need_info = false
  elseif L4_2 then
    L5_2 = type
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 == "table" then
      L5_2 = L4_2.is_server_err
      if L5_2 then
        L5_2 = log
        L5_2 = L5_2.error
        L6_2 = L9_1
        L7_2 = "tournament_get_info failed"
        L8_2 = L4_2.code
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = L4_2.code
        if L5_2 == "tournament_absent" then
          L6_2 = A0_2
          L5_2 = A0_2.reset
          L5_2(L6_2)
          L6_2 = A0_2
          L5_2 = A0_2.set_state
          L7_2 = "absent"
          L5_2(L6_2, L7_2)
        end
        A0_2._need_info = false
      end
    end
  end
end

L7_1.process_load_info = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._need_info
  if not L1_2 then
    L1_2 = A0_2._opponents
    L1_2 = not L1_2
  end
  return L1_2
end

L7_1.is_wait_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  if not A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.has_actual_info
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = L9_1
      L4_2 = "update_info"
      L5_2 = "skip, actual"
      L2_2(L3_2, L4_2, L5_2)
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L9_1
  L4_2 = "update_info"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2._need_info = true
  A0_2._update_info_timer = nil
end

L7_1.update_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._tournament_id
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_info
    L1_2(L2_2)
  end
end

L7_1.update_info_if_empty = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_requested
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  A0_2._requested_popup_timer = nil
  A0_2._need_check_status = true
end

L7_1.check_status = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.uid
  A0_2._need_heroes = L2_2
end

L7_1.load_user_heroes = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = string
  L1_2 = L1_2.find
  L2_2 = A0_2
  L3_2 = "pvp_arena_bot_"
  L4_2 = 1
  L5_2 = true
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L1_2 == 1
  return L1_2
end

L7_1.is_bot = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = L7_1.is_bot
  L3_2 = A0_2._need_heroes
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L1_2 = "tournament"
  end
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.get_user_info
  L5_2 = {}
  L6_2 = A0_2._need_heroes
  L5_2.user_id = L6_2
  L5_2.squad = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.uid
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = L9_1
    L7_2 = "tournament heroes info loaded for "
    L8_2 = L3_2.uid
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A0_2
    L5_2 = A0_2.update_player_info
    L7_2 = L3_2
    L8_2 = L2_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = A0_2._need_heroes
    if L5_2 == L4_2 then
      A0_2._need_heroes = nil
    end
    A0_2._need_info = false
  end
end

L7_1.process_load_heroes = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.params
  L3_2 = L3_2.phase_num
  L4_2 = A2_2.uid
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.get_battle
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = false
    L7_2 = "not_started"
    return L6_2, L7_2
  end
  L6_2 = L5_2.phase
  if L6_2 ~= L3_2 then
    L6_2 = false
    L7_2 = "different_phase"
    return L6_2, L7_2
  end
  L6_2 = A2_2.heroes
  if not L6_2 then
    L7_2 = false
    L8_2 = "enemies"
    return L7_2, L8_2
  end
  L7_2 = require
  L8_2 = "model.battle.tournament_battle"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.create
  L9_2 = L6_2
  L10_2 = L5_2
  L11_2 = A0_2._ctx
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = true
  L10_2 = L8_2
  return L9_2, L10_2
end

L7_1.create_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.can_attack
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "timeout"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_active_phase
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    L5_2 = false
    L6_2 = "not_active"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_player
  L7_2 = A1_2.uid
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = false
    L7_2 = "invalid_opponent"
    return L6_2, L7_2
  end
  L6_2 = L5_2.heroes
  if not L6_2 then
    L6_2 = false
    L7_2 = "need_heroes"
    return L6_2, L7_2
  end
  L6_2 = {}
  L6_2.cmd = "tournament_try_start_battle"
  L7_2 = {}
  L9_2 = A0_2
  L8_2 = A0_2.get_active_id
  L8_2 = L8_2(L9_2)
  L7_2.tournament_id = L8_2
  L7_2.phase_num = L3_2
  L8_2 = A1_2.uid
  L7_2.opponent_uid = L8_2
  L6_2.params = L7_2
  L6_2.at = L2_2
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.exec_server_command
  L9_2 = L6_2
  L10_2 = nil
  L11_2 = nil
  L12_2 = true
  L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L9_2 = A0_2._ctx
  L10_2 = L9_2
  L9_2 = L9_2.process_server_response
  L11_2 = {}
  L12_2 = L6_2.cmd
  L11_2.name = L12_2
  L12_2 = L7_2
  L13_2 = L8_2
  L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L8_2 = L10_2
  L7_2 = L9_2
  L9_2 = log
  L9_2 = L9_2.debug
  L10_2 = L9_1
  L11_2 = "tournament_try_start_battle"
  L12_2 = L7_2
  L13_2 = L0_1.tostring
  L14_2 = L8_2
  L13_2, L14_2 = L13_2(L14_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if L7_2 and L8_2 then
    L10_2 = A0_2
    L9_2 = A0_2.create_battle
    L11_2 = L6_2
    L12_2 = L5_2
    return L9_2(L10_2, L11_2, L12_2)
  elseif L8_2 then
    L9_2 = type
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "table" then
      L9_2 = L8_2.is_server_err
      if L9_2 then
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = L9_1
        L11_2 = "tournament_try_start_battle failed"
        L12_2 = L8_2.code
        L9_2(L10_2, L11_2, L12_2)
        L9_2 = false
        L10_2 = L8_2.code
        return L9_2, L10_2
      end
    end
  end
  L9_2 = L7_2
  L10_2 = "unknown"
  return L9_2, L10_2
end

L7_1.try_start_battle = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.get_log
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.tournament_set_battle_result
  L4_2 = {}
  L5_2 = L2_2.result
  L4_2.result_code = L5_2
  L4_2.log = L2_2
  L5_2 = A1_2.battle
  L5_2 = L5_2.battle_num
  L4_2.battle_num = L5_2
  L5_2 = A1_2.is_hi
  L4_2.is_hi = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.calc_league
  L5_2 = L5_2(L6_2)
  L4_2.tournament_league = L5_2
  L3_2 = L3_2(L4_2)
  return L3_2
end

L7_1.create_end_command = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._opponents
  if not L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L1_2 = L1_2.team
    L1_2 = L1_2.level
    return L1_2
  end
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2._opponents
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level
    if not L7_2 then
      L7_2 = 0
    end
    if L1_2 < L7_2 then
      L1_2 = L6_2.level
    end
  end
  return L1_2
end

L7_1.calc_league = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._opponents
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2._opponents
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.place = L4_2
  end
end

L7_1.sort_opponents = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_player
  L4_2 = A0_2._ctx
  L4_2 = L4_2.user_id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2.battle_scores
    L2_2.battle_scores = L3_2
    L2_2.battle_finished = 1
  end
end

L7_1.process_end_command = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.is_requested
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_active
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      goto lbl_11
    end
  end
  A0_2._need_check_status = nil
  do return end
  ::lbl_11::
  L1_2 = {}
  L1_2.cmd = "tournament_request_check"
  L2_2 = {}
  L1_2.params = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2.at = L2_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.exec_server_command
  L4_2 = L1_2
  L5_2 = nil
  L6_2 = nil
  L7_2 = true
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.process_server_response
  L6_2 = {}
  L7_2 = L1_2.cmd
  L6_2.name = L7_2
  L7_2 = L2_2
  L8_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L3_2 = L5_2
  L2_2 = L4_2
  if L2_2 and L3_2 then
    L4_2 = L3_2.tournament_members_estimate
    if L4_2 then
      L4_2 = L3_2.tournament_members_estimate
      A0_2._request_players_count = L4_2
    end
  elseif L3_2 then
    L4_2 = type
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 == "table" then
      L4_2 = L3_2.is_server_err
      if L4_2 then
        L4_2 = log
        L4_2 = L4_2.error
        L5_2 = L9_1
        L6_2 = "tournament_request_check failed"
        L7_2 = L3_2.code
        L4_2(L5_2, L6_2, L7_2)
        L4_2 = L3_2.code
        if L4_2 == "nonactive_request" then
          L5_2 = A0_2
          L4_2 = A0_2.is_active
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L4_2 = log
            L4_2 = L4_2.info
            L5_2 = L9_1
            L6_2 = "last chance activated"
            L4_2(L5_2, L6_2)
            L4_2 = application
            L4_2 = L4_2.stat
            L5_2 = L4_2
            L4_2 = L4_2.send_event
            L6_2 = "group_search"
            L7_2 = {}
            L7_2.mechanics = "tournament"
            L7_2.k1 = "active_on_nonactive"
            L4_2(L5_2, L6_2, L7_2)
            A0_2._need_info = true
          else
            L5_2 = A0_2
            L4_2 = A0_2.cancel_request
            L4_2(L5_2)
            L4_2 = application
            L4_2 = L4_2.stat
            L5_2 = L4_2
            L4_2 = L4_2.send_event
            L6_2 = "group_search"
            L7_2 = {}
            L7_2.mechanics = "tournament"
            L7_2.k1 = "cancel_timer_excess"
            L8_2 = L3_1.tournament_settings
            L8_2 = L8_2.join_timeout
            L8_2 = L8_2 * 1000
            L7_2.count = L8_2
            L4_2(L5_2, L6_2, L7_2)
          end
        else
          L4_2 = L3_2.code
          if L4_2 == "tournament_started" then
            A0_2._need_info = true
          else
            L4_2 = L3_2.code
            if L4_2 == "season_timeout" then
              L5_2 = A0_2
              L4_2 = A0_2.is_active
              L4_2 = L4_2(L5_2)
              if L4_2 then
                L4_2 = log
                L4_2 = L4_2.info
                L5_2 = L9_1
                L6_2 = "season last chance activated"
                L4_2(L5_2, L6_2)
                A0_2._need_info = true
                L4_2 = application
                L4_2 = L4_2.stat
                L5_2 = L4_2
                L4_2 = L4_2.send_event
                L6_2 = "group_search"
                L7_2 = {}
                L7_2.mechanics = "tournament"
                L7_2.k1 = "active_on_season_timeout"
                L4_2(L5_2, L6_2, L7_2)
              else
                L5_2 = A0_2
                L4_2 = A0_2.cancel_request
                L4_2(L5_2)
                L4_2 = application
                L4_2 = L4_2.stat
                L5_2 = L4_2
                L4_2 = L4_2.send_event
                L6_2 = "group_search"
                L7_2 = {}
                L7_2.mechanics = "tournament"
                L7_2.k1 = "cancel_season_timeout"
                L4_2(L5_2, L6_2, L7_2)
              end
            else
              L5_2 = A0_2
              L4_2 = A0_2.send_find_err_stat
              L6_2 = L3_2.code
              L4_2(L5_2, L6_2)
            end
          end
        end
      end
    end
  end
  A0_2._need_check_status = nil
end

L7_1.process_check_status = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._need_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_load_info
    L1_2(L2_2)
  end
  L1_2 = A0_2._need_heroes
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_load_heroes
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2._need_check_status
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_check_status
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2._sf_complete
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.check_completed_state
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.process_online_status
  L1_2(L2_2)
end

L7_1.process = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.is_hero_disabled
  L3_2 = A0_2.def
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = not L1_2
  return L1_2
end

L7_1.is_hero_available = L11_1

function L11_1(A0_2, A1_2)
  A0_2._tournament_changed = A1_2
end

L7_1.tournament_changed = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._tournament_changed
  return L1_2
end

L7_1.is_changed = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.status
  if L2_2 == "active" then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.get_id
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      A0_2._need_info = true
  end
  else
    L2_2 = A1_2.status
    if L2_2 == "completed" then
      L3_2 = A0_2
      L2_2 = A0_2.get_model
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2
      L2_2 = L2_2.is_completed
      L2_2 = L2_2(L3_2)
      if not L2_2 then
        A1_2.status = "active"
        A0_2._sf_complete = true
        A0_2._need_info = true
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_info
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.tournament_changed
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L7_1.set_info_from_sf = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L5_1
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "get_tournament_top"
  L6_2 = {}
  L7_2 = A0_2._ctx
  L7_2 = L7_2.user_id
  L6_2.uid = L7_2
  L6_2.season_id = A1_2
  L6_2.league = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = true
    L6_2 = json
    L6_2 = L6_2.decode
    L7_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2)
    return L5_2, L6_2, L7_2
  else
    L5_2 = nil
    L6_2 = L4_2
    return L5_2, L6_2
  end
end

L7_1.get_tournament_top = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.get_season_id
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_15
    end
  end
  L2_2 = L3_1
  L3_2 = L2_2
  L2_2 = L2_2.get_tournament_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  ::lbl_15::
  L3_2 = L3_1.tournament_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_season_reskin
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L7_1.get_current_season_id = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.reskin
  end
  if L2_2 and L2_2 ~= "" then
    L3_2 = L2_2
    L4_2 = "_"
    L3_2 = L3_2 .. L4_2
    if L3_2 then
      goto lbl_14
      L2_2 = L3_2 or L2_2
    end
  end
  L2_2 = ""
  ::lbl_14::
  return L2_2
end

L7_1.get_season_reskin = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_league
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 == 0 or not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.get_tournament_league
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L7_1.get_league = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_prev_league
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 == 0 or not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.get_tournament_league
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L7_1.get_prev_league = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_phase_num
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.phase_num
  if L2_2 == L3_2 then
    L3_2 = pairs
    L4_2 = A0_2._opponents
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.uid
      L9_2 = A1_2.uid
      if L8_2 == L9_2 then
        L7_2.battle_finished = 1
        L8_2 = A1_2.scores
        L7_2.battle_scores = L8_2
        break
      end
    end
    L4_2 = A0_2
    L3_2 = A0_2.tournament_changed
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end

L7_1.update_user_info_from_sf = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L9_1
  L4_2 = "on_global_tournament_changed"
  L5_2 = L0_1.tostring
  L6_2 = A1_2.params
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  A0_2._update_info_timer = nil
  L2_2 = A0_2.tournament_popup
  L3_2 = L2_2
  L2_2 = L2_2.mark_new_msg
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_info_from_sf
  L4_2 = A1_2.params
  L2_2(L3_2, L4_2)
end

L7_1.on_global_tournament_changed = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L9_1
  L4_2 = "on_global_tournament_battle"
  L5_2 = L0_1.tostring
  L6_2 = A1_2.params
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_user_info_from_sf
  L4_2 = A1_2.params
  L2_2(L3_2, L4_2)
end

L7_1.on_global_tournament_battle = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._state
  if not L1_2 then
    A0_2._sf_complete = nil
    return
  end
  L1_2 = A0_2._state
  if L1_2 == "active" then
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.get_id
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = log
      L1_2 = L1_2.info
      L2_2 = L9_1
      L3_2 = "check_completed_state"
      L4_2 = "active without model id"
      L1_2(L2_2, L3_2, L4_2)
      A0_2._sf_complete = nil
      L2_2 = A0_2
      L1_2 = A0_2.reset
      L1_2(L2_2)
      return
    end
  end
  L1_2 = A0_2._state
  if L1_2 == "active" then
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.is_completed
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.set_state
      L3_2 = "completed"
      L1_2(L2_2, L3_2)
      A0_2._sf_complete = nil
      return
    end
  end
  L1_2 = A0_2._state
  if L1_2 == "completed" then
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.get_id
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = log
      L1_2 = L1_2.info
      L2_2 = L9_1
      L3_2 = "check_completed_state"
      L4_2 = "completed without model id"
      L1_2(L2_2, L3_2, L4_2)
      A0_2._sf_complete = nil
      L2_2 = A0_2
      L1_2 = A0_2.reset
      L1_2(L2_2)
      return
    end
  end
end

L7_1.check_completed_state = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.tournament_popup
  return L1_2
end

L7_1.get_popup_controller = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._need_info
  if L1_2 then
    return
  end
  L1_2 = A0_2._update_info_timer
  if not L1_2 then
    L1_2 = os
    L1_2 = L1_2.time
    L1_2 = L1_2()
    A0_2._update_info_timer = L1_2
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L9_1
    L3_2 = "start update_info_timeout"
    L1_2(L2_2, L3_2)
  end
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  L2_2 = A0_2._update_info_timer
  L1_2 = L1_2 - L2_2
  L2_2 = L8_1
  if L1_2 > L2_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L9_1
    L3_2 = "update_info_timeout"
    L1_2(L2_2, L3_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_info
    L1_2(L2_2)
  end
end

L7_1.update_info_timeout = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_phase
  L1_2, L2_2 = L1_2(L2_2)
  if not L1_2 or not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_phase_battle
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = os
    L3_2 = L3_2.time
    L3_2 = L3_2()
    L3_2 = L3_2 - L2_2
    L4_2 = L3_1.tournament_settings
    L4_2 = L4_2.phase_battle_time
    if L3_2 < L4_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L7_1.need_show_attack_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.tournament_popup
  L2_2 = L1_2
  L1_2 = L1_2.process
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_completed
  L1_2 = L1_2(L2_2)
  if L1_2 then
  else
    L2_2 = A0_2
    L1_2 = A0_2.is_active
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.get_active_phase
      L1_2, L2_2 = L1_2(L2_2)
      if not L2_2 or not L1_2 then
        L4_2 = A0_2
        L3_2 = A0_2.update_info_timeout
        L3_2(L4_2)
        return
      end
      L3_2 = A0_2._phase
      if L3_2 then
        L3_2 = A0_2._phase
        if L3_2 == L1_2 then
          goto lbl_30
        end
      end
      L4_2 = A0_2
      L3_2 = A0_2.update_info_timeout
      L3_2(L4_2)
      ::lbl_30::
      L3_2 = A0_2._active_popup_timer
      if not L3_2 then
        L3_2 = os
        L3_2 = L3_2.time
        L3_2 = L3_2()
        A0_2._active_popup_timer = L3_2
      end
      L3_2 = os
      L3_2 = L3_2.time
      L3_2 = L3_2()
      L4_2 = A0_2._active_popup_timer
      L3_2 = L3_2 - L4_2
      L4_2 = L3_1.tournament_settings
      L4_2 = L4_2.tournament_popup_timer
      if L3_2 > L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.need_show_attack_popup
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = log
          L4_2 = L4_2.info
          L5_2 = L9_1
          L6_2 = "passive show phase active popup"
          L4_2(L5_2, L6_2)
          L4_2 = A0_2.tournament_popup
          L5_2 = L4_2
          L4_2 = L4_2.set_info_popup
          L6_2 = "active"
          L4_2(L5_2, L6_2)
          A0_2._active_popup_timer = nil
        end
      end
    else
      L2_2 = A0_2
      L1_2 = A0_2.is_requested
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = A0_2._requested_popup_timer
        if not L1_2 then
          L1_2 = os
          L1_2 = L1_2.time
          L1_2 = L1_2()
          A0_2._requested_popup_timer = L1_2
        end
        L1_2 = os
        L1_2 = L1_2.time
        L1_2 = L1_2()
        L2_2 = A0_2._requested_popup_timer
        L1_2 = L1_2 - L2_2
        L2_2 = L3_1.tournament_settings
        L2_2 = L2_2.tournament_popup_timer
        if L1_2 > L2_2 then
          L2_2 = log
          L2_2 = L2_2.info
          L3_2 = L9_1
          L4_2 = "passive check_status"
          L2_2(L3_2, L4_2)
          L2_2 = A0_2.tournament_popup
          L3_2 = L2_2
          L2_2 = L2_2.set_info_popup
          L4_2 = "requested"
          L2_2(L3_2, L4_2)
          A0_2._requested_popup_timer = nil
        end
      end
    end
  end
end

L7_1.process_online_status = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    L2_2 = "not_active"
    return L1_2, L2_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.is_completed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    L2_2 = "not_completed"
    return L1_2, L2_2
  end
  L1_2 = L1_1.tournament_take_rewards
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.reset
    L3_2(L4_2)
    L3_2 = A0_2._ctx
    L4_2 = L3_2
    L3_2 = L3_2.force_checker
    L5_2 = "new_mail"
    L3_2(L4_2, L5_2)
  end
  return L2_2
end

L7_1.finish = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_season_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L3_1.tournament_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[tournament] not found def for season "
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
    L4_2 = nil
    return L4_2
  end
  L4_2 = L3_2.to
  L5_2 = L4_2 - A1_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  return L5_2
end

L7_1.get_lost_season_time = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._need_info
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L9_1
  L3_2 = "on_sf_connected"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_active_phase
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 then
    L4_2 = L3_1.tournament_settings
    L4_2 = L4_2.phase_battle_time
    L4_2 = L3_2 + L4_2
    if L1_2 > L4_2 then
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = L9_1
      L6_2 = "check next phase"
      L4_2(L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.update_info
      L4_2(L5_2)
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2.is_server_completed
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.update_info
      L4_2(L5_2)
    end
  end
end

L7_1.on_sf_connected = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_notifications_config
  L1_2 = L1_2(L2_2)
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.notifications
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L1_2.id
  L3_2 = L2_2[L3_2]
  L4_2 = type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "nil" then
    L3_2 = true
  end
  return L3_2
end

L7_1.actual_notification = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L3_2 = A0_2.actual_notification
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_active
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_active_phase
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.get_phase_battle
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    return
  end
  L6_2 = 90
  L7_2 = L4_2 + L6_2
  L8_2 = A0_2._ctx
  L9_2 = L8_2
  L8_2 = L8_2.get_user_name
  L8_2 = L8_2(L9_2)
  L9_2 = L3_1.tournament_settings
  L9_2 = L9_2.phases
  if A2_2 < L7_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A1_2
    L12_2 = 1
    L13_2 = {}
    L13_2.name = "tournament"
    L13_2.time = L7_2
    L13_2.is_night = false
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["notification.tournament.descr"]
    L15_2.name = L8_2
    L15_2.phase = L3_2
    L15_2.max_phase = L9_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L13_2.description = L14_2
    L10_2(L11_2, L12_2, L13_2)
  end
  return A1_2
end

L7_1.schedule_notifications = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.id = "tournament"
  return L1_2
end

L7_1.get_notifications_config = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._tournament_id
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_active_id
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      goto lbl_9
    end
  end
  A0_2._need_info = true
  ::lbl_9::
end

L7_1.on_ctx_changed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_phase_num
  L1_2 = L1_2(L2_2)
  if L1_2 and L1_2 ~= 1 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.get_battle_count
    L4_2 = L1_2 - 1
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L1_2 - 1
    L2_2 = L2_2 < L3_2
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L7_1.has_absent_state = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.has_absent_state
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._absent_showed
    L1_2 = not L1_2
  end
  return L1_2
end

L7_1.need_show_absent_message = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2._absent_showed = true
end

L7_1.set_absent_showed = L11_1
return L7_1
