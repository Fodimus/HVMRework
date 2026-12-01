local L0_132067, L4_132071 = require, "utils.common"
L0_132067 = L0_132067(L4_132071)
L4_132071 = require
L4_132071 = L4_132071("model.commands.base")
local L2_132069 = L0_132067.class, L4_132071
local L2_132069, L3_132070 = L2_132069(L4_132071), L4_132071

function L3_132070(A0_132072, A1_132073)
  local L3_132074 = L2_132069.baseclass._init, A0_132072, "global_sale_rewards_set"
  local L4_132075 = A0_132072, "global_sale_rewards_set", A1_132073
  L3_132074(L4_132075, "global_sale_rewards_set", A1_132073)
  local L5_132076 = "global_sale_rewards_set"
end

L2_132069._init = L3_132070
L3_132070 = {}
L3_132070.pack_id = {type = "number"}
L2_132069.arguments_def = L3_132070

function L3_132070(A0_132077, A1_132078)
  local L2_132079, L3_132080
  L2_132079 = A0_132077.args
  L2_132079 = L2_132079.pack_id
  L3_132080 = A1_132078.ds
  L3_132080 = L3_132080.actions
  L3_132080 = L3_132080.global_sale
  if not L3_132080:is_active(A1_132078.exec_time) then
    A0_132077.throw("action not active")
  end
  local L6_132083 = L3_132080:set_pack(L2_132079)
  if not L6_132083 then
    L6_132083 = A0_132077.throw
    L6_132083("wrong rewards")
    local L5_132082 = "wrong rewards"
  end
end

L2_132069.execute_impl = L3_132070
return L2_132069
