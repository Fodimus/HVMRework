local L0_127942 = require, "utils.common"
local L0_127942, L1_127943 = L0_127942("utils.common"), "utils.common"
L1_127943 = require
L1_127943 = L1_127943("model.commands.base")
local L2_127944 = L0_127942.class, L1_127943
local L2_127944, L3_127945 = L2_127944(L1_127943), L1_127943
L3_127945 = {}
L2_127944.arguments_def = L3_127945

function L3_127945(A0_127946, A1_127947)
  local L3_127948 = L2_127944.baseclass._init, A0_127946, "ag_gift"
  local L4_127949 = A0_127946, "ag_gift", A1_127947
  L3_127948(L4_127949, "ag_gift", A1_127947)
  local L5_127950 = "ag_gift"
end

L2_127944._init = L3_127945

function L3_127945(A0_127951, A1_127952)
  local L3_127953, L4_127954 = A1_127952.ds.user, A1_127952.ds.user:try_add_ag_reward()
end

L2_127944.execute_impl = L3_127945
return L2_127944
