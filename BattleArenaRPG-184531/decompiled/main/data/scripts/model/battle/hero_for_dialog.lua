local L0_122720 = require, "utils.common"
local L0_122720, L1_122721 = L0_122720("utils.common"), "utils.common"
L1_122721 = require
L1_122721 = L1_122721("model.battle.unit_for_dialog")
local L2_122722 = L0_122720.class, L1_122721
local L2_122722, L3_122723 = L2_122722(L1_122721), L1_122721

function L3_122723(A0_122724, A1_122725)
  local L2_122726 = L2_122722.baseclass._init, A0_122724
  local L3_122727 = A0_122724, A1_122725
  local L4_122728 = A1_122725, {estimate_rank = false, estimate_skill = false}
  L2_122726(L3_122727, L4_122728, {estimate_rank = false, estimate_skill = false})
  local L5_122729 = {estimate_rank = false, estimate_skill = false}
  A0_122724.will_cast_manual_skill = false
end

L2_122722._init = L3_122723
return L2_122722
