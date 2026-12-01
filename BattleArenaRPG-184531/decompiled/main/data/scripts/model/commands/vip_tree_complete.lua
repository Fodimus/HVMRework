local L0_140559 = require, "utils.common"
local L0_140559, L1_140560 = L0_140559("utils.common"), "utils.common"
L1_140560 = require
local L1_140560, L2_140561 = L1_140560("model.commands.base"), "model.commands.base"
L2_140561 = require
L2_140561 = L2_140561("model.defs")
local L3_140562 = L0_140559.class, L1_140560
local L3_140562, L4_140563 = L3_140562(L1_140560), L1_140560

function L4_140563(A0_140564, A1_140565)
  local L3_140566 = L3_140562.baseclass._init, A0_140564, "vip_tree_complete"
  local L4_140567 = A0_140564, "vip_tree_complete", A1_140565
  L3_140566(L4_140567, "vip_tree_complete", A1_140565)
  local L5_140568 = "vip_tree_complete"
end

L3_140562._init = L4_140563
L4_140563 = {}
L3_140562.arguments_def = L4_140563

function L4_140563(A0_140569, A1_140570)
  local L2_140571
  L2_140571 = A1_140570.ds
  L2_140571 = L2_140571.actions
  L2_140571 = L2_140571.vip_tree
  L2_140571 = L2_140571.action_id
  if L2_140571 == 0 then
    local L3_140572 = A0_140569.throw, "user action absent"
    L3_140572("user action absent")
  end
  L3_140572 = L2_140561.vip_tree
  L3_140572 = L3_140572.by_id
  L3_140572 = L3_140572[L2_140571]
  if L3_140572 and L3_140572.start_at + L3_140572.length > A1_140570.exec_time then
    A0_140569.throw("action not completed")
  end
  local L4_140573, L5_140574 = A1_140570.ds.actions.vip_tree.complete, A1_140570.ds.actions.vip_tree, A1_140570
  local L6_140575 = A1_140570, A0_140569
  L4_140573(L5_140574, L6_140575, A0_140569)
  local L7_140576 = A0_140569
end

L3_140562.execute_impl = L4_140563
return L3_140562
