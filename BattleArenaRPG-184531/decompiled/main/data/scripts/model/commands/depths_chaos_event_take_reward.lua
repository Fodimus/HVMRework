local L0_130224, L2_130226 = require, "utils.common"
L0_130224 = L0_130224(L2_130226)
L2_130226 = L0_130224.class
local L3_130227 = require("model.commands.base")
L2_130226 = L2_130226(L3_130227, require("model.commands.base"))
L3_130227 = {}
L3_130227.reward_id = "number"
L2_130226.arguments_def = L3_130227

function L3_130227(A0_130228, A1_130229)
  local L3_130230 = L1_130225.baseclass._init, A0_130228, "depths_chaos_event_take_reward"
  local L4_130231 = A0_130228, "depths_chaos_event_take_reward", A1_130229
  L3_130230(L4_130231, "depths_chaos_event_take_reward", A1_130229)
  local L5_130232 = "depths_chaos_event_take_reward"
end

L2_130226._init = L3_130227

function L3_130227(A0_130233, A1_130234)
  local L3_130235 = A1_130234.ds.depths_chaos_event.take_reward, A1_130234.ds.depths_chaos_event, A1_130234
  local L4_130236 = A1_130234.ds.depths_chaos_event, A1_130234, A0_130233
  local L5_130237 = A1_130234, A0_130233, A0_130233.args
  L3_130235(L4_130236, L5_130237, A0_130233, A0_130233.args.reward_id)
  local L6_130238 = A0_130233
end

L2_130226.execute_impl = L3_130227
return L2_130226
