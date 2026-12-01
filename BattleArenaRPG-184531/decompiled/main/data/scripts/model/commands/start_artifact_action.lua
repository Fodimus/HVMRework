local L0_137191 = require, "utils.common"
local L0_137191, L1_137192 = L0_137191("utils.common"), "utils.common"
L1_137192 = require
local L1_137192, L2_137193 = L1_137192("model.commands.base"), "model.commands.base"
L2_137193 = require
L2_137193 = L2_137193("model.defs")
local L3_137194 = L0_137191.class, L1_137192
local L3_137194, L4_137195 = L3_137194(L1_137192), L1_137192
L4_137195 = {}
L3_137194.arguments_def = L4_137195

function L4_137195(A0_137196, A1_137197)
  local L3_137198 = L3_137194.baseclass._init, A0_137196, "start_artifact_action"
  local L4_137199 = A0_137196, "start_artifact_action", A1_137197
  L3_137198(L4_137199, "start_artifact_action", A1_137197)
  local L5_137200 = "start_artifact_action"
end

L3_137194._init = L4_137195

function L4_137195(A0_137201, A1_137202)
  if A1_137202.ds.user.tutorial.intro < 100 then
    A0_137201.throw("tutorial not completed")
  end
  if not A1_137202.ds.actions.artifact:need_start(A1_137202.exec_time) then
    A0_137201.throw("no need start")
  end
  local L3_137203 = A1_137202.ds.actions.artifact.start, A1_137202.ds.actions.artifact, A1_137202.exec_time
  L3_137203(A1_137202.ds.actions.artifact, A1_137202.exec_time)
  local L4_137204 = A1_137202.ds.actions.artifact
end

L3_137194.execute_impl = L4_137195
return L3_137194
