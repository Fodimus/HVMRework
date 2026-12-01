local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L6_1 = "model.pet"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "loader.protocol"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.random"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = "[bastion]"

function L12_1(A0_2, A1_2)
  A0_2._ctx = A1_2
  A0_2._bastion_id = nil
end

L10_1._init = L12_1

function L12_1(A0_2)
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

L10_1.is_active = L12_1

function L12_1(A0_2)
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

L10_1.is_completed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._phase
    if L1_2 then
      L1_2 = A0_2._phase
      L2_2 = L3_1.bastion_settings
      L2_2 = L2_2.phases
      if L1_2 > L2_2 then
        L1_2 = true
        return L1_2
      end
    end
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.get_phase_battle
    L3_2 = L3_1.bastion_settings
    L3_2 = L3_2.phases
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = not L1_2
    L2_2 = not L2_2
    return L2_2
  end
  L1_2 = false
  return L1_2
end

L10_1.wait_completed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L11_1
  L3_2 = "reset"
  L1_2(L2_2, L3_2)
  A0_2._opponents = nil
  A0_2._bastion_id = nil
  A0_2._last_state = nil
  A0_2.battle_info = nil
  L2_2 = A0_2
  L1_2 = A0_2.set_state
  L3_2 = nil
  L1_2(L2_2, L3_2)
end

L10_1.reset = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._state = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.is_active
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._bastion_id
    L4_2 = A0_2
    L3_2 = A0_2.get_active_id
    L3_2 = L3_2(L4_2)
    if L2_2 ~= L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_info
      L2_2(L3_2)
    end
  end
  L2_2 = L9_1.current_scene
  if L2_2 then
    L2_2 = L9_1.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.process_events
    L4_2 = {}
    L4_2.bastion_state_changed = true
    L2_2(L3_2, L4_2)
  end
end

L10_1.set_state = L12_1

function L12_1(A0_2, A1_2)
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

L10_1.get_player = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_phase
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    L4_2 = "finished"
    return L3_2, L4_2
  end
  if A1_2 ~= L2_2 then
    L3_2 = false
    L4_2 = "change_phase"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_phase_battle
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = false
    L6_2 = "already_attacked"
    return L5_2, L6_2
  end
  L5_2 = true
  return L5_2
end

L10_1.can_attack = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if not A2_2 then
    L3_2 = false
    L4_2 = "unknow"
    return L3_2, L4_2
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.user_id
  if A2_2 == L3_2 then
    L3_2 = false
    L4_2 = "is_me"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_battle
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = false
    L5_2 = "is_attacked"
    return L4_2, L5_2
  end
  L4_2 = A0_2._phase
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_active_phase
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = false
      L5_2 = "completed"
      return L4_2, L5_2
    end
  end
  if not A1_2 then
    L4_2 = false
    L5_2 = "unknow"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.get_phase_battle
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = false
    L5_2 = "phase_attacked"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.can_attack
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = false
    L5_2 = "wrong_phase"
    return L4_2, L5_2
  end
  L4_2 = true
  return L4_2
end

L10_1.can_attack_opponent = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._opponents
  return L1_2
end

L10_1.get_players = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_type_def
  return L1_2(L2_2)
end

L10_1.get_active_type_def = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.get_id
  return L1_2(L2_2)
end

L10_1.get_active_id = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._phase
  if L1_2 then
    L1_2 = A0_2._phase
    L2_2 = L3_1.bastion_settings
    L2_2 = L2_2.phases
    if L1_2 > L2_2 then
      L1_2 = nil
      return L1_2
    end
    L1_2 = A0_2._phase
    return L1_2
  end
  L1_2 = nil
  return L1_2
end

L10_1.get_active_phase = L12_1

function L12_1(A0_2)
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

L10_1.is_requested = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.bastion
  return L1_2
end

L10_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2
  A0_2._lock_state = true
end

L10_1.lock_state = L12_1

function L12_1(A0_2)
  local L1_2
  A0_2._lock_state = nil
end

