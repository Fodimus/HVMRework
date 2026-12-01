local L0_121566 = require, "utils.common"
local L0_121566, L1_121567 = L0_121566("utils.common"), "utils.common"
L1_121567 = require
L1_121567 = L1_121567("model.battle.buff")
local L2_121568 = L0_121566.class, L1_121567
local L2_121568, L3_121569 = L2_121568(L1_121567), L1_121567

function L3_121569(A0_121570, A1_121571, A2_121572)
  local L4_121573 = L2_121568, A0_121570, A1_121571
  local L5_121574 = A0_121570, A1_121571, A2_121572
  do return L4_121573(L5_121574, A1_121571, A2_121572) end
  local L6_121575 = A1_121571
end

L2_121568.create = L3_121569

function L3_121569(A0_121576)
  local L1_121577, L2_121578, L3_121579
  L1_121577 = A0_121576.unit
  L1_121577 = L1_121577.battle
  if L1_121577 then
    L2_121578 = L1_121577.unremovable_buffs
    if not L2_121578 then
      L2_121578 = {}
      L1_121577.unremovable_buffs = L2_121578
    end
    L2_121578 = L1_121577.unremovable_buffs
    L3_121579 = A0_121576.unit
    L2_121578[L3_121579] = A0_121576
  end
end

L2_121568.on_removed_damage = L3_121569

function L3_121569(A0_121580)
  return false
end

L2_121568.is_conflict_invulnerable = L3_121569

function L3_121569(A0_121581)
  return false
end

L2_121568.has_negative_controll_effect = L3_121569

function L3_121569(A0_121582)
  return false
end

L2_121568.is_conflict_with_unctontrolable = L3_121569
return L2_121568
