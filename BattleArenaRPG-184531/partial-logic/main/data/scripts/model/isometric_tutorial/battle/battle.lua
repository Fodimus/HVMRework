-- Partial decompilation of the published client. See the omissions in this file.
-- Verified full bytecode listing: ../../../../../../../decompiled/disassembly/main/data/scripts/model/isometric_tutorial/battle/battle.lua.disasm

local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.depths_chaos_battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_tutorial.battle.monster_unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_tutorial.battle.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_tutorial.battle.battle_unit"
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
L10_1 = "model.isometric_tutorial.chest"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.isometric_tutorial.persistent_chest"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.isometric_tutorial.equipment_chest"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.isometric_battle.task_point"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.isometric_tutorial.interest_point"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.isometric_tutorial.battle.barricade"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.isometric_battle.rune_point"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L17_1 = {}
L18_1 = 7
L19_1 = 6
L17_1[1] = L18_1
L17_1[2] = L19_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L16_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  A0_2.money = 0
  L4_2 = {}
  A0_2.active_buffs = L4_2
  L4_2 = {}
  A0_2.active_debuffs = L4_2
  L4_2 = {}
  A0_2.save_killed_monsters = L4_2
  L4_2 = {}
  A0_2.save_killed_battle_monsters = L4_2
end

L16_1._init = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = L5_1.isometric_tutorial_map_config
  return L1_2
end

L16_1.get_map_config = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = L17_1
  return L1_2
end

L16_1.get_start_position = L18_1

function L18_1(A0_2, A1_2)
end

L16_1.init_event_data = L18_1

function L18_1(A0_2, A1_2)
end

L16_1.update_battle_level = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A2_2.random_seed
  L5_2 = L8_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L16_1
  L7_2 = A0_2
  L8_2 = A2_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L8_2 = #L7_2
  L6_2.completed_poi = L8_2
  L6_2.point_id = A1_2
  L9_2 = L6_2
  L8_2 = L6_2.load_battle_options
  L11_2 = L6_2
  L10_2 = L6_2.load_user_battle_options
  L12_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = nil
  L8_2(L9_2, L10_2, L11_2)
  L6_2.random_seed = L4_2
  L6_2.isometric_type = "tutorial"
  L8_2 = {}
  L6_2.additional_quest_objects = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.setup_battle
  L10_2 = A3_2
  L8_2(L9_2, L10_2)
  return L6_2
end

L16_1.create = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1
  L3_2 = A1_2
  L4_2 = {}
  return L2_2(L3_2, L4_2)
end

L16_1.create_left_unit = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = {}
  end
  L2_2 = L2_2.start_island
  if not L2_2 then
    L2_2 = 1
  end
  A0_2.wave_id = L2_2
  L3_2 = A0_2.alive_camps
  L4_2 = L6_1.camp
  L4_2 = L4_2.right
  L5_2 = {}
  L3_2[L4_2] = L5_2
  L3_2 = {}
  A0_2.right_info_list = L3_2
  L3_2 = {}
  A0_2.alive_monster_packs = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.init_map
  L5_2 = A1_2.complete
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_right_camp
  L5_2 = nil
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.delegate
  if L3_2 then
    L3_2 = A0_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.map_render
    L3_2(L4_2)
  end
end

L16_1.setup_battle = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L16_1.baseclass
  L2_2 = L2_2.update_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_right_camp_update
    L2_2(L3_2)
  end
end

L16_1.update_right_camp = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.wave_id
  L2_2 = A0_2.bridge_exit
  L2_2 = L2_2[L1_2]
  L3_2 = nil
  L4_2 = nil
  if L2_2 then
    L5_2 = A0_2.map_positions
    L6_2 = L1_2 - 1
    L3_2 = L5_2[L6_2]
    L5_2 = {}
    L6_2 = L2_2[1]
    L7_2 = L2_2[2]
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2 = L5_2
  else
    L5_2 = A0_2.map_positions
    L3_2 = L5_2[L1_2]
    L6_2 = A0_2
    L5_2 = A0_2.get_start_position
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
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
        L12_2 = {}
        L13_2 = L11_2.position
        L13_2 = L13_2[1]
        L14_2 = L11_2.position
        L14_2 = L14_2[2]
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.prev_position = L12_2
      end
    end
    L6_2 = L6_2 + 1
  end
end

L16_1.reset_unit_positions = L18_1

function L18_1(A0_2)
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
    L3_2 = L6_1.battle_result_code
    L3_2 = L3_2.lose
    L1_2(L2_2, L3_2)
  end
end

L16_1.process_end_conditions = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = math
  L1_2 = L1_2.huge
  L2_2 = nil
  L3_2 = A0_2.main_hero
  if L3_2 then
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
      L12_2 = L8_2.anchor
      L12_2 = L12_2.radius
      if L1_2 > L11_2 then
        L13_2 = L12_2 * L12_2
        if L11_2 < L13_2 then
          L1_2 = L11_2
          L2_2 = L8_2
        end
      end
    end
  end
  if L2_2 then
    A0_2.last_nearest_pack = L2_2
  end
  L3_2 = A0_2.prev_pack
  if L2_2 ~= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_right_camp
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    A0_2.prev_pack = L2_2
  end
end

L16_1.update_nearest_battle = L18_1

function L18_1(A0_2, A1_2, A2_2)
  -- The decompiler could not reconstruct this function. Refer to the full listing above.
  -- Original prototype main/f12, listing line 676, source lines 153-169.
  error("Unrecovered function: on_collect_item", 2)
end

