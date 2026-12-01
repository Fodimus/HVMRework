local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.interest_point"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_tutorial.activator"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_battle.engine"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L4_1.baseclass
  L4_2 = L4_2.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.battle
  L4_2 = L4_2.point_id
  A0_2.point_id = L4_2
  L4_2 = A1_2.poi_id
  A0_2.poi_id = L4_2
  L4_2 = A1_2.def
  A0_2.art_def = L4_2
  L4_2 = A1_2.island_id
  A0_2.island_id = L4_2
  L4_2 = A1_2.id
  A0_2.task_id = L4_2
  A0_2.interacted = false
  L4_2 = L3_1.vec_sum
  L5_2 = L3_1.grid_to_iso
  L6_2 = A0_2.art_def
  L6_2 = L6_2.size
  L6_2 = L6_2[1]
  L6_2 = L6_2 / 2
  L7_2 = A0_2.art_def
  L7_2 = L7_2.size
  L7_2 = L7_2[2]
  L7_2 = L7_2 / 2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.position
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2[1]
  L7_2 = L4_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  A0_2.center_position = L5_2
  L5_2 = L2_1
  L6_2 = A0_2
  L7_2 = 20000
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.activator = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.deactivate
  L5_2(L6_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  A0_2.available = true
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_activate
    L1_2(L2_2)
  end
end

L4_1.activate = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  A0_2.available = false
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_deactivate
    L1_2(L2_2)
  end
end

L4_1.deactivate = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.available
  if L1_2 then
    L1_2 = A0_2.interacted
    L1_2 = not L1_2
  end
  return L1_2
end

L4_1.is_reachable = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.hide
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.hide = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_activate
    L1_2(L2_2)
  end
end

L4_1.show = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.available
  return L1_2
end

L4_1.is_alive = L5_1
return L4_1
