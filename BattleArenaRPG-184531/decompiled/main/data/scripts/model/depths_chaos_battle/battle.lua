local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_battle.monster_unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.hero"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.isometric_battle.door"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.isometric_battle.interest_point"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.isometric_battle.pet_unit"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.isometric_battle.engine"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.random"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.isometric_battle.battle_debuff"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.isometric_battle.collectable_crystal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.isometric_battle.chest"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.isometric_battle.goblin_unit"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L16_1.baseclass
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
  L5_2 = {}
  A0_2.island_monsters_inited = L5_2
  L5_2 = L2_1.modify
  A0_2.battle_def = A2_2
  L6_2 = {}
  L7_2 = L5_2
  L8_2 = 1
  L9_2 = A2_2.boss_hp_mod
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.hp_mod = L7_2
  L7_2 = L5_2
  L8_2 = 1
  L9_2 = A2_2.boss_dmg_mod
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.pd_mod = L7_2
  A0_2.boss_create_config = L6_2
  L6_2 = {}
  L7_2 = L5_2
  L8_2 = 1
  L9_2 = A2_2.hp_mod
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.hp_mod = L7_2
  L7_2 = L5_2
  L8_2 = 1
  L9_2 = A2_2.pd_mod
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.pd_mod = L7_2
  A0_2.unit_create_config = L6_2
  L6_2 = assert
  L7_2 = A0_2.battle_def
  L7_2 = L7_2.waves
  L7_2 = L7_2[1]
  L6_2 = L6_2(L7_2)
  L8_2 = A0_2
  L7_2 = A0_2.get_start_position
  L9_2 = L6_2.map_config
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.create_initial_positions
  L10_2 = L7_2
  L11_2 = 3
  L12_2 = 2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  A0_2.initial_positions = L8_2
  L8_2 = {}
  A0_2.processed_debuffs = L8_2
  L8_2 = A0_2.log
  L9_2 = {}
  L8_2.waves = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.init_event_data
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.update_battle_level
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  A0_2.killed_monsters = 0
  A0_2.crystals_collected = 0
  A0_2._context = A1_2
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2)
  local L2_2
  L2_2 = L8_1.depths_chaos_map_configs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.start_position
  return L2_2
end

L16_1.get_start_position = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.model
  L2_2 = L2_2.depths_chaos
  L3_2 = A1_2.model
  L3_2 = L3_2.depths_chaos_map
  L5_2 = L3_2
  L4_2 = L3_2.get_battle_mult
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_coins_modifier
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 * L4_2
  A0_2.coins_mult = L5_2
end

L16_1.init_event_data = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.model
  L2_2 = L2_2.depths_chaos
  L3_2 = L2_2.team
  L3_2 = L3_2.level
  A0_2.level = L3_2
  L3_2 = L2_2.team
  L3_2 = L3_2.exp
  A0_2.exp = L3_2
end

L16_1.update_battle_level = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.level
  L3_2 = A0_2.exp
  L4_2 = L3_2 + A1_2
  while 0 < L4_2 do
    L5_2 = L8_1.depths_chaos_team_levels
    L5_2 = L5_2.by_level
    L5_2 = L5_2[L2_2]
    if not L5_2 then
      L6_2 = L8_1.depths_chaos_team_levels
      L6_2 = L6_2.by_level
      L7_2 = L2_2 - 1
      L6_2 = L6_2[L7_2]
      L2_2 = L2_2 - 1
      L7_2 = math
      L7_2 = L7_2.min
      L8_2 = L4_2
      L9_2 = L6_2.exp
      L7_2 = L7_2(L8_2, L9_2)
      L3_2 = L7_2
      break
    else
      L6_2 = L5_2.exp
      L6_2 = L4_2 - L6_2
      if 0 < L6_2 then
        L4_2 = L6_2
      else
        L3_2 = L4_2
        break
      end
    end
    L2_2 = L2_2 + 1
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end

L16_1.get_levels_for_monsters = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.model
  L3_2 = L3_2.depths_chaos_map
  L4_2 = L3_2[A1_2]
  L5_2 = L4_2.start_id
  L6_2 = L11_1
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = L16_1
  L8_2 = A0_2
  L9_2 = A2_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L7_2._point = L4_2
  L9_2 = L4_2
  L8_2 = L4_2.get_complete_rooms
  L8_2 = L8_2(L9_2)
  L9_2 = #L8_2
  L7_2.completed_poi = L9_2
  L7_2.point_id = A1_2
  L10_2 = L7_2
  L9_2 = L7_2.load_battle_options
  L12_2 = L7_2
  L11_2 = L7_2.load_user_battle_options
  L13_2 = A0_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = nil
  L9_2(L10_2, L11_2, L12_2)
  L7_2.random_seed = L5_2
  L10_2 = L7_2
  L9_2 = L7_2.init_buffs
  L11_2 = A0_2
  L9_2(L10_2, L11_2)
  L10_2 = L7_2
  L9_2 = L7_2.init_debuffs
  L11_2 = A0_2
  L9_2(L10_2, L11_2)
  L10_2 = L4_2
  L9_2 = L4_2.dump_current_room
  L9_2 = L9_2(L10_2)
  L11_2 = L7_2
  L10_2 = L7_2.setup_battle
  L12_2 = L7_2.battle_def
  L13_2 = L9_2.room_id
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2.model
  L10_2 = L10_2.depths_chaos_squad
  L11_2 = L10_2
  L10_2 = L10_2.get_unused_ally
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2[1]
  L11_2 = not L11_2
  L11_2 = not L11_2
  L7_2._unused_alive = L11_2
  return L7_2
end

L16_1.create = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.model
  L2_2 = L2_2.depths_chaos_battle_buffs
  L4_2 = L2_2
  L3_2 = L2_2.get_all
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  A0_2.active_buffs = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.active_buffs
    L12_2 = {}
    L13_2 = L9_2.passive_attr
    L12_2.passive_attr = L13_2
    L13_2 = L9_2.add
    L12_2.add = L13_2
    L13_2 = L9_2.value
    L12_2.value = L13_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = A0_2.player_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L9_2 = L7_2
    L8_2 = L7_2.rebuild
    L8_2(L9_2)
  end
end

L16_1.init_buffs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  A0_2.active_debuffs = L2_2
  L2_2 = A0_2._point
  L3_2 = L2_2
  L2_2 = L2_2.get_debuffs
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.trigger
    if L8_2 == "update" then
      L8_2 = L12_1.create
      L9_2 = A0_2
      L10_2 = {}
      L10_2.def = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = L8_2
      L9_2 = L8_2.put_in_battle
      L9_2(L10_2)
    else
      L8_2 = L7_2.trigger
      if L8_2 == "init_attribs" then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2.active_debuffs
        L10_2 = {}
        L11_2 = L7_2.tag
        L10_2.tag = L11_2
        L11_2 = L7_2.value
        L10_2.value = L11_2
        L8_2(L9_2, L10_2)
      end
    end
  end
end

L16_1.init_debuffs = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_playing
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.do_update_debuffs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_log_events
  L1_2(L2_2)
  A0_2.disable_manual_casting = false
end

L16_1.do_tick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.processed_debuffs
  L2_2 = L2_2.update
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update
    L8_2 = A0_2.tick_interval
    L6_2(L7_2, L8_2)
  end
end

L16_1.do_update_debuffs = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1
  L3_2 = A1_2
  return L2_2(L3_2)
end

L16_1.create_pet = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A1_2.is_season
  if L3_2 then
    L3_2 = {}
    L4_2 = L8_1.depths_chaos_settings
    L4_2 = L4_2.season_hero_hp_mod
    L3_2.hp_mod = L4_2
    L4_2 = L8_1.depths_chaos_settings
    L4_2 = L4_2.season_hero_dmg_mod
    L3_2.pd_mod = L4_2
    L2_2 = L3_2
  end
  L3_2 = L4_1
  L4_2 = A1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L16_1.create_left_unit = L17_1