L16_1.on_collect_item = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2
  L2_2 = {}
  A0_2.map = L2_2
  L2_2 = {}
  A0_2.interact_tiles = L2_2
  L2_2 = {}
  L3_2 = {}
  A0_2.task_points = L3_2
  A0_2.interest_points = L2_2
  L2_2 = {}
  A0_2.map_positions = L2_2
  L2_2 = {}
  A0_2.map_configs = L2_2
  L2_2 = {}
  L3_2 = {}
  A0_2.bridge_exit = L3_2
  A0_2.anchor_cache = L2_2
  L2_2 = {}
  A0_2.collectables = L2_2
  L2_2 = {}
  A0_2.collectables_chest = L2_2
  L2_2 = {}
  A0_2.enemy_defend_zone = L2_2
  L2_2 = {}
  L3_2 = {}
  A0_2.ally_battle_units = L3_2
  A0_2.enemy_battle_units = L2_2
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.wave_id
  if not L3_2 then
    L3_2 = 1
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_map_config
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.by_id_sorted
  if L5_2 then
    L6_2 = #L5_2
    if L6_2 ~= 0 then
      goto lbl_43
    end
  end
  do return end
  ::lbl_43::
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2
    L14_2 = A0_2
    L13_2 = A0_2.get_map_position
    L15_2 = L12_2
    L16_2 = L10_2
    L17_2 = L6_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = A0_2.map_positions
    L14_2[L10_2] = L13_2
    L14_2 = L7_1.grid_to_iso
    L15_2 = L13_2[1]
    L16_2 = L17_1[1]
    L15_2 = L15_2 + L16_2
    L16_2 = L13_2[2]
    L17_2 = L17_1[2]
    L16_2 = L16_2 + L17_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = {}
    L16_2 = {}
    L17_2 = L14_2[1]
    L18_2 = L14_2[2]
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L15_2.position = L16_2
    L16_2 = L5_1.isometric_tutorial_battle_settings
    L16_2 = L16_2.anchor_radius
    L15_2.radius = L16_2
    L16_2 = L5_1.isometric_tutorial_battle_settings
    L16_2 = L16_2.patrol_radius
    L15_2.patrol_radius = L16_2
    L15_2.island_id = L10_2
    L16_2 = A0_2.anchor_cache
    L16_2[L10_2] = L15_2
    if L6_2 then
      L17_2 = A0_2
      L16_2 = A0_2.place_bridge_between_islands
      L18_2 = L12_2
      L19_2 = L6_2
      L20_2 = L10_2
      L16_2(L17_2, L18_2, L19_2, L20_2)
    end
    L17_2 = A0_2
    L16_2 = A0_2.create_map_elements
    L18_2 = L12_2
    L19_2 = L13_2
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = L2_2.collectable
    if not L16_2 then
      L16_2 = {}
    end
    L16_2 = L16_2[L10_2]
    if not L16_2 then
      L16_2 = {}
    end
    L17_2 = L2_2.chests
    if not L17_2 then
      L17_2 = {}
    end
    L17_2 = L17_2[L10_2]
    if not L17_2 then
      L17_2 = {}
    end
    L19_2 = A0_2
    L18_2 = A0_2.create_collectables
    L20_2 = L12_2
    L21_2 = L13_2
    L22_2 = L10_2
    L23_2 = {}
    L23_2.chests = L17_2
    L23_2.collectable = L16_2
    L18_2(L19_2, L20_2, L21_2, L22_2, L23_2)
    L18_2 = L2_2.enemy
    if not L18_2 then
      L18_2 = {}
    end
    L18_2 = L18_2[L10_2]
    if not L18_2 then
      L18_2 = {}
    end
    L20_2 = A0_2
    L19_2 = A0_2.create_enemys
    L21_2 = L12_2
    L22_2 = L10_2
    L23_2 = L18_2
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
    if L19_2 then
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = A0_2.enemy_defend_zone
      L22_2 = {}
      L22_2.map_position = L13_2
      L22_2.defend = L19_2
      L20_2(L21_2, L22_2)
    end
    L20_2 = L12_2.points_of_interest
    if L20_2 then
      L21_2 = L2_2.interest
      if not L21_2 then
        L21_2 = {}
      end
      L21_2 = L21_2[L10_2]
      if not L21_2 then
        L21_2 = {}
      end
      L22_2 = ipairs
      L23_2 = L20_2.by_id_sorted
      L22_2, L23_2, L24_2 = L22_2(L23_2)
      for L25_2, L26_2 in L22_2, L23_2, L24_2 do
        L27_2 = L26_2.id
        L27_2 = L21_2[L27_2]
        if L27_2 then
        else
          L27_2 = L26_2.type
          if L27_2 == "battle_unit" then
            L27_2 = 111
            L28_2 = L26_2.extra
            if L28_2 then
              L28_2 = L5_1.isometric_tutorial_battles
              L28_2 = L28_2.by_id
              L29_2 = L26_2.extra
              L28_2 = L28_2[L29_2]
              L29_2 = L28_2.waves
              L30_2 = L28_2.waves
              L30_2 = #L30_2
              L29_2 = L29_2[L30_2]
              L30_2 = ipairs
              L31_2 = L29_2.monsters
              L30_2, L31_2, L32_2 = L30_2(L31_2)
              for L33_2, L34_2 in L30_2, L31_2, L32_2 do
                L35_2 = L29_2.boss_position
                if L35_2 == L33_2 then
                  L27_2 = L34_2.id
                  break
                end
              end
            end
            L28_2 = {}
            L28_2.id = L27_2
            L28_2.level = 1
            L28_2.stars = 1
            L29_2 = L26_2.id
            L28_2.config_id = L29_2
            L28_2.island_id = L10_2
            L29_2 = {}
            L29_2.is_monster = true
            L29_2.is_boss = false
            L30_2 = L26_2.extra
            L29_2.battle_id = L30_2
            L29_2.size_mod = 1.5
            L30_2 = A0_2.isometric_type
            L29_2.isometric_type = L30_2
            L30_2 = L4_1
            L31_2 = L28_2
            L32_2 = L29_2
            L30_2 = L30_2(L31_2, L32_2)
            L30_2._interest_type = "battle_unit"
            L31_2 = L7_1.vec_sum
            L32_2 = L26_2.position
            L33_2 = L13_2
            L31_2 = L31_2(L32_2, L33_2)
            L33_2 = L30_2
            L32_2 = L30_2.set_camp
            L34_2 = L6_1.camp
            L34_2 = L34_2.right
            L32_2(L33_2, L34_2)
            L32_2 = L7_1.grid_to_iso
            L33_2 = L31_2[1]
            L34_2 = L31_2[2]
            L32_2 = L32_2(L33_2, L34_2)
            L30_2.position = L32_2
            L32_2 = {}
            L33_2 = {}
            L32_2.monsters = L33_2
            L33_2 = {}
            L34_2 = L15_2.island_id
            L33_2.island_id = L34_2
            L34_2 = L15_2.patrol_radius
            L33_2.patrol_radius = L34_2
            L34_2 = L15_2.radius
            L33_2.radius = L34_2
            L34_2 = {}
            L35_2 = L30_2.position
            L35_2 = L35_2[1]
            L36_2 = L30_2.position
            L36_2 = L36_2[2]
            L34_2[1] = L35_2
            L34_2[2] = L36_2
            L33_2.position = L34_2
            L32_2.anchor = L33_2
            L33_2 = A0_2.alive_monster_packs
            L34_2 = A0_2.alive_monster_packs
            L34_2 = #L34_2
            L34_2 = L34_2 + 1
            L33_2[L34_2] = L32_2
            L33_2 = table
            L33_2 = L33_2.insert
            L34_2 = L32_2.monsters
            L35_2 = L30_2
            L33_2(L34_2, L35_2)
            L33_2 = table
            L33_2 = L33_2.insert
            L34_2 = A0_2.interest_points
            L35_2 = L30_2
            L33_2(L34_2, L35_2)
            L34_2 = A0_2
            L33_2 = A0_2.add_unit
            L35_2 = L30_2
            L36_2 = false
            L33_2(L34_2, L35_2, L36_2)
            L34_2 = A0_2
            L33_2 = A0_2.register_unit
            L35_2 = L30_2
            L33_2(L34_2, L35_2)
            L33_2 = A0_2.enemy_battle_units
            L33_2 = L33_2[L10_2]
            if not L33_2 then
              L33_2 = A0_2.enemy_battle_units
              L34_2 = {}
              L33_2[L10_2] = L34_2
            end
            L33_2 = table
            L33_2 = L33_2.insert
            L34_2 = A0_2.enemy_battle_units
            L34_2 = L34_2[L10_2]
            L35_2 = L30_2
            L33_2(L34_2, L35_2)
          else
            L27_2 = L26_2.type
            if L27_2 == "battle_tower" then
              L27_2 = L5_1.depths_chaos_interest_point
              L27_2 = L27_2.by_type
              L28_2 = L26_2.type
              L27_2 = L27_2[L28_2]
              L28_2 = L27_2[1]
              L29_2 = true
              L30_2 = L7_1.vec_sum
              L31_2 = L26_2.position
              L32_2 = L13_2
              L30_2 = L30_2(L31_2, L32_2)
              L31_2 = {}
              L32_2 = L28_2.size
              L31_2.size = L32_2
              L32_2 = L26_2.position
              L31_2.position = L32_2
              L32_2 = L7_1.grid_to_iso
              L33_2 = L30_2[1]
              L34_2 = L30_2[2]
              L32_2 = L32_2(L33_2, L34_2)
              L33_2 = {}
              L33_2.type = "battle_tower"
              L34_2 = {}
              L35_2 = 340
              L36_2 = 1075
              L34_2[1] = L35_2
              L34_2[2] = L36_2
              L33_2.origin = L34_2
              L33_2.animation = "battle_tower"
              L34_2 = {}
              L35_2 = 4
              L36_2 = 4
              L34_2[1] = L35_2
              L34_2[2] = L36_2
              L33_2.size = L34_2
              L28_2 = L33_2
              L33_2 = L13_1
              L34_2 = {}
              L34_2.def = L28_2
              L35_2 = L26_2.extra
              L34_2.poi_id = L35_2
              L34_2.is_poi_available = L29_2
              L34_2.island_id = L10_2
              L35_2 = A0_2
              L36_2 = L32_2
              L33_2 = L33_2(L34_2, L35_2, L36_2)
              if L33_2 then
                L33_2._interest_type = "battle_tower"
                L34_2 = table
                L34_2 = L34_2.insert
                L35_2 = A0_2.interest_points
                L36_2 = L33_2
                L34_2(L35_2, L36_2)
              end
              L34_2 = L7_1.set_in_map
              L35_2 = A0_2.map
              L36_2 = L31_2
              L37_2 = L26_2.type
              L38_2 = L13_2
              L34_2(L35_2, L36_2, L37_2, L38_2)
            else
              L27_2 = L26_2.type
              if L27_2 == "task_point" then
                if L10_2 >= L3_2 then
                  L27_2 = L7_1.vec_sum
                  L28_2 = L26_2.position
                  L29_2 = L13_2
                  L27_2 = L27_2(L28_2, L29_2)
                  L28_2 = L7_1.grid_to_iso
                  L29_2 = L27_2[1]
                  L30_2 = L27_2[2]
                  L28_2 = L28_2(L29_2, L30_2)
                  L29_2 = {}
                  L30_2 = {}
                  L31_2 = {}
                  L32_2 = 1
                  L33_2 = 1
                  L31_2[1] = L32_2
                  L31_2[2] = L33_2
                  L30_2.size = L31_2
                  L30_2.position = L28_2
                  L31_2 = L5_1
                  L32_2 = L31_2
                  L31_2 = L31_2.get_extra_data
                  L33_2 = L26_2
                  L31_2 = L31_2(L32_2, L33_2)
                  L30_2.extra_data = L31_2
                  L31_2 = L26_2.position
                  L30_2.grid_pos = L31_2
                  L29_2.def = L30_2
                  L29_2.is_poi_available = true
                  L30_2 = L26_2.extra
                  L29_2.id = L30_2
                  L29_2.island_id = L10_2
                  L30_2 = L12_1
                  L31_2 = L29_2
                  L32_2 = A0_2
                  L33_2 = L28_2
                  L30_2 = L30_2(L31_2, L32_2, L33_2)
                  if L30_2 then
                    L30_2._interest_type = "task_point"
                    L31_2 = table
                    L31_2 = L31_2.insert
                    L32_2 = A0_2.interest_points
                    L33_2 = L30_2
                    L31_2(L32_2, L33_2)
                    L31_2 = table
                    L31_2 = L31_2.insert
                    L32_2 = A0_2.task_points
                    L33_2 = L30_2
                    L31_2(L32_2, L33_2)
                  end
                end
              else
                L27_2 = L26_2.type
                if L27_2 == "ally_unit" then
                  L27_2 = {}
                  L28_2 = L26_2.extra
                  L27_2.id = L28_2
                  L27_2.level = 1
                  L27_2.stars = 1
                  L27_2.island_id = L10_2
                  L28_2 = L26_2.id
                  L27_2.config_id = L28_2
                  L28_2 = {}
                  L28_2.is_monster = true
                  L28_2.is_boss = false
                  L28_2.size_mod = 1
                  L28_2.ally_unit = true
                  L29_2 = L4_1
                  L30_2 = L27_2
                  L31_2 = L28_2
                  L29_2 = L29_2(L30_2, L31_2)
                  L29_2._interest_type = "ally_unit"
                  L30_2 = L7_1.vec_sum
                  L31_2 = L26_2.position
                  L32_2 = L13_2
                  L30_2 = L30_2(L31_2, L32_2)
                  L32_2 = L29_2
                  L31_2 = L29_2.set_camp
                  L33_2 = L6_1.camp
                  L33_2 = L33_2.left
                  L31_2(L32_2, L33_2)
                  L31_2 = L7_1.grid_to_iso
                  L32_2 = L30_2[1]
                  L33_2 = L30_2[2]
                  L31_2 = L31_2(L32_2, L33_2)
                  L29_2.position = L31_2
                  L31_2 = {}
                  L32_2 = {}
                  L31_2.monsters = L32_2
                  L32_2 = {}
                  L33_2 = L15_2.island_id
                  L32_2.island_id = L33_2
                  L33_2 = L15_2.patrol_radius
                  L32_2.patrol_radius = L33_2
                  L33_2 = L15_2.radius
                  L32_2.radius = L33_2
                  L33_2 = {}
                  L34_2 = L29_2.position
                  L34_2 = L34_2[1]
                  L35_2 = L29_2.position
                  L35_2 = L35_2[2]
                  L33_2[1] = L34_2
                  L33_2[2] = L35_2
                  L32_2.position = L33_2
                  L31_2.anchor = L32_2
                  L32_2 = A0_2.alive_monster_packs
                  L33_2 = A0_2.alive_monster_packs
                  L33_2 = #L33_2
                  L33_2 = L33_2 + 1
                  L32_2[L33_2] = L31_2
                  L32_2 = table
                  L32_2 = L32_2.insert
                  L33_2 = L31_2.monsters
                  L34_2 = L29_2
                  L32_2(L33_2, L34_2)
                  L32_2 = table
                  L32_2 = L32_2.insert
                  L33_2 = A0_2.interest_points
                  L34_2 = L29_2
                  L32_2(L33_2, L34_2)
                  L33_2 = A0_2
                  L32_2 = A0_2.add_unit
                  L34_2 = L29_2
                  L35_2 = false
                  L32_2(L33_2, L34_2, L35_2)
                  L33_2 = A0_2
                  L32_2 = A0_2.register_unit
                  L34_2 = L29_2
                  L32_2(L33_2, L34_2)
                  L32_2 = A0_2.ally_battle_units
                  L32_2 = L32_2[L10_2]
                  if not L32_2 then
                    L32_2 = A0_2.ally_battle_units
                    L33_2 = {}
                    L32_2[L10_2] = L33_2
                  end
                  L32_2 = table
                  L32_2 = L32_2.insert
                  L33_2 = A0_2.ally_battle_units
                  L33_2 = L33_2[L10_2]
                  L34_2 = L29_2
                  L32_2(L33_2, L34_2)
                end
              end
            end
          end
        end
      end
    end
    L21_2 = L12_2.bridge_position
    L21_2 = L21_2[3]
    L6_2[1] = L21_2
    L21_2 = L12_2.bridge_position
    L21_2 = L21_2[4]
    L6_2[2] = L21_2
  end
  L7_2 = ipairs
  L8_2 = A0_2.enemy_defend_zone
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = ipairs
    L13_2 = L11_2.defend
    if not L13_2 then
      L13_2 = {}
    end
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L7_1.set_in_map_with_cache
      L18_2 = A0_2.map
      L19_2 = L16_2
      L20_2 = 2
      L21_2 = L11_2.map_position
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = L16_2.unit
      L18_2._defend_cache = L17_2
    end
  end
