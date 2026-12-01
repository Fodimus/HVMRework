local L0_127698, L2_127700 = require, "utils.common"
L0_127698 = L0_127698(L2_127700)
L2_127700 = L0_127698.class
local L3_127701 = require("model.commands.base")
L2_127700 = L2_127700(L3_127701, require("model.commands.base"))
L3_127701 = {}
L3_127701.action = {type = "string"}
L2_127700.arguments_def = L3_127701

function L3_127701(A0_127702, A1_127703)
  local L3_127704 = L1_127699.baseclass._init, A0_127702, "accept_action"
  local L4_127705 = A0_127702, "accept_action", A1_127703
  L3_127704(L4_127705, "accept_action", A1_127703)
  local L5_127706 = "accept_action"
end

L2_127700._init = L3_127701

function L3_127701(A0_127707, A1_127708)
  local L3_127709 = A1_127708.ds.actions[A0_127707.args.action].accept, A1_127708.ds.actions[A0_127707.args.action], A1_127708
  local L4_127710 = A1_127708.ds.actions[A0_127707.args.action], A1_127708, A0_127707
  L3_127709(L4_127710, A1_127708, A0_127707)
  local L5_127711 = A1_127708
end

L2_127700.execute_impl = L3_127701
return L2_127700
