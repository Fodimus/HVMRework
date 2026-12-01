local L0_77672 = require, "utils.common"
local L0_77672, L1_77673 = L0_77672("utils.common"), "utils.common"
L1_77673 = require
L1_77673 = L1_77673("battle.battle")
local L2_77674 = L0_77672.class, L1_77673
local L2_77674, L3_77675 = L2_77674(L1_77673), L1_77673

function L3_77675(A0_77676, A1_77677, A2_77678, A3_77679)
  A0_77676.bg = A3_77679
  local L4_77680 = L2_77674.baseclass._init, A0_77676
  local L5_77681 = A0_77676, A1_77677
  local L6_77682 = A1_77677, A2_77678
  L4_77680(L5_77681, L6_77682, A2_77678)
  local L7_77683 = A2_77678
end

L2_77674._init = L3_77675

function L3_77675(A0_77684)
  assert(A0_77684.bg)
  local L1_77685 = application.background_file, "gamedata/art/backgrounds/"
  local L3_77687 = "gamedata/art/backgrounds/" .. A0_77684.bg
  return L1_77685(L3_77687)
end

L2_77674.get_background_file = L3_77675
return L2_77674