end

L16_1.init_map = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.map_elements
  if not L3_2 then
    return
  end
  L3_2 = pairs
  L4_2 = A1_2.map_elements
  L4_2 = L4_2.by_id
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    if L8_2 == "floor" then
      L8_2 = L7_1.set_in_map
      L9_2 = A0_2.map
      L10_2 = L7_2
      L11_2 = 0
      L12_2 = A2_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    else
      L8_2 = L7_2.type
      if L8_2 == "block" then
        L8_2 = L7_1.set_in_map
        L9_2 = A0_2.map
        L10_2 = L7_2
        L11_2 = 1
        L12_2 = A2_2
        L8_2(L9_2, L10_2, L11_2, L12_2)
      end
    end
  end
end

L16_1.create_map_elements = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L7_1.tutor_bridge_size
  L6_2 = L7_1.island_size
  if A3_2 then
    L7_2 = A1_2.bridge_position
    L8_2 = A0_2.map_positions
    L9_2 = A2_2 - 1
    L8_2 = L8_2[L9_2]
    L9_2 = A3_2[1]
    if L9_2 then
      L9_2 = A1_2.bridge_down
      if L9_2 then
        L9_2 = L8_2[1]
        if not L9_2 then
          L9_2 = 0
        end
        L10_2 = A3_2[1]
        L9_2 = L9_2 + L10_2
        L10_2 = L7_2[1]
        L9_2 = L9_2 - L10_2
        L4_2[1] = L9_2
        L9_2 = L8_2[2]
        if not L9_2 then
          L9_2 = 0
        end
        L9_2 = L9_2 + L6_2
        L10_2 = L5_2[1]
        L9_2 = L9_2 + L10_2
        L9_2 = L9_2 - 1
        L4_2[2] = L9_2
      else
        L9_2 = L8_2[1]
        if not L9_2 then
          L9_2 = 0
        end
        L9_2 = L9_2 + L6_2
        L10_2 = L5_2[1]
        L9_2 = L9_2 + L10_2
        L9_2 = L9_2 - 1
        L4_2[1] = L9_2
        L9_2 = L8_2[2]
        if not L9_2 then
          L9_2 = 0
        end
        L10_2 = A3_2[2]
        L9_2 = L9_2 + L10_2
        L10_2 = L7_2[2]
        L9_2 = L9_2 - L10_2
        L4_2[2] = L9_2
      end
    end
  end
  return L4_2
