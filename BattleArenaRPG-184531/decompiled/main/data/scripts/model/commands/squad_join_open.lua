local L0_137118 = require, "utils.common"
local L0_137118, L1_137119 = L0_137118("utils.common"), "utils.common"
L1_137119 = require
L1_137119 = L1_137119("model.commands.base")
local L2_137120 = L0_137118.class, L1_137119
local L2_137120, L3_137121 = L2_137120(L1_137119), L1_137119

function L3_137121(A0_137122, A1_137123)
  local L3_137124 = L2_137120.baseclass._init, A0_137122, "squad_join_open"
  local L4_137125 = A0_137122, "squad_join_open", A1_137123
  L3_137124(L4_137125, "squad_join_open", A1_137123)
  local L5_137126 = "squad_join_open"
end

L2_137120._init = L3_137121

function L3_137121(A0_137127, A1_137128)
  local L2_137129, L3_137130, L4_137131
  L2_137129 = A1_137128.ds
  L2_137129 = L2_137129.user
  L2_137129 = L2_137129.stats
  L2_137129.guild_activity = 0
  L2_137129 = A1_137128.exec_time
  L3_137130 = A1_137128.ds
  L3_137130 = L3_137130.user
  L3_137130 = L3_137130.stats
  L3_137130.guild_join_time = L2_137129
  L3_137130 = A1_137128.ds
  L3_137130 = L3_137130.user
  L3_137130 = L3_137130.stats
  L4_137131 = A1_137128.ds
  L4_137131 = L4_137131.user
  L4_137131 = L4_137131.stats
  L4_137131 = L4_137131.entered_guild
  L4_137131 = L4_137131 + 1
  L3_137130.entered_guild = L4_137131
end

L2_137120.execute_impl = L3_137121
return L2_137120
