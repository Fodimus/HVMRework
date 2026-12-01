local L0_140505 = require, "utils.common"
local L0_140505, L1_140506 = L0_140505("utils.common"), "utils.common"
L1_140506 = require
local L1_140506, L2_140507 = L1_140506("model.commands.base"), "model.commands.base"
L2_140507 = require
L2_140507 = L2_140507("model.defs")
local L3_140508 = L0_140505.class, L1_140506
local L3_140508, L4_140509 = L3_140508(L1_140506), L1_140506

function L4_140509(A0_140510, A1_140511)
  local L3_140512 = L3_140508.baseclass._init, A0_140510, "valor_tree_complete"
  local L4_140513 = A0_140510, "valor_tree_complete", A1_140511
  L3_140512(L4_140513, "valor_tree_complete", A1_140511)
  local L5_140514 = "valor_tree_complete"
end

L3_140508._init = L4_140509
L4_140509 = {}
L3_140508.arguments_def = L4_140509

function L4_140509(A0_140515, A1_140516)
  local L2_140517
  L2_140517 = A1_140516.ds
  L2_140517 = L2_140517.actions
  L2_140517 = L2_140517.valor_tree
  L2_140517 = L2_140517.action_id
  if L2_140517 == 0 then
    local L3_140518 = A0_140515.throw, "user action absent"
    L3_140518("user action absent")
  end
  L3_140518 = L2_140507.valor_tree
  L3_140518 = L3_140518.by_id
  L3_140518 = L3_140518[L2_140517]
  if L3_140518 and L3_140518.start_at + L3_140518.length > A1_140516.exec_time then
    A0_140515.throw("action not completed")
  end
  local L4_140519, L5_140520 = A1_140516.ds.actions.valor_tree.complete, A1_140516.ds.actions.valor_tree, A1_140516
  local L6_140521 = A1_140516, A0_140515
  L4_140519(L5_140520, L6_140521, A0_140515)
  local L7_140522 = A0_140515
end

L3_140508.execute_impl = L4_140509
return L3_140508
