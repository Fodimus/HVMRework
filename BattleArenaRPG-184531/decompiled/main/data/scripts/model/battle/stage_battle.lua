local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L7_1 = "model.commands.set_stage_battle_result"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.stage_def
  if not L3_2 then
    L3_2 = assert
    L4_2 = L2_1.stages
    L4_2 = L4_2.by_id
    L4_2 = L4_2[A1_2]
    L3_2 = L3_2(L4_2)
    A0_2.stage_def = L3_2
  end
  L3_2 = A0_2.battle_def
  if not L3_2 then
    L3_2 = assert
    L4_2 = L2_1.battles
    L4_2 = L4_2.by_id
    L4_2 = L4_2[A1_2]
    L3_2 = L3_2(L4_2)
    A0_2.battle_def = L3_2
  end
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.MP_bonus
  A0_2.mp_bonus = L3_2
  L3_2 = A0_2.log
  L4_2 = {}
  L3_2.waves = L4_2
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.timeout
  if not L3_2 then
    L3_2 = A0_2.time
  end
  A0_2.time = L3_2
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.model
  L3_2 = L3_2.stages
  L3_2 = L3_2[A0_2]
  L4_2 = L3_2.start_id
  L5_2 = L3_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.generate_loot
  L7_2 = L5_2
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "StageBattle:create monsters_loot:"
  L9_2 = L0_1.tostringf
  L10_2 = L6_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = L7_1
  L8_2 = A0_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.load_battle_options
  L11_2 = L7_2
  L10_2 = L7_2.load_user_battle_options
  L12_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = nil
  L8_2(L9_2, L10_2, L11_2)
  L7_2.random_seed = L4_2
  L7_2.waves_monsters_loot = L6_2
  L9_2 = L7_2
  L8_2 = L7_2.setup_battle
  L10_2 = L7_2.battle_def
  L11_2 = 1
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L7_2
  L8_2 = L7_2.collect_all_monsters
  L10_2 = L7_2.battle_def
  L10_2 = L10_2.waves
  L8_2(L9_2, L10_2)
  L7_2.start_time = A2_2
  return L7_2
end

L7_1.create = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L6_1.generate_loot
  L3_2 = A1_2
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L7_1
  L4_2 = A0_2.id
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.waves_monsters_loot = L2_2
  L5_2 = L3_2
  L4_2 = L3_2.setup_battle
  L6_2 = L3_2.battle_def
  L7_2 = 1
  L4_2(L5_2, L6_2, L7_2)
  return L3_2
end

L7_1.create_stage_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "StageBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L1_2 = L3_1
  L2_2 = A0_2.seed
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.stage_id
  L2_2.id = L3_2
  L3_2 = L2_1.stages
  L3_2 = L3_2.by_id
  L4_2 = A0_2.stage_id
  L3_2 = L3_2[L4_2]
  L2_2.def = L3_2
  L2_2.stars = 1
  L3_2 = L6_1.generate_loot
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1
  L5_2 = A0_2.stage_id
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.restore_log = A0_2
  L4_2.waves_monsters_loot = L3_2
  L5_2 = A0_2.heroes_battle_options
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.heroes_battle_options = L5_2
  L5_2 = A0_2.enemies_battle_options
  if not L5_2 then
    L5_2 = {}
  end
  L4_2.enemies_battle_options = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.setup_battle
  L7_2 = L4_2.battle_def
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2
  L5_2 = L4_2.init_left_camp
  L7_2 = A0_2.heroes
  L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.restore_events
  L7_2 = A0_2.waves
  L8_2 = L4_2.wave_id
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.events
  L5_2(L6_2, L7_2)
  return L4_2
end

L7_1.from_log = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.generate_monsters_loot = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.reset_unit_positions = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.units_list
  L2_2 = L7_1.baseclass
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

L7_1.reset = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.random_seed
  L1_2.seed = L2_2
  L2_2 = A0_2.result_code
  L1_2.result = L2_2
  L2_2 = A0_2.stage_def
  L2_2 = L2_2.id
  L1_2.stage_id = L2_2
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
  L3_2 = A0_2
  L2_2 = A0_2.get_log_stars
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  return L1_2
end

L7_1.get_log = L8_1

function L8_1(A0_2, A1_2)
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

