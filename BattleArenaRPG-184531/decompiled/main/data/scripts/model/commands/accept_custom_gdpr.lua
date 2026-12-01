local L0_127771, L5_127776 = require, "utils.common"
L0_127771 = L0_127771(L5_127776)
L5_127776 = require
local L5_127776, L2_127773 = L5_127776("model.commands.base"), "model.commands.base"
L2_127773 = require
L2_127773 = L2_127773("model.defs")
local L3_127774 = L0_127771.class, L5_127776
local L3_127774, L4_127775 = L3_127774(L5_127776), L5_127776
L4_127775 = {}
L4_127775.platform = {type = "string"}
L3_127774.arguments_def = L4_127775

function L4_127775(A0_127777, A1_127778)
  local L3_127779 = L3_127774.baseclass._init, A0_127777, "accept_custom_gdpr"
  local L4_127780 = A0_127777, "accept_custom_gdpr", A1_127778
  L3_127779(L4_127780, "accept_custom_gdpr", A1_127778)
  local L5_127781 = "accept_custom_gdpr"
end

L3_127774._init = L4_127775

function L4_127775(A0_127782, A1_127783)
  local L3_127784 = A1_127783.ds.custom_gdpr.accept, A1_127783.ds.custom_gdpr, A0_127782.args
  L3_127784(A1_127783.ds.custom_gdpr, A0_127782.args.platform)
  local L4_127785 = A1_127783.ds.custom_gdpr
end

L3_127774.execute_impl = L4_127775
return L3_127774