end

L16_1.get_map_position = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A2_2[1]
  if not L4_2 then
    return
  end
  L4_2 = L7_1.tutor_bridge_size
  L5_2 = L7_1.island_size
  L6_2 = A0_2.map_positions
  L7_2 = A3_2 - 1
  L6_2 = L6_2[L7_2]
  L7_2 = nil
  L8_2 = A1_2.bridge_down
  if L8_2 then
    L8_2 = {}
    L9_2 = {}
    L10_2 = A2_2[1]
    L11_2 = L5_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.position = L9_2
    L9_2 = {}
    L10_2 = L4_2[2]
    L11_2 = L4_2[1]
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.size = L9_2
    L7_2 = L8_2
    L8_2 = A0_2.bridge_exit
    L9_2 = {}
    L10_2 = L7_2.position
    L10_2 = L10_2[1]
    L11_2 = L7_2.position
    L11_2 = L11_2[2]
    L12_2 = L4_2[1]
    L11_2 = L11_2 + L12_2
    L11_2 = L11_2 - 1
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2[A3_2] = L9_2
  else
    L8_2 = {}
    L9_2 = {}
    L10_2 = L5_2
    L11_2 = A2_2[2]
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.position = L9_2
    L9_2 = {}
    L10_2 = L4_2[1]
    L11_2 = L4_2[2]
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.size = L9_2
    L7_2 = L8_2
    L8_2 = A0_2.bridge_exit
    L9_2 = {}
    L10_2 = L7_2.position
    L10_2 = L10_2[1]
    L11_2 = L4_2[1]
    L10_2 = L10_2 + L11_2
    L10_2 = L10_2 - 1
    L11_2 = L7_2.position
    L11_2 = L11_2[2]
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2[A3_2] = L9_2
  end
  L8_2 = L7_1.set_in_map
  L9_2 = A0_2.map
  L10_2 = L7_2
  L11_2 = 0
  L12_2 = L6_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L16_1.place_bridge_between_islands = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  if not A1_2 then
    return
  end
  L4_2 = A0_2.map_positions
  L4_2 = L4_2[A2_2]
  L5_2 = A0_2.anchor_cache
  L5_2 = L5_2[A2_2]
  L6_2 = {}
  L7_2 = {}
  L7_2.is_monster = true
  L7_2.is_boss = false
  L7_2.size_mod = 1
  L8_2 = nil
  L5_2.island_monsters = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.alive_monster_packs
    L2_3 = #L2_3
    L2_3 = L2_3 + 1
    L3_3 = A0_2.alive_monster_packs
    L3_3[L2_3] = A0_3
    L3_3 = {}
    L4_3 = L5_2.island_id
    L3_3.island_id = L4_3
    L4_3 = L5_2.patrol_radius
    L3_3.patrol_radius = L4_3
    L4_3 = L5_2.radius
    L3_3.radius = L4_3
    L3_3.position = A1_3
    A0_3.anchor = L3_3
  end
  
  L10_2 = ipairs
  L11_2 = A1_2.enemy_units
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.id
    L15_2 = A3_2[L15_2]
    if L15_2 then
    else
      L15_2 = L5_1.units
      L15_2 = L15_2.by_id
      L16_2 = L14_2.unit_id
      L15_2 = L15_2[L16_2]
      if not L15_2 then
        L15_2 = log
        L15_2 = L15_2.warning
        L16_2 = "Unit info missing for id:"
        L17_2 = L14_2.id
        L15_2(L16_2, L17_2)
      else
        L15_2 = L5_1.units
        L15_2 = L15_2.by_id
        L16_2 = L14_2.unit_id
        L15_2 = L15_2[L16_2]
        L16_2 = L15_2.unit_type
        L17_2 = L6_1.unit_type
        L17_2 = L17_2.pet
        if L16_2 ~= L17_2 then
          L16_2 = {}
          L17_2 = {}
          L16_2.monsters = L17_2
          L17_2 = {}
          L18_2 = L14_2.unit_id
          L17_2.id = L18_2
          L17_2.level = 1
          L18_2 = L14_2.stars
          if not L18_2 then
            L18_2 = 1
          end
          L17_2.stars = L18_2
          L18_2 = L14_2.power
          L17_2.sp = L18_2
          L18_2 = L14_2.id
          L17_2.config_id = L18_2
          L18_2 = L14_2.position
          L17_2.grid_pos = L18_2
          L18_2 = L14_2.skin_id
          if L18_2 then
            L18_2 = L5_1.skins
            L18_2 = L18_2.by_id
            L19_2 = L14_2.skin_id
            L18_2 = L18_2[L19_2]
            if L18_2 then
              L19_2 = L18_2.hero_id
              L20_2 = L14_2.id
              if L19_2 == L20_2 then
                L19_2 = L14_2.skin_id
                L17_2.active_skin = L19_2
              end
            end
          end
          L18_2 = A0_2.create_monster_unit
          L19_2 = L17_2
          L20_2 = L7_2
          L18_2 = L18_2(L19_2, L20_2)
          L18_2.mp = 0
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L16_2.monsters
          L21_2 = L18_2
          L19_2(L20_2, L21_2)
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L6_2
          L21_2 = L18_2
          L19_2(L20_2, L21_2)
          L19_2 = L7_1.grid_to_iso
          L20_2 = L4_2[1]
          L21_2 = L14_2.position
          L21_2 = L21_2[1]
          L20_2 = L20_2 + L21_2
          L21_2 = L4_2[2]
          L22_2 = L14_2.position
          L22_2 = L22_2[2]
          L21_2 = L21_2 + L22_2
          L19_2 = L19_2(L20_2, L21_2)
          L21_2 = L18_2
          L20_2 = L18_2.set_camp
          L22_2 = L6_1.camp
          L22_2 = L22_2.right
          L20_2(L21_2, L22_2)
          L21_2 = L18_2
          L20_2 = L18_2.set_anchor
          L22_2 = {}
          L23_2 = L5_2.island_id
          L22_2.island_id = L23_2
          L23_2 = L5_2.patrol_radius
          L22_2.patrol_radius = L23_2
          L23_2 = L5_2.radius
          L22_2.radius = L23_2
          L22_2.position = L19_2
          L20_2(L21_2, L22_2)
          L18_2.position = L19_2
          L21_2 = A0_2
          L20_2 = A0_2.add_unit
          L22_2 = L18_2
          L20_2(L21_2, L22_2)
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = A0_2.right_info_list
          L22_2 = {}
          L23_2 = L18_2.def
          L23_2 = L23_2.id
          L22_2.id = L23_2
          L23_2 = L18_2.stars
          L22_2.stars = L23_2
          L23_2 = L18_2.rank
          L22_2.rank = L23_2
          L23_2 = L18_2.level
          L22_2.level = L23_2
          L23_2 = L18_2.unit_id
          L22_2.unit_id = L23_2
          L23_2 = math
          L23_2 = L23_2.ceil
          L24_2 = L18_2.gs
          L23_2 = L23_2(L24_2)
          L22_2.gs = L23_2
          L20_2(L21_2, L22_2)
          L20_2 = L16_2.monsters
          L5_2.monsters = L20_2
          L20_2 = L9_2
          L21_2 = L16_2
          L22_2 = {}
          L23_2 = L19_2[1]
          L24_2 = L19_2[2]
          L22_2[1] = L23_2
          L22_2[2] = L24_2
          L20_2(L21_2, L22_2)
          L20_2 = L14_2.defend_zone
          if L20_2 then
            L20_2 = L14_2.defend_zone
            L20_2 = L20_2[1]
            if L20_2 then
              if not L8_2 then
                L20_2 = {}
                L8_2 = L20_2
              end
              L20_2 = L14_2.defend_zone
              L20_2 = L20_2[1]
              L21_2 = L14_2.defend_zone
              L21_2 = L21_2[2]
              if not L21_2 then
                L21_2 = 0
              end
              L22_2 = L14_2.defend_zone
              L22_2 = L22_2[3]
              if not L22_2 then
                L22_2 = 0
              end
              L23_2 = L14_2.defend_zone
              L23_2 = L23_2[4]
              if not L23_2 then
                L23_2 = 0
              end
              L24_2 = table
              L24_2 = L24_2.insert
              L25_2 = L8_2
              L26_2 = {}
              L27_2 = {}
              L28_2 = L20_2
              L29_2 = L21_2
              L27_2[1] = L28_2
              L27_2[2] = L29_2
              L26_2.position = L27_2
              L27_2 = {}
              L28_2 = L22_2
              L29_2 = L23_2
              L27_2[1] = L28_2
              L27_2[2] = L29_2
              L26_2.size = L27_2
              L26_2.unit = L18_2
              L24_2(L25_2, L26_2)
            end
          end
        end
      end
    end
  end
  return L8_2
