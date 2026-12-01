local L0_134132, L4_134136 = require, "utils.common"
L0_134132 = L0_134132(L4_134136)
L4_134136 = require
L4_134136 = L4_134136("model.commands.base")
local L2_134134 = L0_134132.class, L4_134136
local L2_134134, L3_134135 = L2_134134(L4_134136), L4_134136
L3_134135 = {}
L3_134135.mail_id = {type = "number"}
L2_134134.arguments_def = L3_134135

function L3_134135(A0_134137, A1_134138)
  local L3_134139 = L2_134134.baseclass._init, A0_134137, "remove_mail"
  local L4_134140 = A0_134137, "remove_mail", A1_134138
  L3_134139(L4_134140, "remove_mail", A1_134138)
  local L5_134141 = "remove_mail"
end

L2_134134._init = L3_134135

function L3_134135(A0_134142, A1_134143)
  local L3_134144 = A1_134143.ds.inbox.remove_mail, A1_134143.ds.inbox, A0_134142.args
  L3_134144(A1_134143.ds.inbox, A0_134142.args.mail_id)
  local L4_134145 = A1_134143.ds.inbox
end

L2_134134.execute_impl = L3_134135
return L2_134134
