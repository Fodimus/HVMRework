local L0_137132 = require, "utils.common"
local L0_137132, L1_137133 = L0_137132("utils.common"), "utils.common"
L1_137133 = require
L1_137133 = L1_137133("model.commands.base")
local L2_137134 = L0_137132.class, L1_137133
local L2_137134, L3_137135 = L2_137134(L1_137133), L1_137133

function L3_137135(A0_137136, A1_137137)
  local L3_137138 = L2_137134.baseclass._init, A0_137136, "squad_join_recommended"
  local L4_137139 = A0_137136, "squad_join_recommended", A1_137137
  L3_137138(L4_137139, "squad_join_recommended", A1_137137)
  local L5_137140 = "squad_join_recommended"
end

L2_137134._init = L3_137135

function L3_137135(A0_137141, A1_137142)
  local L2_137143, L3_137144, L4_137145
  L2_137143 = A1_137142.ds
  L2_137143 = L2_137143.user
  L2_137143 = L2_137143.stats
  L2_137143.guild_activity = 0
  L2_137143 = A1_137142.exec_time
  L3_137144 = A1_137142.ds
  L3_137144 = L3_137144.user
  L3_137144 = L3_137144.stats
  L3_137144.guild_join_time = L2_137143
  L3_137144 = A1_137142.ds
  L3_137144 = L3_137144.user
  L3_137144 = L3_137144.stats
  L4_137145 = A1_137142.ds
  L4_137145 = L4_137145.user
  L4_137145 = L4_137145.stats
  L4_137145 = L4_137145.entered_guild
  L4_137145 = L4_137145 + 1
  L3_137144.entered_guild = L4_137145
end

L2_137134.execute_impl = L3_137135
return L2_137134