end

L16_1.create_enemys = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L16_1.create_monster_unit = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.type
  if L2_2 == "collectable_chest" then
  else
    L2_2 = A1_2.type
    if L2_2 == "chest" then
    end
  end
end

L16_1.create_collectable = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L6_2 = A0_2
  L5_2 = A0_2.get_map_config
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.by_id_sorted
  if L6_2 then
    L7_2 = #L6_2
    if L7_2 ~= 0 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L7_2 = A4_2.collectable
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = A1_2.collectables
  if L8_2 then
    L9_2 = ipairs
    L10_2 = L8_2.by_id_sorted
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.id
      L14_2 = L7_2[L14_2]
      if L14_2 then
      else
        L14_2 = {}
        L15_2 = A2_2[1]
        L16_2 = L13_2.position
        L16_2 = L16_2[1]
        L15_2 = L15_2 + L16_2
        L16_2 = A2_2[2]
        L17_2 = L13_2.position
        L17_2 = L17_2[2]
        L16_2 = L16_2 + L17_2
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L15_2 = L7_1.grid_to_iso
        L16_2 = L14_2[1]
        L17_2 = L14_2[2]
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = L5_1.isometric_tutorial_interest_point
        L16_2 = L16_2.by_type
        L16_2 = L16_2.collectable_chest
        L17_2 = L13_2.quality
        L17_2 = L16_2[L17_2]
        L18_2 = L5_1.isometric_tutorial_collectables
        L18_2 = L18_2.by_id
        L19_2 = L13_2.collectable_id
        L18_2 = L18_2[L19_2]
        L19_2 = {}
        L20_2 = L13_2.quality
        L19_2.id = L20_2
        L19_2.position = L15_2
        L19_2.art_def = L17_2
        L19_2.type = "collectable_chest"
        L19_2.grid_position = L14_2
        L20_2 = L17_2.size
        L19_2.size = L20_2
        L20_2 = L18_2.max_hp
        L19_2.max_hp = L20_2
        L20_2 = L13_2.id
        L19_2.money_item_id = L20_2
        L19_2.island_id = A3_2
        L20_2 = L14_1
        L21_2 = A0_2
        L22_2 = L19_2
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = L18_2.money
        L20_2.money = L21_2
        L21_2 = L19_2.type
        L20_2._interest_type = L21_2
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = A0_2.collectables
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      end
    end
  end
  L9_2 = A4_2.chests
  if not L9_2 then
    L9_2 = {}
  end
  L10_2 = A1_2.chests
  if L10_2 then
    L11_2 = ipairs
    L12_2 = L10_2.by_id_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.id
      L16_2 = L9_2[L16_2]
      if L16_2 then
        L16_2 = L15_2.chest_type
        if L16_2 ~= "persistent" then
      end
      else
        L16_2 = L5_1.isometric_tutorial_interest_point
        L16_2 = L16_2.by_type
        L16_2 = L16_2.chest
        L17_2 = L15_2.quality
        L17_2 = L16_2[L17_2]
        if L17_2 then
          L18_2 = {}
          L19_2 = A2_2[1]
          L20_2 = L15_2.position
          L20_2 = L20_2[1]
          L19_2 = L19_2 + L20_2
          L20_2 = A2_2[2]
          L21_2 = L15_2.position
          L21_2 = L21_2[2]
          L20_2 = L20_2 + L21_2
          L18_2[1] = L19_2
          L18_2[2] = L20_2
          L19_2 = L7_1.grid_to_iso
          L20_2 = L18_2[1]
          L21_2 = L18_2[2]
          L19_2 = L19_2(L20_2, L21_2)
          L20_2 = {}
          L21_2 = L15_2.quality
          L20_2.id = L21_2
          L20_2.position = L19_2
          L20_2.art_def = L17_2
          L20_2.type = "chest"
          L20_2.grid_position = L18_2
          L21_2 = L17_2.size
          L20_2.size = L21_2
          L21_2 = L15_2.power
          L20_2.power = L21_2
          L21_2 = L15_2.id
          L20_2.chest_id = L21_2
          L20_2.island_id = A3_2
          L21_2 = L15_2.id
          L21_2 = L9_2[L21_2]
          L20_2.interacted = L21_2
          L21_2 = nil
          L22_2 = L15_2.chest_type
          if L22_2 == "persistent" then
            L20_2.type = "persistent_chest"
            L22_2 = L10_1
            L23_2 = A0_2
            L24_2 = L20_2
            L22_2 = L22_2(L23_2, L24_2)
            L21_2 = L22_2
          else
            L22_2 = L15_2.chest_type
            if L22_2 == "equipment" then
              L20_2.type = "equipment_chest"
              L22_2 = L11_1
              L23_2 = A0_2
              L24_2 = L20_2
              L22_2 = L22_2(L23_2, L24_2)
              L21_2 = L22_2
            else
              L22_2 = L9_1
              L23_2 = A0_2
              L24_2 = L20_2
              L22_2 = L22_2(L23_2, L24_2)
              L21_2 = L22_2
            end
          end
          L22_2 = L20_2.type
          L21_2._interest_type = L22_2
          L21_2.main_hero_collect = true
          L21_2.battle = A0_2
          L22_2 = L15_2.power
          L21_2.sp = L22_2
          L22_2 = table
          L22_2 = L22_2.insert
          L23_2 = A0_2.interest_points
          L24_2 = L21_2
          L22_2(L23_2, L24_2)
          L22_2 = table
          L22_2 = L22_2.insert
          L23_2 = A0_2.collectables_chest
          L24_2 = L21_2
          L22_2(L23_2, L24_2)
        end
      end
    end
  end
