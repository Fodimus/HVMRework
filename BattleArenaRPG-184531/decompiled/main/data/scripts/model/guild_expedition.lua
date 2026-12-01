local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.time"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.unlocked
  L1_2 = L1_2 ~= 0
  return L1_2
end

L3_1.is_unlocked = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2.unlocked = 1
end

L3_1.unlock = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L2_2 = L0_1.expedition_levels
  L2_2 = L2_2.by_id
  L3_2 = L1_2.last_level
  L2_2 = L2_2[L3_2]
  return L2_2
end

L3_1.get_level_def = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1
  L2_2 = L1_2
  L1_2 = L1_2.is_hero_disabled
  L3_2 = A0_2.def
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = not L1_2
  return L1_2
end

L3_1.is_hero_available = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.info
  L2_2 = L1_2.last_level
  if L2_2 ~= 0 then
    L2_2 = L1_2.last_line
    if L2_2 ~= 0 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L2_2 = L0_1.expedition_levels
  L2_2 = L2_2.by_id
  L3_2 = L1_2.last_level
  L2_2 = L2_2[L3_2]
  L3_2 = ipairs
  L4_2 = L2_2.opponents
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L8_2 = L8_2.expedition_opponent
    L9_2 = L7_2.opponent_id
    L8_2 = L8_2[L9_2]
    L10_2 = L8_2
    L9_2 = L8_2.clear
    L9_2(L10_2)
    L9_2 = A0_2.root
    L9_2 = L9_2.expedition_defender
    L10_2 = L7_2.opponent_id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2
    L9_2 = L9_2.clear
    L9_2(L10_2)
  end
  L3_2 = pairs
  L4_2 = A0_2.root
  L4_2 = L4_2.expedition_stat
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L8_2 = L8_2.expedition_stat
    L8_2 = L8_2[L6_2]
    L9_2 = L8_2
    L8_2 = L8_2.clear
    L8_2(L9_2)
  end
  L3_2 = A0_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.clear
  L3_2(L4_2)
end

L3_1.clear = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.info
  L3_2 = L2_2.last_line
  L4_2 = A0_2
  L3_2 = A0_2.is_completed
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.is_canceled
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 ~= 0 and L3_2
  return L3_2
end

L3_1.is_active = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.canceled
  L1_2 = L1_2 == 1
  return L1_2
end

L3_1.is_canceled = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = {}
  L4_2 = A0_2.info
  L6_2 = A0_2
  L5_2 = A0_2.stage_start_allowed
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L3_2.state = "disabled"
  else
    L5_2 = A0_2[A1_2]
    L5_2 = L5_2.level
    L6_2 = A2_2 <= L5_2
    L3_2.completed = L6_2
    L6_2 = L4_2.last_level
    if A2_2 == L6_2 then
      L6_2 = L4_2.last_line
      if A1_2 == L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.is_completed
        L6_2 = L6_2(L7_2)
        if not L6_2 then
          L7_2 = A0_2
          L6_2 = A0_2.is_canceled
          L6_2 = L6_2(L7_2)
          if not L6_2 then
            L3_2.state = "active"
        end
      end
    end
    else
      L3_2.state = "available"
    end
  end
  return L3_2
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2.info
  L4_2 = L3_2.unlocked
  if A2_2 > L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L3_1.stage_start_allowed = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.info
  L5_2 = L4_2.last_id
  L5_2 = L5_2 + 1
  L4_2.last_id = L5_2
  L5_2 = assert
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L4_2.last_line = L5_2
  L5_2 = assert
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  L4_2.last_level = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.need_reset_counter
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L4_2.counter = 0
  end
  L5_2 = L4_2.counter
  L5_2 = L5_2 + 1
  L4_2.counter = L5_2
  L4_2.started_at = A3_2
  L4_2.finished_at = 0
  L4_2.canceled = 0
  L4_2.coins_limit = 1
end

L3_1.start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info
  L2_2 = L1_2.last_line
  L3_2 = L1_2.last_level
  return L2_2, L3_2
end

L3_1.get_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.info
  L2_2 = L2_2.started_at
  L2_2 = A1_2 - L2_2
  L3_2 = L0_1.expedition_settings
  L3_2 = L3_2.bonus_chest_time
  L3_2 = L2_2 < L3_2
  return L3_2
end

L3_1.is_bonus_active = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.expedition_map
  L3_2 = L2_2
  L2_2 = L2_2.get_conquered_count
  L2_2, L3_2 = L2_2(L3_2)
  if L2_2 < L3_2 then
    L4_2 = A0_2.info
    L4_2 = L4_2.started_at
    L4_2 = A1_2 - L4_2
    L5_2 = L0_1.expedition_settings
    L5_2 = L5_2.bonus_chest_time
    if L4_2 >= L5_2 then
      L5_2 = "timeout"
      return L5_2
    end
    L5_2 = "active"
    L6_2 = L0_1.expedition_settings
    L6_2 = L6_2.bonus_chest_time
    L6_2 = L6_2 - L4_2
    return L5_2, L6_2
  end
  L4_2 = A0_2.info
  L4_2 = L4_2.finished_at
  L5_2 = A0_2.info
  L5_2 = L5_2.started_at
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1.expedition_settings
  L5_2 = L5_2.bonus_chest_time
  if L4_2 >= L5_2 then
    L5_2 = "timeout"
    return L5_2
  end
  L5_2 = "ready"
  return L5_2
