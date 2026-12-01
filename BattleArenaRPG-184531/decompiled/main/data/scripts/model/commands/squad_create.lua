local L0_137069 = require, "utils.common"
local L0_137069, L1_137070 = L0_137069("utils.common"), "utils.common"
L1_137070 = require
L1_137070 = L1_137070("model.commands.base")
local L2_137071 = L0_137069.class, L1_137070
local L2_137071, L3_137072 = L2_137071(L1_137070), L1_137070

function L3_137072(A0_137073, A1_137074)
  local L3_137075 = L2_137071.baseclass._init, A0_137073, "squad_create"
  local L4_137076 = A0_137073, "squad_create", A1_137074
  L3_137075(L4_137076, "squad_create", A1_137074)
  local L5_137077 = "squad_create"
end

L2_137071._init = L3_137072

function L3_137072(A0_137078, A1_137079)
  local L2_137080, L3_137081, L4_137082
  L2_137080 = A1_137079.ds
  L2_137080 = L2_137080.user
  L2_137080 = L2_137080.stats
  L2_137080.guild_activity = 0
  L2_137080 = A1_137079.exec_time
  L3_137081 = A1_137079.ds
  L3_137081 = L3_137081.user
  L3_137081 = L3_137081.stats
  L3_137081.guild_join_time = L2_137080
  L3_137081 = A1_137079.ds
  L3_137081 = L3_137081.user
  L3_137081 = L3_137081.stats
  L4_137082 = A1_137079.ds
  L4_137082 = L4_137082.user
  L4_137082 = L4_137082.stats
  L4_137082 = L4_137082.entered_guild
  L4_137082 = L4_137082 + 1
  L3_137081.entered_guild = L4_137082
end

L2_137071.execute_impl = L3_137072
return L2_137071
