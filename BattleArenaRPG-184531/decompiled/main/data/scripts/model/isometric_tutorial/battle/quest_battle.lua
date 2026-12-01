local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_tutorial.battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_tutorial.battle.battle_unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.isometric_battle.engine"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.isometric_battle.task_point"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A2_2.random_seed
  L5_2 = L3_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L8_1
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
  L6_2.isometric_type = "quests"
  L6_2.monsters_watching = true
  L8_2 = {}
  L6_2.additional_quest_objects = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.setup_battle
  L10_2 = A3_2
  L8_2(L9_2, L10_2)
  return L6_2
end

L8_1.create = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L2_1.isometric_quests_map_config
  return L1_2
end

L8_1.get_map_config = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.update_world
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_tick
  L3_2 = "task_points"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_tick
  L3_2 = "additional_quest_objects"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_main_hero_in_castle
  L1_2(L2_2)
end

L8_1.update_world = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.island_id
  L3_2 = {}
  L4_2 = A1_2.id
  L3_2.id = L4_2
  L3_2.level = 1
  L3_2.stars = 1
  L4_2 = A1_2.active_skin
  L3_2.active_skin = L4_2
  L3_2.island_id = L2_2
  L4_2 = A1_2.fix_level
  L3_2.fix_level = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.is_boss = false
  L5_2 = A1_2.battle_id
  L4_2.battle_id = L5_2
  L4_2.size_mod = 1.5
  L5_2 = A0_2.isometric_type
  L4_2.isometric_type = L5_2
  L4_2.estimate_skill = true
  L5_2 = A1_2.quest_id
  L4_2.quest_id = L5_2
  L5_2 = A1_2.quest_progress
  L4_2.quest_progress = L5_2
  L5_2 = L4_1
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.buff_effects
  L6_2.untargetable = true
  L5_2._interest_type = "battle_unit"
  L6_2 = A0_2.map_positions
  L6_2 = L6_2[L2_2]
  L7_2 = L6_1.vec_sum
  L8_2 = A1_2.position
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.set_camp
  L10_2 = L5_1.camp
  L10_2 = L10_2.right
  L8_2(L9_2, L10_2)
  L8_2 = L6_1.grid_to_iso
  L9_2 = L7_2[1]
  L10_2 = L7_2[2]
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.position = L8_2
  L8_2 = A0_2.main_hero
  L8_2 = L8_2.direction
  L8_2 = -1 * L8_2
  L5_2.direction = L8_2
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A0_2.interest_points
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.anchor_cache
  L8_2 = L8_2[L2_2]
  L9_2 = {}
  L10_2 = {}
  L9_2.monsters = L10_2
  L10_2 = {}
  L11_2 = L8_2.island_id
  L10_2.island_id = L11_2
  L11_2 = L8_2.patrol_radius
  L10_2.patrol_radius = L11_2
  L11_2 = L8_2.radius
  L10_2.radius = L11_2
  L11_2 = {}
  L12_2 = L5_2.position
  L12_2 = L12_2[1]
  L13_2 = L5_2.position
  L13_2 = L13_2[2]
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.position = L11_2
  L9_2.anchor = L10_2
  L10_2 = A0_2.alive_monster_packs
  L11_2 = A0_2.alive_monster_packs
  L11_2 = #L11_2
  L11_2 = L11_2 + 1
  L10_2[L11_2] = L9_2
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = L9_2.monsters
  L12_2 = L5_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.add_unit
  L12_2 = L5_2
  L13_2 = false
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = A0_2
  L10_2 = A0_2.register_unit
  L12_2 = L5_2
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.enemy_battle_units
  L10_2 = L10_2[L2_2]
  if not L10_2 then
    L10_2 = A0_2.enemy_battle_units
    L11_2 = {}
    L10_2[L2_2] = L11_2
  end
  L10_2 = table
  L10_2 = L10_2.insert
  L11_2 = A0_2.enemy_battle_units
  L11_2 = L11_2[L2_2]
  L12_2 = L5_2
  L10_2(L11_2, L12_2)
  return L5_2
end

