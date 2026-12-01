local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.actions.base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.common"
L3_1 = L3_1(L4_1)
L4_1 = L3_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L4_1.name = "depths_chaos"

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

function L5_1(A0_2)
  local L1_2
  L1_2 = L0_1.actions
  L1_2 = L1_2.by_name
  L1_2 = L1_2.depths_chaos
  return L1_2
end

L4_1.get_def = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.level
  if L2_2 then
    L2_2 = L1_2.level
    L2_2 = L2_2 ~= 0
  end
  L3_2 = not L2_2
  return L3_2
end

L4_1.check_level = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_level
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = {}
    L4_2 = L2_2.name
    L3_2.name = L4_2
    L3_2.def = L2_2
    L3_2.active = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.depths_chaos
  L5_2 = L3_2
  L4_2 = L3_2.get_active_season
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L0_1
  L6_2 = L5_2
  L5_2 = L5_2.get_event_season
  L7_2 = A1_2
  L8_2 = A0_2.name
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if 0 < L4_2 and (not L5_2 or L4_2 ~= L5_2) then
    L7_2 = L3_2
    L6_2 = L3_2.get_last_active_def
    L6_2 = L6_2(L7_2)
    L7_2 = false
    if L6_2 then
      L8_2 = L6_2.from
      L8_2 = L8_2 + 1
      L9_2 = ipairs
      L10_2 = {}
      L11_2 = L3_2
      L12_2 = A0_2.root
      L12_2 = L12_2.depths_chaos_quests_trophy_road
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L15_2 = L13_2
        L14_2 = L13_2.get_trophy_rewards
        L14_2 = L14_2(L15_2)
        L15_2 = ipairs
        if L14_2 then
          L16_2 = L14_2.by_id_sorted
          if L16_2 then
            goto lbl_55
          end
        end
        L16_2 = {}
        ::lbl_55::
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L21_2 = L13_2
          L20_2 = L13_2.is_trophy_reward_available
          L22_2 = L19_2.id
          L23_2 = L8_2
          L20_2 = L20_2(L21_2, L22_2, L23_2)
          if L20_2 then
            L21_2 = L13_2
            L20_2 = L13_2.is_trophy_available_after_end
            L22_2 = L19_2.id
            L20_2 = L20_2(L21_2, L22_2)
            if L20_2 then
              L7_2 = true
              break
            end
          end
        end
      end
      if not L7_2 then
        L10_2 = L3_2
        L9_2 = L3_2.endless_bank_ready
        L11_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2)
        L7_2 = L9_2 or L7_2
        if not L9_2 then
          L9_2 = A0_2.root
          L9_2 = L9_2.depths_chaos_event
          L10_2 = L9_2
          L9_2 = L9_2.get_unclaimed_road_rewards
          L9_2 = L9_2(L10_2)
          L9_2 = #L9_2
          L7_2 = 0 < L9_2
        end
      end
    end
    L8_2 = {}
    L9_2 = L2_2.name
    L8_2.name = L9_2
    L8_2.def = L2_2
    L8_2.active = false
    L8_2.need_complete = true
    L8_2.need_collect_rewards = L7_2
    L10_2 = A0_2
    L9_2 = A0_2.get_next_start
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.start_at = L9_2
    return L8_2
  end
  if L5_2 then
    L6_2 = L0_1.depths_chaos_seasons
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L7_2 = {}
    L8_2 = L2_2.name
    L7_2.name = L8_2
    L7_2.def = L2_2
    L8_2 = L4_2 == L5_2
    L7_2.active = L8_2
    L8_2 = L4_2 == 0
    L7_2.need_start = L8_2
    L7_2.current_season = L6_2
    L8_2 = L6_2.from
    L7_2.start_at = L8_2
    L8_2 = L6_2.to
    L7_2.end_at = L8_2
    return L7_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_last_finished_season
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L2_2.name
  L7_2.name = L8_2
  L7_2.def = L2_2
  L7_2.active = false
  L9_2 = A0_2
  L8_2 = A0_2.get_next_start
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.start_at = L8_2
  L8_2 = L6_2 or L8_2
  if L6_2 then
    L8_2 = L6_2.to
    L9_2 = L0_1.depths_chaos_settings
    L9_2 = L9_2.state_results_length
    L8_2 = L8_2 + L9_2
  end
  L7_2.completed_view_time = L8_2
  L7_2.last_finished_season = L6_2
  return L7_2
end

L4_1.get_info = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 and A3_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.depths_chaos_event
    L6_2 = L5_2
    L5_2 = L5_2.get_def
    L7_2 = L4_2.current_season
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2 or L6_2
    if L5_2 then
      L6_2 = L5_2.top_rewards
      L6_2 = L6_2.leagues
      L6_2 = L6_2.by_league
      L6_2 = L6_2[A3_2]
    end
    if L6_2 then
      L7_2 = L6_2.places
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L6_2.places
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = ipairs
          L13_2 = L11_2.rewards
          if not L13_2 then
            L13_2 = {}
          end
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            L17_2 = L16_2.type
            L18_2 = L1_1.reward_type
            L18_2 = L18_2.skin
            if L17_2 == L18_2 then
              L17_2 = L16_2.id
              if L17_2 == A2_2 then
                L17_2 = "top"
                L18_2 = L4_2.end_at
                return L17_2, L18_2
              end
            end
          end
        end
      end
    end
  end
  L5_2 = false
  return L5_2
end

L4_1.is_skin_in_action_available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = L0_1.depths_chaos_seasons
  L4_2 = L4_2.by_id_sorted
  L4_2 = #L4_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L0_1.depths_chaos_seasons
    L8_2 = L8_2.by_id_sorted
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.from
    if A1_2 <= L9_2 then
      L2_2 = L8_2.from
      L3_2 = L8_2
    else
      break
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.get_next_start = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.depths_chaos_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.depths_chaos_seasons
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

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = "no need start depths_chaos"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = A1_2.ds
  L4_2 = L4_2.depths_chaos
  L6_2 = L4_2
  L5_2 = L4_2.on_event_start
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = L3_2.current_season
  L9_2 = L9_2.id
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = tonumber
  L4_2 = A0_2.season_id
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.depths_chaos_seasons
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2
  L6_2 = L3_2 or L6_2
  if not L4_2 or not L3_2 then
    L6_2 = nil
  end
  return L5_2, L6_2
end

L4_1.get_season_def = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A4_2.ds
  L5_2 = L5_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.get_season_units
  L7_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.is_element_in_table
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

L4_1.set_pack = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.complete
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.complete = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.process_login
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.process_login = L5_1
return L4_1
