local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L5_1 = "model.battle.guild_boss"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.pvp_hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.battle.clanwar_boss_skill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.clanwar_boss_ability"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.battle_clanwar"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.clanwar_buff"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.battle.titan_unit"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.battle.local_bot_titan"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L4_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L13_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.is_boss = true
  L7_2 = A2_2.abilities
  L6_2.abilities = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = "clanwar_boss_levels"
  return L1_2
end

L13_1.get_boss_levels_defs = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L7_1
  return L1_2
end

L13_1.get_skill_class = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L8_1
  return L1_2
end

L13_1.get_ability_class = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.level
  L1_2 = L1_2 + 1
  L2_2 = L2_1.clanwar_settings
  L2_2 = L2_2.boss_max_level
  if L1_2 <= L2_2 then
    A0_2.level = L1_2
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "BossUnit level_up "
    L4_2 = A0_2.level
    L2_2(L3_2, L4_2)
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "BossUnit can not do level_up"
    L4_2 = A0_2.level
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.rebuild
  L2_2(L3_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.update_hp_info
    L2_2(L3_2)
  end
end

L13_1.level_up = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.take_damage
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L13_1.take_damage = L14_1
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L15_1 = L9_1.merge_perks
L14_1.merge_perks = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.rand
  L5_2 = L5_2.seed
  L6_2 = L14_1
  L7_2 = L3_1
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.random_seed = L5_2
  L6_2.start_time = A1_2
  L6_2.battle_phase = A2_2
  L6_2.boss_config = A3_2
  L6_2.league = L4_2
  L8_2 = L6_2
  L7_2 = L6_2.load_battle_options
  L10_2 = L6_2
  L9_2 = L6_2.load_user_battle_options
  L11_2 = A0_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = nil
  L7_2(L8_2, L9_2, L10_2)
  return L6_2
end

L14_1.create = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A0_2.initial_positions
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = {}
    L9_2 = L7_2[1]
    L10_2 = L7_2[2]
    L10_2 = L10_2 + 25
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  A0_2.initial_positions = L2_2
  L3_2 = L5_1.camp
  L3_2 = L3_2.right
  A0_2.enemy_camp = L3_2
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.boss_battle_time
  A0_2.time = L3_2
  A0_2.boss_soul = 0
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.boss_max_level
  A0_2.max_level = L3_2
  A0_2.immortal_boss = false
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.boss_titan_hp_mod
  L2_2.hp_mod = L3_2
  L3_2 = L11_1
  L4_2 = A1_2
  L5_2 = {}
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.will_cast_manual_skill = false
  return L3_2
end

L14_1.create_titan = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.boss_config
  L1_2.boss_config = L2_2
  L2_2 = A0_2.max_level
  L1_2.max_level = L2_2
  L2_2 = A0_2.boss_soul
  L1_2.boss_soul = L2_2
  L2_2 = A0_2.random_seed
  L1_2.random_seed = L2_2
  L2_2 = A0_2.start_time
  L1_2.at = L2_2
  L2_2 = A0_2.start_heroes
  L1_2.start_heroes = L2_2
  L2_2 = A0_2.start_enemies
  L1_2.start_enemies = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.boss_battle_time
  L4_2 = A0_2.time
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2(L3_2)
  L1_2.battle_time = L2_2
  L2_2 = A0_2.battle_phase
  L1_2.battle_phase = L2_2
  L2_2 = A0_2.start_perks
  L1_2.start_perks = L2_2
  L2_2 = A0_2.immortal_boss
  L1_2.immortal_boss = L2_2
  return L1_2
end

L14_1.get_log = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.random_seed
  L2_2 = L14_1
  L3_2 = L3_1
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.boss_config
  L2_2.boss_config = L3_2
  L2_2.random_seed = L1_2
  L3_2 = A0_2.at
  L2_2.start_time = L3_2
  L3_2 = A0_2.battle_phase
  L2_2.battle_phase = L3_2
  L3_2 = A0_2.heroes_battle_options
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.heroes_battle_options = L3_2
  L3_2 = A0_2.enemies_battle_options
  if not L3_2 then
    L3_2 = {}
  end
  L2_2.enemies_battle_options = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.init_left_camp
  L5_2 = A0_2.start_heroes
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_right_camp
  L5_2 = A0_2.start_enemies
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.restore_events
  L5_2 = A0_2.events
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.init_perks
  L5_2 = A0_2.start_perks
  L3_2(L4_2, L5_2)
  return L2_2
end

L14_1.from_log = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.init_left_camp = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.init_right_camp = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1
  L3_2 = A1_2
  L4_2 = A0_2.boss_config
  return L2_2(L3_2, L4_2)
end

L14_1.create_right_unit = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = L2_1.clanwar_settings
  L3_2 = L3_2.boss_hero_hp_mod
  L2_2.hp_mod = L3_2
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L14_1.create_left_unit = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_player_alive_count
  L1_2 = L1_2(L2_2)
  if L1_2 == 0 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2.alive_camps
  L2_2 = A0_2.player_camp
  L3_2 = L5_1.camp_mod
  L3_2 = L3_2.enemy
  L2_2 = L2_2 * L3_2
  L1_2 = L1_2[L2_2]
  L1_2 = #L1_2
  if L1_2 == 0 then
    L1_2 = true
    return L1_2
  end
  L1_2 = A0_2.time
  if L1_2 <= 0 then
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

L14_1.need_finish_battle = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.active_relic
  if L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.need_finish_battle
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.boss_soul
    if 0 < L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.end_battle
      L3_2 = L5_1.battle_result_code
      L3_2 = L3_2.win
      L1_2(L2_2, L3_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.end_battle
      L3_2 = L5_1.battle_result_code
      L3_2 = L3_2.lose
      L1_2(L2_2, L3_2)
    end
  end
end

L14_1.process_end_conditions = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.is_guild_boss
  L3_2 = L3_2(L4_2)
  if L3_2 then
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

L14_1.on_boss_die = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  A0_2.start_perks = A1_2
  L2_2 = L9_1.merge_perks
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
    L8_2 = L10_1.create
    L9_2 = A0_2
    L10_2 = L7_2
    L11_2 = L5_1.camp
    L11_2 = L11_2.left
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.left_perks
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L14_1.init_perks = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L14_1.baseclass
  L3_2 = L3_2.on_unit_die
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.config
  L3_2 = L3_2.is_summoned
  if not L3_2 then
    L3_2 = A1_2.self_camp
    L4_2 = L5_1.camp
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

L14_1.on_unit_die = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L14_1.baseclass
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

L14_1.preload_resources = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L14_1.baseclass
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

L14_1.start = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L14_1.baseclass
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

L14_1.update_world = L15_1
return L14_1
