local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L8_1 = "model.endless_bank_model"
L7_1 = L7_1(L8_1)
L8_1 = L2_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "military_missions"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 0
  L3_2 = A1_2 + L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L8_1.get_local_time = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_info
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  return L4_2
end

L8_1.is_active = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L0_1.military_seasons
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_active_def_at
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.team
  L5_2 = L5_2.level
  L6_2 = L3_2.level
  if L5_2 < L6_2 then
    L5_2 = {}
    L6_2 = L8_1.name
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
        goto lbl_58
      end
    end
    L6_2 = A0_2
    L5_2 = A0_2.get_last_active_def
    L5_2 = L5_2(L6_2)
    L6_2 = false
    if L5_2 then
      L8_2 = A0_2
      L7_2 = A0_2.has_avail_trophy_reward
      L9_2 = L5_2.start_at
      L9_2 = L9_2 + 1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    end
    L7_2 = {}
    L8_2 = L8_1.name
    L7_2.name = L8_2
    L8_2 = L4_2 or L8_2
    if not L4_2 then
      L8_2 = L3_2
    end
    L7_2.def = L8_2
    L7_2.active = false
    L7_2.need_complete = true
    L7_2.need_collect_rewards = L6_2
    L9_2 = A0_2
    L8_2 = A0_2.get_next_start
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.start_at = L8_2
    return L7_2
  end
  ::lbl_58::
  if L4_2 then
    L5_2 = {}
    L6_2 = L8_1.name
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
    L5_2 = {}
    L6_2 = L8_1.name
    L5_2.name = L6_2
    L5_2.def = L3_2
    L6_2 = L3_2.start_at
    L5_2.start_at = L6_2
    L5_2.active = false
    return L5_2
  end
end

L8_1.get_info = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.military_seasons
  L2_2 = L2_2.by_id_sorted
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L8_2 = L7_2.start_at
    if A1_2 >= L8_2 then
      L8_2 = L7_2.start_at
      L9_2 = L7_2.length
      L8_2 = L8_2 + L9_2
      if A1_2 <= L8_2 then
        return L7_2
      end
    end
  end
end

L8_1.get_active_def_at = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = L0_1.military_seasons
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L0_1.military_seasons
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

L8_1.get_next_start = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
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
  L5_2 = "no need start military_missions"
  L4_2(L5_2)
  ::lbl_13::
  L4_2 = L3_2.def
  L4_2 = L4_2.id
  A0_2.season_id = L4_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.military_quests
  L5_2 = L4_2
  L4_2 = L4_2.on_season_start
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_road
  L4_2(L5_2)
end

L8_1.start = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
  L5_2 = "no need complete military_missions"
  L4_2(L5_2)
  ::lbl_13::
  L5_2 = A0_2
  L4_2 = A0_2.collect_road_rewards
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  A0_2.season_id = 0
  A0_2.endless_chest_taken = 0
end

L8_1.complete = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2
  L4_2 = A0_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.error
    L6_2 = "[military_missions] not active at: "
    L7_2 = A3_2
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_next_donate_id
  L7_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2.args
  L6_2 = L6_2.product_id
  if L5_2 ~= L6_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[military_missions] wrong product_id, actual "
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.clanwar
  L7_2 = L0_1.military_settings
  L7_2 = L7_2.pass_add_attacks
  L8_2 = A2_2.args
  L8_2 = L8_2.product_id
  L9_2 = L0_1.military_settings
  L9_2 = L9_2.advanced_pass_donate_id
  if L8_2 == L9_2 then
    L8_2 = L0_1.military_settings
    L7_2 = L8_2.advanced_pass_add_attacks
  end
  L9_2 = L6_2
  L8_2 = L6_2.add_max_attack
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

L8_1.do_purchase = L9_1

function L9_1(A0_2)
  local L1_2
  A0_2.scores = 0
  A0_2.trophy_rewards = 0
end

L8_1.reset_road = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = A0_2.scores
  return L1_2
end

L8_1.get_current_progress = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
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

L8_1.get_trophy_next_reward = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.get_trophy_rewards = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_trophy_rewards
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

