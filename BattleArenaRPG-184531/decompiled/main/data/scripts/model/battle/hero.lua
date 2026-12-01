local L0_122663 = require, "utils.common"
local L0_122663, L1_122664 = L0_122663("utils.common"), "utils.common"
L1_122664 = require
L1_122664 = L1_122664("model.battle.unit")
local L2_122665 = L0_122663.class, L1_122664
local L2_122665, L3_122666 = L2_122665(L1_122664), L1_122664

function L3_122666(A0_122667, A1_122668)
  local L2_122669 = L2_122665.baseclass._init, A0_122667
  local L3_122670 = A0_122667, A1_122668
  local L4_122671 = A1_122668, {estimate_rank = false, estimate_skill = false}
  L2_122669(L3_122670, L4_122671, {estimate_rank = false, estimate_skill = false})
  local L5_122672 = {estimate_rank = false, estimate_skill = false}
  A0_122667.will_cast_manual_skill = false
end

L2_122665._init = L3_122666
return L2_122665
