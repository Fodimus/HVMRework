local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.pvp_battle"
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
L6_1 = "model.battle.pvp_hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.local_bot_hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.local_bot_titan"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.clanwar_buff"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.titan_unit"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A0_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_current_league
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.rand
  L8_2 = L8_2.seed
  L9_2 = L10_1
  L10_2 = L3_1
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  L11_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.random_seed = L8_2
  L9_2.start_time = A1_2
  L9_2.battle_phase = A5_2
  L9_2.enemy_souls = 0
  L9_2.player_souls = 0
  L9_2.is_hi = A4_2
  L11_2 = L9_2
  L10_2 = L9_2.load_battle_options
  L13_2 = L9_2
  L12_2 = L9_2.load_user_battle_options
  L14_2 = A0_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A6_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2
  L10_2 = L9_2.init_left_camp
  L12_2 = A2_2
  L10_2(L11_2, L12_2)
  L11_2 = L9_2
  L10_2 = L9_2.init_right_camp
  L12_2 = A3_2
  L10_2(L11_2, L12_2)
  return L9_2
end

L10_1.create = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L4_1.camp
  L3_2 = L3_2.left
  A0_2.player_camp = L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.right
  A0_2.enemy_camp = L3_2
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
  A0_2.league = A2_2
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.type = "clanwar"
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.is_hi
  L1_2.is_hi = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.player_souls
  L1_2.player_souls = L2_2
  L2_2 = A0_2.league
  L1_2.league = L2_2
  L2_2 = A0_2.battle_phase
  L1_2.battle_phase = L2_2
  L2_2 = A0_2.start_perks
  L1_2.start_perks = L2_2
  return L1_2
end

L10_1.get_log = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L10_1
  L2_2 = L3_1
  L3_2 = A0_2.seed
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.league
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.restore_log = A0_2
  L2_2 = A0_2.is_hi
  L1_2.is_hi = L2_2
  L2_2 = A0_2.type
  L1_2.type = L2_2
  L2_2 = A0_2.enemies
  L1_2.enemies = L2_2
  L1_2.enemy_souls = 0
  L1_2.player_souls = 0
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.heroes_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.heroes_battle_options = L2_2
  L2_2 = A0_2.enemies_battle_options
  if not L2_2 then
    L2_2 = {}
  end
  L1_2.enemies_battle_options = L2_2
  L2_2 = L0_1.copy
  L3_2 = A0_2.heroes
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.copy
  L4_2 = A0_2.enemies
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.hp_percent = nil
    L8_2.mp_percent = nil
    L8_2.is_dead = nil
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L8_2.hp_percent = nil
    L8_2.mp_percent = nil
    L8_2.is_dead = nil
  end
  L5_2 = L1_2
  L4_2 = L1_2.init_left_camp
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.init_right_camp
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.restore_events
  L6_2 = A0_2.events
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.init_perks
  L6_2 = A0_2.start_perks
  L4_2(L5_2, L6_2)
  return L1_2
end

L10_1.from_log = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L4_1.unit_type
  L4_2 = L4_2.titan
  if L3_2 == L4_2 then
    L3_2 = L7_1
    L4_2 = A1_2
    L5_2 = {}
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L6_1
    L4_2 = A1_2
    L5_2 = {}
    return L3_2(L4_2, L5_2)
  end
end

L10_1.create_right_unit = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unit_type
  L4_2 = L4_1.unit_type
  L4_2 = L4_2.titan
  if L3_2 == L4_2 then
    L3_2 = L9_1
    L4_2 = A1_2
    L5_2 = {}
    return L3_2(L4_2, L5_2)
  else
    L3_2 = L5_1
    L4_2 = A1_2
    L5_2 = {}
    return L3_2(L4_2, L5_2)
  end
end

