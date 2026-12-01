local L0_137177, L2_137179 = require, "utils.common"
L0_137177 = L0_137177(L2_137179)
L2_137179 = L0_137177.class
local L3_137180 = require("model.commands.base")
L2_137179 = L2_137179(L3_137180, require("model.commands.base"))
L3_137180 = {}
L3_137180.action = {type = "string"}
L2_137179.arguments_def = L3_137180

function L3_137180(A0_137181, A1_137182)
  local L3_137183 = L1_137178.baseclass._init, A0_137181, "start_action"
  local L4_137184 = A0_137181, "start_action", A1_137182
  L3_137183(L4_137184, "start_action", A1_137182)
  local L5_137185 = "start_action"
end

L2_137179._init = L3_137180

function L3_137180(A0_137186, A1_137187)
  local L3_137188 = A1_137187.ds.actions[A0_137186.args.action].start, A1_137187.ds.actions[A0_137186.args.action], A1_137187
  local L4_137189 = A1_137187.ds.actions[A0_137186.args.action], A1_137187, A0_137186
  L3_137188(L4_137189, A1_137187, A0_137186)
  local L5_137190 = A1_137187
end

L2_137179.execute_impl = L3_137180
return L2_137179