L8_1.get_trophy_reward = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.is_trophy_reward_taken = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.trophy_rewards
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

L8_1.has_trophy_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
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

L8_1.has_avail_trophy_reward = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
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
  L4_2 = A0_2.get_trophy_rewards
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
      L8_2 = A0_2
      L7_2 = A0_2.get_current_progress
      L7_2 = L7_2(L8_2)
      L8_2 = L5_2.progress_target
      if L7_2 >= L8_2 then
        L8_2 = A0_2
        L7_2 = A0_2.has_pass
        L9_2 = A2_2
        L10_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L8_2 = L7_2
        L9_2 = "need pass"
        return L8_2, L9_2
      else
        L7_2 = false
        L8_2 = "low progress"
        return L7_2, L8_2
      end
    else
      L8_2 = A0_2
      L7_2 = A0_2.get_current_progress
      L7_2 = L7_2(L8_2)
      L8_2 = L5_2.progress_target
      L7_2 = L7_2 >= L8_2
      return L7_2
    end
  end
  L5_2 = false
  L6_2 = "no road"
  return L5_2, L6_2
end

L8_1.is_trophy_reward_available = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.trophy_rewards
  if L2_2 == 0 then
    A0_2.trophy_rewards = A1_2
  else
    L2_2 = tostring
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.trophy_rewards
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = L2_2
      L8_2 = ";"
      L9_2 = L6_2
      L2_2 = L7_2 .. L8_2 .. L9_2
    end
    A0_2.trophy_rewards = L2_2
  end
end

L8_1.set_trophy_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.scores
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 + L3_2
  A0_2.scores = L2_2
end

L8_1.add_scores = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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

