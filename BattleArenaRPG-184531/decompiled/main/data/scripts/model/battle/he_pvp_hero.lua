local L0_122624 = require, "utils.common"
local L0_122624, L1_122625 = L0_122624("utils.common"), "utils.common"
L1_122625 = require
L1_122625 = L1_122625("model.battle.he_unit")
local L2_122626 = L0_122624.class, L1_122625
local L2_122626, L3_122627 = L2_122626(L1_122625), L1_122625

function L3_122627(A0_122628, A1_122629, A2_122630)
  local L3_122631, L4_122632, L5_122633
  L3_122631 = L2_122626.baseclass
  local L3_122631, L6_122634 = L3_122631._init, nil
  L4_122632 = A0_122628
  L5_122633 = A1_122629
  L6_122634 = L0_122624.merge
  local L7_122635 = A2_122630 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_122634, L7_122635, L8_122636 = L6_122634(L7_122635, {estimate_rank = false, estimate_skill = false})
  L3_122631(L4_122632, L5_122633, L6_122634, L7_122635, L8_122636)
  A0_122628.will_cast_manual_skill = false
end

L2_122626._init = L3_122627
return L2_122626
