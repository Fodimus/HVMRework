local L0_127899, L4_127903 = require, "utils.common"
L0_127899 = L0_127899(L4_127903)
L4_127903 = require
L4_127903 = L4_127903("model.commands.base")
local L2_127901 = L0_127899.class, L4_127903
local L2_127901, L3_127902 = L2_127901(L4_127903), L4_127903

function L3_127902(A0_127904, A1_127905)
  local L3_127906 = L2_127901.baseclass._init, A0_127904, "action_set_pack"
  local L4_127907 = A0_127904, "action_set_pack", A1_127905
  L3_127906(L4_127907, "action_set_pack", A1_127905)
  local L5_127908 = "action_set_pack"
end

L2_127901._init = L3_127902
L3_127902 = {}
L3_127902.action = {type = "string"}
L3_127902.pack_id = {type = "number", optional = true}
L3_127902.data = {type = "string", optional = true}
L2_127901.arguments_def = L3_127902

function L3_127902(A0_127909, A1_127910)
  local L2_127911
  L2_127911 = A1_127910.ds
  L2_127911 = L2_127911.actions
  L2_127911 = L2_127911[A0_127909.args.action]
  if not L2_127911:is_active(A1_127910.exec_time) then
    A0_127909.throw("action not active")
  end
  local L5_127914 = L2_127911.set_pack, L2_127911, A0_127909.args.pack_id, A0_127909
  local L6_127915 = L2_127911, A0_127909.args.pack_id, A0_127909, A1_127910.exec_time
  local L7_127916 = A0_127909.args.pack_id, A0_127909, A1_127910.exec_time, A1_127910
  local L8_127917 = A0_127909, A1_127910.exec_time, A1_127910, A0_127909.args
  local L5_127914, L9_127918 = L5_127914(L6_127915, L7_127916, L8_127917, A1_127910.exec_time, A1_127910, A0_127909.args.data), A1_127910.exec_time
  if not L5_127914 then
    L5_127914 = A0_127909.throw
    L6_127915 = "wrong rewards"
    L5_127914(L6_127915)
  end
end

L2_127901.execute_impl = L3_127902
return L2_127901