L10_1.unlock_state = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
      L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L4_2(L5_2)
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      if not L2_2 then
        L2_2 = false
        L3_2 = "season_finished"
        return L2_2, L3_2
      end
    end
  end
  L2_2 = {}
  L2_2.type_id = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.get_used_defenders
  L3_2 = L3_2(L4_2)
  L2_2.units = L3_2
  L3_2 = L1_1.bastion_request_join
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.lock_state
  L4_2(L5_2)
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.exec_sync_command
  L6_2 = L3_2
  L7_2 = true
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.unlock_state
  L6_2(L7_2)
  if L4_2 and L5_2 then
    L6_2 = L3_1.bastion_types
    L6_2 = L6_2.by_id
    L7_2 = L2_2.type_id
    L6_2 = L6_2[L7_2]
    L7_2 = {}
    L7_2.mechanics = "bastion"
    L7_2.k1 = "bastion_start"
    L8_2 = L3_1
    L9_2 = L8_2
    L8_2 = L8_2.get_bastion_season
    L10_2 = A0_2._ctx
    L11_2 = L10_2
    L10_2 = L10_2.server_time
    L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L7_2.k3 = L8_2
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.spent
    L10_2 = {}
    L11_2 = L6_2.join_type
    L10_2.currency = L11_2
    L11_2 = L6_2.join_cost
    L10_2.amount = L11_2
    L10_2.mechanics = L7_2
    L11_2 = A0_2._ctx
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L12_2 = L11_2
    L11_2 = L11_2.get_resource
    L13_2 = L2_1.currency
    L14_2 = L6_2.join_type
    L13_2 = L13_2[L14_2]
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.value = L11_2
    L8_2(L9_2, L10_2)
    A0_2.wait_send_success_stat = true
    L9_2 = A0_2
    L8_2 = A0_2.reset
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_info
    L8_2(L9_2)
    L8_2 = true
    return L8_2
  else
    if L5_2 then
      L6_2 = type
      L7_2 = L5_2
      L6_2 = L6_2(L7_2)
      if L6_2 == "table" then
        L6_2 = L5_2.is_server_err
        if L6_2 then
          L6_2 = log
          L6_2 = L6_2.error
          L7_2 = L11_1
          L8_2 = "bastion_request_join failed"
          L9_2 = L5_2.code
          L6_2(L7_2, L8_2, L9_2)
          L7_2 = A0_2
          L6_2 = A0_2.send_find_err_stat
          L8_2 = L5_2.code
          L6_2(L7_2, L8_2)
          L6_2 = L5_2.code
          if L6_2 == "no_opponents" then
            L6_2 = log
            L6_2 = L6_2.info
            L7_2 = L11_1
            L8_2 = "bastion not find opponents, cancel"
            L6_2(L7_2, L8_2)
            L7_2 = A0_2
            L6_2 = A0_2.exec_leave_cmd
            L6_2(L7_2)
            L6_2 = false
            L7_2 = L5_2.message_code
            return L6_2, L7_2
          else
            L6_2 = L5_2.code
            if L6_2 == "bastion_active" then
              A0_2._need_join_bastion = true
              A0_2._need_info = true
              L6_2 = false
              L7_2 = L5_2.message_code
              return L6_2, L7_2
            end
          end
        end
        L6_2 = false
        L7_2 = "unknown"
        return L6_2, L7_2
    end
    else
      L6_2 = false
      L7_2 = "unknown"
      return L6_2, L7_2
    end
  end
end

L10_1.request_join = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "group_search"
  L5_2 = {}
  L5_2.mechanics = "bastion"
  L5_2.k1 = "success"
  if A1_2 then
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_16
    end
  end
  L6_2 = nil
  ::lbl_16::
  L5_2.k2 = L6_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.send_success_stat = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "group_search"
  L4_2 = {}
  L4_2.mechanics = "bastion"
  L4_2.k1 = "cancel"
  L1_2(L2_2, L3_2, L4_2)
end

L10_1.send_cancel_stat = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "group_search"
  L5_2 = {}
  L5_2.mechanics = "bastion"
  L5_2.k1 = "error"
  L5_2.k2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L10_1.send_find_err_stat = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2._opponents = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.parse_opponents
  L2_2(L3_2)
end

L10_1.set_opponents = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_opponents
  L4_2 = A1_2.bastion_opponents
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.status
  if L2_2 then
    L2_2 = A1_2.status
    if L2_2 == "active" then
      L2_2 = A1_2.phase_num
      A0_2._phase = L2_2
  end
  else
    A0_2._phase = nil
  end
  L2_2 = A1_2.bastion_id
  A0_2._bastion_id = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_state
  L4_2 = A1_2.status
  L2_2(L3_2, L4_2)
end

