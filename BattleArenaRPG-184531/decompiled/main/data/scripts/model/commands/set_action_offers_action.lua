local L0_134885, L4_134889 = require, "utils.common"
L0_134885 = L0_134885(L4_134889)
L4_134889 = require
L4_134889 = L4_134889("model.commands.base")
local L2_134887 = L0_134885.class, L4_134889
local L2_134887, L3_134888 = L2_134887(L4_134889), L4_134889
L3_134888 = {}
L3_134888.action_name = {type = "string"}
L2_134887.arguments_def = L3_134888

function L3_134888(A0_134890, A1_134891)
  local L3_134892 = L2_134887.baseclass._init, A0_134890, "set_action_offers_action"
  local L4_134893 = A0_134890, "set_action_offers_action", A1_134891
  L3_134892(L4_134893, "set_action_offers_action", A1_134891)
  local L5_134894 = "set_action_offers_action"
end

L2_134887._init = L3_134888

function L3_134888(A0_134895, A1_134896)
  local L3_134897 = A1_134896.ds.action_offers.set_action, A1_134896.ds.action_offers, A0_134895.args
  L3_134897(A1_134896.ds.action_offers, A0_134895.args.action_name)
  local L4_134898 = A1_134896.ds.action_offers
end

L2_134887.execute_impl = L3_134888
return L2_134887
