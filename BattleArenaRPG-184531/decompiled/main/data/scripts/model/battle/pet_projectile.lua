local L0_123098 = require, "utils.common"
local L0_123098, L1_123099 = L0_123098("utils.common"), "utils.common"
L1_123099 = require
local L1_123099, L2_123100 = L1_123099("model.battle.projectile"), "model.battle.projectile"
L2_123100 = require
L2_123100 = L2_123100("model.battle.engine")
local L3_123101 = L0_123098.class, L1_123099
local L3_123101, L4_123102 = L3_123101(L1_123099), L1_123099

function L4_123102(A0_123103, ...)
  local L1_123104, L2_123105, L3_123106
  L1_123104 = L3_123101.baseclass
  L1_123104 = L1_123104._init
  L2_123105 = A0_123103
  L3_123106 = ...
  L1_123104(L2_123105, L3_123106)
end

L3_123101._init = L4_123102

function L4_123102(A0_123107, A1_123108)
  local L2_123109, L3_123110, L4_123111, L5_123112, L6_123113, L7_123114, L8_123115
  L2_123109 = A0_123107.position
  L3_123110 = L2_123109[1]
  L4_123111 = L2_123109[2]
  L5_123112 = A1_123108 or L2_123100.stage_rect
  L6_123113 = A0_123107.skill
  L6_123113 = L6_123113.unit
  L7_123114 = L5_123112.minY
  L8_123115 = L6_123113.position
  L8_123115 = L8_123115[2]
  if L7_123114 > L8_123115 then
    L8_123115 = L6_123113.position
    L7_123114 = L8_123115[2]
  end
  L8_123115 = A0_123107.direction
  if L8_123115 < 0 then
    L8_123115 = L5_123112.minX
  end
  L8_123115 = L3_123110 < L8_123115
  return L8_123115
end

L3_123101.is_out_of_stage_dir = L4_123102
return L3_123101
