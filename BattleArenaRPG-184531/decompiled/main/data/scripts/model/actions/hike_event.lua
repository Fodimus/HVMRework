local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.actions.timetable_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.rune_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.drop"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.endless_bank_model"
L8_1 = L8_1(L9_1)
L9_1 = L2_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "hike_event"
L10_1 = 86400

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L9_1.get_local_time = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  return L4_2
end

L9_1.is_active = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.hike_event
  L2_2 = L2_2.by_id_sorted
  L4_2 = A0_2
  L3_2 = A0_2.get_next_event
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = #L2_2
    L3_2 = L2_2[L3_2]
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_active_def_at
  L6_2 = A1_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = L3_2.level
  if L5_2 < L6_2 then
    L5_2 = {}
    L6_2 = L9_1.name
    L5_2.name = L6_2
    L6_2 = L4_2 or L6_2
    if not L4_2 then
      L6_2 = L3_2
    end
    L5_2.def = L6_2
    L5_2.active = false
    return L5_2
  end
  L5_2 = A0_2.season_id
  if 0 < L5_2 then
    if L4_2 then
      L5_2 = A0_2.season_id
      L6_2 = L4_2.id
      if L5_2 == L6_2 then
        goto lbl_55
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.get_last_active_def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L9_1.name
    L6_2.name = L7_2
    L7_2 = L4_2 or L7_2
    if not L4_2 then
      L7_2 = L3_2
    end
    L6_2.def = L7_2
    L6_2.active = false
    L6_2.need_complete = true
    L8_2 = A0_2
    L7_2 = A0_2.get_next_start
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.start_at = L7_2
    return L6_2
  end
  ::lbl_55::
  if L4_2 then
    L5_2 = {}
    L6_2 = L9_1.name
    L5_2.name = L6_2
    L5_2.def = L4_2
    L6_2 = L4_2.start_at
    L5_2.start_at = L6_2
    L6_2 = L4_2.start_at
    L7_2 = L4_2.length
    L6_2 = L6_2 + L7_2
    L5_2.end_at = L6_2
    L6_2 = A0_2.season_id
    L7_2 = L4_2.id
    L6_2 = L6_2 == L7_2
    L5_2.active = L6_2
    L6_2 = A0_2.season_id
    L7_2 = L4_2.id
    L6_2 = L6_2 ~= L7_2
    L5_2.need_start = L6_2
    return L5_2
  end
  if L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_prev_event
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = {}
    L7_2 = L9_1.name
    L6_2.name = L7_2
    L6_2.def = L3_2
    L6_2.prev_def = L5_2
    L7_2 = L3_2.start_at
    L6_2.start_at = L7_2
    L6_2.active = false
    return L6_2
  end
end

L9_1.get_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.hike_event
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.hike_event
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 <= L8_2 then
      L2_2 = L7_2.start_at
    else
      break
    end
  end
  return L2_2
end

L9_1.get_next_start = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.hike_event
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.hike_event
    L7_2 = L7_2.by_id_sorted
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 <= L8_2 then
      L2_2 = L7_2
    else
      break
    end
  end
  return L2_2
end

L9_1.get_next_event = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L0_1.hike_event
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.end_at
    if A1_2 >= L8_2 then
      L2_2 = L7_2
    else
      break
    end
  end
  return L2_2
end

L9_1.get_prev_event = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L5_2 = "no need start hike_event"
  L4_2(L5_2)
  ::lbl_13::
  L5_2 = A0_2
  L4_2 = A0_2.reset_cache
  L4_2(L5_2)
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.season_id = L4_2
  L4_2 = A1_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.remove_key
  L6_2 = "hike_offers"
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_road
  L4_2(L5_2)
  L4_2 = {}
  A2_2.dnt_show_spent = L4_2
  L4_2 = A2_2.dnt_show_spent
  L4_2.hike_points = true
  L5_2 = A0_2
  L4_2 = A0_2.get_last_active_def
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.set_hike_tickets
  L7_2 = L0_1.hike_event_settings
  L7_2 = L7_2.max_tickets
  L8_2 = L4_2.from
  if not L8_2 then
    L8_2 = A1_2.exec_time
  end
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.hike_assignments
  L6_2 = L5_2
  L5_2 = L5_2.clear_tasks
  L5_2(L6_2)