end

L16_1.create_collectables = L18_1

function L18_1(A0_2, A1_2)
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

L16_1.point_interact = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2
  L4_2 = A1_2.is_monster
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2._defend_cache
    if L4_2 then
      L4_2 = pairs
      L5_2 = A1_2._defend_cache
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = pairs
        L10_2 = L8_2
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = A0_2.map
          L14_2 = L14_2[L7_2]
          L14_2[L12_2] = L13_2
        end
      end
      A1_2._defend_cache = nil
    end
  end
  L4_2 = L16_1.baseclass
  L4_2 = L4_2.on_unit_die
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L16_1.on_unit_die = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = 0
  L2_2 = 0
  return L1_2, L2_2
end

L16_1.get_levels_for_monsters = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.main_hero
  if L1_2 then
    L1_2 = math
    L1_2 = L1_2.huge
    L2_2 = nil
    L3_2 = ipairs
    L4_2 = A0_2.task_points
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L7_2
      L8_2 = L7_2.is_reachable
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L7_1.calc_distance_linear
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
    if L2_2 then
      L3_2 = A0_2.nearest_poi
      if L2_2 ~= L3_2 then
        A0_2.nearest_poi = L2_2
      end
    end
  end
end

L16_1.update_nearest_interest_point = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.do_die
  L2_2(L3_2)
