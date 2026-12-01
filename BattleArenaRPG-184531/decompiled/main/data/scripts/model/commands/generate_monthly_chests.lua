local L0_131562 = require, "utils.common"
local L0_131562, L1_131563 = L0_131562("utils.common"), "utils.common"
L1_131563 = require
local L1_131563, L2_131564 = L1_131563("model.commands.base"), "model.commands.base"
L2_131564 = require
L2_131564 = L2_131564("model.defs")
local L3_131565 = L0_131562.class, L1_131563
local L3_131565, L4_131566 = L3_131565(L1_131563), L1_131563
L4_131566 = {}
L3_131565.arguments_def = L4_131566

function L4_131566(A0_131567, A1_131568)
  local L3_131569 = L3_131565.baseclass._init, A0_131567, "generate_monthly_chests"
  local L4_131570 = A0_131567, "generate_monthly_chests", A1_131568
  L3_131569(L4_131570, "generate_monthly_chests", A1_131568)
  local L5_131571 = "generate_monthly_chests"
end

L3_131565._init = L4_131566

function L4_131566(A0_131572, A1_131573)
  if not L2_131564:is_monthly_avaliable(A1_131573, A1_131573.exec_time) then
    local L2_131574 = A0_131572.throw, "monthly offer disabled"
    L2_131574("monthly offer disabled")
  end
  L2_131574 = A1_131573.ds
  L2_131574 = L2_131574.pair_chests
  local L6_131578 = L2_131574:need_generate(A1_131573, A1_131573.exec_time)
  if not L6_131578 then
    L6_131578 = A0_131572.throw
    L6_131578("do not need generate")
  end
  L6_131578 = L2_131574.generate
  local L4_131576 = L2_131574, A1_131573
  L6_131578(L4_131576, A1_131573)
  local L5_131577 = A1_131573
end

L3_131565.execute_impl = L4_131566
return L3_131565