L17_1 = 60
L18_1 = {}
L19_1 = {}
L20_1 = 0.30901699437494745 * L17_1
L21_1 = 0.9510565162951535 * L17_1
L19_1[1] = L20_1
L19_1[2] = L21_1
L20_1 = {}
L21_1 = 0.30901699437494723 * L17_1
L22_1 = -0.9510565162951536 * L17_1
L20_1[1] = L21_1
L20_1[2] = L22_1
L21_1 = {}
L22_1 = -0.8090169943749473 * L17_1
L23_1 = 0.5877852522924732 * L17_1
L21_1[1] = L22_1
L21_1[2] = L23_1
L22_1 = {}
L23_1 = -0.8090169943749475 * L17_1
L24_1 = -0.587785252292473 * L17_1
L22_1[1] = L23_1
L22_1[2] = L24_1
L23_1 = {}
L24_1 = L17_1
L25_1 = 0
L23_1[1] = L24_1
L23_1[2] = L25_1
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L18_1[4] = L22_1
L18_1[5] = L23_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L17_1
  A0_2.formation_radius = L2_2
  A0_2.left_info_list = A1_2
  L2_2 = A0_2.sort_hero_list
  L3_2 = A0_2.left_info_list
  L2_2(L3_2)
  L2_2 = A0_2.alive_camps
  L3_2 = L9_1.camp
  L3_2 = L3_2.left
  L4_2 = {}
  L2_2[L3_2] = L4_2
  L2_2 = 0
  L3_2 = 1
  L4_2 = A0_2.player_camp
  L5_2 = L9_1.camp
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
        goto lbl_36
      end
    end
    L13_2 = "enemies"
    ::lbl_36::
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L8_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = nil
    L13_2 = L11_2.unit_type
    L14_2 = L9_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L14_2 = A0_2
      L13_2 = A0_2.create_pet
      L15_2 = L10_2
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
    else
      L13_2 = L11_2.unit_type
      L14_2 = L9_1.unit_type
      L14_2 = L14_2.titan
      if L13_2 == L14_2 then
        L14_2 = A0_2
        L13_2 = A0_2.create_titan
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
        else
          L14_2 = L12_2
          L13_2 = L12_2.setup_formation
          L15_2 = L18_1[L3_2]
          L13_2(L14_2, L15_2)
          L3_2 = L3_2 + 1
        end
      end
    end
    L14_2 = L12_2
    L13_2 = L12_2.set_camp
    L15_2 = L9_1.camp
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
    L2_2 = L2_2 + L13_2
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
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  A0_2.left_camp_power = L5_2
end

L16_1.init_left_camp = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.main_hero = A1_2
  L3_2 = A1_2
  L2_2 = A1_2.setup_formation
  L4_2 = nil
  L2_2(L3_2, L4_2)
  A1_2.last_anchor_velocity = nil
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.set_main_unit
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L16_1.set_main_hero = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L2_1.modify
  L3_2 = 1
  L4_2 = 1
  L5_2 = A1_2.waves
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.create_wave_monsters
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L16_1.create_monsters = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.anchor_cache = L1_2
  L1_2 = 1
  L2_2 = A0_2.battle_def
  L2_2 = L2_2.waves
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.map_configs
    L5_2 = L5_2[L4_2]
    L6_2 = A0_2.map_positions
    L6_2 = L6_2[L4_2]
    L7_2 = L8_1.depths_chaos_map_configs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L5_2]
    L7_2 = L7_2.start_position
    L8_2 = L10_1.grid_to_iso
    L9_2 = L6_2[1]
    L10_2 = L7_2[1]
    L9_2 = L9_2 + L10_2
    L10_2 = L6_2[2]
    L11_2 = L7_2[2]
    L10_2 = L10_2 + L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = {}
    L10_2 = {}
    L11_2 = L8_2[1]
    L12_2 = L8_2[2]
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.position = L10_2
    L10_2 = L8_1.depths_chaos_battle_settings
    L10_2 = L10_2.anchor_radius
    L9_2.radius = L10_2
    L10_2 = L8_1.depths_chaos_battle_settings
    L10_2 = L10_2.patrol_radius
    L9_2.patrol_radius = L10_2
    L9_2.island_id = L4_2
    L10_2 = A0_2.anchor_cache
    L10_2[L4_2] = L9_2
  end
end

L16_1.create_anchors = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L2_2 = A0_2.battle_def
  L3_2 = L2_2.waves
  L3_2 = L3_2[A1_2]
  L4_2 = L2_1.modify
  if L3_2 then
    L5_2 = L3_2.monster_packs
    if L5_2 then
      L5_2 = A0_2.map_positions
      L5_2 = L5_2[A1_2]
      L6_2 = {}
      L7_2 = {}
      L6_2.monsters = L7_2
      L7_2 = A0_2.alive_monster_packs
      L8_2 = A0_2.alive_monster_packs
      L8_2 = #L8_2
      L8_2 = L8_2 + 1
      L7_2[L8_2] = L6_2
      L7_2 = ipairs
      L8_2 = L3_2.monster_packs
      if not L8_2 then
        L8_2 = {}
      end
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = A0_2.anchor_cache
        L12_2 = L12_2[A1_2]
        L6_2.anchor = L12_2
        L13_2 = L11_2.poi_guards
        L6_2.poi_guards = L13_2
        L13_2 = L11_2.boss_poi
        L6_2.boss_poi = L13_2
        L13_2 = {}
        L13_2.is_monster = true
        L13_2.is_boss = false
        L14_2 = A0_2.unit_create_config
        L14_2 = L14_2.hp_mod
        L13_2.hp_mod = L14_2
        L14_2 = A0_2.unit_create_config
        L14_2 = L14_2.pd_mod
        L13_2.pd_mod = L14_2
        L13_2.size_mod = 1
        L14_2 = L11_2.monsters
        L14_2 = #L14_2
        L15_2 = math
        L15_2 = L15_2.ceil
        L16_2 = L14_2 ^ 0.5
        L15_2 = L15_2(L16_2)
        L16_2 = {}
        L17_2 = L5_2[1]
        L18_2 = L11_2.position
        L18_2 = L18_2[1]
        L17_2 = L17_2 + L18_2
        L18_2 = math
        L18_2 = L18_2.floor
        L19_2 = L15_2 / 2
        L18_2 = L18_2(L19_2)
        L17_2 = L17_2 - L18_2
        L18_2 = L5_2[2]
        L19_2 = L11_2.position
        L19_2 = L19_2[2]
        L18_2 = L18_2 + L19_2
        L19_2 = math
        L19_2 = L19_2.floor
        L20_2 = L15_2 / 2
        L19_2 = L19_2(L20_2)
        L18_2 = L18_2 - L19_2
        L16_2[1] = L17_2
        L16_2[2] = L18_2
        L18_2 = A0_2
        L17_2 = A0_2.create_initial_positions
        L19_2 = L16_2
        L20_2 = L15_2
        L21_2 = L15_2
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
        L18_2 = ipairs
        L19_2 = L11_2.monsters
        L18_2, L19_2, L20_2 = L18_2(L19_2)
        for L21_2, L22_2 in L18_2, L19_2, L20_2 do
          L23_2 = L8_1.units
          L23_2 = L23_2.by_id
          L24_2 = L22_2.id
          L23_2 = L23_2[L24_2]
          if not L23_2 then
            L23_2 = log
            L23_2 = L23_2.warning
            L24_2 = "Unit info missing for id:"
            L25_2 = L22_2.id
            L23_2(L24_2, L25_2)
          else
            L23_2 = L8_1.units
            L23_2 = L23_2.by_id
            L24_2 = L22_2.id
            L23_2 = L23_2[L24_2]
            L24_2 = L23_2.unit_type
            L25_2 = L9_1.unit_type
            L25_2 = L25_2.pet
            if L24_2 ~= L25_2 then
              L24_2 = L22_2.is_boss
              if L24_2 then
                L24_2 = L22_2.is_gui_boss
                L13_2.is_gui_boss = L24_2
                L24_2 = L4_2
                L25_2 = L13_2.size_mod
                L26_2 = L2_2.boss_size_mod
                L27_2 = 150
                L24_2 = L24_2(L25_2, L26_2, L27_2)
                L13_2.size_mod = L24_2
                L13_2.is_boss = true
                L24_2 = L0_1.merge
                L25_2 = L13_2
                L26_2 = A0_2.boss_create_config
                L24_2 = L24_2(L25_2, L26_2)
                L13_2 = L24_2
              end
              L24_2 = {}
              L25_2 = L22_2.id
              L24_2.id = L25_2
              L25_2 = L22_2.level
              L24_2.level = L25_2
              L25_2 = L22_2.stars
              if not L25_2 then
                L25_2 = 1
              end
              L24_2.stars = L25_2
              L25_2 = L22_2.skin_id
              if L25_2 then
                L25_2 = L8_1.skins
                L25_2 = L25_2.by_id
                L26_2 = L22_2.skin_id
                L25_2 = L25_2[L26_2]
                if L25_2 then
                  L26_2 = L25_2.hero_id
                  L27_2 = L22_2.id
                  if L26_2 == L27_2 then
                    L26_2 = L22_2.skin_id
                    L24_2.active_skin = L26_2
                  end
                end
              end
              L25_2 = A0_2.create_monster_unit
              L26_2 = L24_2
              L27_2 = L13_2
              L25_2 = L25_2(L26_2, L27_2)
              L25_2.mp = 0
              L26_2 = table
              L26_2 = L26_2.insert
              L27_2 = L6_2.monsters
              L28_2 = L25_2
              L26_2(L27_2, L28_2)
              L26_2 = L22_2.mp
              if L26_2 then
                L26_2 = L22_2.mp
                L25_2.mp = L26_2
              else
                L26_2 = L22_2.mp_percent
                if L26_2 then
                  L26_2 = L22_2.mp_percent
                  L27_2 = L25_2.attribs
                  L27_2 = L27_2.MP
                  L26_2 = L26_2 * L27_2
                  L26_2 = L26_2 / 100
                  L25_2.mp = L26_2
                end
              end
              L26_2 = A0_2.battle_def
              L26_2 = L26_2.exp
              L25_2.exp = L26_2
              L27_2 = L25_2
              L26_2 = L25_2.set_camp
              L28_2 = L9_1.camp
              L28_2 = L28_2.right
              L26_2(L27_2, L28_2)
              L27_2 = L25_2
              L26_2 = L25_2.set_anchor
              L28_2 = L12_2
              L26_2(L27_2, L28_2)
              L26_2 = A0_2.rand
              L27_2 = L26_2
              L26_2 = L26_2.rand
              L26_2 = L26_2(L27_2)
              L27_2 = {}
              L28_2 = L17_2[L21_2]
              L28_2 = L28_2[1]
              L29_2 = L10_1.tile_size
              L29_2 = L29_2 * L26_2
              L28_2 = L28_2 + L29_2
              L29_2 = L17_2[L21_2]
              L29_2 = L29_2[2]
              L30_2 = L10_1.tile_size
              L30_2 = L30_2 * L26_2
              L29_2 = L29_2 + L30_2
              L27_2[1] = L28_2
              L27_2[2] = L29_2
              L25_2.position = L27_2
              L28_2 = A0_2
              L27_2 = A0_2.add_unit
              L29_2 = L25_2
              L27_2(L28_2, L29_2)
              L28_2 = L25_2
              L27_2 = L25_2.reset
              L27_2(L28_2)
              L28_2 = A0_2
              L27_2 = A0_2.register_unit
              L29_2 = L25_2
              L27_2(L28_2, L29_2)
              L27_2 = table
              L27_2 = L27_2.insert
              L28_2 = A0_2.right_info_list
              L29_2 = {}
              L30_2 = L25_2.def
              L30_2 = L30_2.id
              L29_2.id = L30_2
              L30_2 = L25_2.stars
              L29_2.stars = L30_2
              L30_2 = L25_2.rank
              L29_2.rank = L30_2
              L30_2 = L25_2.level
              L29_2.level = L30_2
              L30_2 = L25_2.unit_id
              L29_2.unit_id = L30_2
              L30_2 = math
              L30_2 = L30_2.ceil
              L31_2 = L25_2.gs
              L30_2 = L30_2(L31_2)
              L29_2.gs = L30_2
              L27_2(L28_2, L29_2)
            end
          end
        end
      end
    end
  end
