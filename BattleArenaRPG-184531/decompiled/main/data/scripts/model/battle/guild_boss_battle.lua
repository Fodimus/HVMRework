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
L5_1 = "model.battle.guild_boss"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.pvp_hero"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L4_1
L7_1 = L7_1(L8_1)

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L7_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.is_boss = true
  L7_2 = A2_2.positive_tag
  L6_2.positive_tag = L7_2
  L7_2 = A2_2.negative_tag
  L6_2.negative_tag = L7_2
  L7_2 = A2_2.abilities
  L6_2.abilities = L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L7_1._init = L8_1
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.seed
  L3_2 = L8_1
  L4_2 = L3_1
  L5_2 = L2_2
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2.boss_config
  L3_2.boss_config = L4_2
  L3_2.random_seed = L2_2
  L4_2 = A0_2.at
  L3_2.start_time = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.load_battle_options
  L7_2 = L3_2
  L6_2 = L3_2.load_user_battle_options
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = nil
  L4_2(L5_2, L6_2, L7_2)
  return L3_2
end

L8_1.create = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L8_1.baseclass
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
  L3_2 = L2_1.guild_boss_settings
  L3_2 = L3_2.battle_length
  A0_2.time = L3_2
  A0_2.boss_soul = 0
  L3_2 = L2_1.guild_boss_settings
  L3_2 = L3_2.boss_max_level
  A0_2.max_level = L3_2
  L3_2 = L2_1.guild_boss_settings
  L3_2 = L3_2.positive_tags_value
  A0_2.positive_tags_value = L3_2
  L3_2 = L2_1.guild_boss_settings
  L3_2 = L3_2.negative_tags_value
  A0_2.negative_tags_value = L3_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.get_log
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.positive_tags_value
  L1_2.positive_tags_value = L2_2
  L2_2 = A0_2.negative_tags_value
  L1_2.negative_tags_value = L2_2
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
  return L1_2
end

L8_1.get_log = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.random_seed
  L2_2 = L8_1
  L3_2 = L3_1
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.boss_config
  L2_2.boss_config = L3_2
  L2_2.random_seed = L1_2
  L3_2 = A0_2.at
  L2_2.start_time = L3_2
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
  return L2_2
end

L8_1.from_log = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_heroes = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.init_left_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.init_left_camp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = L0_1.copy
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.start_enemies = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.init_right_camp
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.init_right_camp = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1
  L3_2 = A1_2
  L4_2 = A0_2.boss_config
  return L2_2(L3_2, L4_2)
end

L8_1.create_right_unit = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = L2_1.guild_boss_settings
  L3_2 = L3_2.hero_hp_mod
  L2_2.hp_mod = L3_2
  L3_2 = L6_1
  L4_2 = A1_2
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L8_1.create_left_unit = L9_1

function L9_1(A0_2)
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

L8_1.need_finish_battle = L9_1

function L9_1(A0_2)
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

L8_1.process_end_conditions = L9_1

function L9_1(A0_2, A1_2, A2_2)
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

L8_1.on_boss_die = L9_1
return L8_1
