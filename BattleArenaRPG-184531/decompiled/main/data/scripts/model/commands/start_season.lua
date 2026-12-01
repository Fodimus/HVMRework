local L0_137934, L2_137936 = require, "utils.common"
L0_137934 = L0_137934(L2_137936)
L2_137936 = L0_137934.class
local L3_137937 = require("model.commands.base")
L2_137936 = L2_137936(L3_137937, require("model.commands.base"))
L3_137937 = {}
L2_137936.arguments_def = L3_137937

function L3_137937(A0_137938, A1_137939)
  local L3_137940 = L1_137935.baseclass._init, A0_137938, "start_season"
  local L4_137941 = A0_137938, "start_season", A1_137939
  L3_137940(L4_137941, "start_season", A1_137939)
  local L5_137942 = "start_season"
end

L2_137936._init = L3_137937

function L3_137937(A0_137943, A1_137944)
  if not A1_137944.ds.season_battle:start_season(A1_137944.exec_time) then
    local L3_137945 = A1_137944.ds.season_battle:start_season(A1_137944.exec_time), A0_137943.throw, "failed start season"
    A0_137943.throw("failed start season")
    local L4_137946 = A0_137943.throw
  end
end

L2_137936.execute_impl = L3_137937
return L2_137936
