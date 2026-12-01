local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L4_1.day_reset_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = A0_2.day_reset_time
  L5_2 = L5_2()
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2 + 86400
  return L4_2
end

L4_1.get_next_update_time = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  if not A3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.is_available
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = L1_1.exercises
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A2_2]
  L5_2 = L4_2.group
  L6_2 = L2_1.exercises_group
  L6_2 = L6_2.island_items
  if L5_2 == L6_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.actions
    L6_2 = L5_2
    L5_2 = L5_2.get
    L7_2 = "active_hronoportal"
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = L5_2.active
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L5_2 = L4_2.group
  L6_2 = L2_1.exercises_group
  L6_2 = L6_2.island_resources
  if L5_2 == L6_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.actions
    L6_2 = L5_2
    L5_2 = L5_2.get
    L7_2 = "active_trialland"
    L8_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = L5_2.active
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L5_2 = L5_2.stats
  L5_2 = L5_2.tz
  L5_2 = A1_2 + L5_2
  L6_2 = A0_2.day_reset_time
  L6_2 = L6_2()
  L5_2 = L5_2 - L6_2
  L6_2 = L3_1.timestamp_to_time
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.day_of_week
  L8_2 = L4_2.days
  L8_2 = L8_2[L7_2]
  return L8_2
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.is_available
  return L2_2(L3_2)
end

L4_1.is_available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.daily_limit
  L3_2 = L2_1.exercises_group
  L3_2 = L3_2._tostring
  L4_2 = A1_2.group
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2
  L5_2 = "_attempts"
  L4_2 = L4_2 .. L5_2
  L5_2 = L1_1.perks
  L5_2 = L5_2.by_name
  L5_2 = L5_2[L4_2]
  if L5_2 then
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

L4_1.get_chances_limit = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = {}
  L3_2.is_active = false
  L3_2.chances = 0
  L3_2.chances_left = 0
  L3_2.req_level = 99999
  L3_2.is_new = true
  L4_2 = assert
  L5_2 = A2_2
  L4_2(L5_2)
  L4_2 = L1_1.exercises
  L4_2 = L4_2.by_group
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.warning
    L6_2 = "not found exercises for "
    L7_2 = tostring
    L8_2 = L2_1.exercises_group
    L8_2 = L8_2._tostring
    L8_2 = L8_2[A2_2]
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    L3_2.locked = "unavailable"
    return L3_2
  end
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.is_active
    L12_2 = A1_2
    L13_2 = L9_2.id
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L3_2.is_active
    if not L11_2 then
      L11_2 = L10_2
    end
    L3_2.is_active = L11_2
    if L10_2 then
      L12_2 = A0_2
      L11_2 = A0_2.get_chances_limit
      L13_2 = L9_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L3_2.chances
      L12_2 = L12_2 + L11_2
      L3_2.chances = L12_2
      L12_2 = L3_2.chances_left
      L13_2 = L9_2.id
      L13_2 = A0_2[L13_2]
      L14_2 = L13_2
      L13_2 = L13_2.get_day_starts
      L15_2 = A1_2
      L13_2 = L13_2(L14_2, L15_2)
      L13_2 = L11_2 - L13_2
      L12_2 = L12_2 + L13_2
      L3_2.chances_left = L12_2
    end
    L11_2 = L1_1.special_stages
    L11_2 = L11_2.by_id
    L12_2 = L9_2.id
    L11_2 = L11_2[L12_2]
    if not L11_2 then
      L12_2 = log
      L12_2 = L12_2.error
      L13_2 = "not found first stage for "
      L14_2 = tostring
      L15_2 = L9_2.id
      L14_2 = L14_2(L15_2)
      L13_2 = L13_2 .. L14_2
      L12_2(L13_2)
    else
      L12_2 = L11_2.unlock_level
      L13_2 = L3_2.req_level
      if L12_2 < L13_2 then
        L3_2.req_level = L12_2
      end
      L13_2 = L9_2.id
      L13_2 = A0_2[L13_2]
      L13_2 = L13_2.last_start_at
      if L13_2 and L13_2 ~= 0 then
        L3_2.is_new = false
      end
    end
  end
  L5_2 = L3_2.req_level
  L6_2 = A0_2.root
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  if L5_2 > L6_2 then
    L3_2.locked = "level"
  end
  return L3_2
end

L4_1.get_group_info = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = assert
  L4_2 = L1_1.exercises
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A2_2]
  L5_2 = "unknown exercise_id:"
  L6_2 = tostring
  L7_2 = A2_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.limit_type
  if L4_2 ~= nil then
    L4_2 = {}
    L5_2 = pairs
    L6_2 = A1_2.model
    L6_2 = L6_2.heroes
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L1_1.units
      L10_2 = L10_2.by_id
      L11_2 = tonumber
      L12_2 = L8_2
      L11_2 = L11_2(L12_2)
      L10_2 = L10_2[L11_2]
      L11_2 = L3_2.limit_type
      L11_2 = L10_2[L11_2]
      if L11_2 ~= nil then
        L12_2 = L3_2.limit_detail
        if L11_2 == L12_2 then
          L4_2[L8_2] = L9_2
        end
      end
    end
    return L4_2
  else
    L4_2 = A1_2.model
    L4_2 = L4_2.heroes
    return L4_2
  end
end

L4_1.filter_heroes = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2[A2_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_day_starts
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2[A2_2]
  L5_2 = L4_2
  L4_2 = L4_2.get_chances_limit
  L4_2, L5_2 = L4_2(L5_2)
  return L3_2, L4_2, L5_2
end

L4_1.get_day_starts = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2[A2_2]
  L4_2 = L3_2
  L3_2 = L3_2.today_started
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L4_1.today_started = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2[A2_2]
  L4_2 = L3_2
  L3_2 = L3_2.get_exercises_reset_times
  L5_2 = A1_2
  return L3_2(L4_2, L5_2)
end

L4_1.get_exercises_reset_times = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2[A3_2]
  L5_2 = L4_2
  L4_2 = L4_2.reset_exercises
  L6_2 = A1_2
  L7_2 = A2_2
  return L4_2(L5_2, L6_2, L7_2)
end

L4_1.reset_exercises = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset_perk
    L6_2(L7_2)
  end
end

L4_1.reset_perks = L5_1
return L4_1