end

L9_1.start = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2.video_count = 0
  A0_2.last_by_gems = 0
  A0_2.endless_chest_taken = 0
end

L9_1.reset_cache = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "no need complete hike_event"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_compensation
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.set_hike_tickets
  L6_2 = 0
  L7_2 = A1_2.exec_time
  L4_2(L5_2, L6_2, L7_2)
  A0_2.season_id = 0
end

L9_1.complete = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[hike_event] not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return
  end
  L5_2 = A2_2.rewards
  if not L5_2 then
    L5_2 = {}
  end
  A2_2.rewards = L5_2
  L5_2 = L0_1.hike_event_pass
  L5_2 = L5_2.by_donate_id
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

L9_1.do_purchase = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2.scores = 0
  A0_2.rewards = 0
end

L9_1.reset_road = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.scores
  return L1_2
end

L9_1.get_current_progress = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_current_progress
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L2_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.progress_target
      if L3_2 < L9_2 then
        L9_2 = L8_2.progress_target
        L9_2 = L9_2 - L3_2
        return L9_2
      end
    end
  end
  L3_2 = 0
  return L3_2
end

L9_1.get_progress_for_next_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L4_2 = L3_2.progress_target
      return L4_2
    end
  end
  L3_2 = 0
  return L3_2
end

L9_1.get_max_trophy_progress = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.road
    L3_2 = L3_2.list
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L9_1.get_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rewards
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.by_id
    L4_2 = L4_2[A1_2]
    return L4_2
  end
  L4_2 = nil
  return L4_2
end

L9_1.get_trophy_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = {}
    L4_2 = 0
    L3_2[1] = L4_2
    L4_2 = ipairs
    L5_2 = L2_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.is_trophy_reward_available
      L11_2 = L8_2.id
      L12_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L9_2 = L8_2
        L10_2 = L3_2[1]
        return L9_2, L10_2
      else
        L9_2 = L3_2[2]
        if L9_2 then
          L9_2 = L3_2[2]
          L3_2[1] = L9_2
          L3_2[2] = nil
        else
          L9_2 = L3_2[1]
          L10_2 = L8_2.progress_target
          if L9_2 < L10_2 then
            L9_2 = L8_2.progress_target
            L3_2[2] = L9_2
          end
        end
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.get_current_progress
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L6_2 = 0
    L5_2[1] = L6_2
    L3_2 = L5_2
    L5_2 = pairs
    L6_2 = L2_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.progress_target
      if L4_2 < L10_2 then
        L10_2 = L9_2
        L11_2 = L3_2[1]
        return L10_2, L11_2
      else
        L10_2 = L3_2[2]
        if L10_2 then
          L10_2 = L3_2[2]
          L3_2[1] = L10_2
          L3_2[2] = nil
        else
          L10_2 = L3_2[1]
          L11_2 = L9_2.progress_target
          if L10_2 < L11_2 then
            L10_2 = L9_2.progress_target
            L3_2[2] = L10_2
          end
        end
      end
    end
    L5_2 = L2_2.by_id_sorted
    L6_2 = L2_2.by_id_sorted
    L6_2 = #L6_2
    L5_2 = L5_2[L6_2]
    L6_2 = nil
    return L5_2, L6_2
  end
end

L9_1.get_next_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = pairs
    L6_2 = L4_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.progress_target
      if L10_2 == A1_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L3_2
end

L9_1.get_rewards_by_target = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.has_trophy_reward
  L6_2 = A1_2
  return L4_2(L5_2, L6_2)
end

L9_1.is_trophy_reward_taken = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.rewards
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = tostring
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L9_1.has_trophy_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = ipairs
    L4_2 = L2_2.by_id_sorted
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_available
      L10_2 = L7_2.id
      L11_2 = A1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.has_avail_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    L5_2 = "season not active"
    return L4_2, L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_trophy_reward_taken
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = false
      L6_2 = "taken"
      return L5_2, L6_2
    end
    L5_2 = L4_2.by_id
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2.donate_id
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_current_progress
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2.progress_target
      if L6_2 >= L7_2 then
        L7_2 = A0_2
        L6_2 = A0_2.has_pass
        L8_2 = A2_2
        L9_2 = L5_2.donate_id
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L7_2 = L6_2
        L8_2 = "need pass"
        return L7_2, L8_2
      else
        L6_2 = false
        L7_2 = "low progress"
        return L6_2, L7_2
      end
    else
      L7_2 = A0_2
      L6_2 = A0_2.get_current_progress
      L6_2 = L6_2(L7_2)
      L7_2 = L5_2.progress_target
      L6_2 = L6_2 >= L7_2
      return L6_2
    end
  end
  L5_2 = false
  L6_2 = "no road"
  return L5_2, L6_2
