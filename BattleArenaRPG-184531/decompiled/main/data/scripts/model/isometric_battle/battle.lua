local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.monster_unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_battle.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.pet_unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.isometric_battle.engine"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.random"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.depths_chaos_battle.battle"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L11_1 = L9_1.create_monsters
L10_1.create_monsters = L11_1
L11_1 = L9_1.create_initial_positions
L10_1.create_initial_positions = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L4_2.minX = -5000
  L4_2.maxX = 5000
  L4_2.minY = -5000
  L4_2.maxY = 5000
  A0_2.stage_rect = L4_2
  A0_2.main_hero = nil
  L5_2 = {}
  A0_2.alive_monster_packs = L5_2
  A0_2.tick_interval = 0.125
  A0_2.battle_def = A2_2
  L5_2 = {}
  L5_2.hp_mod = 1
  L5_2.pd_mod = 1
  A0_2.unit_create_config = L5_2
  L5_2 = assert
  L6_2 = A0_2.battle_def
  L6_2 = L6_2.waves
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.depths_chaos_map_configs
  L6_2 = L6_2.by_id
  L7_2 = L5_2.map_config
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.start_position
  L8_2 = A0_2
  L7_2 = A0_2.create_initial_positions
  L9_2 = L6_2
  L10_2 = 3
  L11_2 = 2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  A0_2.initial_positions = L7_2
  L7_2 = A0_2.log
  L8_2 = {}
  L7_2.waves = L8_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 124814
  L3_2 = L8_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L10_1
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.load_battle_options
  L8_2 = L4_2
  L7_2 = L4_2.load_user_battle_options
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = nil
  L5_2(L6_2, L7_2, L8_2)
  L4_2.random_seed = L2_2
  L6_2 = L4_2
  L5_2 = L4_2.setup_battle
  L7_2 = L4_2.battle_def
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  return L4_2
end

L10_1.create = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_playing
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
end

L10_1.do_tick = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L10_1.create_pet = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L3_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L10_1.create_left_unit = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = 5
  L3_2 = A0_2.limit_unit
  if L3_2 then
    L3_2 = {}
    L4_2 = ipairs
    L5_2 = A1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L5_1.units
      L9_2 = L9_2.by_id
      L10_2 = L8_2.id
      L9_2 = L9_2[L10_2]
      L10_2 = L9_2.unit_type
      L11_2 = L6_1.unit_type
      L11_2 = L11_2.pet
      if L10_2 ~= L11_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L7_2
        L10_2(L11_2, L12_2)
      end
    end
    L4_2 = A0_2.limit_unit
    L4_2 = L4_2 - L2_2
    L5_2 = #L3_2
    L4_2 = L4_2 - L5_2
    L5_2 = 1
    L6_2 = L4_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = A0_2.rand
      L10_2 = L9_2
      L9_2 = L9_2.random_element
      L11_2 = 1
      L12_2 = #L3_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = A1_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  A0_2.left_info_list = A1_2
  L3_2 = A0_2.sort_hero_list
  L4_2 = A0_2.left_info_list
  L3_2(L4_2)
  L3_2 = A0_2.alive_camps
  L4_2 = L6_1.camp
  L4_2 = L4_2.left
  L5_2 = {}
  L3_2[L4_2] = L5_2
  L3_2 = 0
  L4_2 = A0_2.player_camp
  L5_2 = L6_1.camp
  L5_2 = L5_2.left
  L4_2 = L4_2 == L5_2
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_unit_proto
    L12_2 = L9_2
    if L4_2 then
      L13_2 = "heroes"
      if L13_2 then
        goto lbl_77
      end
    end
    L13_2 = "enemies"
    ::lbl_77::
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L5_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = nil
    L13_2 = L11_2.unit_type
    L14_2 = L6_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.create_pet
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
    else
      L14_2 = A0_2
      L13_2 = A0_2.create_left_unit
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
      L13_2 = A0_2.main_hero
      if not L13_2 then
        L14_2 = A0_2
        L13_2 = A0_2.set_main_hero
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
    L14_2 = L12_2
    L13_2 = L12_2.set_camp
    L15_2 = L6_1.camp
    L15_2 = L15_2.left
    L13_2(L14_2, L15_2)
    L13_2 = {}
    L14_2 = A0_2.initial_positions
    L14_2 = L14_2[L8_2]
    L14_2 = L14_2[1]
    L15_2 = A0_2.initial_positions
    L15_2 = L15_2[L8_2]
    L15_2 = L15_2[2]
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.position = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.add_unit
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.gs
    L3_2 = L3_2 + L13_2
    L13_2 = L12_2.unit_id
    L9_2.unit_id = L13_2
    L13_2 = math
    L13_2 = L13_2.ceil
    L14_2 = L12_2.gs
    L13_2 = L13_2(L14_2)
    L9_2.gs = L13_2
  end
  L5_2 = math
  L5_2 = L5_2.ceil
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  A0_2.left_camp_power = L5_2
end

