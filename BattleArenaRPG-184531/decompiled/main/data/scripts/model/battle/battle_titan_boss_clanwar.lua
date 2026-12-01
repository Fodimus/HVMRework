local L0_121120 = require, "utils.common"
local L0_121120, L1_121121 = L0_121120("utils.common"), "utils.common"
L1_121121 = require
local L1_121121, L2_121122 = L1_121121("model.defs"), "model.defs"
L2_121122 = require
local L2_121122, L3_121123 = L2_121122("model.random"), "model.random"
L3_121123 = require
local L3_121123, L4_121124 = L3_121123("model.battle.guild_boss"), "model.battle.guild_boss"
L4_121124 = require
local L4_121124, L5_121125 = L4_121124("model.battle.clanwar_boss_skill"), "model.battle.clanwar_boss_skill"
L5_121125 = require
local L5_121125, L6_121126 = L5_121125("model.battle.clanwar_boss_ability"), "model.battle.clanwar_boss_ability"
L6_121126 = require
L6_121126 = L6_121126("model.battle.battle_boss_clanwar")
local L7_121127 = L0_121120.class, L3_121123
L7_121127 = L7_121127(L3_121123)

function L7_121127._init(A0_121130, A1_121131, A2_121132)
  local L3_121133 = L7_121127.baseclass._init, A0_121130
  local L4_121134 = A0_121130, A1_121131
  local L5_121135 = A1_121131, {
    is_monster = true,
    is_boss = true,
    abilities = A2_121132.abilities
  }
  local L7_121137 = {
    is_monster = true,
    is_boss = true,
    abilities = A2_121132.abilities
  }
  L3_121133(L4_121134, L5_121135, L7_121137)
end

function L7_121127.get_boss_levels_defs(A0_121138)
  return "clanwar_titan_boss_levels"
end

function L7_121127.get_skill_class(A0_121139)
  return L4_121124
end

function L7_121127.get_ability_class(A0_121140)
  return L5_121125
end

function L7_121127.level_up(A0_121141)
  local L1_121142
  L1_121142 = A0_121141.level
  L1_121142 = L1_121142 + 1
  if L1_121142 <= L1_121121.clanwar_settings.titan_boss_max_level then
    A0_121141.level = L1_121142
    log.info("BossUnit level_up ", A0_121141.level)
  else
    log.info("BossUnit can not do level_up", A0_121141.level)
    local L4_121145 = log.info
  end
  L4_121145 = A0_121141.rebuild
  L4_121145(A0_121141)
  L4_121145 = A0_121141.delegate
  if L4_121145 then
    L4_121145 = A0_121141.delegate
    L4_121145 = L4_121145.update_hp_info
    L4_121145(L4_121145)
    local L3_121144 = L4_121145
  end
end

function L7_121127.take_damage(A0_121146, A1_121147)
  local L3_121148 = L7_121127.baseclass.baseclass.take_damage, A0_121146, A1_121147
  do return L3_121148(A0_121146, A1_121147) end
  local L4_121149 = A0_121146
end

local L8_121128 = L0_121120.class, L6_121126
local L8_121128, L9_121129 = L8_121128(L6_121126), L6_121126

function L9_121129(A0_121150, A1_121151, A2_121152, A3_121153)
  local L4_121154, L5_121155 = A0_121150.model.user.pvp_arena.get_current_league, A0_121150.model.user.pvp_arena, A1_121151
  L4_121154 = L4_121154(L5_121155, A1_121151)
  L5_121155 = A0_121150.rand
  L5_121155 = L5_121155.seed
  local L6_121156 = L8_121128, L2_121122
  L6_121156 = L6_121156(L2_121122(L5_121155), L4_121154)
  L6_121156.random_seed = L5_121155
  L6_121156.start_time = A1_121151
  L6_121156.battle_phase = A2_121152
  L6_121156.boss_config = A3_121153
  L6_121156.league = L4_121154
  local L7_121157, L8_121158 = L6_121156.load_battle_options, L6_121156
  local L11_121161 = L6_121156:load_user_battle_options(A0_121150)
  L7_121157(L8_121158, L11_121161, nil)
  local L10_121160
  return L6_121156
end

L8_121128.create = L9_121129

function L9_121129(A0_121162, A1_121163)
  local L2_121164 = L8_121128.baseclass._init, A0_121162
  local L3_121165 = A0_121162, A1_121163
  L2_121164(L3_121165, A1_121163)
  local L4_121166 = A1_121163
  L2_121164 = L1_121121.clanwar_settings
  L2_121164 = L2_121164.titan_boss_max_level
  A0_121162.max_level = L2_121164
end

L8_121128._init = L9_121129

function L9_121129(A0_121167, A1_121168)
  local L3_121169 = L7_121127, A1_121168, A0_121167.boss_config
  do return L3_121169(A1_121168, A0_121167.boss_config) end
  local L4_121170 = A1_121168
end

L8_121128.create_right_unit = L9_121129

function L9_121129(A0_121171)
  local L1_121172, L2_121173
  L1_121172 = A0_121171.random_seed
  L2_121173 = L8_121128
  L2_121173 = L2_121173(L2_121122(L1_121172))
  L2_121173.boss_config = A0_121171.boss_config
  L2_121173.random_seed = L1_121172
  L2_121173.start_time = A0_121171.at
  L2_121173.battle_phase = A0_121171.battle_phase
  L2_121173.heroes_battle_options = A0_121171.heroes_battle_options or {}
  L2_121173.enemies_battle_options = A0_121171.enemies_battle_options or {}
  L2_121173:init_left_camp(A0_121171.start_heroes)
  L2_121173:init_right_camp(A0_121171.start_enemies)
  L2_121173:restore_events(A0_121171.events)
  local L3_121174, L4_121175 = L2_121173.init_perks, L2_121173, A0_121171.start_perks
  L3_121174(L4_121175, A0_121171.start_perks)
  local L5_121176 = A0_121171.start_perks
  return L2_121173
end

L8_121128.from_log = L9_121129
return L8_121128