L8_1.take_trophy_reward = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A3_2.reward_type
  L5_2 = L3_1.extra_reward_type
  L5_2 = L5_2.none
  if L4_2 == L5_2 then
    L4_2 = A3_2.reward_tag
    if L4_2 == "glory" then
      L5_2 = A0_2
      L4_2 = A0_2.add_scores
      L6_2 = A3_2.reward_amount
      if not L6_2 then
        L6_2 = 0
      end
      L4_2(L5_2, L6_2)
      L4_2 = A3_2.reward_amount
      A2_2.military_road_progress = L4_2
  end
  else
    L4_2 = A3_2.reward_type
    L5_2 = L3_1.extra_reward_type
    L5_2 = L5_2.legend_soul_stone_rnd
    if L4_2 == L5_2 then
      L4_2 = A3_2.reward_variants
      if not L4_2 then
        L4_2 = 1
      end
      L5_2 = {}
      L5_2.variants = L4_2
      L6_2 = A3_2.reward_amount
      L6_2 = L6_2 / L4_2
      L5_2.amount = L6_2
      L6_2 = L5_1.drop_legend_soul_stone_rnd
      L7_2 = A1_2
      L8_2 = L5_2
      L9_2 = A2_2.chests_rewards
      L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A2_2.chests
      L10_2 = {}
      L10_2.type = "legend"
      L10_2.level = L7_2
      L10_2.mechanics = "titans_road"
      L10_2.rewards = L6_2
      L8_2(L9_2, L10_2)
    else
      L4_2 = A3_2.reward_type
      L5_2 = L3_1.extra_reward_type
      L5_2 = L5_2.soul_stone_rnd
      if L4_2 == L5_2 then
        L4_2 = A3_2.reward_variants
        if not L4_2 then
          L4_2 = 1
        end
        L5_2 = {}
        L5_2.variants = L4_2
        L6_2 = A3_2.reward_amount
        L6_2 = L6_2 / L4_2
        L5_2.amount = L6_2
        L6_2 = L5_1.drop_soul_stone_rnd
        L7_2 = A1_2
        L8_2 = L5_2
        L9_2 = A2_2.chests_rewards
        L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A2_2.chests
        L10_2 = {}
        L10_2.type = "heroes"
        L10_2.level = L7_2
        L10_2.mechanics = "titans_road"
        L10_2.rewards = L6_2
        L8_2(L9_2, L10_2)
      else
        L4_2 = A3_2.reward_type
        L5_2 = L3_1.extra_reward_type
        L5_2 = L5_2.titan_soul_stone_rnd
        if L4_2 == L5_2 then
          L4_2 = A3_2.reward_variants
          if not L4_2 then
            L4_2 = 1
          end
          L5_2 = {}
          L5_2.variants = L4_2
          L6_2 = A3_2.reward_amount
          L6_2 = L6_2 / L4_2
          L5_2.amount = L6_2
          L6_2 = L5_1.drop_titan_soul_stone_rnd
          L7_2 = A1_2
          L8_2 = L5_2
          L9_2 = A2_2.chests_rewards
          L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = A2_2.chests
          L10_2 = {}
          L10_2.type = "heroes"
          L10_2.level = L7_2
          L10_2.mechanics = "titans_road"
          L10_2.rewards = L6_2
          L8_2(L9_2, L10_2)
        else
          L4_2 = A3_2.reward_type
          L5_2 = L3_1.extra_reward_type
          L5_2 = L5_2.legend_titan_soul_stone_rnd
          if L4_2 == L5_2 then
            L4_2 = A3_2.reward_variants
            if not L4_2 then
              L4_2 = 1
            end
            L5_2 = {}
            L5_2.variants = L4_2
            L6_2 = A3_2.reward_amount
            L6_2 = L6_2 / L4_2
            L5_2.amount = L6_2
            L6_2 = L5_1.drop_legend_titan_soul_stone_rnd
            L7_2 = A1_2
            L8_2 = L5_2
            L9_2 = A2_2.chests_rewards
            L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
            L8_2 = table
            L8_2 = L8_2.insert
            L9_2 = A2_2.chests
            L10_2 = {}
            L10_2.type = "legend"
            L10_2.level = L7_2
            L10_2.mechanics = "titans_road"
            L10_2.rewards = L6_2
            L8_2(L9_2, L10_2)
          else
            L4_2 = A3_2.reward_type
            L5_2 = L3_1.extra_reward_type
            L5_2 = L5_2.rune_rnd
            if L4_2 == L5_2 then
              L5_2 = A0_2
              L4_2 = A0_2.collect_random_runes
              L6_2 = A1_2
              L7_2 = A3_2
              L8_2 = A2_2
              L4_2(L5_2, L6_2, L7_2, L8_2)
            else
              L4_2 = A3_2.reward_type
              L5_2 = L3_1.extra_reward_type
              L5_2 = L5_2.none
              if L4_2 == L5_2 then
                L5_2 = A0_2
                L4_2 = A0_2.take_chest
                L6_2 = A1_2
                L7_2 = A2_2
                L8_2 = A3_2
                L4_2(L5_2, L6_2, L7_2, L8_2)
              else
                L4_2 = A3_2.reward_type
                L5_2 = L3_1.extra_reward_type
                L5_2 = L5_2.pair_chest
                if L4_2 == L5_2 then
                  L4_2 = A1_2.ds
                  L4_2 = L4_2.pair_chests
                  L5_2 = A3_2.reward_id
                  L4_2 = L4_2[L5_2]
                  L6_2 = L4_2
                  L5_2 = L4_2.is_available_to_get_now
                  L7_2 = A1_2.exec_time
                  L5_2, L6_2 = L5_2(L6_2, L7_2)
                  if not L5_2 then
                    L7_2 = A2_2.throw
                    L8_2 = "chest is not available: "
                    L9_2 = L6_2
                    L8_2 = L8_2 .. L9_2
                    L7_2(L8_2)
                  end
                  L8_2 = L4_2
                  L7_2 = L4_2.on_chest_got
                  L9_2 = A1_2.exec_time
                  L11_2 = L4_2
                  L10_2 = L4_2.is_play_along
                  L10_2, L11_2 = L10_2(L11_2)
                  L7_2(L8_2, L9_2, L10_2, L11_2)
                  A2_2.force_checker = "chest_select"
                else
                  L4_2 = table
                  L4_2 = L4_2.insert
                  L5_2 = A2_2.rewards
                  L6_2 = {}
                  L7_2 = A3_2.reward_type
                  L6_2.type = L7_2
                  L7_2 = A3_2.reward_id
                  L6_2.id = L7_2
                  L7_2 = A3_2.reward_amount
                  L6_2.amount = L7_2
                  L7_2 = A3_2.reward_tag
                  L6_2.tag = L7_2
                  L4_2(L5_2, L6_2)
                end
              end
            end
          end
        end
      end
    end
  end
