local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L7_1 = "model.battle.titan_unit"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.buffs.unremovable"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2.battle_wave_skip = 0
  L3_2 = L8_1.baseclass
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
  L3_2 = A1_2.battle_id
  A0_2.battle_id = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.id
  A0_2.opponent_id = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.complexity
  A0_2.complexity = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.hp_mod
  A0_2.hp_bonus = L3_2
  L3_2 = A1_2.opponent
  L3_2 = L3_2.dmg_mod
  A0_2.dmg_bonus = L3_2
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
  L3_2 = L3_2.config
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.unit_create_config = L3_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L9_2 = ipairs
    L10_2 = L7_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.is_dead
      if not L14_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L8_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
    L9_2 = L8_2[1]
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    else
      L9_2 = A0_2.battle_wave_skip
      L9_2 = L9_2 + 1
      A0_2.battle_wave_skip = L9_2
    end
  end
  L3_2 = {}
  A0_2.battle_def = L3_2
  L3_2 = A0_2.battle_def
  L3_2.waves = L2_2
end

L8_1.load_opponent_waves = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.battle_id
  L3_2 = L3_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L8_1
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
  L6_2 = L4_2
  L5_2 = L4_2.setup_battle
  L7_2 = 1
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.collect_all_opponents
  L7_2 = L4_2.battle_def
  L7_2 = L7_2.waves
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.start_at
  L4_2.start_time = L5_2
  L5_2 = L2_1.titans_map
  L5_2 = L5_2.by_id
  L6_2 = A0_2.opponent_id
  L5_2 = L5_2[L6_2]
  L6_2 = A1_2.model
  L6_2 = L6_2.titans_pve
  L7_2 = L6_2
  L6_2 = L6_2.get_season_buff
  L8_2 = L5_2.group
  L9_2 = A0_2.complexity
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A1_2.model
  L7_2 = L7_2.titans_pve
  L8_2 = L7_2
  L7_2 = L7_2.get_season_debuff
  L9_2 = L5_2.group
  L10_2 = A0_2.complexity
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L4_2
  L8_2 = L4_2.init_perks
  L10_2 = L6_2 or L10_2
  if L6_2 then
    L10_2 = L6_2.id
  end
  L11_2 = true
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L4_2
  L8_2 = L4_2.init_perks
  L10_2 = L7_2 or L10_2
  if L7_2 then
    L10_2 = L7_2.id
  end
  L11_2 = false
  L8_2(L9_2, L10_2, L11_2)
  return L4_2
end

L8_1.create = L9_1

function L9_1(A0_2)
  local L1_2
end

L8_1.reset_unit_positions = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.units_list
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.reset
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.self_camp
    L8_2 = A0_2.player_camp
    if L7_2 == L8_2 then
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

L8_1.reset = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.battle_wave_skip
  L1_2.battle_wave_skip = L2_2
  L2_2 = A0_2.waves_count
  L1_2.waves_count = L2_2
  L2_2 = A0_2.random_seed
  L1_2.seed = L2_2
  L2_2 = A0_2.result_code
  L1_2.result = L2_2
  L2_2 = A0_2.opponent_id
  L1_2.opponent_id = L2_2
  L2_2 = A0_2.complexity
  L1_2.complexity = L2_2
  L2_2 = A0_2.hp_bonus
  L1_2.hp_bonus = L2_2
  L2_2 = A0_2.dmg_bonus
  L1_2.dmg_bonus = L2_2
  L2_2 = math
  L2_2 = L2_2.ceil
  L3_2 = A0_2.all_battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.all_battle_time
  L1_2.all_battle_time = L2_2
  L2_2 = {}
  L1_2.waves = L2_2
  L2_2 = A0_2.unit_create_config
  L1_2.unit_create_config = L2_2
  L2_2 = A0_2.start_perk_pos
  L1_2.start_perk_pos = L2_2
  L2_2 = A0_2.start_perk_neg
  L1_2.start_perk_neg = L2_2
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