L10_1.set_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._bastion_id
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._state
  if not L1_2 then
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = L11_1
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
      L2_2 = L11_1
      L3_2 = "empty phase"
      L1_2(L2_2, L3_2)
      L1_2 = false
      return L1_2
    end
    L1_2 = A0_2._opponents
    if not L1_2 then
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = L11_1
      L3_2 = "empty opponents"
      L1_2(L2_2, L3_2)
      L1_2 = false
      return L1_2
    end
    L1_2 = log
    L1_2 = L1_2.debug
    L2_2 = L11_1
    L3_2 = "has_actual_info"
    L4_2 = "active"
    L1_2(L2_2, L3_2, L4_2)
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
        L2_2 = L11_1
        L3_2 = "different with logic"
        L1_2(L2_2, L3_2)
        L1_2 = false
        return L1_2
      end
      L1_2 = log
      L1_2 = L1_2.debug
      L2_2 = L11_1
      L3_2 = "has_actual_info"
      L4_2 = "completed"
      L1_2(L2_2, L3_2, L4_2)
    end
  end
  L1_2 = true
  return L1_2
end

L10_1.has_actual_info = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = nil
  L3_2 = {}
  L5_2 = A1_2
  L4_2 = A1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = 1
  L8_2 = L2_1.bastion_battles_count
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = {}
    L6_2[L10_2] = L11_2
    L11_2 = L5_2[L10_2]
    if not L11_2 then
      L11_2 = {}
    end
    L12_2 = L11_2.heroes
    if not L12_2 then
      L12_2 = {}
    end
    L13_2 = L11_2.pets
    if not L13_2 then
      L13_2 = {}
    end
    L14_2 = L11_2.heroes
    if not L14_2 then
      L14_2 = L11_2.pets
      if not L14_2 then
        L14_2 = L11_2[1]
        if L14_2 then
          L12_2 = L11_2
        end
      end
    end
    L14_2 = pairs
    L15_2 = L13_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = tonumber
      L20_2 = L17_2
      L19_2 = L19_2(L20_2)
      L20_2 = L3_1.units
      L20_2 = L20_2.by_id
      L20_2 = L20_2[L19_2]
      if L20_2 then
        L21_2 = L20_2.unit_type
        L22_2 = L2_1.unit_type
        L22_2 = L22_2.pet
        if L21_2 == L22_2 then
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L6_2[L10_2]
          L23_2 = L5_1.normalize
          L24_2 = L20_2.id
          L25_2 = L18_2
          L23_2, L24_2, L25_2, L26_2, L27_2 = L23_2(L24_2, L25_2)
          L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
        else
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L6_2[L10_2]
          L23_2 = L4_1.normalize
          L24_2 = L20_2.id
          L25_2 = L18_2
          L23_2, L24_2, L25_2, L26_2, L27_2 = L23_2(L24_2, L25_2)
          L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L3_2
          L23_2 = {}
          L24_2 = L20_2.id
          L23_2.id = L24_2
          L24_2 = L3_1
          L25_2 = L24_2
          L24_2 = L24_2.get_unit_icon
          L26_2 = L20_2.id
          L27_2 = L4_2
          L24_2 = L24_2(L25_2, L26_2, L27_2)
          L23_2.avatar = L24_2
          L21_2(L22_2, L23_2)
        end
      end
    end
    L14_2 = pairs
    L15_2 = L12_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = tonumber
      L20_2 = L17_2
      L19_2 = L19_2(L20_2)
      L20_2 = L3_1.units
      L20_2 = L20_2.by_id
      L20_2 = L20_2[L19_2]
      if L20_2 then
        L21_2 = L20_2.unit_type
        L22_2 = L2_1.unit_type
        L22_2 = L22_2.pet
        if L21_2 == L22_2 then
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L6_2[L10_2]
          L23_2 = L5_1.normalize
          L24_2 = L20_2.id
          L25_2 = L18_2
          L23_2, L24_2, L25_2, L26_2, L27_2 = L23_2(L24_2, L25_2)
          L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
        else
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L6_2[L10_2]
          L23_2 = L4_1.normalize
          L24_2 = L20_2.id
          L25_2 = L18_2
          L23_2, L24_2, L25_2, L26_2, L27_2 = L23_2(L24_2, L25_2)
          L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L3_2
          L23_2 = {}
          L24_2 = L20_2.id
          L23_2.id = L24_2
          L24_2 = L3_1
          L25_2 = L24_2
          L24_2 = L24_2.get_unit_icon
          L26_2 = L20_2.id
          L27_2 = L4_2
          L24_2 = L24_2(L25_2, L26_2, L27_2)
          L23_2.avatar = L24_2
          L21_2(L22_2, L23_2)
        end
      end
    end
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L3_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L8_1
  L7_2 = L7_2()
  L9_2 = L7_2
  L8_2 = L7_2.random
  L10_2 = 1
  L11_2 = #L3_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = L3_2[L8_2]
  if L9_2 then
    L9_2 = L3_2[L8_2]
    L2_2 = L9_2.avatar
  end
  L9_2 = L6_2
  L10_2 = L2_2
  return L9_2, L10_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._need_join_bastion
  if not L1_2 then
    L1_2 = A0_2._need_info
    if not L1_2 then
      goto lbl_10
    end
  end
  L1_2 = false
  L2_2 = "is_active"
  do return L1_2, L2_2 end
  ::lbl_10::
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
    L4_2 = A0_2
    L3_2 = A0_2.reset
    L3_2(L4_2)
    L3_2 = true
    return L3_2
  else
    L3_2 = false
    L4_2 = "unknown"
    return L3_2, L4_2
  end
