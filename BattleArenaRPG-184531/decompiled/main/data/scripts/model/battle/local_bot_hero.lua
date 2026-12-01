local L0_122872 = require, "utils.common"
local L0_122872, L1_122873 = L0_122872("utils.common"), "utils.common"
L1_122873 = require
L1_122873 = L1_122873("model.battle.unit")
local L2_122874 = L0_122872.class, L1_122873
local L2_122874, L3_122875 = L2_122874(L1_122873), L1_122873

function L3_122875(A0_122876, A1_122877, A2_122878)
  local L3_122879, L4_122880, L5_122881
  L3_122879 = L2_122874.baseclass
  local L3_122879, L6_122882 = L3_122879._init, nil
  L4_122880 = A0_122876
  L5_122881 = A1_122877
  L6_122882 = L0_122872.merge
  local L7_122883 = A2_122878 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_122882, L7_122883, L8_122884 = L6_122882(L7_122883, {estimate_rank = false, estimate_skill = false})
  L3_122879(L4_122880, L5_122881, L6_122882, L7_122883, L8_122884)
  A0_122876.will_cast_manual_skill = true
end

L2_122874._init = L3_122875
return L2_122874
