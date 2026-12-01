local L0_123521 = require, "utils.common"
local L0_123521, L1_123522 = L0_123521("utils.common"), "utils.common"
L1_123522 = require
L1_123522 = L1_123522("model.battle.unit")
local L2_123523 = L0_123521.class, L1_123522
local L2_123523, L3_123524 = L2_123523(L1_123522), L1_123522

function L3_123524(A0_123525, A1_123526, A2_123527)
  local L3_123528, L4_123529, L5_123530
  L3_123528 = L2_123523.baseclass
  local L3_123528, L6_123531 = L3_123528._init, nil
  L4_123529 = A0_123525
  L5_123530 = A1_123526
  L6_123531 = L0_123521.merge
  local L7_123532 = A2_123527 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_123531, L7_123532, L8_123533 = L6_123531(L7_123532, {estimate_rank = false, estimate_skill = false})
  L3_123528(L4_123529, L5_123530, L6_123531, L7_123532, L8_123533)
  A0_123525.will_cast_manual_skill = false
end

L2_123523._init = L3_123524
return L2_123523
