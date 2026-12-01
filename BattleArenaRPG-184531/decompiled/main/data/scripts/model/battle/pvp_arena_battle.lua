local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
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
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L9_1 = -60
L10_1 = 0
L8_1[1] = L9_1
L8_1[2] = L10_1
L9_1 = {}
L10_1 = -140
L11_1 = -40
L9_1[1] = L10_1
L9_1[2] = L11_1
L10_1 = {}
L11_1 = -220
L12_1 = 0
L10_1[1] = L11_1
L10_1[2] = L12_1
L11_1 = {}
L12_1 = -300
L13_1 = -40
L11_1[1] = L12_1
L11_1[2] = L13_1
L12_1 = {}
L13_1 = -380
L14_1 = 0
L12_1[1] = L13_1
L12_1[2] = L14_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L7_1[5] = L12_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2
  L6_2 = L6_1.baseclass
  L6_2 = L6_2._init
  L7_2 = A0_2
  L8_2 = A5_2
  L6_2(L7_2, L8_2)
  L6_2 = L7_1
  A0_2.initial_positions = L6_2
  L6_2 = L2_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A4_2]
  L6_2 = L6_2.mp_bonus
  if not L6_2 then
    L6_2 = 1
  end
  A0_2.mp_bonus = L6_2
  A0_2._units_red = A1_2
  A0_2._units_blue = A2_2
  A0_2.league = A4_2
  L6_2 = assert
  L7_2 = A0_2._units_red
  L6_2(L7_2)
  L6_2 = assert
  L7_2 = A0_2._units_blue
  L6_2(L7_2)
  if A3_2 then
    A0_2.player_color = "r"
    A0_2.enemy_color = "b"
    L6_2 = L4_1.camp
    L6_2 = L6_2.left
    A0_2.player_camp = L6_2
    L6_2 = L4_1.camp
    L6_2 = L6_2.right
    A0_2.enemy_camp = L6_2
  else
    A0_2.player_color = "b"
    A0_2.enemy_color = "r"
    L6_2 = L4_1.camp
    L6_2 = L6_2.right
    A0_2.player_camp = L6_2
    L6_2 = L4_1.camp
    L6_2 = L6_2.left
    A0_2.enemy_camp = L6_2
  end
end