end

L9_1.is_trophy_reward_available = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.rewards
  if L2_2 == 0 then
    A0_2.rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    A0_2.rewards = L2_2
  end
end

L9_1.set_trophy_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scores
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 + L3_2
  A0_2.scores = L2_2
end

L9_1.add_scores = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = false
    L6_2 = "season not active"
    return L5_2, L6_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.has_trophy_reward
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = A2_2.throw
    L6_2 = "trophy reward already taken"
    L5_2(L6_2)
  end
  L5_2 = {}
  A2_2.rewards = L5_2
  L5_2 = {}
  A2_2.chests_rewards = L5_2
  L5_2 = {}
  A2_2.chests = L5_2
  L5_2 = L4_2.def
  L5_2 = L5_2.road
  L5_2 = L5_2.list
  if L5_2 then
    L6_2 = L5_2.by_id
    L6_2 = L6_2[A3_2]
    if L6_2 then
      L6_2 = L5_2.by_id
      L6_2 = L6_2[A3_2]
      L8_2 = A0_2
      L7_2 = A0_2.get_current_progress
      L7_2 = L7_2(L8_2)
      L8_2 = L6_2.progress_target
      if L7_2 < L8_2 then
        L8_2 = A2_2.throw
        L9_2 = "not enough progress"
        L8_2(L9_2)
      end
      L9_2 = A0_2
      L8_2 = A0_2.is_trophy_reward_available
      L10_2 = A3_2
      L11_2 = A1_2.exec_time
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      if not L8_2 then
        L8_2 = A2_2.throw
        L9_2 = "trophy rewards is not avail"
        L8_2(L9_2)
      end
      L9_2 = A0_2
      L8_2 = A0_2.take_one_trophy_reward
      L10_2 = A1_2
      L11_2 = A2_2
      L12_2 = L6_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = ipairs
      L9_2 = A2_2.chests_rewards
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = A2_2.rewards
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
      L8_2 = ipairs
      L9_2 = A2_2.rewards
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L14_2 = A2_2
        L13_2 = A2_2.add_item
        L15_2 = A1_2
        L16_2 = L12_2
        L17_2 = {}
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_trophy_reward
  L8_2 = A3_2
  L6_2(L7_2, L8_2)
end

