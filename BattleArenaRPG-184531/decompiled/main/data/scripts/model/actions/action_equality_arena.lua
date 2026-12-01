local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.base"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "equality_arena"
L3_1.event_name = "eq_arena"

function L4_1(A0_2)
  local L1_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L1_2 = L1_2.equality_arena
  return L1_2
end

L3_1.get_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.level
  if L3_2 then
    L3_2 = L2_2.level
    if L3_2 ~= 0 then
      L3_2 = A0_2.root
      L3_2 = L3_2.user
      L3_2 = L3_2.team
      L3_2 = L3_2.level
      L4_2 = L2_2.level
      if L3_2 < L4_2 then
        L3_2 = {}
        L4_2 = L2_2.name
        L3_2.name = L4_2
        L3_2.def = L2_2
        L3_2.active = false
        return L3_2
      end
    end
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.get_active_season
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A1_2
  L7_2 = A0_2.event_name
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if 0 < L3_2 and (not L4_2 or L3_2 ~= L4_2) then
    L5_2 = {}
    L6_2 = L2_2.name
    L5_2.name = L6_2
    L5_2.def = L2_2
    L5_2.active = false
    L5_2.need_complete = true
    L7_2 = A0_2
    L6_2 = A0_2.get_next_start
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.start_at = L6_2
    return L5_2
  end
  if L4_2 then
    L5_2 = L0_1.eq_arena_seasons
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = {}
    L7_2 = L2_2.name
    L6_2.name = L7_2
    L6_2.def = L2_2
    L7_2 = L3_2 == L4_2
    L6_2.active = L7_2
    L7_2 = L3_2 == 0
    L6_2.need_start = L7_2
    L6_2.current_season = L5_2
    L7_2 = L5_2.from
    L6_2.start_at = L7_2
    L7_2 = L5_2.to
    L6_2.end_at = L7_2
    return L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_last_finished_season
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L2_2.name
  L6_2.name = L7_2
  L6_2.def = L2_2
  L6_2.active = false
  L8_2 = A0_2
  L7_2 = A0_2.get_next_start
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.start_at = L7_2
  L7_2 = L5_2 or L7_2
  if L5_2 then
    L7_2 = L5_2.to
    L8_2 = L0_1.eq_arena_settings
    L8_2 = L8_2.state_results_length
    L7_2 = L7_2 + L8_2
  end
  L6_2.completed_view_time = L7_2
  L6_2.last_finished_season = L5_2
  return L6_2
end

L3_1.get_info = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.eq_arena_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.eq_arena_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.from
    if A1_2 <= L8_2 then
      L2_2 = L7_2.from
    else
      break
    end
  end
  return L2_2
end

L3_1.get_next_start = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.eq_arena_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.eq_arena_seasons
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.to
    if A1_2 > L8_2 then
      L2_2 = L7_2
      break
    end
  end
  return L2_2
end

L3_1.get_last_finished_season = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L3_1.is_active = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_start
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "event not need start"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = A1_2.ds
  L4_2 = L4_2.equality_arena
  L6_2 = L4_2
  L5_2 = L4_2.get_active_season
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A2_2.throw
    L7_2 = "season already exist"
    L6_2(L7_2)
  end
  L7_2 = L4_2
  L6_2 = L4_2.on_event_start
  L8_2 = L3_2.current_season
  L8_2 = L8_2.id
  L9_2 = A1_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.equality_arena_map
  L7_2 = L6_2
  L6_2 = L6_2.clear
  L6_2(L7_2)
  L6_2 = A1_2.ds
  L6_2 = L6_2.equality_arena_road
  L7_2 = L6_2
  L6_2 = L6_2.reset
  L6_2(L7_2)
end

L3_1.start = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = L3_2.need_complete
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = A2_2.throw
  L5_2 = "event not need complete"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = A1_2.ds
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.on_event_complete
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L3_1.complete = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A4_2.ds
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_season_heroes
  L7_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.is_element_in_table
  L7_2 = L5_2
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "action wrong stone id"
    L6_2(L7_2)
  end
  A0_2.pack_hero_id = A1_2
  L6_2 = true
  return L6_2
end

L3_1.set_pack = L4_1
return L3_1