L10_1.init_left_camp = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.main_hero = A1_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.set_main_unit
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.set_main_hero = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L2_1
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L10_1.create_monster_unit = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if not A2_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.units_list
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    A1_2.battle = A0_2
  end
  L3_2 = A1_2.unit_id
  if not L3_2 then
    L3_2 = A0_2.unit_id_counter
    A1_2.unit_id = L3_2
    L3_2 = A0_2.unit_id_counter
    L3_2 = L3_2 + 1
    A0_2.unit_id_counter = L3_2
  end
  L3_2 = A1_2.prev_position
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L3_2[1] = L4_2
  L3_2 = A1_2.prev_position
  L4_2 = A1_2.position
  L4_2 = L4_2[2]
  L3_2[2] = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.def
    L3_2 = L3_2.unit_type
    L4_2 = L6_1.unit_type
    L4_2 = L4_2.pet
    if L3_2 ~= L4_2 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A0_2.alive_camps
      L5_2 = A1_2.self_camp
      L4_2 = L4_2[L5_2]
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.alive_camps
    L5_2 = L6_1.camp
    L5_2 = L5_2.both
    L4_2 = L4_2[L5_2]
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.statistics
  L4_2 = A1_2.unit_id
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.dump_for_stat
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.statistics
    L5_2 = A1_2.unit_id
    L4_2[L5_2] = L3_2
  end
end

L10_1.add_unit = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = assert
  L4_2 = A1_2.waves
  L4_2 = L4_2[A2_2]
  L3_2 = L3_2(L4_2)
  A0_2.wave_id = A2_2
  A0_2.wave_def = L3_2
  L4_2 = A0_2.alive_camps
  L5_2 = L6_1.camp
  L5_2 = L5_2.right
  L6_2 = {}
  L4_2[L5_2] = L6_2
  L4_2 = {}
  A0_2.right_info_list = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.init_map
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_monsters
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L10_1.setup_battle = L11_1

function L11_1(A0_2)
  local L1_2
end

L10_1.process_end_conditions = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.units_list
  L2_2 = L10_1.baseclass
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
  A0_2.poi_cleared = false
end