L8_1.get_log = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.get_log_stars = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L5_1.modify
  L4_2 = A0_2.battle_def
  L4_2 = L4_2.waves
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[titans_pve_battle] no units in wave"
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = {}
  L6_2 = L3_2
  L7_2 = 1
  L8_2 = A0_2.hp_bonus
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.hp_mod = L6_2
  L6_2 = L3_2
  L7_2 = 1
  L8_2 = A0_2.dmg_bonus
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.pd_mod = L6_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_1.units
    L1_3 = L1_3.by_id
    L2_3 = A0_3.id
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.basic_skill
    L1_3 = L1_3.max_range
    return L1_3
  end
  
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L4_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L2_1.units
    L2_3 = L2_3.by_id
    L3_3 = A0_3.id
    L2_3 = L2_3[L3_3]
    L3_3 = L2_1.units
    L3_3 = L3_3.by_id
    L4_3 = A1_3.id
    L3_3 = L3_3[L4_3]
    L4_3 = A0_3.is_boss
    L5_3 = A1_3.is_boss
    if L4_3 ~= L5_3 then
      L4_3 = A1_3.is_boss
      return L4_3
    else
      L4_3 = L2_3.unit_type
      L5_3 = L3_3.unit_type
      if L4_3 ~= L5_3 then
        L4_3 = L2_3.unit_type
        L5_3 = L4_1.unit_type
        L5_3 = L5_3.pet
        L4_3 = L4_3 ~= L5_3
        return L4_3
      else
        L4_3 = L6_2
        L5_3 = A0_3
        L4_3 = L4_3(L5_3)
        L5_3 = L6_2
        L6_3 = A1_3
        L5_3 = L5_3(L6_3)
        if L4_3 == L5_3 then
          L4_3 = A0_3.id
          L5_3 = A1_3.id
          L4_3 = L4_3 > L5_3
          return L4_3
        else
          L4_3 = L6_2
          L5_3 = A0_3
          L4_3 = L4_3(L5_3)
          L5_3 = L6_2
          L6_3 = A1_3
          L5_3 = L5_3(L6_3)
          L4_3 = L4_3 < L5_3
          return L4_3
        end
      end
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = nil
    L13_2 = L11_2.is_boss
    if L13_2 then
      L13_2 = L0_1.merge
      L14_2 = A0_2.unit_create_config
      L15_2 = L5_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
    else
      L12_2 = L5_2
    end
    L14_2 = A0_2
    L13_2 = A0_2.create_monster_unit
    L15_2 = L11_2
    L16_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = A2_2
    L15_2 = L13_2
    L16_2 = L10_2
    L14_2(L15_2, L16_2)
  end
end

L8_1.create_right_units = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
    L4_2 = L3_2.unit_type
    L5_2 = L4_1.unit_type
    L5_2 = L5_2.titan
    if L4_2 == L5_2 then
      L4_2 = L6_1
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.will_cast_manual_skill = true
      return L4_2
    else
      L4_2 = L5_1
      L5_2 = A1_2
      L6_2 = A2_2
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.will_cast_manual_skill = true
      return L4_2
    end
  end
end

L8_1.create_monster_unit = L9_1

function L9_1(A0_2, A1_2)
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
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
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
      L2_3 = A0_3.config
      L2_3 = L2_3.is_boss
      if L2_3 then
        L2_3 = {}
        L3_3 = A0_2.stage_rect
        L3_3 = L3_3.maxX
        L3_3 = L3_3 - 5
        L4_3 = 5
        L2_3[1] = L3_3
        L2_3[2] = L4_3
        A0_3.position = L2_3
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
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.add_unit
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = A0_2.right_info_list
    L4_3 = L0_1.merge
    L5_3 = A0_3.proto
    L6_3 = {}
    L7_3 = A0_3.unit_id
    L6_3.unit_id = L7_3
    L7_3 = A0_3.gs
    L6_3.gs = L7_3
    L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3, L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
  end
  
  L2_2(L3_2, L4_2, L5_2)
end

L8_1.setup_battle = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.win
  if A1_2 ~= L2_2 then
    L2_2 = L8_1.baseclass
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
      L3_2 = L8_1.baseclass
      L3_2 = L3_2.end_battle
      L4_2 = A0_2
      L5_2 = L4_1.battle_result_code
      L5_2 = L5_2.win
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

L8_1.end_battle = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L8_1.baseclass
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

L8_1.setup_next = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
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

L8_1.is_finished = L9_1

function L9_1(A0_2)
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
    L4_2 = L4_2.draw
    L2_2(L3_2, L4_2)
  else
    L2_2 = L8_1.baseclass
    L2_2 = L2_2.process_end_conditions
    L3_2 = A0_2
    L2_2(L3_2)
  end
end

L8_1.process_end_conditions = L9_1

function L9_1(A0_2, A1_2)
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