end

L16_1.create_wave_monsters = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L16_1.create_monster_unit = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = 1
  L2_2 = A0_2.map_configs
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.map_positions
  L3_2 = L3_2[L1_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_start_position
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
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
  L9_2 = L9_1.camp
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

L16_1.reset_unit_positions = L19_1

function L19_1(A0_2, A1_2, A2_2)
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
    L4_2 = L9_1.unit_type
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
    L5_2 = L9_1.camp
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

L16_1.add_unit = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2.config
  L5_2.is_summoned = true
  A1_2.position = A2_2
  L6_2 = A0_2
  L5_2 = A0_2.add_unit
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.register_unit
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A1_2
  L5_2 = A1_2.do_summon
  L7_2 = A4_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.config
  L5_2.summoner = A3_2
  L5_2 = A1_2.self_camp
  L6_2 = L9_1.camp
  L6_2 = L6_2.right
  if L5_2 == L6_2 then
    L5_2 = A0_2.last_nearest_pack
    if L5_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = A0_2.last_nearest_pack
      L6_2 = L6_2.monsters
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
      L6_2 = A1_2
      L5_2 = A1_2.set_anchor
      L7_2 = A0_2.last_nearest_pack
      L7_2 = L7_2.anchor
      L5_2(L6_2, L7_2)
    end
  end
  L5_2 = A0_2.alive_camps
  L6_2 = L9_1.camp
  L6_2 = L6_2.both
  L5_2 = L5_2[L6_2]
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.handle_summon_unit_event
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = pairs
  L7_2 = A0_2.projectile_list
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.handle_summon_unit_event
    L13_2 = A1_2
    L11_2(L12_2, L13_2)
  end
end

L16_1.summon_unit = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = 1
  L4_2 = assert
  L5_2 = A1_2.waves
  L5_2 = L5_2[L3_2]
  L4_2 = L4_2(L5_2)
  A0_2.wave_id = L3_2
  A0_2.wave_def = L4_2
  L5_2 = A0_2.alive_camps
  L6_2 = L9_1.camp
  L6_2 = L6_2.right
  L7_2 = {}
  L5_2[L6_2] = L7_2
  L5_2 = {}
  A0_2.right_info_list = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.init_map
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.create_anchors
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.create_goblin
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_right_camp
  L7_2 = nil
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.create_collectables
  L7_2 = A1_2.waves
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.delegate
  if L5_2 then
    L5_2 = A0_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.map_render
    L5_2(L6_2)
  end
end

L16_1.setup_battle = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.type
  if L2_2 == "crystal" then
    L2_2 = L13_1
    L3_2 = A1_2
    return L2_2(L3_2)
  else
    L2_2 = A1_2.type
    if L2_2 == "chest" then
      L2_2 = L14_1
      L3_2 = A0_2
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end
end

L16_1.create_collectable = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = {}
  A0_2.collectables = L2_2
  L2_2 = A0_2._point
  L3_2 = L2_2
  L2_2 = L2_2.get_collected_chests
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = ipairs
  L5_2 = A0_2.map_positions
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2[L7_2]
    L9_2 = L9_2.collectables
    if L9_2 then
      L10_2 = pairs
      L11_2 = A1_2[L7_2]
      L11_2 = L11_2.collectables
      if not L11_2 then
        L11_2 = {}
      end
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = L14_2.type
        if L15_2 == "chest" then
          L15_2 = L14_2.id
          L15_2 = L3_2[L15_2]
          if L15_2 then
            L15_2 = L14_2.id
            L16_2 = L14_2.id
            L16_2 = L3_2[L16_2]
            L16_2 = L16_2 - 1
            L3_2[L15_2] = L16_2
            L15_2 = L14_2.id
            L15_2 = L3_2[L15_2]
            if L15_2 == 0 then
              L15_2 = L14_2.id
              L3_2[L15_2] = nil
            end
        end
        else
          L15_2 = {}
          L16_2 = L8_2[1]
          L17_2 = L14_2.position
          L17_2 = L17_2[1]
          L16_2 = L16_2 + L17_2
          L17_2 = L8_2[2]
          L18_2 = L14_2.position
          L18_2 = L18_2[2]
          L17_2 = L17_2 + L18_2
          L15_2[1] = L16_2
          L15_2[2] = L17_2
          L16_2 = L10_1.grid_to_iso
          L17_2 = L15_2[1]
          L18_2 = L15_2[2]
          L16_2 = L16_2(L17_2, L18_2)
          L17_2 = L8_1.depths_chaos_interest_point
          L17_2 = L17_2.by_type
          L18_2 = L14_2.type
          L17_2 = L17_2[L18_2]
          L18_2 = L14_2.id
          L18_2 = L17_2[L18_2]
          L19_2 = {}
          L20_2 = L14_2.id
          L19_2.id = L20_2
          L19_2.position = L16_2
          L19_2.art_def = L18_2
          L20_2 = L14_2.max_hp
          L19_2.max_hp = L20_2
          L20_2 = L14_2.type
          L19_2.type = L20_2
          L19_2.island_id = L7_2
          L19_2.grid_position = L15_2
          L20_2 = L18_2.size
          L19_2.size = L20_2
          L21_2 = A0_2
          L20_2 = A0_2.create_collectable
          L22_2 = L19_2
          L20_2 = L20_2(L21_2, L22_2)
          if L20_2 then
            L20_2.battle = A0_2
            L21_2 = L14_2.type
            if L21_2 == "chest" then
              L20_2.main_hero_collect = true
              L21_2 = table
              L21_2 = L21_2.insert
              L22_2 = A0_2.interest_points
              L23_2 = L20_2
              L21_2(L22_2, L23_2)
            else
              L21_2 = table
              L21_2 = L21_2.insert
              L22_2 = A0_2.collectables
              L23_2 = L20_2
              L21_2(L22_2, L23_2)
            end
          end
        end
      end
    end
  end
end

L16_1.create_collectables = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = 1
  L6_2 = A2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = 1
    L10_2 = A3_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L8_2 - 1
      L13_2 = L13_2 * A3_2
      L13_2 = L13_2 + L12_2
      L14_2 = L10_1.grid_to_iso
      L15_2 = A1_2[1]
      L16_2 = L8_2 - 1
      L15_2 = L15_2 + L16_2
      L16_2 = A1_2[2]
      L16_2 = L16_2 + L12_2
      L14_2 = L14_2(L15_2, L16_2)
      L4_2[L13_2] = L14_2
    end
  end
  return L4_2
end

L16_1.create_initial_positions = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.active_relic
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_player_alive_count
  L1_2 = L1_2(L2_2)
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.end_battle
    L3_2 = L9_1.battle_result_code
    L3_2 = L3_2.lose
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2._point
    L1_2 = L1_2.battle_type
    if L1_2 ~= 0 then
      L1_2 = A0_2._point
      L2_2 = L1_2
      L1_2 = L1_2.is_completed
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.end_battle
        L3_2 = L9_1.battle_result_code
        L3_2 = L3_2.win
        L1_2(L2_2, L3_2)
      else
        L1_2 = A0_2.return_after_battle
        if L1_2 then
          L2_2 = A0_2
          L1_2 = A0_2.end_battle
          L3_2 = L9_1.battle_result_code
          L3_2 = L3_2.lose
          L1_2(L2_2, L3_2)
        end
      end
    end
  end
end

L16_1.process_end_conditions = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_alive_pets
  L2_2(L3_2)
  L2_2 = L9_1.battle_state
  L2_2 = L2_2.finish
  A0_2.state = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.notify_units_battle_end
  L4_2 = false
  L2_2(L3_2, L4_2)
  A0_2.result_code = A1_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.battle_end
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L16_1.end_battle = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.update_nearest_battle
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_nearest_interest_point
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.update_world
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_tick
  L3_2 = "interest_points"
  L1_2(L2_2, L3_2)
end

L16_1.update_world = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = math
  L1_2 = L1_2.huge
  L2_2 = nil
  L3_2 = A0_2.delegate
  L4_2 = 30
  if L3_2 then
    L5_2 = L3_2.size
    L5_2 = L5_2.width
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = 1024
  ::lbl_13::
  if L3_2 then
    L6_2 = L3_2.size
    L6_2 = L6_2.height
    if L6_2 then
      goto lbl_20
    end
  end
  L6_2 = 768
  ::lbl_20::
  L7_2 = A0_2.main_hero
  if L7_2 then
    L7_2 = A0_2.main_hero
    L7_2 = L7_2.position
    L9_2 = A0_2
    L8_2 = A0_2.foreach_alive_pack
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.anchor
      L13_2 = L13_2.position
      L13_2 = L13_2[1]
      L14_2 = L7_2[1]
      L13_2 = L13_2 - L14_2
      L14_2 = L12_2.anchor
      L14_2 = L14_2.position
      L14_2 = L14_2[2]
      L15_2 = L7_2[2]
      L14_2 = L14_2 - L15_2
      L15_2 = L13_2 * L13_2
      L16_2 = L14_2 * L14_2
      L15_2 = L15_2 + L16_2
      L16_2 = L12_2.anchor
      L16_2 = L16_2.radius
      if L1_2 > L15_2 then
        L17_2 = L16_2 * L16_2
        if L15_2 < L17_2 then
          L1_2 = L15_2
          L2_2 = L12_2
        end
      end
    end
    L8_2 = pairs
    L9_2 = A0_2.anchor_cache
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.position
      L13_2 = L13_2[1]
      L14_2 = L7_2[1]
      L13_2 = L13_2 - L14_2
      L14_2 = L12_2.position
      L14_2 = L14_2[2]
      L15_2 = L7_2[2]
      L14_2 = L14_2 - L15_2
      L15_2 = math
      L15_2 = L15_2.abs
      L16_2 = L13_2
      L15_2 = L15_2(L16_2)
      L16_2 = L5_2 + L4_2
      if L15_2 < L16_2 then
        L15_2 = math
        L15_2 = L15_2.abs
        L16_2 = L14_2
        L15_2 = L15_2(L16_2)
        L16_2 = L6_2 + L4_2
        if L15_2 < L16_2 then
          L15_2 = A0_2.island_monsters_inited
          L16_2 = L12_2.island_id
          L15_2 = L15_2[L16_2]
          if not L15_2 then
            L16_2 = A0_2
            L15_2 = A0_2.create_wave_monsters
            L17_2 = L12_2.island_id
            L15_2(L16_2, L17_2)
            L15_2 = A0_2.island_monsters_inited
            L16_2 = L12_2.island_id
            L15_2[L16_2] = true
          end
        end
      end
    end
  end
  if L2_2 then
    A0_2.last_nearest_pack = L2_2
  end
  L7_2 = A0_2.prev_pack
  if L2_2 ~= L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.update_right_camp
    L9_2 = L2_2
    L7_2(L8_2, L9_2)
    A0_2.prev_pack = L2_2
  end
end

L16_1.update_nearest_battle = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.nearest_pack = A1_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
    L2_2 = {}
    A1_2.monsters = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_pets_list
  L4_2 = L9_1.camp
  L4_2 = L4_2.left
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.alive_camps
  L4_2 = L9_1.camp
  L4_2 = L4_2.right
  L5_2 = {}
  L3_2[L4_2] = L5_2
  L3_2 = A0_2.alive_camps
  L4_2 = L9_1.camp
  L4_2 = L4_2.both
  L5_2 = {}
  L3_2[L4_2] = L5_2
  L3_2 = A0_2.collectable_goblin
  if L3_2 then
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.alive_camps
    L5_2 = L9_1.camp
    L5_2 = L5_2.right
    L4_2 = L4_2[L5_2]
    L5_2 = A0_2.collectable_goblin
    L3_2(L4_2, L5_2)
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.alive_camps
    L5_2 = L9_1.camp
    L5_2 = L5_2.both
    L4_2 = L4_2[L5_2]
    L5_2 = A0_2.collectable_goblin
    L3_2(L4_2, L5_2)
  end
  L3_2 = ipairs
  L4_2 = A1_2.monsters
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L9_1.camp
    L10_2 = L10_2.right
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L9_1.camp
    L10_2 = L10_2.both
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = ipairs
  L4_2 = A0_2.alive_camps
  L5_2 = L9_1.camp
  L5_2 = L5_2.left
  L4_2 = L4_2[L5_2]
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.alive_camps
    L10_2 = L9_1.camp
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
    L10_2 = L9_1.camp
    L10_2 = L10_2.both
    L9_2 = L9_2[L10_2]
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.foreach_alive_unit
  L5_2 = L9_1.camp
  L5_2 = L5_2.left
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L8_2 = L6_2
    L7_2 = L6_2.on_change_monsters_packs
    L7_2(L8_2)
  end
end

L16_1.update_right_camp = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.main_hero
  if L1_2 then
    L1_2 = math
    L1_2 = L1_2.huge
    L2_2 = nil
    L3_2 = ipairs
    L4_2 = A0_2.interest_points
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L7_2
      L8_2 = L7_2.is_reachable
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L10_1.calc_distance_linear
        L9_2 = A0_2.main_hero
        L9_2 = L9_2.position
        L10_2 = L7_2.center_position
        L8_2 = L8_2(L9_2, L10_2)
        if L1_2 > L8_2 then
          L1_2 = L8_2
          L2_2 = L7_2
        end
      end
    end
    A0_2.nearest_poi = L2_2
  end
end

L16_1.update_nearest_interest_point = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.proto
  L4_2 = L4_2.type
  if L4_2 == "crystal" then
    L4_2 = A0_2.crystals_collected
    L5_2 = A0_2.coins_mult
    L5_2 = L5_2 * A2_2
    L4_2 = L4_2 + L5_2
    A0_2.crystals_collected = L4_2
    L4_2 = A0_2.delegate
    if L4_2 then
      L4_2 = A0_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.drop_crystal
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
  else
    L4_2 = A1_2.proto
    L4_2 = L4_2.type
    if L4_2 == "chest" then
      L4_2 = A0_2.delegate
      if L4_2 then
        L4_2 = A0_2.delegate
        L5_2 = L4_2
        L4_2 = L4_2.collect_battle_chest
        L6_2 = {}
        L7_2 = A0_2.point_id
        L6_2.point_id = L7_2
        L7_2 = A0_2.random_seed
        L6_2.battle_seed = L7_2
        L7_2 = A1_2.proto
        L7_2 = L7_2.id
        L6_2.quality = L7_2
        L7_2 = A3_2
        L4_2(L5_2, L6_2, L7_2)
      end
    end
  end
end

L16_1.on_collect_item = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A1_2
  L4_2 = A1_2.is_player
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.is_main_hero
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.on_hero_die
      L4_2(L5_2)
    end
    L4_2 = 1
    L5_2 = ipairs
    L6_2 = A0_2.left_info_list
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L11_2 = A0_2
      L10_2 = A0_2.get_unit
      L12_2 = L9_2.unit_id
      L13_2 = A0_2.player_camp
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 then
        L12_2 = L10_2
        L11_2 = L10_2.is_alive
        L11_2 = L11_2(L12_2)
        if L11_2 then
          L12_2 = L10_2
          L11_2 = L10_2.is_main_hero
          L11_2 = L11_2(L12_2)
          if not L11_2 then
            L12_2 = L10_2
            L11_2 = L10_2.is_pet
            L11_2 = L11_2(L12_2)
            if not L11_2 then
              L12_2 = L10_2
              L11_2 = L10_2.setup_formation
              L13_2 = L18_1[L4_2]
              L11_2(L12_2, L13_2)
              L4_2 = L4_2 + 1
            end
          end
        end
      end
    end
  end
  L4_2 = false
  L6_2 = A1_2
  L5_2 = A1_2.is_monster
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.foreach_alive_pack
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = pairs
      L11_2 = L9_2.monsters
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        if L14_2 == A1_2 then
          L15_2 = A1_2.config
          L15_2 = L15_2.is_summoned
          if not L15_2 then
            L15_2 = A0_2.level
            if L15_2 then
              L15_2 = A0_2.killed_monsters
              L15_2 = L15_2 + 1
              A0_2.killed_monsters = L15_2
              L16_2 = A0_2
              L15_2 = A0_2.get_levels_for_monsters
              L17_2 = A0_2.battle_def
              L17_2 = L17_2.exp
              L15_2, L16_2 = L15_2(L16_2, L17_2)
              A0_2.exp = L16_2
              L17_2 = A0_2.level
              if L15_2 > L17_2 then
                A0_2.level = L15_2
                L18_2 = A0_2
                L17_2 = A0_2.update_units_level_in_battle
                L19_2 = A0_2.level
                L17_2(L18_2, L19_2)
              end
            end
          end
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
  end
  L5_2 = L16_1.baseclass
  L5_2 = L5_2.on_unit_die
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L16_1.on_unit_die = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.poi_guards
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.interest_points
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.poi_id
      L8_2 = A1_2.poi_guards
      if L7_2 == L8_2 then
        L8_2 = L6_2
        L7_2 = L6_2.set_available
        L7_2(L8_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L9_1.camp
  L4_2 = L4_2.left
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_monsters_pack_clear
    L6_2(L7_2)
  end
end

L16_1.on_pack_cleared = L19_1

function L19_1(A0_2)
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

L16_1.foreach_alive_pack = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = ipairs
  L2_2 = A0_2.left_info_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_unit
    L8_2 = L5_2.unit_id
    L9_2 = A0_2.player_camp
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.is_main_hero
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.is_pet
          L7_2 = L7_2(L8_2)
          if not L7_2 then
            L8_2 = A0_2
            L7_2 = A0_2.set_main_hero
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
            break
          end
        end
      end
    end
  end
end

L16_1.on_hero_die = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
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
  L4_2 = L10_1.bridge_size
  L5_2 = L10_1.island_size
  L6_2 = 1
  L7_2 = L6_2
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
    L14_2 = L8_1.depths_chaos_map_configs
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
          L16_2 = L10_1.set_in_map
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
          L16_2 = L10_1.set_in_map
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
      L16_2 = A0_2._point
      L17_2 = L16_2
      L16_2 = L16_2.get_complete_rooms
      L16_2, L17_2 = L16_2(L17_2)
      L18_2 = pairs
      L19_2 = L15_2.by_id
      if not L19_2 then
        L19_2 = {}
      end
      L18_2, L19_2, L20_2 = L18_2(L19_2)
      for L21_2, L22_2 in L18_2, L19_2, L20_2 do
        if L10_2 >= L6_2 then
          L23_2 = L22_2.type
          if L23_2 == "interest_point" then
            L23_2 = L11_2.poi_index
            if L23_2 then
              L23_2 = A0_2._point
              L24_2 = L23_2
              L23_2 = L23_2.dump_room_by_id
              L25_2 = L11_2.poi_index
              L23_2 = L23_2(L24_2, L25_2)
              L24_2 = L23_2.type
              L25_2 = tonumber
              L26_2 = A0_2._point
              L26_2 = L26_2.quality
              L25_2 = L25_2(L26_2)
              L26_2 = L8_1.depths_chaos_interest_point
              L26_2 = L26_2.by_type
              L26_2 = L26_2[L24_2]
              L27_2 = L26_2[L25_2]
              L28_2 = false
              if L24_2 == "battle" then
                L29_2 = A0_2._point
                L29_2 = L29_2.battle_type
                if L29_2 ~= 0 then
                  L29_2 = L8_1.depths_chaos_interest_point
                  L29_2 = L29_2.by_type
                  L30_2 = A0_2._point
                  L30_2 = L30_2.battle_type
                  L29_2 = L29_2[L30_2]
                  L27_2 = L29_2[1]
                  L28_2 = true
                end
              end
              L29_2 = {}
              L30_2 = L27_2.size
              L29_2.size = L30_2
              L30_2 = L22_2.position
              L29_2.position = L30_2
              L30_2 = L10_1.vec_sum
              L31_2 = L22_2.position
              L32_2 = L14_2
              L30_2 = L30_2(L31_2, L32_2)
              L31_2 = L6_1
              L32_2 = {}
              L32_2.def = L27_2
              L33_2 = L11_2.poi_index
              L32_2.poi_id = L33_2
              L32_2.completed = L17_2
              L32_2.is_poi_available = L28_2
              L32_2.island_id = L10_2
              L33_2 = A0_2
              L34_2 = L10_1.grid_to_iso
              L35_2 = L30_2[1]
              L36_2 = L30_2[2]
              L34_2, L35_2, L36_2 = L34_2(L35_2, L36_2)
              L31_2 = L31_2(L32_2, L33_2, L34_2, L35_2, L36_2)
              if L31_2 then
                L32_2 = L10_1.set_in_map
                L33_2 = A0_2.interact_tiles
                L34_2 = L29_2
                L35_2 = L31_2
                L36_2 = L14_2
                L32_2(L33_2, L34_2, L35_2, L36_2)
                L32_2 = table
                L32_2 = L32_2.insert
                L33_2 = A0_2.interest_points
                L34_2 = L31_2
                L32_2(L33_2, L34_2)
              end
              L32_2 = L10_1.set_in_map
              L33_2 = A0_2.map
              L34_2 = L29_2
              L35_2 = L22_2.type
              L36_2 = L14_2
              L32_2(L33_2, L34_2, L35_2, L36_2)
          end
          else
            L23_2 = L22_2.type
            if L23_2 == "floor" then
              L23_2 = L10_1.set_in_map
              L24_2 = A0_2.map
              L25_2 = L22_2
              L26_2 = 0
              L27_2 = L14_2
              L23_2(L24_2, L25_2, L26_2, L27_2)
            else
              L23_2 = L22_2.type
              if L23_2 == "block" then
                L23_2 = L10_1.set_in_map
                L24_2 = A0_2.map
                L25_2 = L22_2
                L26_2 = 1
                L27_2 = L14_2
                L23_2(L24_2, L25_2, L26_2, L27_2)
              else
                L23_2 = L22_2.type
                if L23_2 == "door" then
                  L23_2 = L11_2.index
                  L24_2 = A1_2.waves
                  L24_2 = #L24_2
                  if L23_2 == L24_2 then
                    L23_2 = L8_1.depths_chaos_interest_point
                    L23_2 = L23_2.by_type
                    L24_2 = L22_2.type
                    L23_2 = L23_2[L24_2]
                    L24_2 = L23_2[1]
                    L25_2 = L10_1.vec_sum
                    L26_2 = L22_2.position
                    L27_2 = L14_2
                    L25_2 = L25_2(L26_2, L27_2)
                    L26_2 = {}
                    L27_2 = L24_2.size
                    L26_2.size = L27_2
                    L27_2 = L22_2.position
                    L26_2.position = L27_2
                    L27_2 = L5_1
                    L28_2 = {}
                    L28_2.def = L24_2
                    L29_2 = A0_2
                    L30_2 = L10_1.grid_to_iso
                    L31_2 = L25_2[1]
                    L32_2 = L25_2[2]
                    L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2 = L30_2(L31_2, L32_2)
                    L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2)
                    if L27_2 then
                      L28_2 = L10_1.set_in_map
                      L29_2 = A0_2.interact_tiles
                      L30_2 = L26_2
                      L31_2 = L27_2
                      L32_2 = L14_2
                      L28_2(L29_2, L30_2, L31_2, L32_2)
                      L28_2 = table
                      L28_2 = L28_2.insert
                      L29_2 = A0_2.interest_points
                      L30_2 = L27_2
                      L28_2(L29_2, L30_2)
                      A0_2.door = L27_2
                    end
                    L28_2 = L10_1.set_in_map
                    L29_2 = A0_2.map
                    L30_2 = L26_2
                    L31_2 = L22_2.type
                    L32_2 = L14_2
                    L28_2(L29_2, L30_2, L31_2, L32_2)
                  end
                end
              end
            end
          end
        end
      end
      L18_2 = L13_2.bridge_position
      L18_2 = L18_2[3]
      L3_2[1] = L18_2
      L18_2 = L13_2.bridge_position
      L18_2 = L18_2[4]
      L3_2[2] = L18_2
    end
  end
  A0_2.map_positions = L2_2
end

L16_1.init_map = L19_1

function L19_1(A0_2, A1_2)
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
  L2_2 = A0_2.completed_poi
  if not L2_2 then
    L2_2 = 0
  end
  L2_2 = L2_2 + 1
  A0_2.completed_poi = L2_2
  L2_2 = A0_2.completed_poi
  L3_2 = L8_1.depths_chaos_settings
  L3_2 = L3_2.rooms_in_stage
  if L2_2 >= L3_2 then
    L2_2 = A0_2.door
    if L2_2 then
      L2_2 = A0_2.door
      L3_2 = L2_2
      L2_2 = L2_2.set_available
      L2_2(L3_2)
    end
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

L16_1.point_interact = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2
  L2_2 = A0_2.update_battle_level
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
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
        L14_2 = L11_2.hp
        if L13_2 then
          L15_2 = L13_2.is_dead
          if not L15_2 then
            goto lbl_44
          end
        end
        L16_2 = L11_2
        L15_2 = L11_2.add_must_die
        L17_2 = L11_2
        L15_2(L16_2, L17_2)
        L16_2 = L11_2
        L15_2 = L11_2.do_die
        L15_2(L16_2)
        goto lbl_89
        ::lbl_44::
        L16_2 = L11_2
        L15_2 = L11_2.is_hero
        L15_2 = L15_2(L16_2)
        if L15_2 then
          L16_2 = L11_2
          L15_2 = L11_2.is_alive
          L15_2 = L15_2(L16_2)
          if not L15_2 then
            L15_2 = L11_2.state
            L16_2 = L9_1.unit_state
            L16_2 = L16_2.birth
            if L15_2 ~= L16_2 then
              goto lbl_71
            end
          end
          L15_2 = L11_2.proto
          L16_2 = L13_2.hp_percent
          L15_2.hp_percent = L16_2
          L15_2 = L11_2.proto
          L16_2 = L13_2.mp_percent
          L15_2.mp_percent = L16_2
          L11_2.hp_inited = nil
          L15_2 = L11_2.update_level
          if L15_2 then
            L16_2 = L11_2
            L15_2 = L11_2.update_level
            L17_2 = L13_2
            L15_2(L16_2, L17_2)
          end
          goto lbl_89
          ::lbl_71::
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L6_2
          L17_2 = {}
          L17_2.unit = L11_2
          L17_2.proto = L13_2
          L15_2(L16_2, L17_2)
        else
          L16_2 = L11_2
          L15_2 = L11_2.is_pet
          L15_2 = L15_2(L16_2)
          if L15_2 then
            L15_2 = L11_2.update_level
            if L15_2 then
              L16_2 = L11_2
              L15_2 = L11_2.update_level
              L17_2 = L13_2
              L15_2(L16_2, L17_2)
            end
          end
        end
        ::lbl_89::
        L15_2 = math
        L15_2 = L15_2.floor
        L16_2 = L11_2.hp
        L16_2 = L16_2 - L14_2
        L16_2 = L16_2 + 0.5
        L15_2 = L15_2(L16_2)
        if 0 < L15_2 then
          L17_2 = L11_2
          L16_2 = L11_2.add_info_popup
          L18_2 = {}
          L18_2.field = "cure"
          L19_2 = "+"
          L20_2 = L15_2
          L19_2 = L19_2 .. L20_2
          L18_2.str = L19_2
          L16_2(L17_2, L18_2)
          L17_2 = L11_2
          L16_2 = L11_2.add_effect
          L18_2 = {}
          L19_2 = L8_1.effects
          L19_2 = L19_2.by_name
          L19_2 = L19_2.heal_plus
          L18_2.def = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  if L4_2 then
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.unit
      L14_2 = L12_2
      L13_2 = L12_2.do_reborn_in_battle
      L15_2 = {}
      L16_2 = L4_2.position
      L16_2 = L16_2[1]
      L17_2 = L4_2.position
      L17_2 = L17_2[2]
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L13_2(L14_2, L15_2)
      L13_2 = L12_2.update_level
      if L13_2 then
        L14_2 = L12_2
        L13_2 = L12_2.update_level
        L15_2 = L11_2.proto
        L13_2(L14_2, L15_2)
      end
      L14_2 = A0_2
      L13_2 = A0_2.add_unit
      L15_2 = L12_2
      L16_2 = true
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = A0_2.delegate
      if L13_2 then
        L13_2 = A0_2.delegate
        L14_2 = L13_2
        L13_2 = L13_2.add_unit
        L15_2 = L12_2
        L16_2 = true
        L13_2(L14_2, L15_2, L16_2)
      end
      L14_2 = L12_2
      L13_2 = L12_2.do_idle
      L13_2(L14_2)
    end
  end
  L7_2 = A0_2.delegate
  if L7_2 then
    L7_2 = A0_2.delegate
    L8_2 = L7_2
    L7_2 = L7_2.update_levels
    L7_2(L8_2)
  end
end

L16_1.update_units_in_battle = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.foreach_alive_unit
  L4_2 = L9_1.camp
  L4_2 = L4_2.both
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.self_camp
    L7_2 = A0_2.player_camp
    if L6_2 == L7_2 then
      L6_2 = L5_2.config
      L6_2 = L6_2.is_summoned
      if not L6_2 then
        L7_2 = L5_2
        L6_2 = L5_2.get_hp_percent
        L6_2 = L6_2(L7_2)
        L8_2 = L5_2
        L7_2 = L5_2.get_mp_percent
        L7_2 = L7_2(L8_2)
        L8_2 = L0_1.copy
        L9_2 = L5_2.proto
        L8_2 = L8_2(L9_2)
        L10_2 = A0_2
        L9_2 = A0_2.patch_unit_proto
        L11_2 = L8_2
        L12_2 = A1_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L8_2 = L9_2
        L5_2.hp_inited = false
        L8_2.hp_percent = L6_2
        L8_2.mp_percent = L7_2
        L10_2 = L5_2
        L9_2 = L5_2.is_hero
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L5_2
          L9_2 = L5_2.is_alive
          L9_2 = L9_2(L10_2)
          if not L9_2 then
            L9_2 = L5_2.state
            L10_2 = L9_1.unit_state
            L10_2 = L10_2.birth
          end
          if L9_2 == L10_2 then
            L9_2 = L5_2.update_level
            if L9_2 then
              L10_2 = L5_2
              L9_2 = L5_2.update_level
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
            end
          end
        else
          L10_2 = L5_2
          L9_2 = L5_2.is_pet
          L9_2 = L9_2(L10_2)
          if L9_2 then
            L9_2 = L5_2.update_level
            if L9_2 then
              L10_2 = L5_2
              L9_2 = L5_2.update_level
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
            end
          end
        end
        L10_2 = L5_2
        L9_2 = L5_2.add_effect
        L11_2 = {}
        L12_2 = L8_1.effects
        L12_2 = L12_2.by_name
        L12_2 = L12_2.HeroMech_epic1_sp5_fx
        L11_2.def = L12_2
        L9_2(L10_2, L11_2)
        L10_2 = L5_2
        L9_2 = L5_2.add_info_popup
        L11_2 = {}
        L11_2.field = "action"
        L11_2.key = "depths_chaos_battle.level_up"
        L9_2(L10_2, L11_2)
      end
    end
  end
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L2_2 = L2_2.ui
    if L2_2 then
      L2_2 = A0_2.delegate
      L2_2 = L2_2.ui
      L2_2 = L2_2.update_levels
      if L2_2 then
        L2_2 = A0_2.delegate
        L2_2 = L2_2.ui
        L3_2 = L2_2
        L2_2 = L2_2.update_levels
        L2_2(L3_2)
      end
    end
  end
end

L16_1.update_units_level_in_battle = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._context
  L3_2 = L3_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2.do_path_unit_proto
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L16_1.patch_unit_proto = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2.heroes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_unit
    L9_2 = L6_2.unit_id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.level
    L6_2.level = L8_2
    L8_2 = L7_2.rank
    L6_2.rank = L8_2
  end
  L2_2 = A0_2.unit_create_config
  L1_2.unit_create_config = L2_2
  L2_2 = A0_2.boss_create_config
  L1_2.boss_create_config = L2_2
  L2_2 = A0_2.random_seed
  L1_2.seed = L2_2
  L2_2 = A0_2.result_code
  L1_2.result = L2_2
  L2_2 = A0_2._unused_alive
  if L2_2 then
    L2_2 = ipairs
    L3_2 = L1_2.heroes
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2.unit_type
      L8_2 = L9_1.unit_type
      L8_2 = L8_2.pet
      if L7_2 == L8_2 then
        L7_2 = L6_2.is_dead
        if L7_2 then
          L6_2.is_dead = false
          L6_2.unused = true
          break
        end
      end
    end
  end
  L2_2 = {}
  L1_2.waves = L2_2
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
  L2_2 = A0_2.killed_monsters
  L1_2.killed_monsters = L2_2
  L2_2 = A0_2.crystals_collected
  if L2_2 then
    L2_2 = A0_2.crystals_collected
    if 0 < L2_2 then
      L2_2 = A0_2.crystals_collected
      L1_2.crystals_collected = L2_2
    end
  end
  L2_2 = A0_2.battle_def
  L2_2 = L2_2.goblin
  if L2_2 then
    L2_2 = {}
    L3_2 = A0_2.battle_def
    L3_2 = L3_2.goblin
    L2_2.type = L3_2
    L3_2 = A0_2.collectable_goblin_win
    L2_2.win = L3_2
    L1_2.goblin = L2_2
  end
  return L1_2
end

L16_1.get_log = L19_1

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.killed_monsters
  L2_2 = L2_2 - A1_2
  A0_2.killed_monsters = L2_2
  L2_2 = A0_2.killed_monsters
  if L2_2 < 0 then
    A0_2.killed_monsters = 0
  end
end

L16_1.on_monsters_exp_add = L19_1

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.crystals_collected
  L2_2 = L2_2 - A1_2
  A0_2.crystals_collected = L2_2
  L2_2 = A0_2.crystals_collected
  if L2_2 < 0 then
    A0_2.crystals_collected = 0
  end
end

L16_1.on_crystals_add = L19_1
L19_1 = L0_1.class
L20_1 = L3_1
L19_1 = L19_1(L20_1)

function L20_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.update_arena_enemies
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.do_die
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L19_1.do_die = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L19_1
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

L16_1.create_arena_monster_unit = L20_1

function L20_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._arena_enemies_counter
  if L2_2 then
    L2_2 = A1_2.config
    L2_2 = L2_2.is_summoned
    if not L2_2 then
      L2_2 = A0_2._arena_enemies_counter
      L2_2 = L2_2 - 1
      A0_2._arena_enemies_counter = L2_2
    end
  end
end

L16_1.update_arena_enemies = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2, L44_2, L45_2, L46_2, L47_2, L48_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "depths_chaos: start arena battle"
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.battle_def
  L3_2 = L3_2.generate_params
  L4_2 = A0_2.battle_def
  L4_2 = L4_2.seed
  L5_2 = 100500 * A1_2
  L4_2 = L4_2 + L5_2
  L5_2 = L11_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = tonumber
  L7_2 = A0_2._point
  L7_2 = L7_2.quality
  L6_2 = L6_2(L7_2)
  L7_2 = L8_1.depths_chaos_battle_arena
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L7_2 = L8_1.depths_chaos_battle_arena
    L7_2 = L7_2.by_id
    L7_2 = L7_2[1]
  end
  L8_2 = L7_2.waves
  L9_2 = L7_2.mobs
  A0_2._arena_battle_def = L7_2
  L10_2 = L8_2 * L9_2
  A0_2._arena_enemies_counter = L10_2
  L10_2 = A2_2.island_id
  L11_2 = L10_1.island_size
  L12_2 = math
  L12_2 = L12_2.ceil
  L13_2 = L9_2 ^ 0.5
  L12_2 = L12_2(L13_2)
  L13_2 = A0_2.map_positions
  L13_2 = L13_2[L10_2]
  L14_2 = nil
  L15_2 = nil
  L16_2 = A0_2.battle_def
  L16_2 = L16_2.waves
  L16_2 = L16_2[L10_2]
  if L16_2 then
    L17_2 = L16_2.monster_packs
    if L17_2 then
      L17_2 = L16_2.monster_packs
      L17_2 = L17_2[1]
      if L17_2 then
        L17_2 = L16_2.monster_packs
        L17_2 = L17_2[1]
        L18_2 = L10_1.grid_to_iso
        L19_2 = L13_2[1]
        L20_2 = L17_2.position
        L20_2 = L20_2[1]
        L19_2 = L19_2 + L20_2
        L20_2 = L13_2[2]
        L21_2 = L17_2.position
        L21_2 = L21_2[2]
        L20_2 = L20_2 + L21_2
        L18_2 = L18_2(L19_2, L20_2)
        L14_2 = L18_2
        L18_2 = {}
        L19_2 = L13_2[1]
        L20_2 = L17_2.position
        L20_2 = L20_2[1]
        L19_2 = L19_2 + L20_2
        L20_2 = math
        L20_2 = L20_2.floor
        L21_2 = L12_2 / 2
        L20_2 = L20_2(L21_2)
        L19_2 = L19_2 - L20_2
        L20_2 = L13_2[2]
        L21_2 = L17_2.position
        L21_2 = L21_2[2]
        L20_2 = L20_2 + L21_2
        L21_2 = math
        L21_2 = L21_2.floor
        L22_2 = L12_2 / 2
        L21_2 = L21_2(L22_2)
        L20_2 = L20_2 - L21_2
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        L20_2 = A0_2
        L19_2 = A0_2.create_initial_positions
        L21_2 = L18_2
        L22_2 = L12_2
        L23_2 = L12_2
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L15_2 = L19_2
    end
  end
  else
    L17_2 = L10_1.grid_to_iso
    L18_2 = L13_2[1]
    L18_2 = L18_2 + 0
    L19_2 = L13_2[2]
    L19_2 = L19_2 + 0
    L17_2 = L17_2(L18_2, L19_2)
    L14_2 = L17_2
    L17_2 = {}
    L18_2 = L13_2[1]
    L18_2 = L18_2 + 0
    L19_2 = L13_2[2]
    L19_2 = L19_2 + 0
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L19_2 = A0_2
    L18_2 = A0_2.create_initial_positions
    L20_2 = L17_2
    L21_2 = L12_2
    L22_2 = L12_2
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
    L15_2 = L18_2
  end
  L17_2 = {}
  L18_2 = L13_2[1]
  L19_2 = L11_2 + 1
  L19_2 = L19_2 / 2
  L18_2 = L18_2 + L19_2
  L17_2[1] = L18_2
  L18_2 = L13_2[2]
  L19_2 = L11_2 + 1
  L19_2 = L19_2 / 2
  L18_2 = L18_2 + L19_2
  L17_2[2] = L18_2
  L18_2 = {}
  L19_2 = {}
  L20_2 = L14_2[1]
  L21_2 = L14_2[2]
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L18_2.position = L19_2
  L18_2.radius = 350
  L18_2.patrol_radius = 200
  L19_2 = {}
  L20_2 = L10_1.grid_to_iso
  L21_2 = L17_2[1]
  L22_2 = L17_2[2]
  L20_2 = L20_2(L21_2, L22_2)
  L19_2.center_position = L20_2
  L19_2.anchor = L18_2
  L20_2 = {}
  L19_2.monsters = L20_2
  L20_2 = L3_2.level_from
  L21_2 = L3_2.level_to
  if not L21_2 then
    L22_2 = L8_1.depths_chaos_team_levels
    L22_2 = L22_2.by_level_sorted
    L23_2 = L8_1.depths_chaos_team_levels
    L23_2 = L23_2.by_level_sorted
    L23_2 = #L23_2
    L22_2 = L22_2[L23_2]
    L21_2 = L22_2.max_unit_level
  end
  L23_2 = L5_2
  L22_2 = L5_2.random
  L24_2 = L20_2 or L24_2
  if not L20_2 then
    L24_2 = 1
  end
  L25_2 = L21_2 or L25_2
  if not L21_2 then
    L25_2 = 1
  end
  L22_2 = L22_2(L23_2, L24_2, L25_2)
  L23_2 = A0_2.battle_def
  L23_2 = L23_2.min_level
  if L23_2 then
    L23_2 = math
    L23_2 = L23_2.max
    L24_2 = L22_2
    L25_2 = A0_2.battle_def
    L25_2 = L25_2.min_level
    L23_2 = L23_2(L24_2, L25_2)
    L22_2 = L23_2
  end
  L23_2 = {}
  L23_2.is_monster = true
  L23_2.is_boss = false
  L24_2 = A0_2.unit_create_config
  L24_2 = L24_2.hp_mod
  L23_2.hp_mod = L24_2
  L24_2 = A0_2.unit_create_config
  L24_2 = L24_2.pd_mod
  L23_2.pd_mod = L24_2
  L23_2.size_mod = 1
  L24_2 = L3_2.enemies_variants
  L25_2 = 1
  L26_2 = L8_2
  L27_2 = 1
  for L28_2 = L25_2, L26_2, L27_2 do
    L29_2 = {}
    L31_2 = L5_2
    L30_2 = L5_2.random
    L32_2 = 1
    L33_2 = #L24_2
    L30_2 = L30_2(L31_2, L32_2, L33_2)
    L31_2 = L24_2[L30_2]
    L32_2 = L8_1.depths_chaos_room_enemies_variants
    L32_2 = L32_2.by_id
    L32_2 = L32_2[L31_2]
    if not L32_2 then
      L33_2 = L8_1.depths_chaos_room_enemies_variants
      L33_2 = L33_2.by_id
      L32_2 = L33_2[1]
    end
    L33_2 = L32_2.enemies
    L33_2 = #L33_2
    L34_2 = math
    L34_2 = L34_2.floor
    L35_2 = L9_2 / L33_2
    L34_2 = L34_2(L35_2)
    L35_2 = 1
    L36_2 = 1
    L37_2 = L32_2.enemies
    L37_2 = L37_2[L36_2]
    L38_2 = 1
    L39_2 = L9_2
    L40_2 = 1
    for L41_2 = L38_2, L39_2, L40_2 do
      if L34_2 < L35_2 then
        L42_2 = L32_2.enemies
        L43_2 = L36_2 + 1
        L42_2 = L42_2[L43_2]
        if L42_2 then
          L36_2 = L36_2 + 1
          L42_2 = L32_2.enemies
          L37_2 = L42_2[L36_2]
          L35_2 = 1
        end
      end
      L42_2 = {}
      L43_2 = L37_2.id
      L42_2.id = L43_2
      L42_2.level = L22_2
      L42_2.mp = 0
      L44_2 = A0_2
      L43_2 = A0_2.create_arena_monster_unit
      L45_2 = L42_2
      L46_2 = L23_2
      L43_2 = L43_2(L44_2, L45_2, L46_2)
      L29_2[L41_2] = L43_2
      L43_2._arena_battle = true
      L44_2 = A0_2.battle_def
      L44_2 = L44_2.exp
      L43_2.exp = L44_2
      L45_2 = L43_2
      L44_2 = L43_2.set_camp
      L46_2 = L9_1.camp
      L46_2 = L46_2.right
      L44_2(L45_2, L46_2)
      L45_2 = L43_2
      L44_2 = L43_2.set_anchor
      L46_2 = L18_2
      L44_2(L45_2, L46_2)
      L44_2 = A0_2.rand
      L45_2 = L44_2
      L44_2 = L44_2.rand
      L44_2 = L44_2(L45_2)
      L45_2 = {}
      L46_2 = L15_2[L41_2]
      L46_2 = L46_2[1]
      L47_2 = L10_1.tile_size
      L47_2 = L47_2 * L44_2
      L46_2 = L46_2 + L47_2
      L47_2 = L15_2[L41_2]
      L47_2 = L47_2[2]
      L48_2 = L10_1.tile_size
      L48_2 = L48_2 * L44_2
      L47_2 = L47_2 + L48_2
      L45_2[1] = L46_2
      L45_2[2] = L47_2
      L43_2.position = L45_2
      L35_2 = L35_2 + 1
    end
    L38_2 = L19_2.monsters
    L38_2[L28_2] = L29_2
  end
  A0_2.arena_oppponents = L19_2
  A0_2.arena_opponent_pack_id = 0
end

L16_1.on_arena_start = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.arena_opponent_pack_id
  L1_2 = L1_2 + 1
  L2_2 = A0_2.arena_oppponents
  L2_2 = L2_2.monsters
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_arena_battle_end
    L5_2 = L9_1.battle_result_code
    L5_2 = L5_2.win
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "depths_chaos: add arena pack"
  L5_2 = L1_2
  L6_2 = #L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = L8_1.effects
  L4_2 = L4_2.by_name
  L4_2 = L4_2.HeroForestWarden_rare_1_Sp2_appear
  L3_2.def = L4_2
  L3_2.external = true
  L3_2.shader_finish = true
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_unit
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.reset
    L9_2(L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.register_unit
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.right_info_list
    L11_2 = {}
    L12_2 = L8_2.def
    L12_2 = L12_2.id
    L11_2.id = L12_2
    L12_2 = L8_2.stars
    L11_2.stars = L12_2
    L12_2 = L8_2.rank
    L11_2.rank = L12_2
    L12_2 = L8_2.level
    L11_2.level = L12_2
    L12_2 = L8_2.unit_id
    L11_2.unit_id = L12_2
    L12_2 = math
    L12_2 = L12_2.ceil
    L13_2 = L8_2.gs
    L12_2 = L12_2(L13_2)
    L11_2.gs = L12_2
    L9_2(L10_2, L11_2)
    L10_2 = L8_2
    L9_2 = L8_2.add_effect
    L11_2 = L3_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = A0_2.alive_monster_packs
  L4_2 = #L4_2
  L4_2 = L4_2 + 1
  L5_2 = A0_2.alive_monster_packs
  L6_2 = {}
  L7_2 = A0_2.arena_oppponents
  L7_2 = L7_2.anchor
  L6_2.anchor = L7_2
  L6_2.monsters = L2_2
  L5_2[L4_2] = L6_2
  L5_2 = A0_2.alive_monster_packs
  L5_2 = L5_2[L4_2]
  A0_2.arena_opponent_pack = L5_2
  A0_2.arena_opponent_pack_id = L1_2
  L6_2 = A0_2
  L5_2 = A0_2.update_nearest_battle
  L5_2(L6_2)
end

L16_1.add_arena_pack_to_battle = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.arena_opponent_pack
  if L1_2 then
    L1_2 = ipairs
    L2_2 = A0_2.arena_opponent_pack
    L2_2 = L2_2.monsters
    if not L2_2 then
      L2_2 = {}
    end
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = true
        return L6_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

L16_1.arena_pack_is_alive = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.arena_oppponents = nil
  A0_2.arena_opponent_pack = nil
  A0_2.arena_opponent_pack_id = nil
  A0_2._arena_enemies_counter = nil
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_arena_battle_end
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L16_1.on_arena_battle_end = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._arena_enemies_counter = nil
  L1_2 = A0_2.arena_opponent_pack
  if L1_2 then
    L1_2 = A0_2.arena_opponent_pack
    L1_2 = L1_2.monsters
    if not L1_2 then
      L1_2 = {}
    end
    L2_2 = #L1_2
    L3_2 = 1
    L4_2 = -1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = L1_2[L5_2]
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.do_die
        L7_2(L8_2)
      end
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.on_arena_battle_end
  L3_2 = L9_1.battle_result_code
  L3_2 = L3_2.lose
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_nearest_battle
  L1_2(L2_2)
end

L16_1.do_interrupt_arena_battle = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.alive_camps
  L3_2 = L9_1.camp
  L3_2 = L3_2.left
  L2_2 = L2_2[L3_2]
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.play_portal_anim
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.play_portal_anim
      L6_2(L7_2)
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_pets_list
  L3_2 = L9_1.camp
  L3_2 = L3_2.left
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = L1_2 or L3_2
  if not L1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.play_portal_anim
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.play_portal_anim
      L7_2(L8_2)
    end
  end
end

L16_1.play_start_portal_anim = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.battle_def
  L1_2 = L1_2.goblin
  if not L1_2 then
    return
  end
  L1_2 = nil
  L2_2 = nil
  L3_2 = {}
  L4_2 = 1
  L5_2 = A0_2.battle_def
  L5_2 = L5_2.waves
  L5_2 = #L5_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.battle_def
    L8_2 = L8_2.waves
    L8_2 = L8_2[L7_2]
    if L8_2 then
      L9_2 = L8_2.monster_packs
      if L9_2 then
        L9_2 = A0_2.anchor_cache
        L9_2 = L9_2[L7_2]
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = {}
        L12_2.anchor = L9_2
        L13_2 = L9_2.position
        L12_2.position = L13_2
        L10_2(L11_2, L12_2)
        L10_2 = #L3_2
        if 3 <= L10_2 then
          break
        end
      end
    end
  end
  L4_2 = L11_1
  L5_2 = A0_2.random_seed
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.random_element
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L1_2 = L5_2.anchor
  L2_2 = L5_2.position
  L6_2 = {}
  L6_2.estimate_rank = true
  L6_2.estimate_skill = true
  L6_2.is_monster = true
  L7_2 = A0_2.battle_def
  L7_2 = L7_2.goblin
  L6_2.goblin_type = L7_2
  L7_2 = A0_2.battle_def
  L7_2 = L7_2.goblin
  if L7_2 == "legend" then
    L7_2 = 156
    if L7_2 then
      goto lbl_59
    end
  end
  L7_2 = 155
  ::lbl_59::
  L8_2 = {}
  L8_2.id = L7_2
  L8_2.level = 1
  L8_2.stars = 1
  L9_2 = L15_1
  L10_2 = L8_2
  L11_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.set_camp
  L12_2 = L9_1.camp
  L12_2 = L12_2.right
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.set_anchor
  L12_2 = L1_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.add_unit
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = {}
  L11_2 = L2_2[1]
  L12_2 = L2_2[2]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.position = L10_2
  A0_2.collectable_goblin = L9_2
end

L16_1.create_goblin = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle_def
  L1_2 = L1_2.goblin
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = L8_1.effects
    L2_2 = L2_2.by_name
    L2_2 = L2_2.HeroAlice_epic_7_sp2_goal
    if L1_2 == "legend" then
      L3_2 = L8_1.effects
      L3_2 = L3_2.by_name
      L2_2 = L3_2.HeroAlice_epic_1_sp2_goal
    end
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L5_2.def = L2_2
    L6_2 = A0_2.collectable_goblin
    L6_2 = L6_2.position
    L5_2.origin = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.on_goblin_win
    L3_2(L4_2)
  end
  A0_2.collectable_goblin_win = true
  A0_2.collectable_goblin = nil
end

L16_1.on_goblin_die = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = A0_2.player_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.config
    L5_2 = L5_2.is_summoned
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.add_must_die
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L4_2.is_death_with_effect = true
      L6_2 = L4_2
      L5_2 = L4_2.do_die
      L5_2(L6_2)
    end
  end
end

L16_1.kill_summoned_units = L20_1
return L16_1