L10_1.reset = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 1
  L2_2 = A0_2.map_configs
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.map_positions
  L3_2 = L3_2[L1_2]
  L4_2 = L5_1.depths_chaos_map_configs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L4_2 = L4_2.start_position
  L5_2 = {}
  L6_2 = L3_2[1]
  L7_2 = L4_2[1]
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L6_2 = L3_2[2]
  L7_2 = L4_2[2]
  L6_2 = L6_2 + L7_2
  L5_2[2] = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.create_initial_positions
  L8_2 = L5_2
  L9_2 = 3
  L10_2 = 2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  A0_2.initial_positions = L6_2
  L6_2 = 1
  L7_2 = ipairs
  L8_2 = A0_2.alive_camps
  L9_2 = L6_1.camp
  L9_2 = L9_2.left
  L8_2 = L8_2[L9_2]
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L11_2.destination = nil
    if 0 < L6_2 then
      L12_2 = A0_2.initial_positions
      L12_2 = #L12_2
      if L6_2 <= L12_2 then
        L12_2 = {}
        L13_2 = A0_2.initial_positions
        L13_2 = L13_2[L6_2]
        L13_2 = L13_2[1]
        L14_2 = A0_2.initial_positions
        L14_2 = L14_2[L6_2]
        L14_2 = L14_2[2]
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.position = L12_2
      end
    end
    L6_2 = L6_2 + 1
  end
  L7_2 = ipairs
  L9_2 = A0_2
  L8_2 = A0_2.get_pets_list
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = {}
    L13_2 = A0_2.initial_positions
    L13_2 = L13_2[L6_2]
    L13_2 = L13_2[1]
    L14_2 = A0_2.initial_positions
    L14_2 = L14_2[L6_2]
    L14_2 = L14_2[2]
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.position = L12_2
  end
end

L10_1.reset_unit_positions = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_nearest_battle
  L1_2(L2_2)
  L1_2 = A0_2.baseclass
  L1_2 = L1_2.update_world
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.update_world = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = math
  L1_2 = L1_2.huge
  L2_2 = nil
  L3_2 = A0_2.main_hero
  L3_2 = L3_2.position
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_pack
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.anchor
    L9_2 = L9_2.position
    L9_2 = L9_2[1]
    L10_2 = L3_2[1]
    L9_2 = L9_2 - L10_2
    L10_2 = L8_2.anchor
    L10_2 = L10_2.position
    L10_2 = L10_2[2]
    L11_2 = L3_2[2]
    L10_2 = L10_2 - L11_2
    L11_2 = L9_2 * L9_2
    L12_2 = L10_2 * L10_2
    L11_2 = L11_2 + L12_2
    if L1_2 > L11_2 then
      L12_2 = L7_1.transform_to_orth
      L13_2 = L3_2[1]
      L14_2 = L3_2[2]
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L7_1.orth_to_grid
      L14_2 = L12_2
      L13_2 = L13_2(L14_2)
      L14_2 = L7_1.transform_to_orth
      L15_2 = L9_2
      L16_2 = L10_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L7_1.orth_to_grid
      L16_2 = L14_2
      L15_2 = L15_2(L16_2)
      L16_2 = L7_1.calc_distance_sq
      L17_2 = {}
      L18_2 = 0
      L19_2 = 0
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L18_2 = L15_2
      L16_2 = L16_2(L17_2, L18_2)
      L16_2 = L16_2 ^ 0.5
      L17_2 = L7_1.raycast
      L18_2 = A0_2.map
      L19_2 = L13_2
      L20_2 = {}
      L21_2 = L15_2[1]
      L21_2 = L21_2 / L16_2
      L22_2 = L15_2[2]
      L22_2 = L22_2 / L16_2
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L21_2 = L16_2 - 0.5
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      if not L17_2 then
        L1_2 = L11_2
        L2_2 = L8_2
      end
    end
    if 4000000 < L11_2 then
      L12_2 = A0_2.prev_pack
      if L8_2 ~= L12_2 then
        L12_2 = ipairs
        L13_2 = L8_2.monsters
        if not L13_2 then
          L13_2 = {}
        end
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L18_2 = L16_2
          L17_2 = L16_2.freeze
          L17_2(L18_2)
        end
      end
    end
  end
  if L2_2 then
    L4_2 = A0_2.prev_pack
    if L2_2 ~= L4_2 then
      L4_2 = ipairs
      L5_2 = L2_2.monsters
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L8_2
        L9_2 = L8_2.unfreeze
        L9_2(L10_2)
      end
      L5_2 = A0_2
      L4_2 = A0_2.update_right_camp
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
      A0_2.prev_pack = L2_2
    end
  end
end