end

L16_1.do_apply_kill_unit = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.main_hero
  if L2_2 then
    L2_2 = A0_2.main_hero
    L3_2 = L2_2
    L2_2 = L2_2.stop_move
    L2_2(L3_2)
    L2_2 = A0_2.main_hero
    L3_2 = L2_2
    L2_2 = L2_2.knock_up
    L4_2 = 0.5
    L5_2 = {}
    L6_2 = A0_2.main_hero
    L6_2 = L6_2.direction
    L6_2 = -1 * L6_2
    L6_2 = L6_2 * 100
    L7_2 = 5
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L2_2(L3_2, L4_2, L5_2)
  end
  if A1_2 then
    L3_2 = A1_2
    L2_2 = A1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      A1_2.interacted = false
      L2_2 = A1_2.activator
      L2_2.time_to_activation = 3
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.start_animation
      L4_2 = "atk"
      L5_2 = false
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.add_animation
      L4_2 = "Idle"
      L5_2 = true
      L2_2(L3_2, L4_2, L5_2)
    end
  end
end

L16_1.push_away_hero = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.push_away_hero
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L16_1.do_apply_win_unit = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.main_hero
  if L2_2 then
    L2_2 = A0_2.main_hero
    L2_2 = L2_2.position
    L3_2 = A0_2.main_hero
    L4_2 = {}
    L5_2 = L2_2[1]
    L5_2 = L5_2 + 60
    L6_2 = L2_2[2]
    L6_2 = L6_2 + 30
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.position = L4_2
    L3_2 = A0_2.main_hero
    L4_2 = {}
    L5_2 = L2_2[1]
    L5_2 = L5_2 + 60
    L6_2 = L2_2[2]
    L6_2 = L6_2 + 30
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.prev_position = L4_2
    L3_2 = A1_2.tower_poi
    if L3_2 then
      L3_2 = A1_2.tower_poi
      L3_2 = L3_2.activator
      L3_2.time_to_activation = 1.5
      L3_2 = A1_2.tower_poi
      L3_2 = L3_2.delegate
      if L3_2 then
        L3_2 = A1_2.tower_poi
        L3_2 = L3_2.delegate
        L4_2 = L3_2
        L3_2 = L3_2.start_animation
        L5_2 = "Loop"
        L6_2 = true
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L16_1.do_apply_tower_battle = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.anchor
  L2_2 = L2_2.island_id
  L3_2 = A1_2.proto
  L3_2 = L3_2.config_id
  L4_2 = A0_2.save_killed_monsters
  L4_2 = L4_2[L2_2]
  if not L4_2 then
    L4_2 = A0_2.save_killed_monsters
    L5_2 = {}
    L4_2[L2_2] = L5_2
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.save_killed_monsters
  L5_2 = L5_2[L2_2]
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.delegate
  if L4_2 then
    L4_2 = A0_2.main_hero
    if L4_2 then
      L4_2 = A0_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.create_light_effect
      L6_2 = A1_2
      L7_2 = A0_2.main_hero
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L16_1.on_monster_die = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.proto
  L2_2 = L2_2.island_id
  L3_2 = A1_2.proto
  L3_2 = L3_2.config_id
  L4_2 = A0_2.save_killed_battle_monsters
  L4_2 = L4_2[L2_2]
  if not L4_2 then
    L4_2 = A0_2.save_killed_battle_monsters
    L5_2 = {}
    L4_2[L2_2] = L5_2
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.save_killed_battle_monsters
  L5_2 = L5_2[L2_2]
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L16_1.on_battle_monster_die = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = {}
    L9_2.island_id = L5_2
    L9_2.units = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.island_id
    L3_3 = A1_3.island_id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = {}
  L2_2 = A0_2.main_hero
  if L2_2 then
    L2_2 = A0_2.main_hero
    L2_2 = L2_2.sp
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = 0
  ::lbl_10::
  L1_2.hp = L2_2
  L2_2 = L18_1
  L3_2 = A0_2.save_killed_monsters
  L2_2 = L2_2(L3_2)
  L1_2.killed_monsters = L2_2
  L2_2 = {}
  A0_2.save_killed_monsters = L2_2
  L2_2 = L18_1
  L3_2 = A0_2.save_killed_battle_monsters
  L2_2 = L2_2(L3_2)
  L1_2.killed_battle_monsters = L2_2
  L2_2 = {}
  A0_2.save_killed_battle_monsters = L2_2
  L2_2 = {}
  L1_2.chests_collected = L2_2
  return L1_2