L10_1.create_left_unit = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.init_left_camp = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.init_right_camp = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.active_relic
  if L1_2 then
    return
  end
  L1_2 = A0_2.alive_camps
  L2_2 = L4_1.camp_mod
  L2_2 = L2_2.both
  L1_2 = L1_2[L2_2]
  L1_2 = #L1_2
  if L1_2 == 0 then
    L2_2 = A0_2
    L1_2 = A0_2.end_battle
    L3_2 = L4_1.battle_result_code
    L3_2 = L3_2.lose
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2.alive_camps
    L2_2 = A0_2.player_camp
    L3_2 = L4_1.camp_mod
    L3_2 = L3_2.enemy
    L2_2 = L2_2 * L3_2
    L1_2 = L1_2[L2_2]
    L1_2 = #L1_2
    if L1_2 == 0 then
      L2_2 = A0_2
      L1_2 = A0_2.end_battle
      L3_2 = L4_1.battle_result_code
      L3_2 = L3_2.win
      L1_2(L2_2, L3_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.get_player_alive_count
      L1_2 = L1_2(L2_2)
      if L1_2 == 0 then
        L2_2 = A0_2
        L1_2 = A0_2.end_battle
        L3_2 = L4_1.battle_result_code
        L3_2 = L3_2.lose
        L1_2(L2_2, L3_2)
      else
        L1_2 = A0_2.time
        if L1_2 <= 0 then
          L2_2 = A0_2
          L1_2 = A0_2.end_battle
          L3_2 = L4_1.battle_result_code
          L3_2 = L3_2.lose
          L1_2(L2_2, L3_2)
        end
      end
    end
  end
end

L10_1.process_end_conditions = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L4_1.battle_state
  L2_2 = L2_2.finish
  if L1_2 ~= L2_2 then
    return
  end
  L1_2 = A0_2.result_code
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.win
  if L1_2 ~= L2_2 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = L10_1.baseclass
    L1_2 = L1_2.get_stars
    L2_2 = A0_2
    return L1_2(L2_2)
  end
end

L10_1.get_stars = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.clanwar_buffs
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L8_2 = L7_2.skill
      L8_2 = L1_2[L8_2]
      if L8_2 then
        L8_2 = L7_2.skill
        L8_2 = L1_2[L8_2]
        L8_2 = L8_2.arg
        L9_2 = L7_2.arg
        L10_2 = L6_2.l
        L9_2 = L9_2 * L10_2
        L10_2 = L7_2.skill
        L10_2 = L1_2[L10_2]
        L11_2 = L8_2 + L9_2
        L10_2.arg = L11_2
        L10_2 = L6_2.id
        L11_2 = L7_2.skill
        L11_2 = L1_2[L11_2]
        L11_2 = L11_2.id
        if L10_2 < L11_2 then
          L10_2 = L7_2.skill
          L10_2 = L1_2[L10_2]
          L11_2 = L6_2.id
          L10_2.id = L11_2
        end
      else
        L8_2 = L7_2.arg
        L9_2 = L6_2.l
        L8_2 = L8_2 * L9_2
        L9_2 = L7_2.skill
        L10_2 = {}
        L11_2 = L6_2.id
        L10_2.id = L11_2
        L10_2.arg = L8_2
        L1_2[L9_2] = L10_2
      end
    end
  end
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = {}
    L11_2 = L7_2.id
    L10_2.id = L11_2
    L10_2.skill = L6_2
    L11_2 = L7_2.arg
    L10_2.arg = L11_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L10_1.merge_perks = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.start_perks = A1_2
  L2_2 = L10_1.merge_perks
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.left_perks = L3_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L8_1.create
    L9_2 = A0_2
    L10_2 = L7_2
    L11_2 = L4_1.camp
    L11_2 = L11_2.left
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.left_perks
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L10_1.init_perks = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2
  L3_2 = A1_2.is_hero
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_titan
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      goto lbl_31
    end
  end
  L3_2 = A1_2.config
  L3_2 = L3_2.is_summoned
  if not L3_2 then
    L3_2 = A1_2.self_camp
    L4_2 = A0_2.player_camp
    if L3_2 == L4_2 then
      L3_2 = A0_2.enemy_souls
      L3_2 = L3_2 + 1
      A0_2.enemy_souls = L3_2
    else
      L3_2 = A0_2.player_souls
      L3_2 = L3_2 + 1
      A0_2.player_souls = L3_2
    end
    L3_2 = A0_2.delegate
    if L3_2 then
      L3_2 = A0_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.show_soul
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
  ::lbl_31::
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.on_unit_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.config
  L3_2 = L3_2.is_summoned
  if not L3_2 then
    L3_2 = A1_2.self_camp
    L4_2 = L4_1.camp
    L4_2 = L4_2.left
    if L3_2 == L4_2 then
      L3_2 = ipairs
      L4_2 = A0_2.left_perks
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.on_unit_die
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
      end
    end
  end
end

L10_1.on_unit_die = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.preload_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.left_perks
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L10_1.preload_resources = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.left_perks
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_battle_start
    L6_2(L7_2)
  end
end

L10_1.start = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.update_world
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.left_perks
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.do_update_in_battle
    L6_2(L7_2)
  end
end

L10_1.update_world = L11_1
return L10_1