L10_1.update_nearest_battle = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = false
  L6_2 = A0_2
  L5_2 = A0_2.foreach_alive_pack
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = pairs
    L11_2 = L9_2.monsters
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      if L14_2 == A1_2 then
        L15_2 = table
        L15_2 = L15_2.remove
        L16_2 = L9_2.monsters
        L17_2 = L13_2
        L15_2(L16_2, L17_2)
        L4_2 = true
        break
      end
    end
    L10_2 = L9_2.monsters
    L10_2 = #L10_2
    if L10_2 == 0 then
      L11_2 = A0_2
      L10_2 = A0_2.on_pack_cleared
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = A0_2.alive_monster_packs
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.nearest_pack
      if L10_2 == L9_2 then
        A0_2.nearest_pack = nil
      end
    end
    if L4_2 then
      break
    end
  end
  L5_2 = L10_1.baseclass
  L5_2 = L5_2.on_unit_die
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L10_1.on_unit_die = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.poi_guards
  if L2_2 then
    A0_2.poi_cleared = true
  end
end

L10_1.on_pack_cleared = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2.poi_cleared
  return L1_2
end

L10_1.is_poi_available = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pets_list
  L4_2 = L6_1.camp
  L4_2 = L4_2.left
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.alive_camps
  L4_2 = L6_1.camp
  L4_2 = L4_2.right
  L5_2 = {}
  L3_2[L4_2] = L5_2
  L3_2 = A0_2.alive_camps
  L4_2 = L6_1.camp
  L4_2 = L4_2.both
  L5_2 = {}
  L3_2[L4_2] = L5_2
  A0_2.nearest_pack = A1_2
  L3_2 = ipairs
  L4_2 = A1_2.monsters
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L6_1.camp
    L10_2 = L10_2.right
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L6_1.camp
    L10_2 = L10_2.both
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.alive_camps
  L5_2 = L6_1.camp
  L5_2 = L5_2.left
  L4_2 = L4_2[L5_2]
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L6_1.camp
    L10_2 = L10_2.both
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = ipairs
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L6_1.camp
    L10_2 = L10_2.both
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L10_1.update_right_camp = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.alive_monster_packs
  L2_2 = #L1_2
  L2_2 = L2_2 + 1
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = L2_2
    L0_3 = L0_3 - 1
    L2_2 = L0_3
    L0_3 = L2_2
    if 0 < L0_3 then
      L0_3 = L2_2
      L1_3 = L2_2
      L1_3 = L1_2[L1_3]
      return L0_3, L1_3
    else
      L0_3 = nil
      return L0_3
    end
  end
  
  return L3_2
end

