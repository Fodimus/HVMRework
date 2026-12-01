local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.modifiers"
L3_1 = L3_1(L4_1)
L4_1 = {}

function L5_1()
  local L0_2, L1_2
  L0_2 = L2_1.settings
  L0_2 = L0_2.day_reset
  if not L0_2 then
    L0_2 = 0
  end
  return L0_2
end

L4_1.day_reset_time = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.spaceport_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.opponents
  L1_2 = L1_2.by_opponent_id
  return L1_2
end

L4_1.get_opponents_def = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_chest_level
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_opponents_def
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2[A1_2]
  L5_2 = {}
  L6_2 = L4_2.chest_type_name
  L5_2.type = L6_2
  L5_2.league = L3_2
  L5_2.level = L3_2
  L5_2.mechanics = "spaceport"
  return L5_2
end

L4_1.get_chest = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_chest_level
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.spaceport_levels
  L3_2 = L3_2.by_id
  L4_2 = A0_2.level
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = {}
    L5_2 = L3_2.final_chest_type_name
    L4_2.type = L5_2
    L4_2.league = L2_2
    L4_2.level = L2_2
    L4_2.mechanics = "spaceport"
    return L4_2
  end
end

L4_1.get_final_chest = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.chest_level
  if not L2_2 or L2_2 == 0 then
    L3_2 = A0_2.root
    L3_2 = L3_2.user
    L3_2 = L3_2.pvp_arena
    L4_2 = L3_2
    L3_2 = L3_2.get_current_league_level
    L5_2 = A1_2
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L2_2 = L4_2
  end
  return L2_2
end

L4_1.get_chest_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.is_hero_disabled
  L3_2 = A0_2.def
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = not L1_2
  return L1_2
end

L4_1.is_hero_available = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.model
  L3_2 = L3_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L4_1.is_hero_available
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L1_2[L5_2] = L6_2
    end
  end
  return L1_2
end

L4_1.filterHeroes = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.model
  L2_2 = L2_2.spaceport_heroes
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.is_dead
  L3_2 = L2_2 or L3_2
  L3_2 = L2_2 and L2_2 == 1
  return L3_2
end

L4_1.is_hero_dead = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.model
  L2_2 = L2_2.spaceport_heroes
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.get_hp_percent
  return L2_2(L3_2)
end

L4_1.get_hero_hp = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = A0_2.model
  L3_2 = L3_2.spaceport_stages
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  L5_2 = {}
  L5_2.is_string = true
  L6_2 = {}
  L6_2.uid = L4_2
  L6_2.username = L5_2
  L6_2.avatar = L5_2
  L6_2.team_level = L4_2
  L6_2.avatar = L5_2
  L6_2.squad_name = L5_2
  L6_2.vip_level = L4_2
  L6_2.power = L4_2
  L7_2 = pairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = "opponent_"
    L13_2 = L10_2
    L12_2 = L12_2 .. L13_2
    L12_2 = L3_2[L12_2]
    L13_2 = L11_2.is_string
    if L13_2 and L12_2 == 0 then
      L12_2 = ""
    end
    L2_2[L10_2] = L12_2
  end
  L7_2 = {}
  L2_2.enemies = L7_2
  L7_2 = pairs
  L8_2 = A0_2.model
  L8_2 = L8_2.spaceport_opponent
  L9_2 = L2_2.uid
  L8_2 = L8_2[L9_2]
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_2.enemies
    L14_2 = L11_2
    L13_2 = L11_2.dump
    L13_2 = L13_2(L14_2)
    L12_2[L10_2] = L13_2
  end
  L7_2 = L2_2.username
  L2_2.name = L7_2
  L2_2.is_opponent = true
  return L2_2
end

L4_1.fill_opponent_info = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.max
  L2_2 = A0_2.max_level
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = 1
  return L1_2(L2_2, L3_2)
end

L4_1.get_max_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = math
  L1_2 = L1_2.min
  L3_2 = A0_2
  L2_2 = A0_2.get_max_level
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.spaceport_levels
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  return L1_2(L2_2, L3_2)
end

L4_1.get_max_exist_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.spaceport_levels
  L1_2 = L1_2.by_id_sorted
  L3_2 = A0_2
  L2_2 = A0_2.get_max_exist_level
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.spaceport_complexity
  return L2_2
end

L4_1.get_current_complexity = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = A0_2.last_restart_at
  if L3_2 < L4_2 then
    L3_2 = A0_2.last_restart_at
  end
  L4_2 = L3_2 + 86400
  L6_2 = L2_2
  L5_2 = L2_2.get_begin_of_local_day
  L7_2 = A0_2.day_reset_time
  L7_2 = L7_2()
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2 - A1_2
  return L6_2
end

