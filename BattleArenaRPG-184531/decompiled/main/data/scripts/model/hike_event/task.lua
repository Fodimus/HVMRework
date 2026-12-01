local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.hero"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.drop_with_arena"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.hero"
L5_1 = L5_1(L6_1)
L6_1 = {}

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.assignments_state
  L3_2 = L3_2.rotten
  if L2_2 ~= L3_2 then
    L3_2 = L1_1.assignments_state
    L3_2 = L3_2.rewarded
    if L2_2 ~= L3_2 then
      goto lbl_14
    end
  end
  L3_2 = true
  do return L3_2 end
  ::lbl_14::
  L3_2 = false
  return L3_2
end

L6_1.need_reset = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_accepted
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.is_rewarded
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_1.assignments_state
      L2_2 = L2_2.rewarded
      return L2_2
    else
      L3_2 = A0_2
      L2_2 = A0_2.is_completed
      L4_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = L1_1.assignments_state
        L2_2 = L2_2.completed
        return L2_2
      else
        L2_2 = L1_1.assignments_state
        L2_2 = L2_2.accepted
        return L2_2
      end
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.is_generated
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.is_rotten
      L4_2 = A1_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = L1_1.assignments_state
        L2_2 = L2_2.rotten
        return L2_2
      else
        L2_2 = L1_1.assignments_state
        L2_2 = L2_2.generated
        return L2_2
      end
    end
  end
  L2_2 = L1_1.assignments_state
  L2_2 = L2_2.none
  return L2_2
end

L6_1.get_state = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.generated_at
  L1_2 = 0 < L1_2
  return L1_2
end

L6_1.is_generated = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.finish_at
  L1_2 = 0 < L1_2
  return L1_2
end

L6_1.is_accepted = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.rewarded
  L1_2 = 0 < L1_2
  return L1_2
end

L6_1.is_rewarded = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.finish_at
  L2_2 = A1_2 > L2_2
  return L2_2
end

L6_1.is_completed = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.expires_at
  L2_2 = A1_2 >= L2_2
  return L2_2
end

L6_1.is_rotten = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_donate
  L1_2 = L1_2 == 1
  return L1_2
end

L6_1.is_donate_type = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A0_2
  L6_2 = A0_2.clear
  L6_2(L7_2)
  L6_2 = A1_2.exec_time
  A0_2.finish_at = 0
  A0_2.generated_at = L6_2
  A0_2.seed = A5_2
  L7_2 = L0_1.hikes_task_complexity
  L7_2 = L7_2.by_id
  L7_2 = L7_2[A3_2]
  L8_2 = L7_2.life_time
  L8_2 = L6_2 + L8_2
  A0_2.expires_at = L8_2
  if A2_2 then
    A0_2.is_donate = 1
  end
  A0_2.complexity = A3_2
  L8_2 = L7_2.reward_variants
  L9_2 = L4_1
  L10_2 = A5_2
  L9_2 = L9_2(L10_2)
  L11_2 = L9_2
  L10_2 = L9_2.random
  L12_2 = 1
  L13_2 = L8_2.by_id_sorted
  L13_2 = #L13_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  A0_2.reward = L10_2
  L12_2 = A0_2
  L11_2 = A0_2.generate_power
  L13_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2)
  A0_2.power = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.generate_tag
  L13_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2)
  A0_2.tag = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.find_place
  L13_2 = A4_2
  L14_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  A0_2.place = L11_2
  L11_2 = A0_2.place
  A4_2[L11_2] = true
end

L6_1.generate = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.parent
  L4_2 = L3_2
  L3_2 = L3_2.get_last_action
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.exec_time
  if L3_2 > L4_2 then
    A1_2.exec_time = L3_2
  end
  L4_2 = L0_1.hikes_task_complexity
  L4_2 = L4_2.by_id
  L5_2 = A0_2.complexity
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.root
  L5_2 = L5_2.actions
  L5_2 = L5_2.hike_event
  L6_2 = L5_2
  L5_2 = L5_2.has_advance_donate_pass
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.time
  if L5_2 then
    L6_2 = L6_2 / 2
  end
  L7_2 = A1_2.exec_time
  A0_2.started_at = L7_2
  L7_2 = A1_2.exec_time
  L7_2 = L7_2 + L6_2
  A0_2.finish_at = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.set_defenders
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_current_league
  L9_2 = A1_2.exec_time
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L0_1.pvp_arena_leagues
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L7_2]
  if L9_2 then
    L10_2 = L9_2.chest_level
    L8_2 = L10_2 or L8_2
    if not L10_2 then
    end
  end
  A0_2.league = L8_2
end

L6_1.accepte = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = next
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = #A1_2
    if L2_2 == 1 then
      L2_2 = A1_2[1]
      A0_2.defenders = L2_2
    else
      L2_2 = table
      L2_2 = L2_2.concat
      L3_2 = A1_2
      L4_2 = ";"
      L2_2 = L2_2(L3_2, L4_2)
      A0_2.defenders = L2_2
    end
  else
    A0_2.defenders = 0
  end
end

L6_1.set_defenders = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
end