end

L16_1.get_data_to_store = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.island_id
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = A0_2.map_positions
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L3_2 = {}
    L4_2 = 0
    L5_2 = 0
    L3_2[1] = L4_2
    L3_2[2] = L5_2
  end
  L4_2 = A1_2.mirror
  L5_2 = A0_2.barricades
  if not L5_2 then
    L5_2 = {}
    A0_2.barricades = L5_2
  end
  L5_2 = A0_2.barricades
  L5_2 = L5_2[L2_2]
  if not L5_2 then
    L5_2 = A0_2.barricades
    L6_2 = {}
    L5_2[L2_2] = L6_2
  end
  L5_2 = A1_2.size
  if not L5_2 then
    L5_2 = 0.5
  end
  L6_2 = {}
  if L4_2 then
    L7_2 = {}
    L8_2 = 190
    L9_2 = 135
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    if L7_2 then
      goto lbl_43
    end
  end
  L7_2 = {}
  L8_2 = 77
  L9_2 = 125
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  ::lbl_43::
  L6_2.origin = L7_2
  L7_2 = A1_2.barricade_name
  if not L7_2 then
    L7_2 = "fence"
  end
  L6_2.animation = L7_2
  L7_2 = {}
  L8_2 = 1
  L9_2 = 1
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.size = L7_2
  L6_2.mirror = L4_2
  L6_2.animation_scale = L5_2
  L7_2 = A1_2.position
  L8_2 = {}
  L9_2 = L3_2[1]
  L10_2 = L7_2[1]
  L9_2 = L9_2 + L10_2
  L10_2 = L3_2[2]
  L11_2 = L7_2[2]
  L10_2 = L10_2 + L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L7_1.grid_to_iso
  L10_2 = L8_2[1]
  L11_2 = L8_2[2]
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = L6_2.size
  L11_2 = L11_2[1]
  L12_2 = L6_2.size
  L12_2 = L12_2[2]
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = A1_2.block_zone
  if L11_2 then
    L11_2 = L3_2[1]
    L12_2 = A1_2.block_zone
    L12_2 = L12_2[1]
    L11_2 = L11_2 + L12_2
    L8_2[1] = L11_2
    L11_2 = L3_2[2]
    L12_2 = A1_2.block_zone
    L12_2 = L12_2[2]
    L11_2 = L11_2 + L12_2
    L8_2[2] = L11_2
    L11_2 = A1_2.block_zone
    L11_2 = L11_2[3]
    L10_2[1] = L11_2
    L11_2 = A1_2.block_zone
    L11_2 = L11_2[4]
    L10_2[2] = L11_2
  end
  L11_2 = {}
  L11_2.position = L9_2
  L11_2.grid_position = L8_2
  L11_2.size = L10_2
  L11_2.art_def = L6_2
  L11_2.max_hp = 1
  L11_2.hp = 1
  L12_2 = L14_1
  L13_2 = A0_2
  L14_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.register_collectable
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L12_2.destructible = false
  L13_2 = table
  L13_2 = L13_2.insert
  L14_2 = A0_2.barricades
  L14_2 = L14_2[L2_2]
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L13_2 = table
  L13_2 = L13_2.insert
  L14_2 = A0_2.collectables
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
end

L16_1.create_barricades = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.barricades
  if not L2_2 then
    L2_2 = {}
  end
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.do_die
    L8_2(L9_2)
  end
end

L16_1.destroy_barricades = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.register_collectable
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L16_1.register_collectable = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.island_id
  L3_2 = A0_2.map_positions
  L3_2 = L3_2[L2_2]
  L4_2 = L7_1.vec_sum
  L5_2 = A1_2.position
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.grid_to_iso
  L6_2 = L4_2[1]
  L7_2 = L4_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L9_2 = 2
  L10_2 = 2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.size = L8_2
  L7_2.position = L5_2
  L8_2 = {}
  L9_2 = A1_2.position
  L9_2 = L9_2[1]
  L10_2 = A1_2.position
  L10_2 = L10_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.grid = L8_2
  L6_2.def = L7_2
  L7_2 = A1_2.id
  L6_2.id = L7_2
  L6_2.island_id = L2_2
  L7_2 = L15_1
  L8_2 = L6_2
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2._interest_type = "rune_point"
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.additional_quest_objects
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    return L7_2
  end
end

L16_1.add_battle_rune = L19_1
return L16_1
