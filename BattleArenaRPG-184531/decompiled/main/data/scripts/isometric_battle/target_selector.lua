local L0_99924 = require, "utils.common"
local L0_99924, L1_99925 = L0_99924("utils.common"), "utils.common"
L1_99925 = require
local L1_99925, L2_99926 = L1_99925("battle.target_selector"), "battle.target_selector"
L2_99926 = require
L2_99926 = L2_99926("battle.utils")
local L3_99927 = L0_99924.class, L1_99925
local L3_99927, L4_99928 = L3_99927(L1_99925), L1_99925

function L4_99928(A0_99929, A1_99930)
  local L2_99931, L3_99932 = L2_99926.untransform_world, L2_99926, A1_99930
  local L4_99933 = A1_99930, 0
  local L2_99931, L5_99934 = L2_99931(L3_99932, L4_99933, 0), 0
  return L2_99931
end

L3_99927.get_world_pos = L4_99928
return L3_99927
