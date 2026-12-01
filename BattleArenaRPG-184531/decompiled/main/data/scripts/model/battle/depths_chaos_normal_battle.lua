local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.unit"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.depths_chaos_hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.pet"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.engine"
L8_1 = L8_1(L9_1)

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.position
  L2_2 = L1_2[1]
  L3_2 = L1_2[2]
  L4_2 = A0_2.stage_rect
  if not L4_2 then
    L4_2 = L8_1.stage_rect
  end
  L5_2 = 80
  L6_2 = L4_2.minX
  L6_2 = L6_2 + L5_2
  L6_2 = L2_2 < L6_2
  return L6_2
end

L10_1 = L0_1.class
L11_1 = L6_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L10_1.is_out_of_view = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.process_next_wave
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.global_cd = 3
end

L10_1.process_next_wave = L11_1
L11_1 = L0_1.class
L12_1 = L5_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L11_1.is_out_of_view = L12_1
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.battle_def
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.load_opponent_waves
    L5_2 = A1_2.opponent
    L5_2 = L5_2.teams
    L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.active_buffs
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.active_buffs = L3_2
  L3_2 = A1_2.active_debuffs
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.active_debuffs = L3_2
  L3_2 = A1_2.battle_id
  A0_2.battle_id = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.id
  A0_2.opponent_id = L3_2
  L3_2 = A0_2.battle_def
  L3_2 = L3_2.waves
  L3_2 = #L3_2
  A0_2.waves_count = L3_2
  L3_2 = A0_2.log
  L4_2 = {}
  L3_2.waves = L4_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.battle_time
  A0_2.all_battle_time = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.boss_config
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.boss_create_config = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.mod_config
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.unit_create_config = L3_2
  L3_2 = L12_1.path_create_config
  L4_2 = A0_2.boss_create_config
  L3_2(L4_2)
  L3_2 = L12_1.path_create_config
  L4_2 = A0_2.unit_create_config
  L3_2(L4_2)
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.hp_mod
  if L1_2 then
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2.hp_mod
    L2_2 = L2_2 * 100
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2 * 0.01
    A0_2.hp_mod = L2_2
  end
  L1_2 = A0_2.pd_mod
  if L1_2 then
    L1_2 = math
    L1_2 = L1_2.floor
    L2_2 = A0_2.pd_mod
    L2_2 = L2_2 * 100
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2 * 0.01
    A0_2.pd_mod = L2_2
  end
end

L12_1.path_create_config = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = {}
  A0_2.battle_def = L3_2
  L3_2 = A0_2.battle_def
  L3_2.waves = L2_2
end

L12_1.load_opponent_waves = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.battle_id
  L3_2 = L3_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L12_1
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.load_battle_options
  L8_2 = L4_2
  L7_2 = L4_2.load_user_battle_options
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = nil
  L5_2(L6_2, L7_2, L8_2)
  L4_2.random_seed = L2_2
  L5_2 = A1_2.model
  L5_2 = L5_2.depths_chaos_map
  L5_2 = L5_2.state
  L5_2 = L5_2.stage
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = L2_1.depths_chaos_battle_settings
  L6_2 = L6_2.common_battle_hp_mod
  if not L6_2 then
    L6_2 = {}
  end
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L6_2 = 1
  end
  L4_2.hp_mod = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.setup_battle
  L8_2 = 1
  L6_2(L7_2, L8_2)
  L7_2 = L4_2
  L6_2 = L4_2.collect_all_opponents
  L8_2 = L4_2.battle_def
  L8_2 = L8_2.waves
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.start_at
  L4_2.start_time = L6_2
  return L4_2
end

L12_1.create = L13_1

function L13_1(A0_2)
  local L1_2
end

