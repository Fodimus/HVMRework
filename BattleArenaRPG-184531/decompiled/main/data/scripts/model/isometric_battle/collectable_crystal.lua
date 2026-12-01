local L0_155985 = require, "utils.common"
local L0_155985, L1_155986 = L0_155985("utils.common"), "utils.common"
L1_155986 = require
local L1_155986, L2_155987 = L1_155986("model.defs"), "model.defs"
L2_155987 = require
L2_155987 = L2_155987("model.isometric_battle.collectable")
local L3_155988 = L0_155985.class, L2_155987
local L3_155988, L4_155989 = L3_155988(L2_155987), L2_155987

function L4_155989(A0_155990, A1_155991)
  local L2_155992 = L3_155988.baseclass._init, A0_155990
  local L3_155993 = A0_155990, A1_155991
  L2_155992(L3_155993, A1_155991)
  local L4_155994 = A1_155991
  L2_155992 = L1_155986.depths_chaos_battle_settings
  L2_155992 = L2_155992.crystal_collect_amount
  A0_155990.collect_on_damage = L2_155992
end

L3_155988._init = L4_155989
return L3_155988
