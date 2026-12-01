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

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = A1_2.seed
  L7_2 = A2_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L8_2 = L7_2
  L7_2 = L7_2.get_current_league
  L9_2 = A1_2.started_at
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_1
  L9_2 = L3_1
  L10_2 = L6_2
  L9_2 = L9_2(L10_2)
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.random_seed = L6_2
  L9_2 = A1_2.started_at
  L8_2.start_time = L9_2
  L9_2 = tonumber
  L10_2 = A1_2.key
  L9_2 = L9_2(L10_2)
  L8_2.battle_num = L9_2
  L8_2.enemy_souls = 0
  L8_2.player_souls = 0
  L8_2.order_id = A3_2
  L8_2.opp_order = A3_2
  L8_2.user_order = A4_2
  L8_2.is_hi = A5_2
  L10_2 = L8_2
  L9_2 = L8_2.load_battle_options
  L12_2 = L8_2
  L11_2 = L8_2.load_user_battle_options
  L13_2 = A2_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = nil
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A2_2.model
  L9_2 = L9_2.bastion
  L10_2 = L9_2
  L9_2 = L9_2.get_squad
  L11_2 = L8_2.user_order
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L8_2
  L10_2 = L8_2.init_left_camp
  L12_2 = A2_2.model
  L12_2 = L12_2.bastion
  L13_2 = L12_2
  L12_2 = L12_2.dump_units
  L14_2 = L9_2
  L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
  L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = L8_2
  L10_2 = L8_2.init_right_camp
  L12_2 = L8_2.opp_order
  L12_2 = A0_2[L12_2]
  L10_2(L11_2, L12_2)
  return L8_2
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
  L3_2 = L2_1.bastion_settings
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
  A0_2.league = A2_2
  L3_2 = L2_1.pvp_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L3_2 = L3_2.mp_bonus
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.mp_bonus = L3_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.type = "bastion"
  L2_2 = A0_2.order_id
  L1_2.order_id = L2_2
  L2_2 = A0_2.opp_order
  L1_2.opp_order = L2_2
  L2_2 = A0_2.user_order
  L1_2.user_order = L2_2
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = A0_2.is_hi
  L1_2.is_hi = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1.bastion_settings
  L3_2 = L3_2.battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.player_souls
  L1_2.player_souls = L2_2
  L2_2 = A0_2.league
  L1_2.league = L2_2
  return L1_2
end

L7_1.get_log = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "BastionBattle.from_log"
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
  L2_2 = A0_2.opp_order
  L1_2.opp_order = L2_2
  L2_2 = A0_2.user_order
  L1_2.user_order = L2_2
  L2_2 = A0_2.is_hi
  L1_2.is_hi = L2_2
  L2_2 = A0_2.order_id
  L1_2.order_id = L2_2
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
  L3_2 = A0_2
  L2_2 = A0_2.get_pvp_hp_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  return L3_2(L4_2, L5_2)
end

L7_1.create_right_unit = L8_1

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

L7_1.create_left_unit = L8_1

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
      else
        L2_2 = A0_2.player_souls
        L3_2 = A0_2.enemy_souls
        if L2_2 == L3_2 then
          L2_2 = L4_1.battle_result_code
          A1_2 = L2_2.draw
        end
      end
    end
  end
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.end_battle
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.end_battle = L8_1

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

L7_1.process_end_conditions = L8_1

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
  L2_2 = L2_2.win
  if L1_2 ~= L2_2 then
    L1_2 = 0
    return L1_2
  else
    L1_2 = L7_1.baseclass
    L1_2 = L1_2.get_stars
    L2_2 = A0_2
    return L1_2(L2_2)
  end
end

L7_1.get_stars = L8_1
return L7_1
