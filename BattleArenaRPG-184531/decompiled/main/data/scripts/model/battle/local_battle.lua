local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.pvp_arena_battle"
L8_1 = L8_1(L9_1)
L8_1 = L8_1.on_unit_die
L7_1.on_unit_die = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A2_2
  L3_2 = A2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2.rand
  L4_2 = L4_2.seed
  L5_2 = A2_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L7_1
  L7_2 = L3_1
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.random_seed = L4_2
  L6_2.start_time = L3_2
  L6_2.enemy_souls = 0
  L6_2.player_souls = 0
  L8_2 = L6_2
  L7_2 = L6_2.load_battle_options
  L10_2 = L6_2
  L9_2 = L6_2.load_user_battle_options
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L6_2
  L10_2 = L6_2.load_user_battle_options
  L12_2 = A2_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = L6_2
  L7_2 = L6_2.init_left_camp
  L9_2 = A0_2
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.init_right_camp
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L7_1.create = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L7_1.baseclass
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
  A0_2.league = A2_2
  L3_2 = L2_1.pvp_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L3_2 = L3_2.mp_bonus
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.mp_bonus = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_pvp_hp_mod
  L3_2 = L3_2(L4_2)
  A0_2.hp_bonus = L3_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.type = "local_battle"
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.player_souls
  L1_2.player_souls = L2_2
  L2_2 = A0_2.league
  L1_2.league = L2_2
  L2_2 = A0_2.start_heroes
  L1_2.start_heroes = L2_2
  L2_2 = A0_2.start_enemies
  L1_2.start_enemies = L2_2
  return L1_2
end

L7_1.get_log = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "LocalBattle.from_log"
  L3_2 = L0_1.tostringf
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L1_2 = L7_1
  L2_2 = L3_1
  L3_2 = A0_2.seed
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.league
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.restore_log = A0_2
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
  return L1_2
end

L7_1.from_log = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.pvp_arena_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.league
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.pvp_arena_hp_mod
  if not L1_2 then
    L1_2 = 1
  end
  return L1_2
end

L7_1.get_pvp_hp_mod = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1
  L3_2 = A1_2
  L4_2 = {}
  L5_2 = A0_2.hp_bonus
  L4_2.hp_mod = L5_2
  L5_2 = A0_2.mp_bonus
  L4_2.mp_mod = L5_2
  return L2_2(L3_2, L4_2)
end

L7_1.create_right_unit = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1
  L3_2 = A1_2
  L4_2 = {}
  L5_2 = A0_2.hp_bonus
  L4_2.hp_mod = L5_2
  L5_2 = A0_2.mp_bonus
  L4_2.mp_mod = L5_2
  return L2_2(L3_2, L4_2)
end

L7_1.create_left_unit = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.init_left_camp = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.init_right_camp = L8_1
return L7_1
