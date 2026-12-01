local L0_137969 = require, "utils.common"
local L0_137969, L1_137970 = L0_137969("utils.common"), "utils.common"
L1_137970 = require
L1_137970 = L1_137970("model.commands.base")
local L2_137971 = L0_137969.class, L1_137970
local L2_137971, L3_137972 = L2_137971(L1_137970), L1_137970
L3_137972 = {}
L2_137971.arguments_def = L3_137972

function L3_137972(A0_137973, A1_137974)
  local L3_137975 = L2_137971.baseclass._init, A0_137973, "start_skin_artifact_action"
  local L4_137976 = A0_137973, "start_skin_artifact_action", A1_137974
  L3_137975(L4_137976, "start_skin_artifact_action", A1_137974)
  local L5_137977 = "start_skin_artifact_action"
end

L2_137971._init = L3_137972

function L3_137972(A0_137978, A1_137979)
  if A1_137979.ds.user.tutorial.intro < 100 then
    A0_137978.throw("tutorial not completed")
  end
  if not A1_137979.ds.actions.skin_artifact:need_start(A1_137979.exec_time) then
    A0_137978.throw("no need start")
  end
  local L3_137980 = A1_137979.ds.actions.skin_artifact.start, A1_137979.ds.actions.skin_artifact, A1_137979.exec_time
  L3_137980(A1_137979.ds.actions.skin_artifact, A1_137979.exec_time)
  local L4_137981 = A1_137979.ds.actions.skin_artifact
end

L2_137971.execute_impl = L3_137972
return L2_137971