L7_1.get_log_stars = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = L5_1.modify
  L4_2 = A1_2.boss_position
  L5_2 = ipairs
  L6_2 = A1_2.monsters
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    if not L10_2 then
      L10_2 = log
      L10_2 = L10_2.warning
      L11_2 = "Unit info missing for id:"
      L12_2 = L9_2.id
      L10_2(L11_2, L12_2)
    else
      L10_2 = L9_2.level
      L11_2 = L9_2.stars
      L12_2 = {}
      L12_2.is_monster = true
      L12_2.is_boss = false
      L13_2 = L3_2
      L14_2 = 1
      L15_2 = A1_2.hp_mod
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.hp_mod = L13_2
      L13_2 = L3_2
      L14_2 = 1
      L15_2 = A1_2.pd_mod
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.pd_mod = L13_2
      L12_2.size_mod = 1
      L13_2 = L9_2.money
      L12_2.money = L13_2
      L12_2.estimate_rank = true
      L12_2.estimate_skill = true
      if L8_2 == L4_2 then
        L13_2 = L9_2.is_gui_boss
        L12_2.is_gui_boss = L13_2
        L13_2 = L3_2
        L14_2 = 1
        L15_2 = A1_2.boss_hp_mod
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.hp_mod = L13_2
        L13_2 = L3_2
        L14_2 = 1
        L15_2 = A1_2.boss_pd_mod
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.pd_mod = L13_2
        L13_2 = L3_2
        L14_2 = L12_2.size_mod
        L15_2 = A1_2.boss_size_mod
        L16_2 = 110
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L12_2.size_mod = L13_2
        L12_2.is_boss = true
      end
      L13_2 = {}
      L14_2 = L9_2.id
      L13_2.id = L14_2
      L13_2.level = L10_2
      L13_2.stars = L11_2
      L14_2 = L9_2.skin_id
      if L14_2 then
        L14_2 = L2_1.skins
        L14_2 = L14_2.by_id
        L15_2 = L9_2.skin_id
        L14_2 = L14_2[L15_2]
        if L14_2 then
          L15_2 = L14_2.hero_id
          L16_2 = L9_2.id
          if L15_2 == L16_2 then
            L15_2 = L9_2.skin_id
            L13_2.active_skin = L15_2
          end
        end
      end
      L15_2 = A0_2
      L14_2 = A0_2.create_monster_unit
      L16_2 = L13_2
      L17_2 = L12_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L14_2.mp = 0
      L15_2 = L9_2.mp
      if L15_2 then
        L15_2 = L9_2.mp
        L14_2.mp = L15_2
      else
        L15_2 = L9_2.mp_percent
        if L15_2 then
          L15_2 = L9_2.mp_percent
          L16_2 = L14_2.attribs
          L16_2 = L16_2.MP
          L15_2 = L15_2 * L16_2
          L15_2 = L15_2 / 100
          L14_2.mp = L15_2
        end
      end
      L15_2 = log
      L15_2 = L15_2.debug
      L16_2 = "create unit:"
      L17_2 = L13_2.id
      L18_2 = ", mp="
      L19_2 = L14_2.mp
      L20_2 = "/"
      L21_2 = L14_2.attribs
      L21_2 = L21_2.MP
      L22_2 = ", hp="
      L23_2 = L14_2.hp
      L24_2 = "/"
      L25_2 = L14_2.attribs
      L25_2 = L25_2.HP
      L26_2 = ", level="
      L27_2 = L14_2.proto
      L27_2 = L27_2.level
      L28_2 = ", stars="
      L29_2 = L14_2.proto
      L29_2 = L29_2.stars
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2 .. L22_2 .. L23_2 .. L24_2 .. L25_2 .. L26_2 .. L27_2 .. L28_2 .. L29_2
      L15_2(L16_2)
      L15_2 = A2_2
      L16_2 = L14_2
      L17_2 = L8_2
      L15_2(L16_2, L17_2)
    end
  end
end

