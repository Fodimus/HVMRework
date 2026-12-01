local L0_134197, L5_134202 = require, "utils.common"
L0_134197 = L0_134197(L5_134202)
L5_134202 = require
local L5_134202, L2_134199 = L5_134202("model.commands.base"), "model.commands.base"
L2_134199 = require
L2_134199 = L2_134199("model.cooldown_class")
local L3_134200 = L0_134197.class, L5_134202
local L3_134200, L4_134201 = L3_134200(L5_134202), L5_134202
L4_134201 = {}
L4_134201.type = {type = "string"}
L4_134201.category = {type = "string"}
L3_134200.arguments_def = L4_134201

function L4_134201(A0_134203, A1_134204)
  local L3_134205 = L3_134200.baseclass._init, A0_134203, "reset_cooldown"
  local L4_134206 = A0_134203, "reset_cooldown", A1_134204
  L3_134205(L4_134206, "reset_cooldown", A1_134204)
  local L5_134207 = "reset_cooldown"
end

L3_134200._init = L4_134201

function L4_134201(A0_134208, A1_134209)
  local L3_134210, L4_134211 = L2_134199(A1_134209, A0_134208), L2_134199(A1_134209, A0_134208).reset_cooldown, L2_134199(A1_134209, A0_134208), A0_134208.args
  local L4_134211, L5_134212 = L4_134211(L2_134199(A1_134209, A0_134208), A0_134208.args)
  A0_134208.spent_currency = L5_134212
  A0_134208.currency = L4_134211
end

L3_134200.execute_impl = L4_134201
return L3_134200
