local L0_104395 = require, "utils.common"
local L0_104395, L1_104396 = L0_104395("utils.common"), "utils.common"
L1_104396 = require
L1_104396 = L1_104396("map.environment_building")
local L2_104397 = L0_104395.class, L1_104396
local L2_104397, L3_104398 = L2_104397(L1_104396), L1_104396

function L3_104398(A0_104399, A1_104400, A2_104401)
  local L4_104402 = L2_104397.baseclass._init, A0_104399, A1_104400
  local L5_104403 = A0_104399, A1_104400, A2_104401
  L4_104402(L5_104403, A1_104400, A2_104401)
  local L6_104404 = A1_104400
end

L2_104397._init = L3_104398

function L3_104398(A0_104405)
  L2_104397.baseclass.update_visual(A0_104405)
  local L1_104406, L2_104407 = A0_104405:is_unlocked(), A0_104405
  if L1_104406 then
    L2_104407 = A0_104405._container
    L2_104407.Visible = true
  else
    L2_104407 = A0_104405._container
    L2_104407.Visible = false
  end
end

L2_104397.update_visual = L3_104398
return L2_104397
