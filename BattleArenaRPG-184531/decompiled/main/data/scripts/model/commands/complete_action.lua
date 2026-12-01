local L0_129478, L2_129480 = require, "utils.common"
L0_129478 = L0_129478(L2_129480)
L2_129480 = L0_129478.class
local L3_129481 = require("model.commands.base")
L2_129480 = L2_129480(L3_129481, require("model.commands.base"))
L3_129481 = {}
L3_129481.action = {type = "string"}
L2_129480.arguments_def = L3_129481

function L3_129481(A0_129482, A1_129483)
  local L3_129484 = L1_129479.baseclass._init, A0_129482, "complete_action"
  local L4_129485 = A0_129482, "complete_action", A1_129483
  L3_129484(L4_129485, "complete_action", A1_129483)
  local L5_129486 = "complete_action"
end

L2_129480._init = L3_129481

function L3_129481(A0_129487, A1_129488)
  local L3_129489 = A1_129488.ds.actions[A0_129487.args.action].complete, A1_129488.ds.actions[A0_129487.args.action], A1_129488
  local L4_129490 = A1_129488.ds.actions[A0_129487.args.action], A1_129488, A0_129487
  L3_129489(L4_129490, A1_129488, A0_129487)
  local L5_129491 = A1_129488
end

L2_129480.execute_impl = L3_129481
return L2_129480
