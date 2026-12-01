local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.timetable_base"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "fortune_action"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L3_1.get_local_time = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get_info
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L3_2 = A0_2.season_id
    L4_2 = L1_1.fortune_action
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L5_2 = L4_2.start_at
      L6_2 = L4_2.length
      L5_2 = L5_2 + L6_2
      L5_2 = L5_2 + 86400
      L2_2.completed_view_time = L5_2
      L2_2.last_finished_season = L3_2
    end
  end
  return L2_2
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.started_at
  L3_2 = A1_2 - L3_2
  L4_2 = L2_2.def
  L4_2 = L4_2.length
  L3_2 = L3_2 < L4_2
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = not L3_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.next_action_info
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 or L6_2
  if L5_2 then
    L6_2 = L5_2.start_at
  end
  L7_2 = L4_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L3_1.need_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_local_time
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.fortune_action
  L3_2 = L3_2.by_id_sorted
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2.start_at
    if L2_2 >= L9_2 then
      L9_2 = L7_2 + 1
      L9_2 = L3_2[L9_2]
      return L9_2
    end
  end
end

L3_1.next_action_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.need_start
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[fortune] false attempt to start"
    L2_2(L3_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "[fortune] action start"
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.season_id
  L4_2 = L2_2.def
  L4_2 = L4_2.id
  L4_2 = L4_2 - 1
  if L3_2 == L4_2 then
    L3_2 = A0_2.league
    A0_2.prev_league = L3_2
  end
  L3_2 = L2_2.start_at
  A0_2.started_at = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_league
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.league = L3_2
  L3_2 = L2_2.def
  L3_2 = L3_2.id
  A0_2.season_id = L3_2
  L3_2 = A1_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.remove_key
  L5_2 = "fortune_offers"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.fortune
  L4_2 = L3_2
  L3_2 = L3_2.add_coins
  L5_2 = L1_1.fortune_settings
  L5_2 = L5_2.add_coins_start
  L6_2 = A1_2.exec_time
  L3_2(L4_2, L5_2, L6_2)
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.id
    L4_2 = A0_2.season_id
    L3_2 = L3_2 == L4_2
  end
  return L3_2
end

L3_1.is_started = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = L1_1.fortune_leagues
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.level_from
    if A1_2 >= L7_2 then
      L7_2 = L6_2.level_to
      if L7_2 then
        L7_2 = L6_2.level_to
        if not (A1_2 <= L7_2) then
          goto lbl_20
        end
      end
      L7_2 = L6_2.id
      return L7_2
    end
    ::lbl_20::
  end
  L2_2 = nil
  return L2_2
end

L3_1.get_league = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L1_1.fortune_action
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.fortune_action
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.from
    if A0_2 >= L7_2 then
      L1_2 = L6_2.id
      break
    end
  end
  return L1_2
end

L3_1.get_last_season_id = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.prev_league
  return L1_2
end

L3_1.get_prev_league = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.fortune
  L3_2 = L2_2
  L2_2 = L2_2.process_login
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.process_login = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A0_2.root
    L4_2 = L4_2.fortune
    L5_2 = L4_2
    L4_2 = L4_2.add_coins
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.add_coins = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.get_info
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.def
    L4_2 = L4_2.season_def
    L4_2 = L4_2.type
    L4_2 = L4_2 == A1_2
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L3_1.is_active_for_type = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.league
  L1_2 = L1_2(L2_2)
  if not (L1_2 < 1) then
    L2_2 = L1_1.fortune_leagues
    L2_2 = L2_2.by_id_sorted
    L2_2 = #L2_2
    if not (L1_2 > L2_2) then
      goto lbl_14
    end
  end
  L2_2 = L1_1.fortune_leagues
  L2_2 = L2_2.by_id_sorted
  L1_2 = #L2_2
  ::lbl_14::
  return L1_2
end

L3_1.get_my_league = L4_1
return L3_1