L6_1.reset = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L0_1.hike_event_settings
  L3_2 = "power_complexity_"
  L4_2 = A0_2.complexity
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L3_2 = L0_1.hike_event_settings
  L3_2 = L3_2.assignments_power_rnd
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = L2_2 - L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = L2_2 + L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.random
  L8_2 = L4_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L2_2 = L6_2
  return L2_2
end

L6_1.generate_power = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.parent
  L3_2 = L2_2
  L2_2 = L2_2.get_task_tags
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.valid_battle_tags
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2[L7_2]
    if L9_2 then
      L9_2 = L2_2[L7_2]
      if L9_2 < 2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = L7_2
        L9_2(L10_2, L11_2)
      end
    else
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.random
  L6_2 = 1
  L7_2 = #L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2[L4_2]
  return L5_2
end

L6_1.generate_tag = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L4_2 = 1
  L5_2 = L0_1.hike_event_settings
  L5_2 = L5_2.assignments_max_place
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A1_2[L7_2]
    if not L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L3_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L5_2 = A2_2
  L4_2 = A2_2.random
  L6_2 = 1
  L7_2 = #L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2[L4_2]
  return L5_2
end

L6_1.find_place = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.key
  L1_2.task_id = L2_2
  L2_2 = A0_2.place
  L1_2.place = L2_2
  L2_2 = A0_2.complexity
  L1_2.complexity = L2_2
  L2_2 = A0_2.power
  L1_2.power = L2_2
  L2_2 = A0_2.tag
  L1_2.tag = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.dump_reward
  L2_2 = L2_2(L3_2)
  L1_2.reward = L2_2
  L2_2 = A0_2.finish_at
  L1_2.finish_at = L2_2
  L2_2 = A0_2.expires_at
  L1_2.expires_at = L2_2
  L2_2 = A0_2.generated_at
  L1_2.generated_at = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.dump_defenders
  L2_2 = L2_2(L3_2)
  L1_2.defenders = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.is_donate_type
  L2_2 = L2_2(L3_2)
  L1_2.is_donate = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_start_time
  L2_2 = L2_2(L3_2)
  L1_2.start_at = L2_2
  return L1_2
end

L6_1.dump = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.hikes_task_complexity
  L1_2 = L1_2.by_id
  L2_2 = A0_2.complexity
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.reward_variants
  L2_2 = A0_2.reward
  L2_2 = L1_2[L2_2]
  if not L2_2 then
    L2_2 = {}
  end
  return L2_2
end

L6_1.dump_reward = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.defenders
  L2_2 = type
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 == "number" then
    if L1_2 == 0 then
      L2_2 = {}
      return L2_2
    else
      L2_2 = {}
      L3_2 = L1_2
      L2_2[1] = L3_2
      return L2_2
    end
  end
  L2_2 = {}
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = L1_2
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
  end
  return L2_2
end