end

L10_1.cancel_request = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.bastion_cancel
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.exec_sync_command
  L4_2 = L1_2
  L5_2 = true
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.send_cancel_stat
    L4_2(L5_2)
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L10_1.exec_leave_cmd = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_id
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_season_id
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_bastion_season
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil
  L6_2 = L3_1.bastion_seasons
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L2_2]
  if not L6_2 then
    L5_2 = L4_2
  else
    L5_2 = L2_2
  end
  L6_2 = {}
  L6_2.cmd = "bastion_get_info"
  L7_2 = {}
  L7_2.bastion_id = L1_2
  L7_2.season_id = L5_2
  L6_2.params = L7_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2._ctx
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L6_2.at = L7_2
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
  L10_2 = L11_1
  L11_2 = "bastion_get_info"
  L12_2 = L7_2
  L13_2 = L0_1.tostring
  L14_2 = L8_2
  L13_2, L14_2 = L13_2(L14_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  if L7_2 and L8_2 then
    L9_2 = L8_2.bastion_id
    if L9_2 then
      A0_2._need_info = false
      L9_2 = A0_2._need_join_bastion
      if L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.join_bastion
        L11_2 = L8_2.bastion_id
        L9_2(L10_2, L11_2)
        L1_2 = L8_2.bastion_id
      end
      L9_2 = A0_2.wait_send_success_stat
      if L9_2 then
        A0_2.wait_send_success_stat = nil
        L10_2 = A0_2
        L9_2 = A0_2.send_success_stat
        L11_2 = L8_2.bastion_id
        L9_2(L10_2, L11_2)
      end
      L9_2 = L8_2.bastion_id
      if L9_2 == L1_2 then
        L9_2 = {}
        L10_2 = L8_2.bastion_id
        L9_2.bastion_id = L10_2
        L10_2 = L8_2.bastion_opponents
        L9_2.bastion_opponents = L10_2
        L10_2 = L8_2.phase_num
        L10_2 = L10_2 + 1
        L9_2.phase_num = L10_2
        L10_2 = L8_2.status
        L9_2.status = L10_2
        L11_2 = A0_2
        L10_2 = A0_2.set_info
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
      L10_2 = A0_2
      L9_2 = A0_2.is_completed
      L9_2 = L9_2(L10_2)
      if L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.get_model
        L9_2 = L9_2(L10_2)
        L10_2 = L9_2
        L9_2 = L9_2.is_completed
        L9_2 = L9_2(L10_2)
        if not L9_2 then
          L10_2 = A0_2
          L9_2 = A0_2.completed_bastion
          L11_2 = L8_2.bastion_id
          L9_2(L10_2, L11_2)
      end
      else
        L10_2 = A0_2
        L9_2 = A0_2.need_finished
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = A0_2
          L9_2 = A0_2.force_battle_end
          L9_2(L10_2)
        end
      end
    end
  elseif L8_2 then
    L9_2 = type
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "table" then
      L9_2 = L8_2.is_server_err
      if L9_2 then
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = L11_1
        L11_2 = "bastion_get_info failed"
        L12_2 = L8_2.code
        L9_2(L10_2, L11_2, L12_2)
        A0_2._need_info = false
      end
    end
  end
end

L10_1.process_load_info = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._battle_end_command
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._state
  if L1_2 then
    L1_2 = A0_2._state
    if L1_2 == "active" then
      L1_2 = L3_1.bastion_settings
      L1_2 = L1_2.phases
      L3_2 = A0_2
      L2_2 = A0_2.get_model
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2
      L2_2 = L2_2.get_phase_battle
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = L2_2.state
        L4_2 = L2_1.tournament_battle_state
        L4_2 = L4_2.finished
        if L3_2 == L4_2 then
          L3_2 = true
          return L3_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end

L10_1.need_finished = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "[bastion] send force battle"
  L1_2(L2_2)
  A0_2._battle_end_command = true
  L1_2 = L3_1.bastion_settings
  L1_2 = L1_2.phases
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_phase_battle
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.bastion_set_battle_result
  L4_2 = {}
  L5_2 = L2_2.result
  L4_2.result_code = L5_2
  L5_2 = {}
  L4_2.log = L5_2
  L4_2.phase_num = L1_2
  L4_2.bastion_league = 1
  L4_2.force_battle = true
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[bastion] failed send force battle"
    L5_2(L6_2)
    return
  end
end

L10_1.force_battle_end = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._need_join_bastion = nil
  L2_2 = "join_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.check_hack
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = L11_1
    L5_2 = "wrong bastion_id for hack join"
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = {}
  L3_2.bastion_id = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.get_season_id
  L4_2 = L4_2(L5_2)
  L3_2.season_id = L4_2
  L3_2.hack = "client"
  L4_2 = L1_1.bastion_joined
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.exec_sync_command
  L7_2 = L4_2
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
end

L10_1.join_bastion = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = "result_"
  L3_2 = A1_2
  L2_2 = L2_2 .. L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.check_hack
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = L11_1
    L5_2 = "wrong bastion_id for hack set_result"
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_player
  L5_2 = A0_2._ctx
  L5_2 = L5_2.user_id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.place
    if L4_2 then
      L4_2 = {}
      L4_2.bastion_id = A1_2
      L5_2 = L3_2.place
      L4_2.place = L5_2
      L4_2.hack = "client"
      L5_2 = L1_1.bastion_set_result
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      L6_2 = A0_2._ctx
      L7_2 = L6_2
      L6_2 = L6_2.exec_sync_command
      L8_2 = L5_2
      L9_2 = true
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

L10_1.completed_bastion = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2._need_info
  if not L1_2 then
    L1_2 = A0_2._opponents
    L1_2 = not L1_2
  end
  return L1_2
end

L10_1.is_wait_info = L13_1

function L13_1(A0_2, A1_2)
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
      L3_2 = L11_1
      L4_2 = "update_info"
      L5_2 = "skip, actual"
      L2_2(L3_2, L4_2, L5_2)
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = L11_1
  L4_2 = "update_info"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2._need_info = true
end

L10_1.update_info = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._bastion_id
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.update_info
    L1_2(L2_2)
  end
end

L10_1.update_info_if_empty = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = 1
  L2_2 = L2_1.bastion_battles_count
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2[L4_2]
    if L5_2 then
      L5_2 = A0_2[L4_2]
      L5_2 = L5_2[1]
      if L5_2 then
        goto lbl_14
      end
    end
    L5_2 = false
    do return L5_2 end
    ::lbl_14::
  end
  L1_2 = true
  return L1_2
end

L10_1.check_opponent_heroes = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.battle_info
  if not L3_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = A0_2.battle_info
  L3_2 = L3_2.commands_order
  L4_2 = A0_2.battle_info
  L4_2 = L4_2.order
  L3_2 = L3_2[L4_2]
  L4_2 = require
  L5_2 = "model.battle.battle_bastion"
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.compare_place
  L7_2 = A0_2.battle_info
  L7_2 = L7_2.opponent
  L7_2 = L7_2.place
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.create
  L7_2 = A0_2.battle_info
  L7_2 = L7_2.opponent
  L7_2 = L7_2.heroes
  L8_2 = A0_2.battle_info
  L8_2 = L8_2.model
  L9_2 = A0_2._ctx
  L10_2 = A0_2.battle_info
  L10_2 = L10_2.order
  L11_2 = L3_2
  L12_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  return L6_2
end

L10_1.create_battle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.battle_info
  L3_2 = L3_2.logs
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle_info
  L3_2 = A0_2.battle_info
  L3_2 = L3_2.order
  L3_2 = L3_2 + 1
  L2_2.order = L3_2
end

L10_1.set_next_battle = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.can_attack_opponent
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L7_2 = false
    L8_2 = L6_2
    return L7_2, L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_player
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = false
    L9_2 = "invalid_opponent"
    return L8_2, L9_2
  end
  L8_2 = L7_2.heroes
  if not L8_2 then
    L8_2 = false
    L9_2 = "need_heroes"
    return L8_2, L9_2
  end
  L8_2 = L10_1.check_opponent_heroes
  L9_2 = L7_2.heroes
  L8_2 = L8_2(L9_2)
  if not L8_2 then
    L8_2 = false
    L9_2 = "invalid_heroes"
    return L8_2, L9_2
  end
  L8_2 = L1_1.bastion_start_battle
  L9_2 = {}
  L11_2 = A0_2
  L10_2 = A0_2.get_active_id
  L10_2 = L10_2(L11_2)
  L9_2.bastion_id = L10_2
  L9_2.phase_num = A1_2
  L9_2.opponent_uid = A2_2
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2._ctx
  L10_2 = L9_2
  L9_2 = L9_2.execute
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = {}
    L9_2.phase = A1_2
    L9_2.order = 1
    L9_2.opponent = L7_2
    L11_2 = A0_2
    L10_2 = A0_2.get_model
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2
    L10_2 = L10_2.get_battle
    L12_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.model = L10_2
    L10_2 = {}
    L9_2.logs = L10_2
    L9_2.commands_order = A3_2
    A0_2.battle_info = L9_2
    L9_2 = true
    return L9_2
  end
  L9_2 = false
  L10_2 = "unknown"
  return L9_2, L10_2
end

L10_1.try_start_battle = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.battle_info
  L2_2 = L2_2.opp_souls
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.battle_info
  L3_2 = L3_2.souls
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_1.battle_result_code
  L4_2 = L4_2.lose
  if L2_2 < L3_2 then
    L5_2 = L2_1.battle_result_code
    L4_2 = L5_2.win
  elseif L3_2 == L2_2 then
    L5_2 = L2_1.battle_result_code
    L4_2 = L5_2.timeout
  end
  L5_2 = L1_1.bastion_set_battle_result
  L6_2 = {}
  L6_2.result_code = L4_2
  L7_2 = A0_2.battle_info
  L7_2 = L7_2.logs
  L6_2.log = L7_2
  L7_2 = A0_2.battle_info
  L7_2 = L7_2.phase
  L6_2.phase_num = L7_2
  L6_2.bastion_league = A1_2
  L5_2 = L5_2(L6_2)
  return L5_2
end

L10_1.create_end_command = L13_1

function L13_1(A0_2)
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

L10_1.calc_bastion_level = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._opponents
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2._opponents
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.place = L4_2
    L6_2 = L5_2.uid
    L7_2 = A0_2._ctx
    L7_2 = L7_2.user_id
    if L6_2 ~= L7_2 then
      L6_2 = L12_1
      L7_2 = L5_2.teams
      L8_2 = A0_2._ctx
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L5_2.avatar = L7_2
      L5_2.heroes = L6_2
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L5_2.uid
      L8_2 = "%d"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = tonumber
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        L6_2 = L7_2
      else
        L6_2 = 0
      end
      L7_2 = L6_2 % 2
      L5_2.vip_level = L7_2
    else
      L6_2 = A0_2._ctx
      L7_2 = L6_2
      L6_2 = L6_2.get_me
      L6_2 = L6_2(L7_2)
      L7_2 = L6_2.name
      L5_2.name = L7_2
      L7_2 = L6_2.avatar
      L5_2.avatar = L7_2
      L7_2 = {}
      L5_2.heroes = L7_2
      L7_2 = L6_2.level
      L5_2.level = L7_2
      L7_2 = L6_2.vip_level
      L5_2.vip_level = L7_2
    end
  end
end

L10_1.parse_opponents = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._battle_end_command = true
  L3_2 = A0_2
  L2_2 = A0_2.get_player
  L4_2 = A0_2._ctx
  L4_2 = L4_2.user_id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.scores
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = A1_2.battle_scores
    L3_2 = L3_2 + L4_2
    L2_2.scores = L3_2
  end
end

L10_1.process_end_command = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_battle_status
  L1_2(L2_2)
  L1_2 = A0_2._need_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_load_info
    L1_2(L2_2)
  end
end

L10_1.process = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L6_1
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "get_bastion_top"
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

L10_1.get_bastion_top = L13_1

function L13_1(A0_2, A1_2)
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
  L2_2 = L2_2.get_bastion_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  ::lbl_15::
  L3_2 = L3_1.bastion_seasons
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

L10_1.get_current_season_id = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.reskin
  end
  if L2_2 then
    L3_2 = L2_2
    L4_2 = "_"
    L3_2 = L3_2 .. L4_2
    if L3_2 then
      goto lbl_12
      L2_2 = L3_2 or L2_2
    end
  end
  L2_2 = ""
  ::lbl_12::
  return L2_2
end

L10_1.get_season_reskin = L13_1

function L13_1(A0_2, A1_2)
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
    L3_2 = L3_2.get_bastion_league
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L10_1.get_league = L13_1

function L13_1(A0_2, A1_2)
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
    L3_2 = L3_2.get_bastion_league
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L3_2 = L3_2(L4_2, L5_2)
  end
  return L3_2
end

L10_1.get_prev_league = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L1_2 = L1_1.bastion_take_rewards
  L2_2 = {}
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_user
    L3_2 = L3_2(L4_2)
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "result"
    L7_2 = {}
    L7_2.mechanics = "bastion"
    L8_2 = A0_2._bastion_id
    L7_2.type = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.get_current_season_id
    L10_2 = A0_2._ctx
    L11_2 = L10_2
    L10_2 = L10_2.server_time
    L10_2, L11_2 = L10_2(L11_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L7_2.item = L8_2
    L8_2 = L3_2.scores
    L7_2.value = L8_2
    L8_2 = L3_2.place
    L7_2.count = L8_2
    L4_2(L5_2, L6_2, L7_2)
    L5_2 = A0_2
    L4_2 = A0_2.reset
    L4_2(L5_2)
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.force_checker
    L6_2 = "new_mail"
    L4_2(L5_2, L6_2)
  end
  return L2_2
end

L10_1.finish = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_current_season_id
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L3_1.bastion_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "[bastion] not found def for season "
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

L10_1.get_lost_season_time = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._bastion_id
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

L10_1.on_ctx_changed = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == "bastion_phase_end" then
      A0_2._need_info = true
    else
      L7_2 = L6_2.name
      if L7_2 == "bastion_joined" then
        A0_2._need_info = true
      else
        L7_2 = L6_2.name
        if L7_2 == "bastion_set_result" then
          A0_2._need_info = true
        end
      end
    end
  end
end

L10_1.process_cmd_result = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L2_1.bastion_battles_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = {}
    L1_2[L5_2] = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_save_command
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L1_2[L5_2]
      L14_2 = {}
      L15_2 = L11_2.id
      L14_2.id = L15_2
      L15_2 = L11_2.type
      L14_2.type = L15_2
      L12_2(L13_2, L14_2)
    end
  end
  return L1_2
end

L10_1.get_used_defenders = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "bastion_squads"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2[A1_2]
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.get_squad
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.dump_units
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L10_1.get_save_command = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.get_user_profile_data
  L5_2 = "bastion_squads"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L3_2[A1_2] = A2_2
  L4_2 = 1
  L5_2 = L2_1.bastion_battles_count
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    if not L8_2 then
      L8_2 = {}
      L3_2[L7_2] = L8_2
    end
  end
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.set_user_profile_data
  L6_2 = "bastion_squads"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.set_save_command = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._need_join_bastion
  if L2_2 then
    L2_2 = false
    L3_2 = "bastion_active"
    return L2_2, L3_2
  end
  if not A1_2 then
    L2_2 = false
    L3_2 = "bastion_error"
    return L2_2, L3_2
  end
  L2_2 = A1_2.need_champion_pass
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.has_champion_pass
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    if not L2_2 then
      L2_2 = false
      L3_2 = "need_pass"
      return L2_2, L3_2
    end
  end
  L2_2 = A1_2.need_pass
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.has_pass
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    if not L2_2 then
      L2_2 = false
      L3_2 = "need_pass"
      return L2_2, L3_2
    end
  end
  L2_2 = 1
  L3_2 = L2_1.bastion_battles_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_save_command
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = next
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_59
      end
    end
    L7_2 = false
    L8_2 = "need_collect_commands"
    do return L7_2, L8_2 end
    ::lbl_59::
  end
  L2_2 = L3_1.bastion_settings
  L2_2 = L2_2.season_end_timeout
  L4_2 = A0_2
  L3_2 = A0_2.get_lost_season_time
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  if not L3_2 or L2_2 >= L3_2 then
    L4_2 = false
    L5_2 = "timeout_join"
    L6_2 = "#0fe7ff"
    L7_2 = L7_1.timediff_to_hms_string
    L8_2 = L2_2
    L9_2 = true
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "#ffffff"
    L6_2 = L6_2 .. L7_2 .. L8_2
    return L4_2, L5_2, L6_2
  end
  L4_2 = true
  return L4_2
end

L10_1.before_try_join = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.has_champion_pass
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  if L1_2 then
    L1_2 = ipairs
    L2_2 = L3_1.bastion_types
    L2_2 = L2_2.by_id_sorted
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.need_champion_pass
      if L6_2 then
        return L5_2
      end
    end
  end
  L1_2 = L3_1.bastion_types
  L1_2 = L1_2.by_type
  L1_2 = L1_2.multy_tickets
  return L1_2
end

L10_1.get_multy_type_def = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = A1_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.get_log
  L3_2 = L3_2(L4_2)
  L2_2.log = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_id
  L4_2 = L4_2(L5_2)
  L2_2.bastion_id = L4_2
  L4_2 = A0_2.battle_info
  L4_2 = L4_2.opponent
  L4_2 = L4_2.uid
  L2_2.opponent_uid = L4_2
  L4_2 = A1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_stars
  L4_2 = L4_2(L5_2)
  L2_2.stars = L4_2
  L4_2 = L3_2.result
  L2_2.result_code = L4_2
  L4_2 = A1_2.battle
  L4_2 = L4_2.battle_num
  L2_2.phase = L4_2
  L4_2 = A1_2.battle
  L4_2 = L4_2.order_id
  L2_2.order_id = L4_2
  L4_2 = L2_2.result_code
  L5_2 = L2_1.battle_result_code
  L5_2 = L5_2.win
  if L4_2 == L5_2 then
    L4_2 = A1_2.bastion_battle
    L4_2 = L4_2.calc_scores
    L5_2 = L3_2.is_hi
    L6_2 = L3_2.battle_time
    L7_2 = A1_2.bastion_league
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2.scores = L4_2
    L4_2 = A0_2.battle_info
    L5_2 = A0_2.battle_info
    L5_2 = L5_2.souls
    if not L5_2 then
      L5_2 = 0
    end
    L5_2 = L5_2 + 1
    L4_2.souls = L5_2
  else
    L4_2 = A0_2.battle_info
    L5_2 = A0_2.battle_info
    L5_2 = L5_2.opp_souls
    if not L5_2 then
      L5_2 = 0
    end
    L5_2 = L5_2 + 1
    L4_2.opp_souls = L5_2
  end
  L4_2 = A0_2.battle_info
  L4_2 = L4_2.souls
  if not L4_2 then
    L4_2 = 0
  end
  L2_2.souls = L4_2
  L4_2 = A0_2.battle_info
  L4_2 = L4_2.opp_souls
  if not L4_2 then
    L4_2 = 0
  end
  L2_2.opp_souls = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.get_active_type_def
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.battle_rewards
  L5_2 = L5_2.by_num
  L6_2 = L2_2.phase
  L5_2 = L5_2[L6_2]
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L2_1.reward_type
    L12_2 = L12_2.exp
    if L11_2 == L12_2 then
      L11_2 = L10_2.amount
      L2_2.exp = L11_2
      break
    end
  end
  return L2_2
end

L10_1.process_battle_end = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle_info
  if not L1_2 then
    A0_2._need_info = true
    L1_2 = true
    return L1_2
  else
    L1_2 = A0_2.battle_info
    L1_2 = L1_2.order
    L2_2 = L2_1.bastion_battles_count
    L1_2 = L1_2 > L2_2
    return L1_2
  end
end

L10_1.is_last_battle = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._battles_check
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_loosed_battle
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    A0_2._battles_check = true
    return
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[bastion] set loose battle for phase "
  L5_2 = L2_2.phase
  L3_2(L4_2, L5_2)
  L3_2 = L1_1.bastion_set_battle_result
  L4_2 = {}
  L5_2 = L2_1.battle_result_code
  L5_2 = L5_2.lose
  L4_2.result_code = L5_2
  L5_2 = {}
  L4_2.log = L5_2
  L5_2 = L2_2.phase
  L4_2.phase_num = L5_2
  L4_2.bastion_league = 1
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[bastion] failed set loose battle for phase "
    L7_2 = L2_2.phase
    L5_2(L6_2, L7_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.process_end_command
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_current_season_id
  L7_2 = A0_2._ctx
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = "bastion_battle_loss"
  L9_2 = {}
  L10_2 = L2_2.uid
  L9_2.uid2 = L10_2
  L9_2.mechanics = "bastion"
  L11_2 = A0_2
  L10_2 = A0_2.get_active_id
  L10_2 = L10_2(L11_2)
  L9_2.type = L10_2
  L9_2.item = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L10_1.check_battle_status = L13_1

function L13_1(A0_2)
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
      return L5_2
    end
  end
end

L10_1.get_user = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_user
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.place
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = 0
  ::lbl_9::
  return L2_2
end

L10_1.get_my_place = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_active_phase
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

L10_1.compare_place = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_type_def
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2.multiplicator
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = 1
  ::lbl_9::
  L3_2 = 1 < L2_2
  return L3_2
end

L10_1.is_multy = L13_1
return L10_1