L9_1.take_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A3_2.reward_type
  L6_2 = L3_1.extra_reward_type
  L6_2 = L6_2.legend_soul_stone_rnd
  if L5_2 == L6_2 then
    L5_2 = A3_2.reward_variants
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = {}
    L6_2.variants = L5_2
    L7_2 = A3_2.reward_amount
    L7_2 = L7_2 / L5_2
    L6_2.amount = L7_2
    L7_2 = L5_1.drop_legend_soul_stone_rnd
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A2_2.chests_rewards
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.chests
    L11_2 = {}
    L11_2.type = "legend"
    L11_2.level = L8_2
    L12_2 = A4_2 or L12_2
    if not A4_2 then
      L12_2 = "hike_event"
    end
    L11_2.mechanics = L12_2
    L11_2.rewards = L7_2
    L9_2(L10_2, L11_2)
  else
    L5_2 = A3_2.reward_type
    L6_2 = L3_1.extra_reward_type
    L6_2 = L6_2.soul_stone_rnd
    if L5_2 == L6_2 then
      L5_2 = A3_2.reward_variants
      if not L5_2 then
        L5_2 = 1
      end
      L6_2 = {}
      L6_2.variants = L5_2
      L7_2 = A3_2.reward_amount
      L7_2 = L7_2 / L5_2
      L6_2.amount = L7_2
      L7_2 = L5_1.drop_soul_stone_rnd
      L8_2 = A1_2
      L9_2 = L6_2
      L10_2 = A2_2.chests_rewards
      L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A2_2.chests
      L11_2 = {}
      L11_2.type = "heroes"
      L11_2.level = L8_2
      L12_2 = A4_2 or L12_2
      if not A4_2 then
        L12_2 = "hike_event"
      end
      L11_2.mechanics = L12_2
      L11_2.rewards = L7_2
      L9_2(L10_2, L11_2)
    else
      L5_2 = A3_2.reward_type
      L6_2 = L3_1.extra_reward_type
      L6_2 = L6_2.titan_soul_stone_rnd
      if L5_2 == L6_2 then
        L5_2 = A3_2.reward_variants
        if not L5_2 then
          L5_2 = 1
        end
        L6_2 = {}
        L6_2.variants = L5_2
        L7_2 = A3_2.reward_amount
        L7_2 = L7_2 / L5_2
        L6_2.amount = L7_2
        L7_2 = L5_1.drop_titan_soul_stone_rnd
        L8_2 = A1_2
        L9_2 = L6_2
        L10_2 = A2_2.chests_rewards
        L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A2_2.chests
        L11_2 = {}
        L11_2.type = "heroes"
        L11_2.level = L8_2
        L12_2 = A4_2 or L12_2
        if not A4_2 then
          L12_2 = "hike_event"
        end
        L11_2.mechanics = L12_2
        L11_2.rewards = L7_2
        L9_2(L10_2, L11_2)
      else
        L5_2 = A3_2.reward_type
        L6_2 = L3_1.extra_reward_type
        L6_2 = L6_2.legend_titan_soul_stone_rnd
        if L5_2 == L6_2 then
          L5_2 = A3_2.reward_variants
          if not L5_2 then
            L5_2 = 1
          end
          L6_2 = {}
          L6_2.variants = L5_2
          L7_2 = A3_2.reward_amount
          L7_2 = L7_2 / L5_2
          L6_2.amount = L7_2
          L7_2 = L5_1.drop_legend_titan_soul_stone_rnd
          L8_2 = A1_2
          L9_2 = L6_2
          L10_2 = A2_2.chests_rewards
          L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = A2_2.chests
          L11_2 = {}
          L11_2.type = "legend"
          L11_2.level = L8_2
          L12_2 = A4_2 or L12_2
          if not A4_2 then
            L12_2 = "hike_event"
          end
          L11_2.mechanics = L12_2
          L11_2.rewards = L7_2
          L9_2(L10_2, L11_2)
        else
          L5_2 = A3_2.reward_type
          L6_2 = L3_1.extra_reward_type
          L6_2 = L6_2.rune_rnd
          if L5_2 == L6_2 then
            L6_2 = A0_2
            L5_2 = A0_2.collect_random_runes
            L7_2 = A1_2
            L8_2 = A3_2
            L9_2 = A2_2
            L5_2(L6_2, L7_2, L8_2, L9_2)
          else
            L5_2 = A3_2.reward_type
            L6_2 = L3_1.extra_reward_type
            L6_2 = L6_2.none
            if L5_2 == L6_2 then
              L6_2 = A0_2
              L5_2 = A0_2.take_chest
              L7_2 = A1_2
              L8_2 = A2_2
              L9_2 = A3_2
              L5_2(L6_2, L7_2, L8_2, L9_2)
            else
              L5_2 = A3_2.reward_type
              L6_2 = L3_1.extra_reward_type
              L6_2 = L6_2.common_soul_stone_rnd
              if L5_2 == L6_2 then
                L6_2 = A0_2
                L5_2 = A0_2.take_common_soul_stone
                L7_2 = A1_2
                L8_2 = A2_2
                L9_2 = A3_2
                L5_2(L6_2, L7_2, L8_2, L9_2)
              else
                L5_2 = table
                L5_2 = L5_2.insert
                L6_2 = A2_2.rewards
                L7_2 = {}
                L8_2 = A3_2.reward_type
                L7_2.type = L8_2
                L8_2 = A3_2.reward_id
                L7_2.id = L8_2
                L8_2 = A3_2.reward_amount
                L7_2.amount = L8_2
                L8_2 = A3_2.reward_tag
                L7_2.tag = L8_2
                L5_2(L6_2, L7_2)
              end
            end
          end
        end
      end
    end
  end
end

