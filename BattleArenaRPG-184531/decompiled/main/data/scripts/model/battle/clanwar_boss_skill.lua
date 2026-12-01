local L0_121640 = require, "utils.common"
local L0_121640, L1_121641 = L0_121640("utils.common"), "utils.common"
L1_121641 = require
local L1_121641, L2_121642 = L1_121641("model.battle.skill"), "model.battle.skill"
L2_121642 = require
L2_121642 = L2_121642("model.defs")
local L3_121643 = L0_121640.class, L1_121641
local L3_121643, L4_121644 = L3_121643(L1_121641), L1_121641

function L4_121644(A0_121645, A1_121646, A2_121647, A3_121648, A4_121649)
  local L6_121650 = L3_121643.baseclass._init, A0_121645, A1_121646
  local L7_121651 = A0_121645, A1_121646, A2_121647
  local L8_121652 = A1_121646, A2_121647, A3_121648
  L6_121650(L7_121651, L8_121652, A2_121647, A3_121648)
  local L9_121653 = A2_121647
end

L3_121643._init = L4_121644

function L4_121644(A0_121654, A1_121655, A2_121656)
  local L3_121657
  L3_121657 = A1_121655.level
  local L6_121660 = A0_121654.unit
  L6_121660 = L6_121660.get_boss_levels_defs
  local L6_121660, L5_121659 = L6_121660(L6_121660), L6_121660
  L5_121659 = L2_121642[L6_121660]
  L5_121659 = L5_121659.by_level
  L5_121659 = L5_121659[L3_121657]
  if not L5_121659 then
    return 0
  end
  return L5_121659.damage
end

L3_121643.power = L4_121644
return L3_121643