L6_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2, A8_2)
  local L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L9_2 = L6_1
  L10_2 = A0_2
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A3_2
  L14_2 = L3_1
  L15_2 = A4_2
  L14_2, L15_2 = L14_2(L15_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2.random_seed = A4_2
  L9_2.start_time = A5_2
  L9_2.weak_bot = A6_2
  L9_2.clone_bot = A7_2
  if A8_2 then
    L11_2 = L9_2
    L10_2 = L9_2.load_battle_options
    L12_2 = A8_2._my_battle_options
    L13_2 = A8_2._opp_battle_options
    L10_2(L11_2, L12_2, L13_2)
  end
  L11_2 = L9_2
  L10_2 = L9_2.setup_battle
  L10_2(L11_2)
  return L9_2
end

L6_1.create = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "PvPBattle.from_log"
  L4_2 = L0_1.tostringf
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2 = A0_2.player_camp
  if A1_2 then
    L3_2 = 1
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = -1
  ::lbl_15::
  L2_2 = L2_2 * L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.left
  L2_2 = L2_2 == L3_2
  if L2_2 == A1_2 then
    L3_2 = A0_2.heroes
    if L3_2 then
      goto lbl_28
    end
  end
  L3_2 = A0_2.enemies
  ::lbl_28::
  if L2_2 == A1_2 then
    L4_2 = A0_2.enemies
    if L4_2 then
      goto lbl_34
    end
  end
  L4_2 = A0_2.heroes
  ::lbl_34::
  L5_2 = L0_1.copy
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L3_2 = L5_2
  L5_2 = L0_1.copy
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L4_2 = L5_2
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.hp_percent = nil
    L9_2.mp_percent = nil
    L9_2.is_dead = nil
  end
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.hp_percent = nil
    L9_2.mp_percent = nil
    L9_2.is_dead = nil
  end
  L5_2 = L6_1
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L2_2
  L9_2 = A0_2.league
  L10_2 = L3_1
  L11_2 = A0_2.seed
  L10_2, L11_2 = L10_2(L11_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = A0_2.time
  if L6_2 then
    L6_2 = A0_2.time
    L5_2.time = L6_2
  end
  L6_2 = A0_2.tick_interval
  if L6_2 then
    L6_2 = A0_2.tick_interval
    L5_2.tick_interval = L6_2
  end
  L6_2 = A0_2.seed
  L5_2.random_seed = L6_2
  L6_2 = A0_2.start_time
  L5_2.start_time = L6_2
  L6_2 = A0_2.heroes_battle_options
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = A0_2.enemies_battle_options
  if not L7_2 then
    L7_2 = {}
  end
  L8_2 = L6_2 or L8_2
  if not A1_2 or not L6_2 then
    L8_2 = L7_2
  end
  L5_2.heroes_battle_options = L8_2
  L8_2 = L7_2 or L8_2
  if not A1_2 or not L7_2 then
    L8_2 = L6_2
  end
  L5_2.enemies_battle_options = L8_2
  L9_2 = L5_2
  L8_2 = L5_2.setup_battle
  L8_2(L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.restore_events
  L10_2 = A0_2.events
  L8_2(L9_2, L10_2)
  return L5_2
end

L6_1.from_log = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tick
  L1_2 = L1_2 + 1
  A0_2.tick = L1_2
  L1_2 = A0_2.tick
  L2_2 = A0_2.start_ticks
  if L1_2 >= L2_2 then
    L1_2 = A0_2.time
    L2_2 = A0_2.tick_interval
    L1_2 = L1_2 - L2_2
    A0_2.time = L1_2
  end
end

L6_1.process_tick_time = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tick
  L2_2 = A0_2.start_ticks
  if L1_2 < L2_2 then
    return
  end
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.update_world
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.update_world = L8_1

function L8_1(A0_2, A1_2)
end

L6_1.generate_monsters_loot = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.is_hero
  L3_2 = L3_2(L4_2)
  if L3_2 then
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
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.on_unit_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.on_unit_die = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.result_code
  L1_2.result = L2_2
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.player_camp
  L1_2.player_camp = L2_2
  L2_2 = L1_2.result
  L3_2 = L4_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L2_2 = 0
    L3_2 = ipairs
    L4_2 = L1_2.heroes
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
    L1_2.player_stars = L3_2
    L1_2.enemy_stars = 0
  else
    L2_2 = L1_2.result
    L3_2 = L4_1.battle_result_code
    L3_2 = L3_2.lose
    if L2_2 == L3_2 then
      L2_2 = 0
      L3_2 = ipairs
      L4_2 = L1_2.enemies
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.is_dead
        if L8_2 then
          L2_2 = L2_2 + 1
        end
      end
      L1_2.player_stars = 0
      L3_2 = math
      L3_2 = L3_2.max
      L4_2 = 1
      L5_2 = 3 - L2_2
      L3_2 = L3_2(L4_2, L5_2)
      L1_2.enemy_stars = L3_2
    else
      L1_2.player_stars = 0
      L1_2.enemy_stars = 0
    end
  end
  L2_2 = A0_2.player_souls
  L1_2.player_souls = L2_2
  L2_2 = A0_2.enemy_souls
  L1_2.enemy_souls = L2_2
  L2_2 = L0_1.iif
  L3_2 = A0_2.player_camp
  L4_2 = L4_1.camp
  L4_2 = L4_2.left
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.left_camp_power
  L5_2 = A0_2.right_camp_power
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L1_2.player_power = L2_2
  L2_2 = L0_1.iif
  L3_2 = A0_2.player_camp
  L4_2 = L4_1.camp
  L4_2 = L4_2.right
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.left_camp_power
  L5_2 = A0_2.right_camp_power
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L1_2.enemy_power = L2_2
  L2_2 = A0_2.league
  L1_2.league = L2_2
  L2_2 = A0_2.clone_bot
  L1_2.clone_bot = L2_2
  return L1_2
end

L6_1.get_log = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2.wave_id = 1
  L1_2 = {}
  A0_2.wave_def = L1_2
  A0_2.player_souls = 0
  A0_2.enemy_souls = 0
  L1_2 = A0_2.alive_camps
  L2_2 = L4_1.camp
  L2_2 = L2_2.right
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L1_2 = A0_2.alive_camps
  L2_2 = L4_1.camp
  L2_2 = L2_2.left
  L3_2 = {}
  L1_2[L2_2] = L3_2
  L2_2 = A0_2
  L1_2 = A0_2.init_left_camp
  L3_2 = A0_2._units_red
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.init_right_camp
  L3_2 = A0_2._units_blue
  L1_2(L2_2, L3_2)
end

L6_1.setup_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.pvp_arena_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.league
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.pvp_arena_hp_mod
  return L1_2
end

L6_1.get_pvp_hp_mod = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pvp_hp_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  return L3_2(L4_2, L5_2)
end

L6_1.create_left_unit = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_pvp_hp_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  return L3_2(L4_2, L5_2)
end

L6_1.create_right_unit = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.timeout
  if A1_2 == L2_2 then
    L2_2 = A0_2.player_souls
    L3_2 = A0_2.enemy_souls
    if L2_2 > L3_2 then
      L2_2 = L4_1.battle_result_code
      A1_2 = L2_2.win
    else
      L2_2 = A0_2.player_souls
      L3_2 = A0_2.enemy_souls
      if L2_2 < L3_2 then
        L2_2 = L4_1.battle_result_code
        A1_2 = L2_2.lose
      end
    end
  end
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.end_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.end_battle = L8_1

function L8_1(A0_2)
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
    L3_2 = L3_2.draw
    L1_2(L2_2, L3_2)
  else
    L1_2 = L6_1.baseclass
    L1_2 = L1_2.process_end_conditions
    L2_2 = A0_2
    L1_2(L2_2)
  end
end

L6_1.process_end_conditions = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L4_1.battle_state
  L2_2 = L2_2.finish
  if L1_2 ~= L2_2 then
    return
  end
  L1_2 = A0_2.result_code
  L2_2 = L4_1.battle_result_code
  L2_2 = L2_2.draw
  if L1_2 == L2_2 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = L6_1.baseclass
    L1_2 = L1_2.get_stars
    L2_2 = A0_2
    return L1_2(L2_2)
  end
end

L6_1.get_stars = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.heroes_battle_options
  return L1_2
end

L6_1.get_player_battle_options = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.enemies_battle_options
  return L1_2
end

L6_1.get_enemy_battle_options = L8_1
return L6_1
