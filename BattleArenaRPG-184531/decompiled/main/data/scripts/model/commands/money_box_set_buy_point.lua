local L0_132813 = require, "utils.common"
local L0_132813, L1_132814 = L0_132813("utils.common"), "utils.common"
L1_132814 = require
local L1_132814, L2_132815 = L1_132814("model.commands.base"), "model.commands.base"
L2_132815 = require
L2_132815 = L2_132815("model.defs")
local L3_132816 = L0_132813.class, L1_132814
local L3_132816, L4_132817 = L3_132816(L1_132814), L1_132814

function L4_132817(A0_132818, A1_132819)
  local L3_132820 = L3_132816.baseclass._init, A0_132818, "money_box_set_buy_point"
  local L4_132821 = A0_132818, "money_box_set_buy_point", A1_132819
  L3_132820(L4_132821, "money_box_set_buy_point", A1_132819)
  local L5_132822 = "money_box_set_buy_point"
end

L3_132816._init = L4_132817
L4_132817 = {}
L3_132816.arguments_def = L4_132817

function L4_132817(A0_132823, A1_132824)
  local L2_132825
  L2_132825 = A1_132824.ds
  L2_132825 = L2_132825.actions
  L2_132825 = L2_132825.money_box
  local L3_132826 = L2_132825.get_info, L2_132825, A1_132824.exec_time
  L3_132826 = L3_132826(L2_132825, A1_132824.exec_time)
  if not L3_132826.active then
    A0_132823.throw("action not active")
  end
  local L4_132827, L5_132828 = L2_132825.set_buy_point, L2_132825, A0_132823
  L4_132827(L5_132828, A0_132823)
  local L6_132829 = A0_132823
end

L3_132816.execute_impl = L4_132817
return L3_132816