L9_1.take_one_trophy_reward = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = {}
  L8_2 = A1_2.rand
  L7_2.rand = L8_2
  L8_2 = A1_2.exec_time
  L7_2.at = L8_2
  L8_2 = L7_1
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L11_2 = L8_2
  L10_2 = L8_2.generate_common_soul_stone_rnd
  L12_2 = L9_2
  L13_2 = A3_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = A2_2.chests_rewards
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L10_2 = {}
  L10_2.type = "common_soul_stone"
  L10_2.level = L5_2
  L10_2.rewards = L9_2
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = A2_2.chests
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

L9_1.take_common_soul_stone = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L0_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = 1
  L8_2 = A3_2.reward_amount
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L4_1.generate
    L12_2 = A1_2
    L13_2 = {}
    L14_2 = A3_2.reward_tag
    L13_2.type = L14_2
    L13_2.level = L5_2
    L13_2.mechanics = "hike_event"
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = {}
    L13_2 = A3_2.reward_tag
    L12_2.type = L13_2
    L12_2.level = L5_2
    L12_2.rewards = L11_2
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A2_2.chests
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = ipairs
    L14_2 = L11_2 or L14_2
    if not L11_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A2_2.rewards
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
end

L9_1.take_chest = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = tonumber
  L5_2 = A2_2.reward_tag
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.get_rnd_runes
  L6_2 = A1_2
  L7_2 = L4_2
  L8_2 = A2_2.reward_amount
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A3_2.rewards
    L13_2 = {}
    L14_2 = L3_1.reward_type
    L14_2 = L14_2.rune
    L13_2.type = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.level = 1
    L14_2 = L10_2.amount
    L13_2.amount = L14_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L6_1.register_rnd_runes
  L7_2 = A3_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L9_1.collect_random_runes = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L0_1.hike_event_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L9_1.get_pass_donate_id = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L0_1.hike_event_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L9_1.get_advanced_pass_donate_id = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass_donate_id
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_advanced_pass_donate_id
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.has_pass
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = nil
    return L4_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.has_pass
    L6_2 = A1_2
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      return L3_2
    end
  end
  return L2_2
end

L9_1.get_next_donate_id = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_advanced_pass_donate_id
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.last_purchased_at
  L4_2 = L2_2.active
  if L4_2 then
    L4_2 = L2_2.end_at
    if A1_2 < L4_2 then
      L4_2 = 0 < L3_2
      return L4_2
  end
  else
    L4_2 = false
    return L4_2
  end
end

L9_1.has_advance_donate_pass = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L0_1.hike_event_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L0_1.hike_event_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L9_1.get_donate_list = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 or A2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_donate_list
    L4_2 = L4_2(L5_2)
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2.root
      L10_2 = L10_2.donate
      L10_2 = L10_2[L9_2]
      L10_2 = L10_2.last_purchased_at
      L11_2 = 0 < L10_2
      if L11_2 then
        return L9_2
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L9_1.get_pass = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.donate
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.last_purchased_at
  L5_2 = A0_2.root
  L5_2 = L5_2.donate
  L7_2 = A0_2
  L6_2 = A0_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_purchased_at
  L6_2 = 0 < L4_2
  L7_2 = 0 < L5_2
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = L7_2
  end
  L9_2 = nil
  if A2_2 then
    L11_2 = A0_2
    L10_2 = A0_2.get_advanced_pass_donate_id
    L10_2 = L10_2(L11_2)
    if A2_2 == L10_2 then
      L9_2 = L7_2
    else
      L11_2 = A0_2
      L10_2 = A0_2.get_pass_donate_id
      L10_2 = L10_2(L11_2)
      if A2_2 == L10_2 then
        L9_2 = L8_2
      end
    end
  else
    L9_2 = L8_2
  end
  L10_2 = L9_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L9_1.has_pass = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.hike_event
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L9_1.get_last_active_def = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.video_count
  L3_2 = A0_2
  L2_2 = A0_2.get_def_video_views_count
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L9_1.video_tickets_ready = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = math
  L1_2 = L1_2.min
  L2_2 = A0_2.video_count
  L4_2 = A0_2
  L3_2 = A0_2.get_def_video_views_count
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 - L3_2
  L3_2 = 0
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.video_count = L1_2
end

