local L0_121445 = require, "utils.common"
local L0_121445, L1_121446 = L0_121445("utils.common"), "utils.common"
L1_121446 = require
L1_121446 = L1_121446("model.battle.buff")
local L2_121447 = L0_121445.class, L1_121446
local L2_121447, L3_121448 = L2_121447(L1_121446), L1_121446

function L3_121448(A0_121449, A1_121450, A2_121451)
  local L4_121452 = L2_121447, A0_121449, A1_121450
  local L5_121453 = A0_121449, A1_121450, A2_121451
  do return L4_121452(L5_121453, A1_121450, A2_121451) end
  local L6_121454 = A1_121450
end

L2_121447.create = L3_121448

function L3_121448(A0_121455)
  return false
end

L2_121447.is_conflict_invulnerable = L3_121448

function L3_121448(A0_121456)
  return false
end

L2_121447.is_conflict_with_unctontrolable = L3_121448
return L2_121447
