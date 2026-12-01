local L0_121177 = require, "utils.common"
local L0_121177, L1_121178 = L0_121177("utils.common"), "utils.common"
L1_121178 = require
local L1_121178, L2_121179 = L1_121178("model.defs"), "model.defs"
L2_121179 = require
local L2_121179, L3_121180 = L2_121179("model.random"), "model.random"
L3_121180 = require
local L3_121180, L4_121181 = L3_121180("model.battle.guild_boss"), "model.battle.guild_boss"
L4_121181 = require
local L4_121181, L5_121182 = L4_121181("model.battle.clanwar_boss_skill"), "model.battle.clanwar_boss_skill"
L5_121182 = require
local L5_121182, L6_121183 = L5_121182("model.battle.clanwar_boss_ability"), "model.battle.clanwar_boss_ability"
L6_121183 = require
L6_121183 = L6_121183("model.battle.battle_titan_boss_clanwar")
local L7_121184 = L0_121177.class, L3_121180
L7_121184 = L7_121184(L3_121180)

function L7_121184._init(A0_121187, A1_121188, A2_121189)
  local L3_121190 = L7_121184.baseclass._init, A0_121187
  local L4_121191 = A0_121187, A1_121188
  local L5_121192 = A1_121188, {
    is_monster = true,
    is_boss = true,
    abilities = A2_121189.abilities
  }
  local L7_121194 = {
    is_monster = true,
    is_boss = true,
    abilities = A2_121189.abilities
  }
  L3_121190(L4_121191, L5_121192, L7_121194)
end

function L7_121184.get_boss_levels_defs(A0_121195)
  return "clanwar_titan_immortal_boss_levels"
end

function L7_121184.get_skill_class(A0_121196)
  return L4_121181
end

function L7_121184.get_ability_class(A0_121197)
  return L5_121182
end

function L7_121184.level_up(A0_121198)
  local L1_121199
  L1_121199 = A0_121198.level
  L1_121199 = L1_121199 + 1
  if L1_121199 <= L1_121178.clanwar_settings.titan_boss_max_level then
    A0_121198.level = L1_121199
    log.info("BossUnit level_up ", A0_121198.level)
  else
    log.info("BossUnit can not do level_up", A0_121198.level)
    local L4_121202 = log.info
  end
  L4_121202 = A0_121198.rebuild
  L4_121202(A0_121198)
  L4_121202 = A0_121198.delegate
  if L4_121202 then
    L4_121202 = A0_121198.delegate
    L4_121202 = L4_121202.update_hp_info
    L4_121202(L4_121202)
    local L3_121201 = L4_121202
  end
end

function L7_121184.take_damage(A0_121203, A1_121204)
  local L3_121205 = L7_121184.baseclass.baseclass.take_damage, A0_121203, A1_121204
  do return L3_121205(A0_121203, A1_121204) end
  local L4_121206 = A0_121203
end

local L8_121185 = L0_121177.class, L6_121183
local L8_121185, L9_121186 = L8_121185(L6_121183), L6_121183

function L9_121186(A0_121207, A1_121208, A2_121209, A3_121210)
  local L4_121211, L5_121212 = A0_121207.model.user.pvp_arena.get_current_league, A0_121207.model.user.pvp_arena, A1_121208
  L4_121211 = L4_121211(L5_121212, A1_121208)
  L5_121212 = A0_121207.rand
  L5_121212 = L5_121212.seed
  local L6_121213 = L8_121185, L2_121179
  L6_121213 = L6_121213(L2_121179(L5_121212), L4_121211)
  L6_121213.random_seed = L5_121212
  L6_121213.start_time = A1_121208
  L6_121213.battle_phase = A2_121209
  L6_121213.boss_config = A3_121210
  L6_121213.league = L4_121211
  local L7_121214, L8_121215 = L6_121213.load_battle_options, L6_121213
  local L11_121218 = L6_121213:load_user_battle_options(A0_121207)
  L7_121214(L8_121215, L11_121218, nil)
  local L10_121217
  return L6_121213
end

L8_121185.create = L9_121186

function L9_121186(A0_121219, A1_121220)
  local L3_121221 = L8_121185.baseclass._init, A0_121219, A1_121220
  L3_121221(A0_121219, A1_121220)
  local L4_121222 = A0_121219
  A0_121219.immortal_boss = true
end

L8_121185._init = L9_121186

function L9_121186(A0_121223, A1_121224)
  local L3_121225 = L7_121184, A1_121224, A0_121223.boss_config
  do return L3_121225(A1_121224, A0_121223.boss_config) end
  local L4_121226 = A1_121224
end

L8_121185.create_right_unit = L9_121186

function L9_121186(A0_121227)
  local L1_121228, L2_121229
  L1_121228 = A0_121227.random_seed
  L2_121229 = L8_121185
  L2_121229 = L2_121229(L2_121179(L1_121228))
  L2_121229.boss_config = A0_121227.boss_config
  L2_121229.random_seed = L1_121228
  L2_121229.start_time = A0_121227.at
  L2_121229.battle_phase = A0_121227.battle_phase
  L2_121229.heroes_battle_options = A0_121227.heroes_battle_options or {}
  L2_121229.enemies_battle_options = A0_121227.enemies_battle_options or {}
  L2_121229:init_left_camp(A0_121227.start_heroes)
  L2_121229:init_right_camp(A0_121227.start_enemies)
  L2_121229:restore_events(A0_121227.events)
  local L3_121230, L4_121231 = L2_121229.init_perks, L2_121229, A0_121227.start_perks
  L3_121230(L4_121231, A0_121227.start_perks)
  local L5_121232 = A0_121227.start_perks
  return L2_121229
end

L8_121185.from_log = L9_121186
return L8_121185