L8_1.collect_all_opponents = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L8_1.baseclass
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

L8_1.preload_resources = L9_1

function L9_1(A0_2, A1_2, A2_2)
  if A2_2 then
    A0_2.start_perk_pos = A1_2
  else
    A0_2.start_perk_neg = A1_2
  end
end

L8_1.init_perks = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.start_perk_pos
  if L1_2 then
    L1_2 = A0_2.start_perk_neg
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.foreach_alive_unit
      L3_2 = L4_1.camp
      L3_2 = L3_2.both
      L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
      for L4_2 in L1_2, L2_2, L3_2 do
        L5_2 = A0_2.start_perk_pos
        L6_2 = L2_1.titans_team_buffs
        L6_2 = L6_2.by_id
        L6_2 = L6_2[L5_2]
        L8_2 = A0_2
        L7_2 = A0_2.use_buff
        L9_2 = L4_2
        L10_2 = L6_2
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = A0_2.start_perk_neg
        L8_2 = L2_1.titans_team_debuffs
        L8_2 = L8_2.by_id
        L8_2 = L8_2[L7_2]
        L10_2 = A0_2
        L9_2 = A0_2.use_buff
        L11_2 = L4_2
        L12_2 = L8_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
  L1_2 = A0_2.unit_create_config
  if L1_2 then
    L1_2 = A0_2.unit_create_config
    L1_2 = L1_2.unremovable_buff
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.foreach_alive_unit
      L3_2 = L4_1.camp
      L3_2 = L3_2.right
      L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
      for L4_2 in L1_2, L2_2, L3_2 do
        L5_2 = A0_2.unit_create_config
        L5_2 = L5_2.unremovable_buff
        L6_2 = L2_1.buffs
        L6_2 = L6_2.by_id
        L6_2 = L6_2[L5_2]
        if L6_2 then
          L7_2 = L7_1.create
          L8_2 = L6_2
          L9_2 = L4_2
          L10_2 = nil
          L7_2 = L7_2(L8_2, L9_2, L10_2)
          L9_2 = L4_2
          L8_2 = L4_2.add_buff
          L10_2 = L7_2
          L11_2 = nil
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

L8_1.apply_perks = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2.arg
  L4_2 = A0_2.complexity
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = A2_2.arg
    L4_2 = A2_2.arg
    L4_2 = #L4_2
    L3_2 = L3_2[L4_2]
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A2_2.fields
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L3_2
    L11_2 = A2_2.full_value
    if not L11_2 then
      L11_2 = A1_2.attribs
      L11_2 = L11_2[L9_2]
      if not L11_2 then
        L11_2 = 0
      end
      L12_2 = L3_2 * L11_2
      L10_2 = L12_2 * 0.01
    end
    L4_2[L9_2] = L10_2
  end
  L5_2 = L0_1.wraptable
  L6_2 = L2_1.buffs
  L6_2 = L6_2.by_id
  L7_2 = A2_2.buff_id
  L6_2 = L6_2[L7_2]
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1.create
  L7_2 = L5_2
  L8_2 = A1_2
  L9_2 = nil
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = A1_2
  L7_2 = A1_2.add_buff
  L9_2 = L6_2
  L10_2 = nil
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L6_2.def
  L7_2 = L7_2.HP
  if L7_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.HP
    if L7_2 ~= 0 then
      L7_2 = A1_2.proto
      L7_2 = L7_2.hp_percent
      if not L7_2 then
        L7_2 = 100
      end
      L8_2 = A1_2.attribs
      L8_2 = L8_2.HP
      L8_2 = L8_2 * L7_2
      L8_2 = L8_2 * 0.01
      A1_2.hp = L8_2
    end
  end
end

L8_1.use_buff = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.apply_perks
  L1_2(L2_2)
end

L8_1.start = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.unremovable_buffs
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_playing
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = pairs
      L2_2 = A0_2.unremovable_buffs
      L1_2, L2_2, L3_2 = L1_2(L2_2)
      for L4_2, L5_2 in L1_2, L2_2, L3_2 do
        L7_2 = L4_2
        L6_2 = L4_2.is_alive
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L4_2
          L6_2 = L4_2.add_buff
          L8_2 = L5_2
          L9_2 = nil
          L6_2(L7_2, L8_2, L9_2)
        end
      end
      A0_2.unremovable_buffs = nil
    end
  end
end

L8_1.do_tick = L9_1
return L8_1