L10_1.foreach_alive_pack = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.alive_camps
  L2_2 = L6_1.camp
  L2_2 = L2_2.left
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2[1]
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.set_main_hero
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.on_hero_die = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = {}
  A0_2.map = L2_2
  L2_2 = {}
  A0_2.interact_tiles = L2_2
  L2_2 = {}
  A0_2.interest_points = L2_2
  L2_2 = {}
  L3_2 = {}
  A0_2.map_configs = L3_2
  L3_2 = {}
  L4_2 = L7_1.bridge_size
  L5_2 = L7_1.island_size
  L6_2 = 1
  L7_2 = 1
  L8_2 = A1_2.waves
  L8_2 = #L8_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A1_2.waves
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L12_2 = A0_2.map_configs
      L13_2 = L11_2.map_config
      L12_2[L10_2] = L13_2
    end
    L12_2 = A0_2.map_configs
    L12_2 = L12_2[L10_2]
    L13_2 = assert
    L14_2 = L5_1.depths_chaos_map_configs
    L14_2 = L14_2.by_id
    L14_2 = L14_2[L12_2]
    L13_2 = L13_2(L14_2)
    L14_2 = {}
    L15_2 = 0
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L2_2[L10_2] = L14_2
    L14_2 = L2_2[L10_2]
    L15_2 = L13_2.map_elements
    L16_2 = L3_2[1]
    if L16_2 then
      L16_2 = L13_2.bridge_position
      L17_2 = L11_2.bridge_down
      if L17_2 then
        L17_2 = L10_2 - 1
        L17_2 = L2_2[L17_2]
        L17_2 = L17_2[1]
        if not L17_2 then
          L17_2 = 0
        end
        L18_2 = L3_2[1]
        L17_2 = L17_2 + L18_2
        L18_2 = L16_2[1]
        L17_2 = L17_2 - L18_2
        L14_2[1] = L17_2
        L17_2 = L10_2 - 1
        L17_2 = L2_2[L17_2]
        L17_2 = L17_2[2]
        if not L17_2 then
          L17_2 = 0
        end
        L17_2 = L17_2 + L5_2
        L18_2 = L4_2[1]
        L17_2 = L17_2 + L18_2
        L17_2 = L17_2 - 1
        L14_2[2] = L17_2
      else
        L17_2 = L10_2 - 1
        L17_2 = L2_2[L17_2]
        L17_2 = L17_2[1]
        if not L17_2 then
          L17_2 = 0
        end
        L17_2 = L17_2 + L5_2
        L18_2 = L4_2[1]
        L17_2 = L17_2 + L18_2
        L17_2 = L17_2 - 1
        L14_2[1] = L17_2
        L17_2 = L10_2 - 1
        L17_2 = L2_2[L17_2]
        L17_2 = L17_2[2]
        if not L17_2 then
          L17_2 = 0
        end
        L18_2 = L3_2[2]
        L17_2 = L17_2 + L18_2
        L18_2 = L16_2[2]
        L17_2 = L17_2 - L18_2
        L14_2[2] = L17_2
      end
    end
    if L10_2 > L6_2 then
      L16_2 = L3_2[1]
      if L16_2 then
        L16_2 = L11_2.bridge_down
        if L16_2 then
          L16_2 = L7_1.set_in_map
          L17_2 = A0_2.map
          L18_2 = {}
          L19_2 = {}
          L20_2 = L3_2[1]
          L21_2 = L5_2
          L19_2[1] = L20_2
          L19_2[2] = L21_2
          L18_2.position = L19_2
          L19_2 = {}
          L20_2 = L4_2[2]
          L21_2 = L4_2[1]
          L19_2[1] = L20_2
          L19_2[2] = L21_2
          L18_2.size = L19_2
          L19_2 = 0
          L20_2 = L10_2 - 1
          L20_2 = L2_2[L20_2]
          L16_2(L17_2, L18_2, L19_2, L20_2)
        else
          L16_2 = L7_1.set_in_map
          L17_2 = A0_2.map
          L18_2 = {}
          L19_2 = {}
          L20_2 = L5_2
          L21_2 = L3_2[2]
          L19_2[1] = L20_2
          L19_2[2] = L21_2
          L18_2.position = L19_2
          L19_2 = {}
          L20_2 = L4_2[1]
          L21_2 = L4_2[2]
          L19_2[1] = L20_2
          L19_2[2] = L21_2
          L18_2.size = L19_2
          L19_2 = 0
          L20_2 = L10_2 - 1
          L20_2 = L2_2[L20_2]
          L16_2(L17_2, L18_2, L19_2, L20_2)
        end
      end
    end
    if L15_2 then
      L16_2 = pairs
      L17_2 = L15_2.by_id
      if not L17_2 then
        L17_2 = {}
      end
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        if L10_2 >= L6_2 then
          L21_2 = L20_2.type
          if L21_2 == "floor" then
            L21_2 = L7_1.set_in_map
            L22_2 = A0_2.map
            L23_2 = L20_2
            L24_2 = 0
            L25_2 = L14_2
            L21_2(L22_2, L23_2, L24_2, L25_2)
          else
            L21_2 = L20_2.type
            if L21_2 == "block" then
              L21_2 = L7_1.set_in_map
              L22_2 = A0_2.map
              L23_2 = L20_2
              L24_2 = 1
              L25_2 = L14_2
              L21_2(L22_2, L23_2, L24_2, L25_2)
            end
          end
        end
      end
      L16_2 = L13_2.bridge_position
      L16_2 = L16_2[3]
      L3_2[1] = L16_2
      L16_2 = L13_2.bridge_position
      L16_2 = L16_2[4]
      L3_2[2] = L16_2
    end
  end
  A0_2.map_positions = L2_2