L12_1.reset_unit_positions = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.units_list
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.reset
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L2_2 = L2_2.is_move_forward
    if L2_2 then
      L2_2 = ipairs
      L3_2 = L1_2
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L6_2.self_camp
        L8_2 = A0_2.player_camp
        if L7_2 == L8_2 then
          L7_2 = L6_2.config
          L7_2 = L7_2.is_summoned
          if not L7_2 then
            L8_2 = L6_2
            L7_2 = L6_2.is_alive
            L7_2 = L7_2(L8_2)
            if L7_2 then
              L8_2 = A0_2
              L7_2 = A0_2.add_unit
              L9_2 = L6_2
              L7_2(L8_2, L9_2)
            end
          end
        end
      end
    end
  end
end

L12_1.reset = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.waves_count
  L1_2.waves_count = L2_2
  L2_2 = A0_2.random_seed
  L1_2.seed = L2_2
  L2_2 = A0_2.result_code
  L1_2.result = L2_2
  L2_2 = A0_2.opponent_id
  L1_2.opponent_id = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.all_battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.all_battle_time
  L1_2.all_battle_time = L2_2
  L2_2 = {}
  L1_2.waves = L2_2
  L2_2 = A0_2.boss_create_config
  L1_2.boss_create_config = L2_2
  L2_2 = A0_2.unit_create_config
  L1_2.unit_create_config = L2_2
  L2_2 = A0_2.start_at
  L1_2.start_at = L2_2
  L2_2 = A0_2.active_buffs
  L1_2.active_buffs = L2_2
  L2_2 = A0_2.active_debuffs
  L1_2.active_debuffs = L2_2
  L2_2 = ipairs
  L3_2 = A0_2.log
  L3_2 = L3_2.waves
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = L6_2.wave_id
    L7_2.wave_id = L8_2
    L8_2 = L0_1.copy
    L9_2 = L6_2.events
    L8_2 = L8_2(L9_2)
    L7_2.events = L8_2
    L8_2 = L0_1.copy
    L9_2 = L6_2.enemies
    L8_2 = L8_2(L9_2)
    L7_2.enemies = L8_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2.waves
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = L1_2.waves
  L4_2 = {}
  L5_2 = A0_2.wave_id
  L4_2.wave_id = L5_2
  L5_2 = L0_1.copy
  L6_2 = L1_2.events
  L5_2 = L5_2(L6_2)
  L4_2.events = L5_2
  L5_2 = L0_1.copy
  L6_2 = L1_2.enemies
  L5_2 = L5_2(L6_2)
  L4_2.enemies = L5_2
  L2_2(L3_2, L4_2)
  L1_2.events = nil
  L1_2.enemies = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_log_stars
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L12_1.get_log = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A1_2.stars = 0
  L2_2 = A1_2.result
  L3_2 = L4_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L2_2 = 0
    L3_2 = ipairs
    L4_2 = A1_2.heroes
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.is_dead
      if L8_2 then
        L2_2 = L2_2 + 1
      end
    end
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = 1
    L5_2 = 3 - L2_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.stars = L3_2
  end
end

