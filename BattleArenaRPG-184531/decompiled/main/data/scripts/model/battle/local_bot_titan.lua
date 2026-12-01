local L0_122885 = require, "utils.common"
local L0_122885, L1_122886 = L0_122885("utils.common"), "utils.common"
L1_122886 = require
L1_122886 = L1_122886("model.battle.titan_unit")
local L2_122887 = L0_122885.class, L1_122886
local L2_122887, L3_122888 = L2_122887(L1_122886), L1_122886

function L3_122888(A0_122889, A1_122890, A2_122891)
  local L3_122892, L4_122893, L5_122894
  L3_122892 = L2_122887.baseclass
  local L3_122892, L6_122895 = L3_122892._init, nil
  L4_122893 = A0_122889
  L5_122894 = A1_122890
  L6_122895 = L0_122885.merge
  local L7_122896 = A2_122891 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_122895, L7_122896, L8_122897 = L6_122895(L7_122896, {estimate_rank = false, estimate_skill = false})
  L3_122892(L4_122893, L5_122894, L6_122895, L7_122896, L8_122897)
  A0_122889.will_cast_manual_skill = true
end

L2_122887._init = L3_122888
return L2_122887
