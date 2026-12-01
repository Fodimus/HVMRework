local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.campaign_stage"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L4_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_completed
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2.def
  L1_2 = L1_2.required_stage
  if L1_2 and L1_2 ~= 0 then
    L2_2 = L1_1.special_stages
    L2_2 = L2_2.by_id
    L2_2 = L2_2[L1_2]
    if L2_2 then
      goto lbl_20
    end
  end
  L2_2 = true
  do return L2_2 end
  ::lbl_20::
  L2_2 = A0_2.parent
  L2_2 = L2_2[L1_2]
  L3_2 = L2_2
  L2_2 = L2_2.is_completed
  return L2_2(L3_2)
end

L6_1.is_unlocked = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.exercises
  L1_2 = L1_2.by_id
  L2_2 = A0_2.def
  L2_2 = L2_2.exercise_id
  L1_2 = L1_2[L2_2]
  L2_2 = L5_1.exercises_group
  L2_2 = L2_2._tostring
  L3_2 = L1_2.group
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L6_2 = false
    L7_2 = L5_2
    return L6_2, L7_2
  end
  L6_2 = A0_2.def
  L6_2 = L6_2.unlock_level
  L7_2 = A0_2.root
  L7_2 = L7_2.user
  L7_2 = L7_2.team
  L7_2 = L7_2.level
  if L6_2 > L7_2 then
    L6_2 = false
    L7_2 = A0_2.def
    L7_2 = L7_2.unlock_level
    return L6_2, L7_2
  else
    L6_2 = true
    L7_2 = nil
    return L6_2, L7_2
  end
end

L6_1.is_available = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.parent
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = A1_2
  L5_2 = A0_2.def
  L5_2 = L5_2.exercise_id
  return L2_2(L3_2, L4_2, L5_2)
end

L6_1.is_active_today = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.parent
  L3_2 = A0_2.def
  L3_2 = L3_2.exercise_id
  L2_2 = L2_2[L3_2]
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = L6_1.baseclass
  L4_2 = L4_2.get_day_starts
  L5_2 = L2_2
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_chances_limit
  L5_2, L6_2 = L5_2(L6_2)
  return L3_2(L4_2, L5_2, L6_2)
end

L6_1.get_day_starts = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.parent
  L3_2 = A0_2.def
  L3_2 = L3_2.exercise_id
  L2_2 = L2_2[L3_2]
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.today_started
  L4_2 = L2_2
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L6_1.today_started = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.exercises
  L1_2 = L1_2.by_id
  L2_2 = A0_2.def
  L2_2 = L2_2.exercise_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.daily_limit
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L5_1.exercises_group
  L3_2 = L3_2._tostring
  L4_2 = L1_2.group
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L5_2 = "_attempts"
  L4_2 = L4_2 .. L5_2
  L5_2 = log
  L5_2 = L5_2.debug
  L6_2 = "perk:"
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = L1_1.perks
  L5_2 = L5_2.by_name
  L5_2 = L5_2[L4_2]
  if L5_2 then
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "apply"
    L5_2(L6_2)
    L5_2 = A0_2.root
    L5_2 = L5_2.perks
    L5_2 = L5_2[L4_2]
    L6_2 = L5_2
    L5_2 = L5_2.apply
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2 = L5_2
  end
  return L2_2
end

L6_1.get_chances_limit = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.exercises
  L2_2 = L2_2.by_id
  L3_2 = A0_2.def
  L3_2 = L3_2.exercise_id
  L2_2 = L2_2[L3_2]
  L4_2 = A0_2
  L3_2 = A0_2.get_chances_limit
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_day_starts
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2 - L4_2
  return L3_2
end

L6_1.get_lost_chances = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.def
  L4_2 = A0_2.parent
  L5_2 = L3_2.exercise_id
  L4_2 = L4_2[L5_2]
  L4_2.starts = A1_2
  L5_2 = L4_2.last_start_at
  if A2_2 > L5_2 then
    L4_2.last_start_at = A2_2
  end
end

L6_1.set_day_starts = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.def
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_begin_of_local_day
  L6_2 = A0_2.day_reset_time
  L6_2 = L6_2()
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.parent
  L6_2 = L2_2.exercise_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.last_reset_at
  if L4_2 > L5_2 then
    L5_2 = 0
    return L5_2
  end
  L5_2 = A0_2.parent
  L6_2 = L2_2.exercise_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.reset_times
  return L5_2
end

L6_1.get_exercises_reset_times = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.def
  L4_2 = A0_2.parent
  L5_2 = L3_2.exercise_id
  L4_2 = L4_2[L5_2]
  L4_2.reset_times = A1_2
  L4_2 = A0_2.parent
  L5_2 = L3_2.exercise_id
  L4_2 = L4_2[L5_2]
  L4_2.last_reset_at = A2_2
end

L6_1.reset_exercises = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = assert
  L2_2 = L1_1.special_battles
  L2_2 = L2_2.by_id
  L3_2 = A0_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = "unknown stage_id"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2.waves
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.monsters
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.money
      L2_2 = L2_2 + L13_2
    end
  end
  return L2_2
end

L6_1.get_money_loot = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.exercises
  L1_2 = L1_2.by_id
  L2_2 = A0_2.def
  L2_2 = L2_2.exercise_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.daily_limit
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = A0_2.starts
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.starts = L3_2
end

L6_1.reset_perk = L7_1
return L6_1