L12_1.get_log_stars = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.battle_def
  L3_2 = L3_2.waves
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[depths_chaos_battle] no units in wave"
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
  
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_1.units
    L1_3 = L1_3.by_id
    L2_3 = A0_3.id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.basic_skill
    L1_3 = L1_3.max_range
    return L1_3
  end
  
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L3_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = L2_1.units
    L2_3 = L2_3.by_id
    L3_3 = A0_3.id
    L2_3 = L2_3[L3_3]
    L3_3 = L2_1.units
    L3_3 = L3_3.by_id
    L4_3 = A1_3.id
    L3_3 = L3_3[L4_3]
    L4_3 = L2_3.unit_type
    L5_3 = L4_1.unit_type
    L5_3 = L5_3.pet
    L4_3 = L4_3 == L5_3
    L5_3 = L3_3.unit_type
    L6_3 = L4_1.unit_type
    L6_3 = L6_3.pet
    L5_3 = L5_3 == L6_3
    if L4_3 ~= L5_3 then
      L6_3 = not L4_3
      return L6_3
    end
    L6_3 = L4_2
    L7_3 = A0_3
    L6_3 = L6_3(L7_3)
    L7_3 = L4_2
    L8_3 = A1_3
    L7_3 = L7_3(L8_3)
    if L6_3 == L7_3 then
      L6_3 = A0_3.id
      L7_3 = A1_3.id
      L6_3 = L6_3 > L7_3
      return L6_3
    else
      L6_3 = L4_2
      L7_3 = A0_3
      L6_3 = L6_3(L7_3)
      L7_3 = L4_2
      L8_3 = A1_3
      L7_3 = L7_3(L8_3)
      L6_3 = L6_3 < L7_3
      return L6_3
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.is_boss
    if L11_2 then
      L11_2 = L0_1.merge
      L12_2 = L10_2
      L13_2 = A0_2.boss_create_config
      L11_2 = L11_2(L12_2, L13_2)
      L10_2 = L11_2
    else
      L11_2 = L0_1.merge
      L12_2 = L10_2
      L13_2 = A0_2.unit_create_config
      L11_2 = L11_2(L12_2, L13_2)
      L10_2 = L11_2
    end
    L12_2 = A0_2
    L11_2 = A0_2.create_monster_unit
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = A2_2
    L13_2 = L11_2
    L14_2 = L8_2
    L12_2(L13_2, L14_2)
  end
end

L12_1.create_right_units = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L4_1.unit_type
  L5_2 = L5_2.pet
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.create_pet
    L6_2 = A1_2
    return L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2.hp_mod
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = A2_2.hp_mod
    if L5_2 then
      L5_2 = A2_2.hp_mod
      L5_2 = L4_2 + L5_2
      A2_2.hp_mod = L5_2
    else
      A2_2.hp_mod = L4_2
    end
    L5_2 = L11_1
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.will_cast_manual_skill = true
    return L5_2
  end
end

L12_1.create_monster_unit = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    A1_2 = 1
  end
  A0_2.wave_id = A1_2
  L2_2 = A0_2.alive_camps
  L3_2 = L4_1.camp
  L3_2 = L3_2.right
  L4_2 = {}
  L2_2[L3_2] = L4_2
  L2_2 = {}
  A0_2.right_info_list = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.create_right_units
  L4_2 = A1_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3
    L2_3 = A0_3.set_camp
    L4_3 = L4_1.camp
    L4_3 = L4_3.right
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.def
    L2_3 = L2_3.unit_type
    L3_3 = L4_1.unit_type
    L3_3 = L3_3.pet
    if L2_3 == L3_3 then
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.get_pet_initial_positions
      L2_3 = L2_3(L3_3)
      L3_3 = {}
      L4_3 = A0_2.stage_rect
      L4_3 = L4_3.maxX
      L5_3 = L2_3[1]
      L4_3 = L4_3 - L5_3
      L5_3 = L2_3[2]
      L3_3[1] = L4_3
      L3_3[2] = L5_3
      A0_3.position = L3_3
    else
      L2_3 = {}
      L3_3 = A0_2.stage_rect
      L3_3 = L3_3.maxX
      L4_3 = A0_2.initial_positions
      L4_3 = L4_3[A1_3]
      L4_3 = L4_3[1]
      L3_3 = L3_3 - L4_3
      L4_3 = A0_2.initial_positions
      L4_3 = L4_3[A1_3]
      L4_3 = L4_3[2]
      L2_3[1] = L3_3
      L2_3[2] = L4_3
      A0_3.position = L2_3
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.add_unit
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
    L2_3 = {}
    L3_3 = A0_3.proto
    L3_3 = L3_3.id
    L2_3.id = L3_3
    L3_3 = A0_3.proto
    L3_3 = L3_3.stars
    L2_3.stars = L3_3
    L3_3 = A0_3.proto
    L3_3 = L3_3.level
    L2_3.level = L3_3
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = A0_2.right_info_list
    L5_3 = L0_1.merge
    L6_3 = L2_3
    L7_3 = {}
    L8_3 = A0_3.unit_id
    L7_3.unit_id = L8_3
    L8_3 = A0_3.gs
    L7_3.gs = L8_3
    L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3, L7_3)
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2, L5_2)
end

