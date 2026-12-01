local L0_123060 = require, "utils.common"
local L0_123060, L1_123061 = L0_123060("utils.common"), "utils.common"
L1_123061 = require
L1_123061 = L1_123061("model.battle.pet_unit")
local L2_123062 = L0_123060.class, L1_123061
local L2_123062, L3_123063 = L2_123062(L1_123061), L1_123061

function L3_123063(A0_123064, A1_123065, A2_123066)
  local L3_123067, L4_123068, L5_123069
  L3_123067 = L2_123062.baseclass
  local L3_123067, L6_123070 = L3_123067._init, nil
  L4_123068 = A0_123064
  L5_123069 = A1_123065
  L6_123070 = L0_123060.merge
  local L7_123071 = A2_123066 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_123070, L7_123071, L8_123072 = L6_123070(L7_123071, {estimate_rank = false, estimate_skill = false})
  L3_123067(L4_123068, L5_123069, L6_123070, L7_123071, L8_123072)
end

L2_123062._init = L3_123063
return L2_123062