L7_1.create_monsters = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L5_2 = L4_1.camp
  L5_2 = L5_2.right
  L6_2 = {}
  L4_2[L5_2] = L6_2
  L4_2 = A0_2.waves_monsters_loot
  L5_2 = A0_2.wave_id
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = {}
  end
  A0_2.monsters_loot = L4_2
  L4_2 = {}
  A0_2.right_info_list = L4_2
  L4_2 = 0
  L6_2 = A0_2
  L5_2 = A0_2.create_monsters
  L7_2 = L3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A0_3
    L2_3 = A0_3.set_camp
    L4_3 = L4_1.camp
    L4_3 = L4_3.right
    L2_3(L3_3, L4_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.add_unit
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
    L2_3 = {}
    L3_3 = A0_2.stage_rect
    L3_3 = L3_3.maxX
    L4_3 = A0_2.initial_positions
    L4_3 = L4_3[A1_3]
    L4_3 = L4_3[1]
    L3_3 = L3_3 - L4_3
    L4_3 = L4_2
    L3_3 = L3_3 + L4_3
    L4_3 = A0_2.initial_positions
    L4_3 = L4_3[A1_3]
    L4_3 = L4_3[2]
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    A0_3.position = L2_3
    L2_3 = A0_2.monsters_loot
    L2_3 = L2_3[A1_3]
    A0_3.loot = L2_3
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = A0_2.right_info_list
    L4_3 = {}
    L5_3 = A0_3.def
    L5_3 = L5_3.id
    L4_3.id = L5_3
    L5_3 = A0_3.stars
    L4_3.stars = L5_3
    L5_3 = A0_3.rank
    L4_3.rank = L5_3
    L5_3 = A0_3.level
    L4_3.level = L5_3
    L5_3 = A0_3.unit_id
    L4_3.unit_id = L5_3
    L5_3 = math
    L5_3 = L5_3.ceil
    L6_3 = A0_3.gs
    L5_3 = L5_3(L6_3)
    L4_3.gs = L5_3
    L2_3(L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2, L8_2)
end

L7_1.setup_battle = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.win
  if A1_2 ~= L2_2 then
    L2_2 = L7_1.baseclass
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
      L3_2 = L7_1.baseclass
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

L7_1.end_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L7_1.baseclass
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
  L2_2 = 1
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.mp_recovery_pcnt
  if L3_2 then
    L3_2 = A0_2.stage_def
    L3_2 = L3_2.mp_recovery_pcnt
    if 0 < L3_2 then
      L3_2 = A0_2.stage_def
      L3_2 = L3_2.mp_recovery_pcnt
      L2_2 = L3_2 / 100
    end
  end
  L3_2 = 0
  L5_2 = A0_2
  L4_2 = A0_2.foreach_alive_unit
  L6_2 = A0_2.player_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.position
    L8_2 = L8_2[1]
    if L3_2 < L8_2 then
      L8_2 = L7_2.position
      L3_2 = L8_2[1]
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_pets_list
  L6_2 = A0_2.player_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.position
    L10_2 = L10_2[1]
    if L3_2 < L10_2 then
      L10_2 = L9_2.position
      L3_2 = L10_2[1]
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.foreach_alive_unit
  L7_2 = A0_2.player_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2
    L9_2 = L8_2.remove_all_buffs
    L9_2(L10_2)
    L9_2 = L8_2.attribs
    L9_2 = L9_2.HP_RECOVERY
    if 0 < L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.take_heal
      L11_2 = L8_2.attribs
      L11_2 = L11_2.HP_RECOVERY
      L12_2 = "hp_restore"
      L9_2(L10_2, L11_2, L12_2)
    end
    L9_2 = L8_2.attribs
    L9_2 = L9_2.ENERGY_RECOVERY
    L9_2 = L9_2 * L2_2
    if 0 < L9_2 then
      L11_2 = L8_2
      L10_2 = L8_2.take_heal
      L12_2 = L9_2
      L13_2 = "mp_restore"
      L10_2(L11_2, L12_2, L13_2)
    end
    L11_2 = L8_2
    L10_2 = L8_2.process_next_wave
    L10_2(L11_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_pets_list
  L7_2 = A0_2.player_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.process_next_wave
    L11_2(L12_2)
  end
  L7_2 = A0_2
  L6_2 = A0_2.setup_battle
  L8_2 = A0_2.battle_def
  L9_2 = A0_2.wave_id
  L9_2 = L9_2 + 1
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.waves_monsters_loot
  L7_2 = A0_2.wave_id
  L6_2 = L6_2[L7_2]
  A0_2.monsters_loot = L6_2
  L6_2 = A0_2.restore_log
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.restore_events
    L8_2 = A0_2.restore_log
    L8_2 = L8_2.waves
    L9_2 = A0_2.wave_id
    L8_2 = L8_2[L9_2]
    L6_2(L7_2, L8_2)
  end
  return L3_2
end

L7_1.setup_next = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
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

L7_1.is_finished = L8_1

function L8_1(A0_2)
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
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.process_end_conditions
  L3_2 = A0_2
  L2_2(L3_2)
end

L7_1.process_end_conditions = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.create_monsters
    L11_2 = L8_2
    
    function L12_2(A0_3, A1_3)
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
    
    L9_2(L10_2, L11_2, L12_2)
  end
  A0_2.wave_monstres = L2_2
  L5_2 = A0_2
  L4_2 = A0_2.collect_all_loot
  L4_2(L5_2)
end

L7_1.collect_all_monsters = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.stage_rewards
  L1_2 = L1_2.by_id
  L2_2 = A0_2.stage_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L2_1.stage_first_rewards
  L2_2 = L2_2.by_id
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = #L3_2
    L10_2 = L10_2 + 1
    L11_2 = L9_2.id
    L3_2[L10_2] = L11_2
  end
  L5_2 = ipairs
  L6_2 = L2_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = #L4_2
    L10_2 = L10_2 + 1
    L11_2 = L9_2.id
    L4_2[L10_2] = L11_2
  end
  L5_2 = L0_1.merge_unique_items
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.wave_monstres_loot = L5_2
end

L7_1.collect_all_loot = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.preload_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = pairs
  L3_2 = A0_2.wave_monstres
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
  L2_2 = pairs
  L3_2 = A0_2.wave_monstres_loot
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.items
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L9_2 = A1_2
      L8_2 = A1_2.load_loot_icon
      L10_2 = L7_2.icon
      L8_2(L9_2, L10_2)
    end
  end
end

L7_1.preload_resources = L8_1
return L7_1