end

L8_1.take_one_trophy_reward = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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
    L13_2.mechanics = "titans_road"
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

L8_1.take_chest = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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

L8_1.collect_random_runes = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.military_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L8_1.get_pass_donate_id = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L0_1.military_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L8_1.get_advanced_pass_donate_id = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.get_next_donate_id = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L5_2 = A0_2
  L4_2 = A0_2.get_pass_donate_id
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

L8_1.has_donate_pass = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.has_advance_donate_pass = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = L0_1.military_settings
  L2_2 = L2_2.advanced_pass_donate_id
  L3_2 = L0_1.military_settings
  L3_2 = L3_2.pass_donate_id
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L8_1.get_donate_list = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = 1
    return L3_2
  else
    L3_2 = L0_1.military_settings
    L3_2 = L3_2.advanced_pass_donate_id
    if L2_2 == L3_2 then
      L3_2 = L0_1.military_settings
      L3_2 = L3_2.advanced_coins_mult
      return L3_2
    else
      L3_2 = L0_1.military_settings
      L3_2 = L3_2.pass_coins_mult
      return L3_2
    end
  end
end

L8_1.get_modifier = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_donate_list
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.root
      L9_2 = L9_2.donate
      L9_2 = L9_2[L8_2]
      L9_2 = L9_2.last_purchased_at
      L10_2 = 0 < L9_2
      if L10_2 then
        return L8_2
      end
    end
  end
  L3_2 = nil
  return L3_2
end

L8_1.get_pass = L9_1

function L9_1(A0_2, A1_2, A2_2)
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
  end
  L10_2 = L9_2
  L11_2 = L8_2
  return L10_2, L11_2
end

L8_1.has_pass = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.military_seasons
  L1_2 = L1_2.by_id
  L2_2 = A0_2.season_id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L8_1.get_last_active_def = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  A2_2.rewards = L3_2
  L3_2 = {}
  A2_2.chests_rewards = L3_2
  L3_2 = {}
  A2_2.chests = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_last_active_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.start_at
  L4_2 = L4_2 + 1
  L6_2 = A0_2
  L5_2 = A0_2.get_trophy_rewards
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = ipairs
    L7_2 = L5_2.by_id_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.reward_tag
      if L11_2 ~= "glory" then
        L12_2 = A0_2
        L11_2 = A0_2.is_trophy_reward_available
        L13_2 = L10_2.id
        L14_2 = L4_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if L11_2 then
          L12_2 = A0_2
          L11_2 = A0_2.take_one_trophy_reward
          L13_2 = A1_2
          L14_2 = A2_2
          L15_2 = L10_2
          L11_2(L12_2, L13_2, L14_2, L15_2)
        end
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A2_2.chests_rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.in_chest = true
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = A2_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A2_2
    L11_2 = A2_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
end

L8_1.collect_road_rewards = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.get_trophy_rewards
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

L8_1.get_endless_bank_progress = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = A0_2.has_donate_pass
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
  L6_2 = L7_1
  L7_2 = L6_2
  L6_2 = L6_2.get_chest_price
  L8_2 = A3_2
  L9_2 = A0_2.endless_chest_taken
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L7_1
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
      L10_2 = L0_1.military_settings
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

L8_1.take_endless_bank_reward = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.has_donate_pass
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_endless_bank_progress
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L0_1.endless_bank_rewards
    L5_2 = L5_2.by_action_name
    L5_2 = L5_2.military_missions
    L6_2 = L7_1
    L7_2 = L6_2
    L6_2 = L6_2.get_chest_price
    L8_2 = L5_2
    L9_2 = A0_2.endless_chest_taken
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = L7_1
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

L8_1.endless_bank_ready = L9_1
return L8_1
