local L0_157572 = require, "utils.common"
local L0_157572, L1_157573 = L0_157572("utils.common"), "utils.common"
L1_157573 = require
local L1_157573, L2_157574 = L1_157573("model.constants"), "model.constants"
L2_157574 = require
local L2_157574, L3_157575 = L2_157574("model.isometric_battle.skill"), "model.isometric_battle.skill"
L3_157575 = require
L3_157575 = L3_157575("model.isometric_tutorial.battle.projectile")
local L4_157576 = L0_157572.class, L2_157574
local L4_157576, L5_157577 = L4_157576(L2_157574), L2_157574

function L5_157577(A0_157578, A1_157579, A2_157580)
  local L3_157581 = L4_157576.baseclass.start, A0_157578
  local L4_157582 = A0_157578, A1_157579
  local L5_157583 = A1_157579, A2_157580
  L3_157581(L4_157582, L5_157583, A2_157580)
  local L6_157584 = A2_157580
  A0_157578.cd_remaining = 8
  L3_157581 = A0_157578.unit
  L3_157581.global_cd = 8
  L3_157581 = A0_157578.unit
  L3_157581 = L3_157581.def
  L3_157581 = L3_157581.id
  if L3_157581 == 152 then
    A0_157578.cd_remaining = 16
    L3_157581 = A0_157578.unit
    L3_157581.global_cd = 16
  end
end

L4_157576.start = L5_157577

function L5_157577(A0_157585, A1_157586, A2_157587)
  local L3_157588, L4_157589, L5_157590
  L3_157588 = A0_157585.optional_type
  if not L3_157588 then
    L3_157588 = A0_157585.def
    L3_157588 = L3_157588.target_type
  end
  L4_157589 = L1_157573.skill_target_type
  L4_157589 = L4_157589.unknown
  if L3_157588 == L4_157589 then
    L4_157589 = false
    L5_157590 = "unknown target type"
    return L4_157589, L5_157590
  end
  L4_157589 = A0_157585.def
  L5_157590 = A0_157585.unit
  local L6_157591 = A0_157585:get_cost_mp()
  L6_157591 = L6_157591 * (1 - L5_157590.attribs.REDUCE_ENERGY_CONSUMPTION * 0.01)
  if 0 < L6_157591 then
    return false, "\208\179\208\180\208\181"
  end
  if A0_157585.paused then
    return false, "paused"
  end
  if 0 < A0_157585.cd_remaining then
    return false, "cd"
  end
  if not A2_157587 then
    if not A1_157586 then
      return false, "no target"
    end
    local L9_157594 = A1_157586.self_camp, A0_157585:target_camp()
    L9_157594 = L9_157594 * A0_157585:target_camp()
    if L9_157594 < 0 then
      L9_157594 = false
      return L9_157594, "target camp"
    end
    L9_157594 = A1_157586.define_out_of_view
    if L9_157594 then
      L9_157594 = false
      return L9_157594, "out_of_view"
    end
  end
  L9_157594 = L4_157589.outside_screen
  if not L9_157594 then
    L9_157594 = L5_157590.is_out_of_view
    local L9_157594, L8_157593 = L9_157594(L5_157590), L5_157590
    if L9_157594 then
      L9_157594 = false
      L8_157593 = "outside stage"
      return L9_157594, L8_157593
    end
  end
  L9_157594 = true
  L8_157593 = nil
  return L9_157594, L8_157593, nil
end

L4_157576.can_cast_with_target = L5_157577

function L5_157577(A0_157595, ...)
  do return L3_157575(A0_157595) end
  local L2_157596 = L3_157575
end

L4_157576.create_projectile = L5_157577

function L5_157577(A0_157597, A1_157598, A2_157599)
  local L3_157600, L4_157601
  L3_157600 = true
  L4_157601 = 0
  return L3_157600, L4_157601
end

L4_157576.take_effect_on = L5_157577

function L5_157577(A0_157602, A1_157603)
  local L2_157604
  L2_157604 = A0_157602.unit
  L2_157604 = L2_157604._force_target
  return L2_157604
end

L4_157576.select_target = L5_157577
return L4_157576
