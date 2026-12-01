local L0_123283 = require, "utils.common"
local L0_123283, L1_123284 = L0_123283("utils.common"), "utils.common"
L1_123284 = require
L1_123284 = L1_123284("model.battle.pet_skill")
local L2_123285 = L0_123283.class, L1_123284
local L2_123285, L3_123286 = L2_123285(L1_123284), L1_123284

function L3_123286(A0_123287, ...)
  local L1_123288, L2_123289, L3_123290
  L1_123288 = L2_123285.baseclass
  L1_123288 = L1_123288._init
  L2_123289 = A0_123287
  L3_123290 = ...
  L1_123288(L2_123289, L3_123290)
end

L2_123285._init = L3_123286

function L3_123286(A0_123291, A1_123292, A2_123293)
  local L4_123294 = L2_123285.baseclass.base_take_effect_on, A0_123291, A1_123292
  local L5_123295 = A0_123291, A1_123292, A2_123293
  do return L4_123294(L5_123295, A1_123292, A2_123293) end
  local L6_123296 = A1_123292
end

L2_123285.take_effect_on = L3_123286

function L3_123286(A0_123297, A1_123298)
  A0_123297.unit = A1_123298
end

L2_123285.attach = L3_123286
return L2_123285