L6_1.get_defenders = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_defenders
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.root
  L3_2 = L3_2.heroes
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L3_2[L8_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L11_2, L12_2 = L11_2(L12_2)
    L9_2(L10_2, L11_2, L12_2)
  end
  return L2_2
end

L6_1.dump_defenders = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A2_2.exec_time
  L5_2 = A0_2
  L4_2 = A0_2.get_state
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.assignments_state
  L5_2 = L5_2.generated
  if L4_2 ~= L5_2 then
    L5_2 = false
    L6_2 = "state"
    return L5_2, L6_2
  end
  L5_2 = #A1_2
  L6_2 = L0_1.hike_event_settings
  L6_2 = L6_2.task_heroes_count
  if L5_2 < L6_2 then
    L5_2 = false
    L6_2 = "heroes_count"
    return L5_2, L6_2
  end
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.selected_at = L3_2
    L11_2 = A0_2
    L10_2 = A0_2.check_hero_power
    L12_2 = L9_2
    L13_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if not L10_2 then
      L10_2 = false
      L11_2 = "power"
      return L10_2, L11_2
    end
  end
  L5_2 = true
  return L5_2
end

L6_1.check_requests = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L2_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.get_ideal
  L5_2 = A1_2.id
  L6_2 = A2_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.team
  L6_2 = L6_2.level
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.gs
  if L6_2 then
    L6_2 = L5_2.gs
    if 0 < L6_2 then
      L6_2 = L3_2.gs
      if not L6_2 then
        L6_2 = 0
      end
      L6_2 = 100 * L6_2
      L7_2 = L5_2.gs
      L6_2 = L6_2 / L7_2
      L7_2 = tonumber
      L8_2 = A0_2.power
      L7_2 = L7_2(L8_2)
      if L6_2 < L7_2 then
        L7_2 = false
        return L7_2
      end
  end
  else
    L6_2 = false
    return L6_2
  end
  L6_2 = true
  return L6_2
end

L6_1.check_hero_power = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.check_hero_tag
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    if not L8_2 then
      L8_2 = false
      L9_2 = "tag"
      return L8_2, L9_2
    end
  end
  L3_2 = true
  return L3_2
end

L6_1.check_heroes_tag = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L2_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.valid_battle_tags
  L4_2 = A0_2.tag
  L3_2 = L3_2[L4_2]
  L4_2 = ipairs
  L5_2 = L2_2.def
  L5_2 = L5_2.tags
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 == L3_2 then
      L9_2 = true
      return L9_2
    end
  end
  L4_2 = false
  return L4_2
end

L6_1.check_hero_tag = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.assignments_state
  L3_2 = L3_2.accepted
  if L2_2 == L3_2 then
    L3_2 = A0_2.finish_at
    return L3_2
  else
    L3_2 = L1_1.assignments_state
    L3_2 = L3_2.generated
    if L2_2 == L3_2 then
      L3_2 = A0_2.expires_at
      return L3_2
    end
  end
  L3_2 = nil
  return L3_2
end

L6_1.get_update_state_time = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.dump_reward
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_start_time
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L6_2 = L6_2.actions
  L6_2 = L6_2.hike_event
  L8_2 = L6_2
  L7_2 = L6_2.has_pass
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_1
  L9_2 = A0_2.seed
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L9_2.rand = L8_2
  L9_2.at = A2_2
  L10_2 = A0_2.league
  if 0 < L10_2 then
    L10_2 = A0_2.league
    if L10_2 then
      goto lbl_25
    end
  end
  L10_2 = 1
  ::lbl_25::
  L9_2.level = L10_2
  if L7_2 then
    L10_2 = L0_1.hike_event_settings
    L10_2 = L10_2.pass_mult
    if L10_2 then
      goto lbl_33
    end
  end
  L10_2 = 1
  ::lbl_33::
  L12_2 = A0_2
  L11_2 = A0_2.dump_defenders
  L11_2 = L11_2(L12_2)
  L13_2 = A0_2
  L12_2 = A0_2.check_heroes_tag
  L14_2 = L11_2
  L15_2 = A1_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  if L12_2 then
    L12_2 = L0_1.hike_event_settings
    L12_2 = L12_2.tag_mult
    if L12_2 then
      goto lbl_46
    end
  end
  L12_2 = 0
  ::lbl_46::
  L14_2 = L6_2
  L13_2 = L6_2.has_pass
  L15_2 = L5_2
  L17_2 = L6_2
  L16_2 = L6_2.get_advanced_pass_donate_id
  L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L16_2(L17_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  if L13_2 then
    L13_2 = L0_1.hike_event_settings
    L10_2 = L13_2.advanced_mult
  end
  L13_2 = ipairs
  L14_2 = L4_2.drop_def
  L14_2 = L14_2.drop
  L14_2 = L14_2.by_drop_id_sorted
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.drop_type
    L19_2 = L1_1.drop_type
    L19_2 = L19_2.festive_item
    if L18_2 == L19_2 then
      L18_2 = L3_1
      L19_2 = L9_2
      L18_2 = L18_2(L19_2)
      L19_2 = A1_2.ds
      L18_2._ds = L19_2
      L20_2 = L18_2
      L19_2 = L18_2.generate
      L21_2 = L3_2
      L22_2 = L17_2
      L19_2(L20_2, L21_2, L22_2)
    else
      L18_2 = L17_2.drop_type
      L19_2 = L1_1.drop_type
      L19_2 = L19_2.hike_points
      if L18_2 == L19_2 then
        L18_2 = L17_2.count
        L18_2 = L18_2 * L10_2
        L19_2 = math
        L19_2 = L19_2.ceil
        L20_2 = L12_2 / 100
        L20_2 = L18_2 * L20_2
        L20_2 = L18_2 + L20_2
        L19_2 = L19_2(L20_2)
        L18_2 = L19_2
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L3_2
        L21_2 = {}
        L22_2 = L1_1.reward_type
        L22_2 = L22_2.hike_points
        L21_2.type = L22_2
        L21_2.amount = L18_2
        L19_2(L20_2, L21_2)
      end
    end
  end
  return L3_2
end

L6_1.get_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2.parent
  L5_2 = L4_2
  L4_2 = L4_2.get_last_action
  L4_2 = L4_2(L5_2)
  if A1_2 < L4_2 then
    A1_2 = L4_2
  end
  A0_2.rewarded = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.get_rewards
  L7_2 = A3_2
  L8_2 = A3_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2.defenders = 0
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A2_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.reset
  L6_2(L7_2)
  L6_2 = A0_2.parent
  L7_2 = L6_2
  L6_2 = L6_2.need_generate
  L8_2 = A3_2.exec_time
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A0_2.parent
    L7_2 = L6_2
    L6_2 = L6_2.generate_tasks
    L8_2 = A3_2
    L6_2(L7_2, L8_2)
  end
end

L6_1.take_reward = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.finish_at
  L2_2 = L2_2 - A1_2
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = L2_2 ^ 0.75
  L4_2 = 0.2 * L4_2
  L3_2 = L3_2(L4_2)
  if L3_2 < 1 then
    L3_2 = 1
  end
  return L3_2
end

L6_1.calc_speed_price = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = A0_2.started_at
  return L1_2
end

L6_1.get_start_time = L7_1
return L6_1