L4_1.get_reload_timeout = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.last_restart_at
  if A1_2 < L3_2 then
    A1_2 = A0_2.last_restart_at
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = A0_2.day_reset_time
  L5_2 = L5_2()
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.last_restart_at
  if L3_2 > L4_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.restart_times
  if not L4_2 then
    L4_2 = 0
  end
  return L4_2
end

L4_1.get_resets = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_last_action_time
  L3_2 = L3_2(L4_2)
  if A1_2 < L3_2 then
    A1_2 = L3_2
  end
  L4_2 = L0_1.spaceport_max_resets
  L5_2 = A0_2.root
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "spaceport_addition_chance"
  L8_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.active
  if L6_2 then
    L4_2 = L4_2 + 1
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_bonus_resets
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 + L6_2
  L7_2 = L3_1.apply
  L8_2 = L2_2
  L9_2 = "spaceport_attempts"
  L10_2 = L4_2
  L11_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2 = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_paid_reset_count
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L4_2 = L4_2 + L7_2
  return L4_2
end

L4_1.get_max_resets = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.bonus_resets
  return L1_2
end

L4_1.get_bonus_resets = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.bonus_resets
  L3_2 = L2_2 + A1_2
  L4_2 = assert
  L5_2 = 0 <= L3_2
  L6_2 = "cannot set negative bonus resets"
  L4_2(L5_2, L6_2)
  A0_2.bonus_resets = L3_2
end

L4_1.add_bonus_resets = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_max_resets
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_resets
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L2_2 - L3_2
  return L3_2
end

L4_1.get_lost_resets = L5_1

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
  L4_2 = A0_2.last_reset_at
  if L3_2 > L4_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.paid_resets
  if not L4_2 then
    L4_2 = 0
  end
  return L4_2
end

L4_1.get_paid_reset_count = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L2_1.spaceport_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = 0
    L3_2 = 0
    return L2_2, L3_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = 0
  L4_2 = L1_2.opponents
  L4_2 = L4_2.by_opponent_id_sorted
  L5_2 = #L4_2
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L2_2.model
    L11_2 = L11_2.spaceport_map
    L12_2 = L11_2
    L11_2 = L11_2.check_state
    L13_2 = L10_2.opponent_id
    L14_2 = L0_1.hex_state
    L14_2 = L14_2.conquered
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L3_2 = L3_2 + 1
    end
  end
  L6_2 = L3_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L4_1.get_conquered_count = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.spaceport_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_conquered_count
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 <= L2_2 then
    L4_2 = A0_2.completed
    L4_2 = L4_2 == 0
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L4_1.need_get_complete_reward = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.spaceport_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.level
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_conquered_count
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 <= L2_2 then
    L4_2 = A0_2.completed
    L4_2 = L4_2 == 1
    return L4_2
  end
  L4_2 = false
  return L4_2
end

L4_1.is_completed = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_level_limit
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = L2_1.spaceport_settings
  L3_2 = L3_2.allowable_hero_level_diff
  L3_2 = L1_2 - L3_2
  L4_2 = L2_1.spaceport_settings
  L4_2 = L4_2.spaceport_hero_min_level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.heroes
  L4_2 = pairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = A0_2.root
    L10_2 = L10_2.spaceport_heroes
    L10_2 = L10_2[L9_2]
    L10_2 = L10_2.is_dead
    if L10_2 then
      L10_2 = A0_2.root
      L10_2 = L10_2.spaceport_heroes
      L10_2 = L10_2[L9_2]
      L10_2 = L10_2.is_dead
      L10_2 = L10_2 == 1
    end
    L11_2 = L8_2.level
    if L2_2 <= L11_2 and not L10_2 then
      L11_2 = false
      return L11_2
    end
  end
  L4_2 = true
  return L4_2
end

L4_1.can_not_fight_anymore = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_command_exec_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_max_resets
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = A0_2.restart_times
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.restart_times = L3_2
end

L4_1.reset_perk = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.get_max_resets
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.restart_times
  L4_2 = L3_2 < L4_2
  return L4_2
end

L4_1.need_perks_reset = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.last_action_at
  if A1_2 > L2_2 then
    A0_2.last_action_at = A1_2
  end
end

L4_1.update_last_action_time = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.last_action_at
  L2_2 = A0_2.last_reset_at
  if L1_2 < L2_2 then
    L1_2 = A0_2.last_reset_at
  end
  L2_2 = A0_2.last_restart_at
  if L1_2 < L2_2 then
    L1_2 = A0_2.last_restart_at
  end
  return L1_2
end

L4_1.get_last_action_time = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = nil
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "season_battle"
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L3_2 = L4_2.end_at
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.bonus_cards
  L6_2 = L5_2
  L5_2 = L5_2.get_first_expire
  L7_2 = "spaceport_attempts"
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 and (not L3_2 or L3_2 > L5_2) then
    L3_2 = L5_2
  end
  return L3_2
end

L4_1.get_perks_time = L5_1
return L4_1