L12_1.setup_battle = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.wave_id
  L1_2 = L1_2 + 1
  L2_2 = A0_2.time
  if 0 < L2_2 then
    L2_2 = A0_2.battle_def
    L2_2 = L2_2.waves
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.foreach_alive_unit
      L4_2 = A0_2.player_camp
      L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
      for L5_2 in L2_2, L3_2, L4_2 do
        L7_2 = L5_2
        L6_2 = L5_2.allow_battle_end
        L6_2 = L6_2(L7_2)
        if not L6_2 then
          return
        end
      end
    end
  end
  L2_2 = A0_2.active_relic
  if L2_2 then
    return
  end
  L2_2 = A0_2.alive_camps
  L3_2 = L4_1.camp_mod
  L3_2 = L3_2.both
  L2_2 = L2_2[L3_2]
  L2_2 = #L2_2
  if L2_2 == 0 then
    L3_2 = A0_2
    L2_2 = A0_2.end_battle
    L4_2 = L4_1.battle_result_code
    L4_2 = L4_2.win
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.alive_camps
    L3_2 = A0_2.player_camp
    L4_2 = L4_1.camp_mod
    L4_2 = L4_2.enemy
    L3_2 = L3_2 * L4_2
    L2_2 = L2_2[L3_2]
    L2_2 = #L2_2
    if L2_2 == 0 then
      L3_2 = A0_2
      L2_2 = A0_2.end_battle
      L4_2 = L4_1.battle_result_code
      L4_2 = L4_2.win
      L2_2(L3_2, L4_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.get_player_alive_count
      L2_2 = L2_2(L3_2)
      if L2_2 ~= 0 then
        L2_2 = A0_2.time
        if not (L2_2 <= 0) then
          goto lbl_63
        end
      end
      L3_2 = A0_2
      L2_2 = A0_2.end_battle
      L4_2 = L4_1.battle_result_code
      L4_2 = L4_2.lose
      L2_2(L3_2, L4_2)
    end
  end
  ::lbl_63::
end

L12_1.process_end_conditions = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.win
  if A1_2 ~= L2_2 then
    L2_2 = L12_1.baseclass
    L2_2 = L2_2.end_battle
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.wave_id
    L2_2 = L2_2 + 1
    L3_2 = A0_2.battle_def
    L3_2 = L3_2.waves
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      L3_2 = L12_1.baseclass
      L3_2 = L3_2.end_battle
      L4_2 = A0_2
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    else
      L3_2 = L4_1.battle_state
      L3_2 = L3_2.finish
      A0_2.state = L3_2
      L4_2 = A0_2
      L3_2 = A0_2.notify_units_battle_end
      L5_2 = false
      L3_2(L4_2, L5_2)
      L3_2 = A0_2.delegate
      if L3_2 then
        L3_2 = A0_2.delegate
        L4_2 = L3_2
        L3_2 = L3_2.wave_end
        L3_2(L4_2)
      end
    end
  end
end

L12_1.end_battle = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.wave_id
  L1_2.wave_id = L2_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.log
  L3_2 = L3_2.waves
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.reset
  L2_2(L3_2)
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.foreach_alive_unit
  L5_2 = A0_2.player_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.position
    L7_2 = L7_2[1]
    if L2_2 < L7_2 then
      L7_2 = L6_2.position
      L2_2 = L7_2[1]
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_pets_list
  L5_2 = A0_2.player_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.position
    L9_2 = L9_2[1]
    if L2_2 < L9_2 then
      L9_2 = L8_2.position
      L2_2 = L9_2[1]
    end
  end
  L4_2 = A0_2.stage_rect
  L4_2 = L4_2.width
  L4_2 = L4_2 * 0.5
  if L2_2 > L4_2 then
    L4_2 = A0_2.stage_rect
    L4_2 = L4_2.width
    L2_2 = L4_2 * 0.5
  end
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = A0_2.player_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L9_2 = L7_2
    L8_2 = L7_2.remove_all_buffs
    L8_2(L9_2)
    L8_2 = L7_2.attribs
    L8_2 = L8_2.HP_RECOVERY
    if 0 < L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_heal
      L10_2 = L7_2.attribs
      L10_2 = L10_2.HP_RECOVERY
      L11_2 = "hp_restore"
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = L7_2.attribs
    L8_2 = L8_2.ENERGY_RECOVERY
    if 0 < L8_2 then
      L10_2 = L7_2
      L9_2 = L7_2.take_heal
      L11_2 = L8_2
      L12_2 = "mp_restore"
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = L7_2.position
    L10_2 = L7_2.position
    L10_2 = L10_2[1]
    L10_2 = L10_2 - L2_2
    L9_2[1] = L10_2
    L10_2 = L7_2
    L9_2 = L7_2.process_next_wave
    L9_2(L10_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.position
    L10_2 = L8_2.position
    L10_2 = L10_2[1]
    L10_2 = L10_2 - L2_2
    L9_2[1] = L10_2
    L10_2 = L8_2
    L9_2 = L8_2.process_next_wave
    L9_2(L10_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.setup_battle
  L6_2 = A0_2.wave_id
  L6_2 = L6_2 + 1
  L4_2(L5_2, L6_2)
  return L2_2
end

L12_1.setup_next = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.is_finished
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.wave_id
    L1_2 = L1_2 + 1
    L2_2 = A0_2.battle_def
    L2_2 = L2_2.waves
    L2_2 = L2_2[L1_2]
    if not L2_2 then
      L2_2 = true
      return L2_2
    end
  end
end

L12_1.is_finished = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.create_right_units
    L10_2 = L6_2
    
    function L11_2(A0_3, A1_3)
      local L2_3
      L2_3 = A0_3.proto
      L2_3 = L2_3.id
      L2_3 = L2_2[L2_3]
      if not L2_3 then
        L2_3 = A0_3.proto
        L2_3 = L2_3.id
        L2_2[L2_3] = A0_3
      end
    end
    
    L8_2(L9_2, L10_2, L11_2)
  end
  A0_2.wave_opponents = L2_2
end

L12_1.collect_all_opponents = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2.hp_mod
  if not L3_2 then
    L3_2 = 0
  end
  L2_2.hp_mod = L3_2
  L3_2 = A1_2.is_season
  if L3_2 then
    L3_2 = {}
    L4_2 = L2_1.depths_chaos_settings
    L4_2 = L4_2.season_hero_hp_mod
    L3_2.hp_mod = L4_2
    L4_2 = L2_1.depths_chaos_settings
    L4_2 = L4_2.season_hero_dmg_mod
    L5_2 = A0_2.hp_mod
    if not L5_2 then
      L5_2 = 0
    end
    L4_2 = L4_2 + L5_2
    L3_2.pd_mod = L4_2
    L2_2 = L3_2
  end
  L3_2 = L10_1
  L4_2 = A1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L12_1.create_left_unit = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 100
  L3_2 = {}
  L4_2 = L2_2 * 0.01
  L3_2.pd_mod = L4_2
  L4_2 = L7_1
  L5_2 = A1_2
  L6_2 = L3_2
  return L4_2(L5_2, L6_2)
end

L12_1.create_pet = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2.preload_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = pairs
  L3_2 = A0_2.wave_opponents
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L12_1.preload_resources = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_playing
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.process_tick_time
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_log_events
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_world
  L1_2(L2_2)
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.is_move_forward
    if L1_2 then
      A0_2.disable_manual_casting = false
      return
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.process_relic
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_end_conditions
  L1_2(L2_2)
  A0_2.disable_manual_casting = false
  L1_2 = ipairs
  L2_2 = A0_2.units_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.disable_any_manual_casting
    L6_2 = L6_2(L7_2)
    if L6_2 then
      A0_2.disable_manual_casting = true
      break
    end
  end
end

L12_1.do_tick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.is_move_forward
    if L1_2 then
      return
    end
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.process_log_events
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.process_log_events = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A2_2 or nil
  L4_2 = A2_2 and A2_2 == A1_2
  L5_2 = A0_2.alive_camps
  L6_2 = A1_2.self_camp
  L5_2 = L5_2[L6_2]
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 == A1_2 then
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L5_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      break
    end
  end
  L6_2 = A0_2.alive_camps
  L7_2 = L4_1.camp
  L7_2 = L7_2.both
  L5_2 = L6_2[L7_2]
  L6_2 = nil
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    if L11_2 == A1_2 then
      L6_2 = L10_2
    elseif not L4_2 then
      L13_2 = L11_2
      L12_2 = L11_2.handle_unit_die_event
      L14_2 = A1_2
      L15_2 = A2_2
      L16_2 = A3_2
      L12_2(L13_2, L14_2, L15_2, L16_2)
    end
  end
  if L6_2 then
    L7_2 = table
    L7_2 = L7_2.remove
    L8_2 = L5_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  if L4_2 then
    return
  end
  if A2_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_hero
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_titan
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        goto lbl_91
      end
    end
    L7_2 = A1_2.config
    L7_2 = L7_2.is_summoned
    if not L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.set_mp
      L9_2 = A2_2.mp
      L9_2 = L9_2 + 300
      L7_2(L8_2, L9_2)
      L7_2 = A2_2.self_camp
      L8_2 = A0_2.player_camp
      if L7_2 == L8_2 then
        L7_2 = L4_1.color_team
        if L7_2 then
          goto lbl_82
        end
      end
      L7_2 = L4_1.color_enemy
      ::lbl_82::
      L9_2 = A2_2
      L8_2 = A2_2.is_player
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = A2_2
        L8_2 = A2_2.add_info_popup
        L10_2 = {}
        L10_2.field = "kill"
        L10_2.key = "battle.popup.kill"
        L8_2(L9_2, L10_2)
      end
    end
  end
  ::lbl_91::
  L8_2 = A0_2
  L7_2 = A0_2.verification_killer
  L9_2 = A2_2
  L10_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  A2_2 = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.is_monster
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A1_2.loot
    if L7_2 then
      L7_2 = A0_2.delegate
      if L7_2 then
        L7_2 = ipairs
        L8_2 = A1_2.loot
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = A0_2.delegate
          L13_2 = L12_2
          L12_2 = L12_2.drop_monster_loot
          L14_2 = {}
          L15_2 = A1_2.unit_id
          L14_2.id = L15_2
          L14_2.itm = L11_2
          L14_2.idx = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
    L8_2 = A0_2
    L7_2 = A0_2.log_event
    L9_2 = {}
    L9_2.e = "mkl"
    L10_2 = A1_2.unit_id
    L9_2.m = L10_2
    L10_2 = A2_2 or L10_2
    if A2_2 then
      L10_2 = A2_2.unit_id
    end
    L9_2.k = L10_2
    L7_2(L8_2, L9_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.log_event
    L9_2 = {}
    L9_2.e = "hkl"
    L10_2 = A1_2.unit_id
    L9_2.u = L10_2
    L10_2 = A2_2 or L10_2
    if A2_2 then
      L10_2 = A2_2.unit_id
    end
    L9_2.k = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A0_2.delegate
  if L7_2 then
    L7_2 = A0_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.on_unit_die
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L12_1.on_unit_die = L13_1
return L12_1
