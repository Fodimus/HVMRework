local L0_130179, L2_130181 = require, "utils.common"
L0_130179 = L0_130179(L2_130181)
L2_130181 = L0_130179.class
local L3_130182 = require("model.commands.base")
L2_130181 = L2_130181(L3_130182, require("model.commands.base"))
L3_130182 = {}
L3_130182.multi_attack = {type = "boolean", optional = true}
L2_130181.arguments_def = L3_130182

function L3_130182(A0_130183, A1_130184)
  local L3_130185 = L1_130180.baseclass._init, A0_130183, "depths_chaos_event_attack"
  local L4_130186 = A0_130183, "depths_chaos_event_attack", A1_130184
  L3_130185(L4_130186, "depths_chaos_event_attack", A1_130184)
  local L5_130187 = "depths_chaos_event_attack"
end

L2_130181._init = L3_130182

function L3_130182(A0_130188, A1_130189)
  local L3_130190 = A1_130189.ds.depths_chaos_event.attack, A1_130189.ds.depths_chaos_event, A1_130189
  local L4_130191 = A1_130189.ds.depths_chaos_event, A1_130189, A0_130188
  local L5_130192 = A1_130189, A0_130188, A0_130188.args
  L3_130190(L4_130191, L5_130192, A0_130188, A0_130188.args.multi_attack or false)
  local L6_130193 = A0_130188
end

L2_130181.execute_impl = L3_130182
return L2_130181
