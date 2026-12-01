local L0_132084 = require, "utils.common"
local L0_132084, L1_132085 = L0_132084("utils.common"), "utils.common"
L1_132085 = require
L1_132085 = L1_132085("model.commands.base")
local L2_132086 = L0_132084.class, L1_132085
local L2_132086, L3_132087 = L2_132086(L1_132085), L1_132085
L2_132086.need_guild_world = true

function L3_132087(A0_132088, A1_132089, A2_132090)
  local L4_132091 = L2_132086.baseclass._init, A0_132088, A1_132089
  local L5_132092 = A0_132088, A1_132089, A2_132090
  L4_132091(L5_132092, A1_132089, A2_132090)
  local L6_132093 = A1_132089
end

L2_132086._init = L3_132087

function L3_132087(A0_132094, A1_132095)
  A0_132094:execute_user_world(A1_132095)
  local L4_132096 = A0_132094.execute_guild_world, A0_132094, A1_132095, A1_132095.guild
  L4_132096(A0_132094, A1_132095, A1_132095.guild)
  local L5_132097 = A0_132094
end

L2_132086.execute_impl = L3_132087
return L2_132086
