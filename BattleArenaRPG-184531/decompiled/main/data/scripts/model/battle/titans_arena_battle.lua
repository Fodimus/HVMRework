local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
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
L6_1 = "model.battle.titan_unit"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.local_bot_titan"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.pvp_arena_battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.buffs.unremovable"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L10_1 = L7_1.process_end_conditions
L9_1.process_end_conditions = L10_1
L10_1 = L7_1.get_stars
L9_1.get_stars = L10_1
L10_1 = L7_1.end_battle
L9_1.end_battle = L10_1
L10_1 = {}
L11_1 = {}
L12_1 = -60
L13_1 = 0
L11_1[1] = L12_1
L11_1[2] = L13_1
L12_1 = {}
L13_1 = -140
L14_1 = -40
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = -220
L15_1 = 0
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = {}
L15_1 = -300
L16_1 = -40
L14_1[1] = L15_1
L14_1[2] = L16_1
L15_1 = {}
L16_1 = -380
L17_1 = 0
L15_1[1] = L16_1
L15_1[2] = L17_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L10_1[4] = L14_1
L10_1[5] = L15_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2.model
  L6_2 = L6_2.titans_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league
  L6_2 = L6_2(L7_2)
  L7_2 = L9_1
  L8_2 = L3_1
  L9_2 = A2_2
  L8_2 = L8_2(L9_2)
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.random_seed = A2_2
  L7_2.start_time = A1_2
  L7_2.enemy_souls = 0
  L7_2.player_souls = 0
  L9_2 = L7_2
  L8_2 = L7_2.load_battle_options
  L11_2 = L7_2
  L10_2 = L7_2.load_user_battle_options
  L12_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A5_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L7_2
  L8_2 = L7_2.init_left_camp
  L10_2 = A3_2
  L8_2(L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.init_right_camp
  L10_2 = A4_2
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.model
  L8_2 = L8_2.titans_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_season_bonuses
  L8_2 = L8_2(L9_2)
  L10_2 = L7_2
  L9_2 = L7_2.init_perks
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  return L7_2
end

L9_1.create = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L10_1
  A0_2.initial_positions = L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.left
  A0_2.player_camp = L3_2
  L3_2 = L4_1.camp
  L3_2 = L3_2.right
  A0_2.enemy_camp = L3_2
  L3_2 = L2_1.titans_arena_settings
  L3_2 = L3_2.battle_time
  A0_2.time = L3_2
  A0_2.league = A2_2
  L3_2 = L2_1.titans_arena_leagues
  L3_2 = L3_2.by_id
  L4_2 = A0_2.league
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.mp_bonus
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.mp_bonus = L3_2
end

L9_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2.type = "titans_arena"
  L2_2 = A0_2.start_time
  L1_2.start_time = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1.titans_arena_settings
  L3_2 = L3_2.battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.player_souls
  L1_2.player_souls = L2_2
  L2_2 = A0_2.enemy_souls
  L1_2.enemy_souls = L2_2
  L2_2 = A0_2.league
  L1_2.league = L2_2
  L2_2 = A0_2.start_perks
  L1_2.start_perks = L2_2
  L2_2 = A0_2.random_seed
  L1_2.seed = L2_2
  L2_2 = A0_2.left_camp_power
  L1_2.player_power = L2_2
  L2_2 = A0_2.right_camp_power
  L1_2.enemy_power = L2_2
  return L1_2
end

L9_1.get_log = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L9_1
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
  L2_2 = A0_2.seed
  L1_2.random_seed = L2_2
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

L9_1.from_log = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.titans_arena_leagues
  L1_2 = L1_2.by_id
  L2_2 = A0_2.league
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.hp_bonus
  return L2_2
end

L9_1.get_battle_mod = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_battle_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  return L3_2(L4_2, L5_2)
end

L9_1.create_right_titan = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_battle_mod
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1
  L4_2 = A1_2
  L5_2 = {}
  L5_2.hp_mod = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.will_cast_manual_skill = false
  return L3_2
end

L9_1.create_titan = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.start_perks = A1_2
  L2_2 = {}
  A0_2.season_perks = L2_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.titans_arena_buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.season_perks
    L10_2 = L2_1.buffs
    L10_2 = L10_2.by_id
    L11_2 = L7_2.buff_id
    L10_2 = L10_2[L11_2]
    L8_2(L9_2, L10_2)
  end
end

L9_1.init_perks = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L4_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.proto
    L5_2 = L5_2.is_season
    if L5_2 then
      L5_2 = ipairs
      L6_2 = A0_2.start_perks
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = L2_1.titans_arena_buffs
        L10_2 = L10_2.by_id
        L10_2 = L10_2[L9_2]
        L11_2 = {}
        L12_2 = ipairs
        L13_2 = L10_2.fields
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          L17_2 = L10_2.arg
          L18_2 = L10_2.full_value
          if not L18_2 then
            L18_2 = L4_2.attribs
            L18_2 = L18_2[L16_2]
            if not L18_2 then
              L18_2 = 0
            end
            L19_2 = L17_2 * L18_2
            L17_2 = L19_2 * 0.01
            if L16_2 == "HP" then
              L19_2 = L4_2.config
              L19_2 = L19_2.hp_mod
              if not L19_2 then
                L19_2 = 1
              end
              L17_2 = L17_2 / L19_2
            end
          end
          L11_2[L16_2] = L17_2
        end
        L12_2 = L0_1.wraptable
        L13_2 = L2_1.buffs
        L13_2 = L13_2.by_id
        L14_2 = L10_2.buff_id
        L13_2 = L13_2[L14_2]
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L8_1.create
        L14_2 = L12_2
        L15_2 = L4_2
        L16_2 = nil
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        L15_2 = L4_2
        L14_2 = L4_2.add_buff
        L16_2 = L13_2
        L17_2 = nil
        L14_2(L15_2, L16_2, L17_2)
      end
      L5_2 = L4_2.attribs
      L5_2 = L5_2.HP
      L4_2.hp = L5_2
    end
  end
end

L9_1.apply_perks = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.preload_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.season_perks
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.effect
    if L7_2 then
      L8_2 = A1_2
      L7_2 = A1_2.load_effect
      L9_2 = L6_2.effect
      L7_2(L8_2, L9_2)
    end
  end
end

L9_1.preload_resources = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.apply_perks
  L1_2(L2_2)
end

L9_1.start = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L9_1.baseclass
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

L9_1.do_tick = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.is_titan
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
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.on_unit_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.on_unit_die = L11_1
return L9_1