end

L3_1.get_bonus_chest_state = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L1_2 = L1_2.expedition_map
  L2_2 = L1_2
  L1_2 = L1_2.get_conquered_count
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L2_2 <= L1_2
  return L3_2
end

L3_1.is_completed = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.info
  L2_2 = L2_2.last_line
  L2_2 = A0_2[L2_2]
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = A0_2.info
  L4_2 = L4_2.last_line
  L4_2 = A0_2[L4_2]
  L4_2 = L4_2.level
  L5_2 = A0_2.info
  L5_2 = L5_2.last_level
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.level = L3_2
  L2_2 = A0_2.info
  L2_2.finished_at = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_unlock
  L4_2 = A0_2.info
  L4_2 = L4_2.last_level
  L2_2(L3_2, L4_2)
end

L3_1.save_copmlete_result = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = L0_1.expedition_stage_lines
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.start_level
    if A1_2 >= L7_2 then
      L7_2 = L6_2.end_level
      if not L7_2 then
        L7_2 = L0_1.expedition_levels
        L7_2 = L7_2.by_id_sorted
        L7_2 = #L7_2
      end
      if A1_2 <= L7_2 then
        L7_2 = L6_2.id
        L7_2 = A0_2[L7_2]
        L7_2 = L7_2.level
        if A1_2 > L7_2 then
          return
        end
      end
    end
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.unlocked
  if A1_2 >= L2_2 then
    L2_2 = A0_2.info
    L3_2 = A1_2 + 1
    L2_2.unlocked = L3_2
  end
end

L3_1.update_unlock = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.info
  L4_2 = L3_2.started_at
  if A2_2 > L4_2 then
    L4_2 = 86400
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = L3_2.started_at
    L6_2 = A2_2 - L6_2
    L6_2 = L6_2 / L4_2
    L5_2 = L5_2(L6_2)
    L6_2 = L3_2.started_at
    L7_2 = L5_2 * L4_2
    L6_2 = L6_2 + L7_2
    if A1_2 < L6_2 then
      L6_2 = false
      return L6_2
    end
  end
  L4_2 = true
  return L4_2
end

L3_1.can_play_after_leave = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.info
  L2_2 = L2_2.started_at
  L2_2 = A1_2 < L2_2
  return L2_2
end

L3_1.can_play_from_join = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.bonus_chest_members
  L3_2 = L1_1.expedition_bonus_chest_state
  L3_2 = L3_2.available
  L2_2[A1_2] = L3_2
end

L3_1.set_member = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "expedition"
  L5_2 = "bonus_chest_members"
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.clean_members = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_bonus_chest_state
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 == "ready" then
    L4_2 = A0_2.bonus_chest_members
    L4_2 = L4_2[A2_2]
    if L4_2 then
      L4_2 = A0_2.bonus_chest_members
      L4_2 = L4_2[A2_2]
      L5_2 = L1_1.expedition_bonus_chest_state
      L5_2 = L5_2.available
      L4_2 = L4_2 == L5_2
    end
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L3_1.chest_available_for_user = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.bonus_chest_members
  L3_2 = L1_1.expedition_bonus_chest_state
  L3_2 = L3_2.collected
  L2_2[A1_2] = L3_2
end

L3_1.take_chest = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.bonus_chest_members
  L3_2 = L1_1.expedition_bonus_chest_state
  L3_2 = L3_2.not_member
  L2_2[A1_2] = L3_2
end

L3_1.mark_not_member = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.bonus_chest_members
  L2_2 = L2_2[A1_2]
  return L2_2
end

L3_1.get_user_chest_state = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.bonus_chest_members
  L2_2 = L2_2[A1_2]
  L3_2 = L1_1.expedition_bonus_chest_state
  L3_2 = L3_2.not_member
  L2_2 = L2_2 == L3_2
  return L2_2
end

L3_1.is_not_a_member = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_completed
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_canceled
  L2_2 = L2_2(L3_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.expedition_map
  L3_2 = L2_2
  L2_2 = L2_2.has_active_battle
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = not L2_2 and L2_2
  return L2_2
end

L3_1.can_cancel = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
  L1_2 = A0_2.info
  L1_2.canceled = 1
end

L3_1.cancel = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.expedition_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.start_cost
  L6_2 = A0_2
  L5_2 = A0_2.get_counter
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 2 ^ L5_2
  L6_2 = L4_2 * L6_2
  return L6_2
end

L3_1.get_start_cost = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.expedition_settings
  L1_2 = L1_2.reset_time
  L2_2 = A0_2.info
  L2_2 = L2_2.started_at
  L3_2 = L2_1.day_start_time
  L4_2 = L2_2 + L1_2
  L4_2 = L4_2 + 86400
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2 - L1_2
  return L4_2
end

L3_1.get_reset_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L3_1.need_reset_counter = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_reset_counter
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.info
  L2_2 = L2_2.counter
  return L2_2
end

L3_1.get_counter = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.info
  L1_2 = L1_2.coins_limit
  L1_2 = L1_2 == 1
  return L1_2
end

L3_1.need_coins_limit = L4_1
return L3_1
