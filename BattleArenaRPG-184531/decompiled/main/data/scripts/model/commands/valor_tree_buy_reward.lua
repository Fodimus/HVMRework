local L0_140486, L4_140490 = require, "utils.common"
L0_140486 = L0_140486(L4_140490)
L4_140490 = require
L4_140490 = L4_140490("model.commands.base")
local L2_140488 = L0_140486.class, L4_140490
local L2_140488, L3_140489 = L2_140488(L4_140490), L4_140490
L3_140489 = {}
L3_140489.reward_id = {type = "number"}
L3_140489.runes_id = {type = "table", optional = true}
L2_140488.arguments_def = L3_140489

function L3_140489(A0_140491, A1_140492)
  local L3_140493 = L2_140488.baseclass._init, A0_140491, "valor_tree_buy_reward"
  local L4_140494 = A0_140491, "valor_tree_buy_reward", A1_140492
  L3_140493(L4_140494, "valor_tree_buy_reward", A1_140492)
  local L5_140495 = "valor_tree_buy_reward"
end

L2_140488._init = L3_140489

function L3_140489(A0_140496, A1_140497)
  local L2_140498
  L2_140498 = A1_140497.ds
  L2_140498 = L2_140498.actions
  L2_140498 = L2_140498.valor_tree
  local L3_140499 = L2_140498.get_info, L2_140498, A1_140497.exec_time
  L3_140499 = L3_140499(L2_140498, A1_140497.exec_time)
  if not L3_140499.active then
    A0_140496.throw("valor_tree action not active")
  end
  local L4_140500, L5_140501 = L2_140498.buy_reward, L2_140498, A1_140497
  local L6_140502 = A1_140497, A0_140496
  local L7_140503 = A0_140496, A0_140496.args
  L4_140500(L5_140501, L6_140502, L7_140503, A0_140496.args.reward_id)
  local L8_140504 = A0_140496.args.reward_id
end

L2_140488.execute_impl = L3_140489
return L2_140488
