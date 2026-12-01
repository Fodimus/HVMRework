local L0_124549 = require, "utils.common"
local L0_124549, L1_124550 = L0_124549("utils.common"), "utils.common"
L1_124550 = require
L1_124550 = L1_124550("model.battle.titan_skill")
local L2_124551 = L0_124549.class, L1_124550
local L2_124551, L3_124552 = L2_124551(L1_124550), L1_124550

function L3_124552(A0_124553, ...)
  local L1_124554, L2_124555, L3_124556
  L1_124554 = L2_124551.baseclass
  L1_124554 = L1_124554._init
  L2_124555 = A0_124553
  L3_124556 = ...
  L1_124554(L2_124555, L3_124556)
end

L2_124551._init = L3_124552

function L3_124552(A0_124557, A1_124558, A2_124559)
  local L4_124560 = L2_124551.baseclass.base_take_effect_on, A0_124557, A1_124558
  local L5_124561 = A0_124557, A1_124558, A2_124559
  do return L4_124560(L5_124561, A1_124558, A2_124559) end
  local L6_124562 = A1_124558
end

L2_124551.take_effect_on = L3_124552

function L3_124552(A0_124563, A1_124564)
  A0_124563.unit = A1_124564
end

L2_124551.attach = L3_124552
return L2_124551