L9_1.substrate_video_views_count = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.video_count
  L2_2 = L2_2 + A1_2
  A0_2.video_count = L2_2
  L2_2 = A0_2.video_count
  L4_2 = A0_2
  L3_2 = A0_2.get_def_video_views_count
  L3_2 = L3_2(L4_2)
  if L2_2 >= L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.substrate_video_views_count
    L2_2(L3_2)
    L2_2 = true
    return L2_2
  end
end

L9_1.add_video_views_count = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.video_count
  return L1_2
end

L9_1.get_video_views_count = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = L0_1.hike_event_settings
  L1_2 = L1_2.video_ad_count
  return L1_2
end

L9_1.get_def_video_views_count = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_active_def
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_hike_tickets
  L5_2 = L2_2.end_at
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.hike_event_settings
  L4_2 = L4_2.money_compensation
  L4_2 = L3_2 * L4_2
  if 0 < L4_2 then
    L5_2 = {}
    L6_2 = L3_1.mail_type
    L6_2 = L6_2.default
    L5_2.type = L6_2
    L6_2 = "action.hike_event_"
    L7_2 = L2_2.reskin
    L8_2 = ".title"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.title = L6_2
    L6_2 = "action.hike_event_complete."
    L7_2 = L2_2.reskin
    L8_2 = ".text"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2.text = L6_2
    L5_2.accept_action = "get_mail_reward"
    L6_2 = A1_2.exec_time
    L5_2.created_at = L6_2
    L6_2 = A1_2.exec_time
    L7_2 = L0_1.hike_event_settings
    L7_2 = L7_2.compensation_mail_lifetime
    L6_2 = L6_2 + L7_2
    L5_2.remove_at = L6_2
    L6_2 = {}
    L7_2 = {}
    L8_2 = L3_1.reward_type
    L8_2 = L8_2.money
    L7_2.type = L8_2
    L7_2.id = 0
    L7_2.amount = L4_2
    L6_2[1] = L7_2
    L5_2.rewards = L6_2
    L6_2 = {}
    L6_2.is_action = "hike_event"
    L7_2 = L2_2.id
    L6_2.season_id = L7_2
    L5_2.text_params = L6_2
    L6_2 = A1_2.ds
    L6_2 = L6_2.inbox
    L7_2 = L6_2
    L6_2 = L6_2.add_mail
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end

L9_1.get_compensation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.def
    L5_2 = pairs
    L6_2 = L4_2.road
    L6_2 = L6_2.list
    L6_2 = L6_2.by_id
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.reward_type
      L11_2 = L3_1.reward_type
      L11_2 = L11_2.skin
      if L10_2 == L11_2 then
        L10_2 = L9_2.reward_id
        if L10_2 == A2_2 then
          L10_2 = "road"
          return L10_2
        end
      end
    end
  end
  L4_2 = false
  return L4_2
end

L9_1.is_skin_in_action_available = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = {}
    L4_2 = 0
    L3_2[1] = L4_2
    L4_2 = ipairs
    L5_2 = L2_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.is_trophy_reward_available
      L11_2 = L8_2.id
      L12_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L9_2 = L8_2
        L10_2 = L3_2[1]
        return L9_2, L10_2
      else
        L9_2 = L3_2[2]
        if L9_2 then
          L9_2 = L3_2[2]
          L3_2[1] = L9_2
          L3_2[2] = nil
        else
          L9_2 = L3_2[1]
          L10_2 = L8_2.progress_target
          if L9_2 < L10_2 then
            L9_2 = L8_2.progress_target
            L3_2[2] = L9_2
          end
        end
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.get_current_progress
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L6_2 = 0
    L5_2[1] = L6_2
    L3_2 = L5_2
    L5_2 = pairs
    L6_2 = L2_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.progress_target
      if L4_2 < L10_2 then
        L10_2 = L9_2
        L11_2 = L3_2[1]
        return L10_2, L11_2
      else
        L10_2 = L3_2[2]
        if L10_2 then
          L10_2 = L3_2[2]
          L3_2[1] = L10_2
          L3_2[2] = nil
        else
          L10_2 = L3_2[1]
          L11_2 = L9_2.progress_target
          if L10_2 < L11_2 then
            L10_2 = L9_2.progress_target
            L3_2[2] = L10_2
          end
        end
      end
    end
    L5_2 = L2_2.by_id_sorted
    L6_2 = L2_2.by_id_sorted
    L6_2 = #L6_2
    L5_2 = L5_2[L6_2]
    L6_2 = nil
    return L5_2, L6_2
  end
