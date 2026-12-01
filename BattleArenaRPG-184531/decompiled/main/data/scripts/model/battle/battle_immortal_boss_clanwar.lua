local L0_121064 = require, "utils.common"
local L0_121064, L1_121065 = L0_121064("utils.common"), "utils.common"
L1_121065 = require
local L1_121065, L2_121066 = L1_121065("model.defs"), "model.defs"
L2_121066 = require
local L2_121066, L3_121067 = L2_121066("model.random"), "model.random"
L3_121067 = require
local L3_121067, L4_121068 = L3_121067("model.battle.guild_boss"), "model.battle.guild_boss"
L4_121068 = require
local L4_121068, L5_121069 = L4_121068("model.battle.clanwar_boss_skill"), "model.battle.clanwar_boss_skill"
L5_121069 = require
local L5_121069, L6_121070 = L5_121069("model.battle.clanwar_boss_ability"), "model.battle.clanwar_boss_ability"
L6_121070 = require
L6_121070 = L6_121070("model.battle.battle_boss_clanwar")
local L7_121071 = L0_121064.class, L3_121067
L7_121071 = L7_121071(L3_121067)

function L7_121071._init(A0_121074, A1_121075, A2_121076)
  local L3_121077 = L7_121071.baseclass._init, A0_121074
  local L4_121078 = A0_121074, A1_121075
  local L5_121079 = A1_121075, {
    is_monster = true,
    is_boss = true,
    abilities = A2_121076.abilities
  }
  local L7_121081 = {
    is_monster = true,
    is_boss = true,
    abilities = A2_121076.abilities
  }
  L3_121077(L4_121078, L5_121079, L7_121081)
end

function L7_121071.get_boss_levels_defs(A0_121082)
  return "clanwar_immortal_boss_levels"
end

function L7_121071.get_skill_class(A0_121083)
  return L4_121068
end

function L7_121071.get_ability_class(A0_121084)
  return L5_121069
end

function L7_121071.level_up(A0_121085)
  local L1_121086
  L1_121086 = A0_121085.level
  L1_121086 = L1_121086 + 1
  if L1_121086 <= L1_121065.clanwar_settings.boss_max_level then
    A0_121085.level = L1_121086
    log.info("BossUnit level_up ", A0_121085.level)
  else
    log.info("BossUnit can not do level_up", A0_121085.level)
    local L4_121089 = log.info
  end
  L4_121089 = A0_121085.rebuild
  L4_121089(A0_121085)
  L4_121089 = A0_121085.delegate
  if L4_121089 then
    L4_121089 = A0_121085.delegate
    L4_121089 = L4_121089.update_hp_info
    L4_121089(L4_121089)
    local L3_121088 = L4_121089
  end
end

function L7_121071.take_damage(A0_121090, A1_121091)
  local L3_121092 = L7_121071.baseclass.baseclass.take_damage, A0_121090, A1_121091
  do return L3_121092(A0_121090, A1_121091) end
  local L4_121093 = A0_121090
end

local L8_121072 = L0_121064.class, L6_121070
local L8_121072, L9_121073 = L8_121072(L6_121070), L6_121070

function L9_121073(A0_121094, A1_121095, A2_121096, A3_121097)
  local L4_121098, L5_121099 = A0_121094.model.user.pvp_arena.get_current_league, A0_121094.model.user.pvp_arena, A1_121095
  L4_121098 = L4_121098(L5_121099, A1_121095)
  L5_121099 = A0_121094.rand
  L5_121099 = L5_121099.seed
  local L6_121100 = L8_121072, L2_121066
  L6_121100 = L6_121100(L2_121066(L5_121099), L4_121098)
  L6_121100.random_seed = L5_121099
  L6_121100.start_time = A1_121095
  L6_121100.battle_phase = A2_121096
  L6_121100.boss_config = A3_121097
  L6_121100.league = L4_121098
  local L7_121101, L8_121102 = L6_121100.load_battle_options, L6_121100
  local L11_121105 = L6_121100:load_user_battle_options(A0_121094)
  L7_121101(L8_121102, L11_121105, nil)
  local L10_121104
  return L6_121100
end

L8_121072.create = L9_121073

function L9_121073(A0_121106, A1_121107)
  local L3_121108 = L8_121072.baseclass._init, A0_121106, A1_121107
  L3_121108(A0_121106, A1_121107)
  local L4_121109 = A0_121106
  A0_121106.immortal_boss = true
end

L8_121072._init = L9_121073

function L9_121073(A0_121110, A1_121111)
  local L3_121112 = L7_121071, A1_121111, A0_121110.boss_config
  do return L3_121112(A1_121111, A0_121110.boss_config) end
  local L4_121113 = A1_121111
end

L8_121072.create_right_unit = L9_121073

function L9_121073(A0_121114)
  local L1_121115, L2_121116
  L1_121115 = A0_121114.random_seed
  L2_121116 = L8_121072
  L2_121116 = L2_121116(L2_121066(L1_121115))
  L2_121116.boss_config = A0_121114.boss_config
  L2_121116.random_seed = L1_121115
  L2_121116.start_time = A0_121114.at
  L2_121116.battle_phase = A0_121114.battle_phase
  L2_121116.heroes_battle_options = A0_121114.heroes_battle_options or {}
  L2_121116.enemies_battle_options = A0_121114.enemies_battle_options or {}
  L2_121116:init_left_camp(A0_121114.start_heroes)
  L2_121116:init_right_camp(A0_121114.start_enemies)
  L2_121116:restore_events(A0_121114.events)
  local L3_121117, L4_121118 = L2_121116.init_perks, L2_121116, A0_121114.start_perks
  L3_121117(L4_121118, A0_121114.start_perks)
  local L5_121119 = A0_121114.start_perks
  return L2_121116
end

L8_121072.from_log = L9_121073
return L8_121072
