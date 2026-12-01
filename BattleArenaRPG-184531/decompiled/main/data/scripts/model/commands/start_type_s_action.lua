local L0_138191 = require, "utils.common"
local L0_138191, L1_138192 = L0_138191("utils.common"), "utils.common"
L1_138192 = require
local L1_138192, L2_138193 = L1_138192("model.commands.base"), "model.commands.base"
L2_138193 = require
L2_138193 = L2_138193("model.defs")
local L3_138194 = L0_138191.class, L1_138192
local L3_138194, L4_138195 = L3_138194(L1_138192), L1_138192
L4_138195 = {}
L3_138194.arguments_def = L4_138195

function L4_138195(A0_138196, A1_138197)
  local L3_138198 = L3_138194.baseclass._init, A0_138196, "start_type_s_action"
  local L4_138199 = A0_138196, "start_type_s_action", A1_138197
  L3_138198(L4_138199, "start_type_s_action", A1_138197)
  local L5_138200 = "start_type_s_action"
end

L3_138194._init = L4_138195

function L4_138195(A0_138201, A1_138202)
  if A1_138202.ds.user.tutorial.intro < 100 then
    A0_138201.throw("tutorial not completed")
  end
  if A1_138202.ds.actions.type_s.started_at and A1_138202.ds.actions.type_s.started_at > 0 then
    A0_138201.throw("already started")
  end
  if A1_138202.ds.user.team.level > L2_138193.settings.type_s_max_level then
    A0_138201.throw("too high level")
  end
  local L2_138203, L3_138204 = A1_138202.ds.actions.type_s.start, A1_138202.ds.actions.type_s, A1_138202.exec_time
  L2_138203(L3_138204, A1_138202.exec_time)
  local L4_138205 = A1_138202.exec_time
end

L3_138194.execute_impl = L4_138195
return L3_138194
