local L0_137873, L4_137877 = require, "utils.common"
L0_137873 = L0_137873(L4_137877)
L4_137877 = require
L4_137877 = L4_137877("model.commands.start_pvp_arena_battle")
local L2_137875 = L0_137873.class, L4_137877
local L2_137875, L3_137876 = L2_137875(L4_137877), L4_137877
L3_137876 = {}
L3_137876.opponent = {type = "table"}
L3_137876.battle_id = {type = "number"}
L2_137875.arguments_def = L3_137876

function L3_137876(A0_137878, A1_137879)
  local L3_137880 = L1_137874.baseclass._init, A0_137878, "start_pvp_duel_battle"
  local L4_137881 = A0_137878, "start_pvp_duel_battle", A1_137879
  L3_137880(L4_137881, "start_pvp_duel_battle", A1_137879)
  local L5_137882 = "start_pvp_duel_battle"
end

L2_137875._init = L3_137876

function L3_137876(A0_137883, A1_137884)
  local L2_137885, L3_137886
  L2_137885 = A1_137884.ds
  L2_137885 = L2_137885.user
  L2_137885 = L2_137885.pvp_arena
  L3_137886 = A1_137884.ds
  L3_137886 = L3_137886.user
  L3_137886 = L3_137886.pvp_arena
  L3_137886 = L3_137886.rating
  L2_137885.lose_rating = L3_137886
  L2_137885 = A1_137884.ds
  L2_137885 = L2_137885.user
  L2_137885 = L2_137885.pvp_arena
  L3_137886 = A1_137884.ds
  L3_137886 = L3_137886.user
  L3_137886 = L3_137886.pvp_arena
  L3_137886 = L3_137886.rating
  L2_137885.win_rating = L3_137886
  L2_137885 = A1_137884.ds
  L2_137885 = L2_137885.user
  L2_137885 = L2_137885.pvp_arena
  L3_137886 = A0_137883.args
  L3_137886 = L3_137886.battle_id
  L2_137885.battle_id = L3_137886
  L2_137885 = A1_137884.ds
  L2_137885 = L2_137885.user
  L2_137885 = L2_137885.pvp_arena
  L2_137885.clone_bot = false
end

L2_137875.execute_impl = L3_137876
return L2_137875
