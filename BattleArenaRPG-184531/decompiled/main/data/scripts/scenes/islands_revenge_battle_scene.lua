local L0_178199, L4_178203 = require, "utils.common"
L0_178199 = L0_178199(L4_178203)
L4_178203 = require
local L4_178203, L2_178201 = L4_178203("model.commands"), "model.commands"
L2_178201 = require
local L2_178201, L3_178202 = L2_178201("client.context"), "client.context"
L3_178202 = L0_178199.class
local L5_178204 = require("scenes.islands_battle_scene")
L3_178202 = L3_178202(L5_178204, require("scenes.islands_battle_scene"))
L3_178202.name = "IslandsRevengeBattleScene"

function L5_178204(A0_178205)
  local L1_178206 = L2_178201.instance.islands:get_current_user()
  local L2_178207, L3_178208 = A0_178205.get_stat_mechanics, A0_178205, L1_178206
  local L4_178209 = L1_178206, "mine_revenge"
  local L2_178207, L5_178210 = L2_178207(L3_178208, L4_178209, "mine_revenge"), "mine_revenge"
  return L2_178207
end

L3_178202.get_stat_data = L5_178204

function L5_178204(A0_178211)
  return "mine_revenge"
end

L3_178202.get_stat_mechanics_robbery = L5_178204

function L5_178204(A0_178212, A1_178213)
  do return L1_178200.set_islands_revenge_battle_result(A1_178213) end
  local L3_178214 = L1_178200.set_islands_revenge_battle_result
end

L3_178202.create_end_command = L5_178204

function L5_178204(A0_178215)
  local L1_178216, L2_178217 = L2_178201.instance.islands.get_revenge_mine, L2_178201.instance.islands, A0_178215.battle
  local L1_178216, L3_178218 = L1_178216(L2_178217, A0_178215.battle.model.place_id), A0_178215.battle.model.place_id
  L1_178216 = L1_178216.level
  return L1_178216
end

L3_178202.get_attacked_mine_level = L5_178204

function L5_178204(A0_178219, A1_178220)
  local L3_178221 = L2_178201.instance.islands.get_revenge_mine, L2_178201.instance.islands, A1_178220
  do return L3_178221(L2_178201.instance.islands, A1_178220) end
  local L4_178222 = L2_178201.instance.islands
end

L3_178202.get_attacked_mine = L5_178204
return L3_178202
