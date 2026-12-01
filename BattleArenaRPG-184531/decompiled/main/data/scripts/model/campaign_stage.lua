local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.context"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1()
  local L0_2, L1_2
  L0_2 = L1_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L3_1.day_reset_time = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.stars
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 1
  L4_2 = A0_2.def
  L4_2 = L4_2.required_stars
  if not L4_2 then
    L4_2 = 0
  end
  L2_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L3_1.is_completed = L4_1

function L4_1(A0_2)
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
    L2_2 = L1_1.stages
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

L3_1.is_unlocked = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.def
  L1_2 = L1_2.chapter
  if L1_2 then
    L2_2 = assert
    L3_2 = L1_2.levels
    L3_2 = L3_2.by_level
    L4_2 = A0_2.def
    L4_2 = L4_2.level
    L3_2 = L3_2[L4_2]
    L4_2 = "unknown level "
    L5_2 = tostring
    L6_2 = A0_2.def
    L6_2 = L6_2.level
    L5_2 = L5_2(L6_2)
    L6_2 = " for stage "
    L7_2 = tostring
    L8_2 = A0_2.def
    L8_2 = L8_2.id
    L7_2 = L7_2(L8_2)
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2.unlock_level
    L4_2 = A0_2.root
    L4_2 = L4_2.user
    L4_2 = L4_2.team
    L4_2 = L4_2.level
    if L3_2 > L4_2 then
      L3_2 = false
      L4_2 = L2_2.unlock_level
      return L3_2, L4_2
    end
  end
  L2_2 = true
  L3_2 = nil
  return L2_2, L3_2
end

L3_1.is_available = L4_1

function L4_1(A0_2, A1_2)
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
  L4_2 = A0_2.last_start_at
  if L3_2 > L4_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.starts
  return L4_2
end

L3_1.get_day_starts = L4_1

function L4_1(A0_2, A1_2)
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
  L4_2 = A0_2.last_start_at
  if L3_2 > L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = true
  return L4_2
end

L3_1.today_started = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.max_day_starts
  if L3_2 then
    L3_2 = A0_2.def
    L3_2 = L3_2.max_day_starts
    if 0 < L3_2 then
      A0_2.starts = A1_2
      L3_2 = A0_2.last_start_at
      if A2_2 > L3_2 then
        A0_2.last_start_at = A2_2
      end
    end
  end
end

L3_1.set_day_starts = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = assert
  L2_2 = L1_1.battles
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

L3_1.get_money_loot = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.intro
  if L2_2 < 100 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "get_team_exp_reward for tutorial"
    L2_2(L3_2)
    L2_2 = 0
    return L2_2
  end
  L2_2 = A0_2.def
  L2_2 = L2_2.exp_reward
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L3_1.get_team_exp_reward = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.hero_exp_reward
  return L1_2
end

L3_1.get_hero_exp_reward = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.def
  L1_2 = L1_2.energy_cost
  return L1_2
end

L3_1.get_energy_cost = L4_1
return L3_1