L8_1.add_battle_opp_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.island_id
  L3_2 = {}
  L4_2 = A1_2.id
  L3_2.id = L4_2
  L3_2.level = 1
  L3_2.stars = 1
  L3_2.island_id = L2_2
  L4_2 = A1_2.is_quest_person
  L3_2.is_quest_person = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.is_boss = false
  L5_2 = A1_2.size_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.size_mod = L5_2
  L4_2.ally_unit = true
  L5_2 = L4_1
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2._interest_type = "ally_unit"
  L6_2 = A0_2.map_positions
  L6_2 = L6_2[L2_2]
  L7_2 = L6_1.vec_sum
  L8_2 = A1_2.position
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.set_camp
  L10_2 = L5_1.camp
  L10_2 = L10_2.left
  L8_2(L9_2, L10_2)
  L8_2 = L6_1.grid_to_iso
  L9_2 = L7_2[1]
  L10_2 = L7_2[2]
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.position = L8_2
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A0_2.interest_points
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.add_unit
  L10_2 = L5_2
  L11_2 = false
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.register_unit
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.ally_battle_units
  L8_2 = L8_2[L2_2]
  if not L8_2 then
    L8_2 = A0_2.ally_battle_units
    L9_2 = {}
    L8_2[L2_2] = L9_2
  end
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A0_2.ally_battle_units
  L9_2 = L9_2[L2_2]
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.quest
  if L8_2 then
    L8_2 = A1_2.quest
    L5_2._quest_parent = L8_2
  end
  return L5_2
end

L8_1.add_battle_ally_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.main_hero
  if L2_2 and A1_2 then
    L2_2 = A0_2.nearest_poi
    if A1_2 ~= L2_2 then
      L3_2 = A1_2
      L2_2 = A1_2.is_reachable
      L2_2 = L2_2(L3_2)
      if L2_2 then
        A0_2.nearest_poi = A1_2
      end
    end
  end
end

L8_1.update_nearest_interest_point = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.island_id
  L3_2 = A0_2.map_positions
  L3_2 = L3_2[L2_2]
  L4_2 = L6_1.vec_sum
  L5_2 = A1_2.position
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.grid_to_iso
  L6_2 = L4_2[1]
  L7_2 = L4_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L9_2 = 1
  L10_2 = 1
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.size = L8_2
  L7_2.position = L5_2
  L8_2 = A1_2.size_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.size_mod = L8_2
  L6_2.def = L7_2
  L6_2.island_id = L2_2
  L7_2 = L7_1
  L8_2 = L6_2
  L9_2 = A0_2
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  if L7_2 then
    L7_2._interest_type = "task_point"
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.task_points
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    return L7_2
  end
end

L8_1.add_battle_task_point = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2.interest_points
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    if L7_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.id
      if L7_2 == A1_2 then
        L7_2 = L6_2.proto
        if L7_2 then
          L7_2 = L6_2.proto
          L7_2 = L7_2.is_quest_person
          if L7_2 then
            return L6_2
          end
        end
      end
    end
  end
end

L8_1.find_person_ally_unit = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.main_hero
  if L1_2 then
    L1_2 = A0_2.main_hero_in_castle
    if L1_2 then
      return
    end
    L1_2 = A0_2.main_hero
    L1_2 = L1_2.position
    L1_2 = L1_2[1]
    if 7705 < L1_2 then
      L1_2 = A0_2.main_hero
      L1_2 = L1_2.position
      L1_2 = L1_2[1]
      if L1_2 < 7778 then
        L1_2 = A0_2.main_hero
        L1_2 = L1_2.position
        L1_2 = L1_2[2]
        if -1140 < L1_2 then
          L1_2 = A0_2.main_hero
          L1_2 = L1_2.position
          L1_2 = L1_2[2]
          if L1_2 < -1040 then
            L1_2 = A0_2.delegate
            if L1_2 then
              L1_2 = A0_2.delegate
              L1_2 = L1_2.ui
              if L1_2 then
                A0_2.main_hero_in_castle = true
                L1_2 = A0_2.delegate
                L1_2 = L1_2.ui
                L2_2 = L1_2
                L1_2 = L1_2.main_hero_in_castle
                L1_2(L2_2)
              end
            end
          end
        end
      end
    end
  end
end

L8_1.check_main_hero_in_castle = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = ipairs
  L2_2 = L2_1.isometric_quests
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = "isometric_quest_"
    L7_2 = L5_2.line_type
    L6_2 = L6_2 .. L7_2
    L7_2 = A0_2._context
    L7_2 = L7_2.isometric_tutorial
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.get_start_position
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = A0_2.map_positions
        L9_2 = L9_2[7]
        L10_2 = L6_1.grid_to_iso
        L11_2 = L9_2[1]
        L12_2 = L8_2[1]
        L11_2 = L11_2 + L12_2
        L12_2 = L9_2[2]
        L13_2 = L8_2[2]
        L12_2 = L12_2 + L13_2
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = A0_2.initial_positions
        L11_2[1] = L10_2
        L11_2 = A0_2.main_hero
        L12_2 = {}
        L13_2 = L10_2[1]
        L14_2 = L10_2[2]
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.position = L12_2
        L11_2 = A0_2.main_hero
        L12_2 = {}
        L13_2 = L10_2[1]
        L14_2 = L10_2[2]
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L11_2.prev_position = L12_2
        return
      end
    end
  end
end

L8_1.setup_quest_unit_positions = L9_1
return L8_1
