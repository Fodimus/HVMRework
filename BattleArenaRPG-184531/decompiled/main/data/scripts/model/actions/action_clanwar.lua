local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.actions.base"
L3_1 = L3_1(L4_1)
L4_1 = L2_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "clanwar"

function L5_1(A0_2)
  local L1_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L1_2 = L1_2.clanwar
  return L1_2
end

L4_1.get_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L4_2 = A0_2
  L3_2 = A0_2.get_season_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_active_state
    L6_2 = L3_2
    L7_2 = A1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2.phase = L6_2
    L3_2.next_state = L5_2
    L3_2.state = L4_2
  else
    L4_2 = L3_2.start_at
    if L4_2 then
      L4_2 = L3_2.def
      L4_2 = L4_2.announcement
      if L4_2 then
        L4_2 = L3_2.start_at
        if A1_2 < L4_2 then
          L4_2 = L3_2.start_at
          L5_2 = L3_2.def
          L5_2 = L5_2.announcement
          L4_2 = L4_2 - L5_2
          if A1_2 > L4_2 then
            L4_2 = L1_1.clanwar_state
            L4_2 = L4_2.anonce
            L3_2.state = L4_2
            L4_2 = L3_2.start_at
            L3_2.next_state = L4_2
        end
      end
    end
    else
      L4_2 = L3_2.completed_view_time
      if L4_2 then
        L4_2 = L1_1.clanwar_state
        L4_2 = L4_2.finished
        L3_2.state = L4_2
        L4_2 = L3_2.completed_view_time
        L3_2.next_state = L4_2
      else
        L4_2 = L3_2.need_start
        if not L4_2 then
          L4_2 = L3_2.need_complete
          if not L4_2 then
            goto lbl_77
          end
        end
        L4_2 = L1_1.clanwar_state
        L4_2 = L4_2.wait
        L3_2.state = L4_2
        goto lbl_80
        ::lbl_77::
        L4_2 = L1_1.clanwar_state
        L4_2 = L4_2.disabled
        L3_2.state = L4_2
      end
    end
  end
  ::lbl_80::
  return L3_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.season_id
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = A1_2
  L7_2 = A0_2.name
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
    L5_2 = L0_1.clanwar_seasons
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
    L8_2 = L0_1.clanwar_settings
    L8_2 = L8_2.state_results_length
    L7_2 = L7_2 + L8_2
  end
  L6_2.completed_view_time = L7_2
  L6_2.last_finished_season = L5_2
  return L6_2
end

L4_1.get_season_info = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.clanwar_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.clanwar_seasons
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

L4_1.get_next_start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.clanwar_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.clanwar_seasons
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

L4_1.get_last_finished_season = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  return L3_2
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = A1_2.start_at
  L7_2 = L0_1.clanwar_settings
  L7_2 = L7_2.state_prepare_length
  L7_2 = L6_2 + L7_2
  L8_2 = L0_1.clanwar_settings
  L8_2 = L8_2.group_collect_length
  L8_2 = L7_2 + L8_2
  L9_2 = L0_1.clanwar_settings
  L9_2 = L9_2.battles_count
  L10_2 = L0_1.clanwar_settings
  L10_2 = L10_2.battle_length
  L9_2 = L9_2 * L10_2
  L9_2 = L8_2 + L9_2
  if A2_2 < L7_2 then
    L10_2 = L1_1.clanwar_state
    L3_2 = L10_2.prepare
    L4_2 = L7_2
  elseif A2_2 < L8_2 then
    L10_2 = L1_1.clanwar_state
    L3_2 = L10_2.group_search
    L4_2 = L8_2
  elseif A2_2 < L9_2 then
    L10_2 = L1_1.clanwar_state
    L3_2 = L10_2.battle
    L4_2 = L9_2
    L10_2 = 1
    L11_2 = L0_1.clanwar_settings
    L11_2 = L11_2.battles_count
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L14_2 = L0_1.clanwar_settings
      L14_2 = L14_2.battle_length
      L14_2 = L13_2 * L14_2
      L14_2 = L8_2 + L14_2
      if A2_2 <= L14_2 then
        L4_2 = L14_2
        L5_2 = L13_2
        break
      end
    end
  end
  L10_2 = L3_2
  L11_2 = L4_2
  L12_2 = L5_2
  return L10_2, L11_2, L12_2
end

L4_1.get_active_state = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.exec_time
  L4_2 = A0_2.last_action_at
  if L3_2 < L4_2 then
    L3_2 = A0_2.last_action_at
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = L4_2.need_start
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = A2_2.throw
  L6_2 = "event not need start"
  L5_2(L6_2)
  ::lbl_18::
  L5_2 = A0_2.season_id
  if L5_2 ~= 0 then
    L5_2 = A2_2.throw
    L6_2 = "season already exist"
    L5_2(L6_2)
  end
  A0_2.last_action_at = L3_2
  L5_2 = L4_2.current_season
  L5_2 = L5_2.id
  A0_2.season_id = L5_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.on_event_start
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.clanwar_road
  L6_2 = L5_2
  L5_2 = L5_2.reset
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.clanwar_heroes
  L6_2 = L5_2
  L5_2 = L5_2.clear
  L5_2(L6_2)
  L5_2 = A1_2.ds
  L6_2 = L5_2
  L5_2 = L5_2.remove_key
  L7_2 = "clanwar_offers"
  L5_2(L6_2, L7_2)
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.exec_time
  L4_2 = A0_2.last_action_at
  if L3_2 < L4_2 then
    L3_2 = A0_2.last_action_at
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = L4_2.need_complete
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = A2_2.throw
  L6_2 = "event not need complete"
  L5_2(L6_2)
  ::lbl_18::
  A0_2.last_action_at = L3_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.on_event_complete
  L7_2 = A1_2
  L8_2 = A0_2.season_id
  L9_2 = L3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  A0_2.season_id = 0
end

L4_1.complete = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.current_season
    if L4_2 then
      L4_2 = L3_2.state
      L5_2 = L1_1.clanwar_state
      L5_2 = L5_2.battle
      if L4_2 == L5_2 then
        L4_2 = L3_2.current_season
        L5_2 = pairs
        L6_2 = L4_2.road
        L6_2 = L6_2.list
        L6_2 = L6_2.by_id
        L5_2, L6_2, L7_2 = L5_2(L6_2)
        for L8_2, L9_2 in L5_2, L6_2, L7_2 do
          L10_2 = L9_2.reward_type
          L11_2 = L1_1.reward_type
          L11_2 = L11_2.skin
          if L10_2 == L11_2 then
            L10_2 = L9_2.reward_id
            if L10_2 == A2_2 then
              L10_2 = true
              L11_2 = L3_2.end_at
              return L10_2, L11_2
            end
          end
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L4_1.is_skin_in_action_available = L5_1
return L4_1
