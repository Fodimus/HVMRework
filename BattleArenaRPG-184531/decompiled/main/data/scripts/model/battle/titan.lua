local L0_124444 = require, "utils.common"
local L0_124444, L1_124445 = L0_124444("utils.common"), "utils.common"
L1_124445 = require
L1_124445 = L1_124445("model.battle.titan_unit")
local L2_124446 = L0_124444.class, L1_124445
local L2_124446, L3_124447 = L2_124446(L1_124445), L1_124445

function L3_124447(A0_124448, A1_124449, A2_124450)
  local L3_124451, L4_124452, L5_124453
  L3_124451 = L2_124446.baseclass
  local L3_124451, L6_124454 = L3_124451._init, nil
  L4_124452 = A0_124448
  L5_124453 = A1_124449
  L6_124454 = L0_124444.merge
  local L7_124455 = A2_124450 or {}, {estimate_rank = false, estimate_skill = false}
  local L6_124454, L7_124455, L8_124456 = L6_124454(L7_124455, {estimate_rank = false, estimate_skill = false})
  L3_124451(L4_124452, L5_124453, L6_124454, L7_124455, L8_124456)
  A0_124448.will_cast_manual_skill = false
end

L2_124446._init = L3_124447
return L2_124446