end

L10_1.init_map = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = A0_2.player_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.current_skill
    if L6_2 then
      L6_2 = L5_2.current_skill
      L7_2 = L6_2
      L6_2 = L6_2.interrupt
      L6_2(L7_2)
    end
    L7_2 = L5_2
    L6_2 = L5_2.remove_all_buffs
    L6_2(L7_2)
  end
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.point_interact
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L10_1.point_interact = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.model
  L2_2 = L2_2.depths_chaos_squad
  L4_2 = L2_2
  L3_2 = L2_2.get_used_squad
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.alive_camps
  L5_2 = A0_2.player_camp
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2[1]
  L5_2 = A0_2.player_camp
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A0_2.units_list
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.self_camp
    if L12_2 == L5_2 then
      L12_2 = L11_2.config
      L12_2 = L12_2.is_summoned
      if not L12_2 then
        L12_2 = L0_1.ifind
        L13_2 = L3_2
        
        function L14_2(A0_3)
          local L1_3, L2_3
          L1_3 = A0_3.id
          L2_3 = L11_2.def
          L2_3 = L2_3.id
          L1_3 = L1_3 == L2_3
          return L1_3
        end
        
        L12_2, L13_2 = L12_2(L13_2, L14_2)
        if L13_2 then
          L14_2 = L13_2.is_dead
          if not L14_2 then
            goto lbl_37
          end
        end
        L15_2 = L11_2
        L14_2 = L11_2.do_die
        L14_2(L15_2)
        goto lbl_67
        ::lbl_37::
        L15_2 = L11_2
        L14_2 = L11_2.is_hero
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L15_2 = L11_2
          L14_2 = L11_2.is_alive
          L14_2 = L14_2(L15_2)
          if not L14_2 then
            L14_2 = L11_2.state
            L15_2 = L6_1.unit_state
            L15_2 = L15_2.birth
            if L14_2 ~= L15_2 then
              goto lbl_61
            end
          end
          L14_2 = L11_2.proto
          L15_2 = L13_2.hp_percent
          L14_2.hp_percent = L15_2
          L14_2 = L11_2.proto
          L15_2 = L13_2.mp_percent
          L14_2.mp_percent = L15_2
          L11_2.hp_inited = nil
          L15_2 = L11_2
          L14_2 = L11_2.init_hp_mp_info
          L16_2 = true
          L14_2(L15_2, L16_2)
          goto lbl_67
          ::lbl_61::
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L6_2
          L16_2 = L11_2
          L14_2(L15_2, L16_2)
        end
      end
    end
    ::lbl_67::
  end
  if L4_2 then
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L13_2 = L11_2
      L12_2 = L11_2.do_reborn_in_battle
      L14_2 = {}
      L15_2 = L4_2.position
      L15_2 = L15_2[1]
      L16_2 = L4_2.position
      L16_2 = L16_2[2]
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L12_2(L13_2, L14_2)
      L13_2 = A0_2
      L12_2 = A0_2.add_unit
      L14_2 = L11_2
      L15_2 = true
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = A0_2.delegate
      if L12_2 then
        L12_2 = A0_2.delegate
        L13_2 = L12_2
        L12_2 = L12_2.add_unit
        L14_2 = L11_2
        L15_2 = true
        L12_2(L13_2, L14_2, L15_2)
      end
      L13_2 = L11_2
      L12_2 = L11_2.do_idle
      L12_2(L13_2)
    end
  end
end

L10_1.update_units_in_battle = L11_1
return L10_1