end

L9_1.get_next_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rewards
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.by_id_sorted
    L4_2 = L2_2.by_id_sorted
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.progress_target
    L5_2 = L4_2
    L7_2 = A0_2
    L6_2 = A0_2.get_current_progress
    L6_2, L7_2 = L6_2(L7_2)
    return L5_2, L6_2, L7_2
  end
end

L9_1.get_endless_bank_progress = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A0_2
  L4_2 = A0_2.get_endless_bank_progress
  L6_2 = A1_2.exec_time
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L5_2 <= L4_2 then
    L6_2 = A2_2.throw
    L7_2 = "not enough scores"
    L6_2(L7_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.has_pass
  L8_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.has_advance_donate_pass
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = A2_2.throw
      L7_2 = "does not have pass"
      L6_2(L7_2)
    end
  end
  L6_2 = L8_1
  L7_2 = L6_2
  L6_2 = L6_2.get_chest_price
  L8_2 = A3_2
  L9_2 = A0_2.endless_chest_taken
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L8_1
  L8_2 = L7_2
  L7_2 = L7_2.get_progress_endless_bank
  L9_2 = A3_2
  L10_2 = A0_2.endless_chest_taken
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L5_2 - L4_2
  L8_2 = L8_2 - L7_2
  if L6_2 <= L8_2 then
    L9_2 = A2_2.chests
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.chests = L9_2
    L9_2 = A2_2.rewards
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.rewards = L9_2
    L9_2 = A2_2.chests_rewards
    if not L9_2 then
      L9_2 = {}
    end
    A2_2.chests_rewards = L9_2
    L9_2 = A0_2.endless_chest_taken
    L9_2 = L9_2 + 1
    A0_2.endless_chest_taken = L9_2
    L9_2 = 1
    L11_2 = A0_2
    L10_2 = A0_2.has_advance_donate_pass
    L12_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = L0_1.hike_event_settings
      L9_2 = L10_2.advanced_pass_endless_bank_multiplier
    end
    L10_2 = A3_2.type
    L11_2 = L3_1.extra_reward_type
    L11_2 = L11_2.legend_soul_stone_rnd
    if L10_2 == L11_2 then
      L10_2 = L5_1.drop_legend_soul_stone_rnd
      L11_2 = A1_2
      L12_2 = {}
      L13_2 = A3_2.amount
      L13_2 = L13_2 * L9_2
      L12_2.amount = L13_2
      L13_2 = A2_2.chests_rewards
      L10_2, L11_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = A2_2.chests
      L14_2 = {}
      L14_2.type = "legend"
      L14_2.level = L11_2
      L14_2.mechanics = "endless_bank"
      L14_2.rewards = L10_2
      L12_2(L13_2, L14_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A2_2.rewards
      L12_2 = A3_2
      L10_2(L11_2, L12_2)
    end
    L10_2 = ipairs
    L11_2 = A2_2.chests_rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = A2_2
      L15_2 = A2_2.add_item
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = {}
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
    L10_2 = ipairs
    L11_2 = A2_2.rewards
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L16_2 = A2_2
      L15_2 = A2_2.add_item
      L17_2 = A1_2
      L18_2 = L14_2
      L19_2 = {}
      L15_2(L16_2, L17_2, L18_2, L19_2)
    end
  else
    L9_2 = A2_2.throw
    L10_2 = "action max chest opened"
    L9_2(L10_2)
  end
end

L9_1.take_endless_bank_reward = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.has_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.hike_event
    L6_2 = L8_1
    L7_2 = L6_2
    L6_2 = L6_2.get_chest_price
    L8_2 = L5_2
    L9_2 = A0_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L8_1
    L8_2 = L7_2
    L7_2 = L7_2.get_progress_endless_bank
    L9_2 = L5_2
    L10_2 = A0_2.endless_chest_taken
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2 - L3_2
    L8_2 = L8_2 - L7_2
    if L6_2 <= L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end

L9_1.endless_bank_ready = L11_1
return L9_1
