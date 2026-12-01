local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.map_tile"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.isometric_battle.activator"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2, L5_2, L6_2 = ...
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.point_id
  A0_2.point_id = L2_2
  L2_2 = A1_2.poi_id
  A0_2.poi_id = L2_2
  L2_2 = A1_2.is_poi_available
  A0_2.available = L2_2
  L2_2 = A1_2.def
  A0_2.art_def = L2_2
  L2_2 = A1_2.island_id
  A0_2.island_id = L2_2
  L2_2 = A1_2.completed
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.poi_id
  L3_2 = L2_2[L3_2]
  A0_2.interacted = L3_2
  L3_2 = L2_1.vec_sum
  L4_2 = L2_1.grid_to_iso
  L5_2 = A0_2.art_def
  L5_2 = L5_2.size
  L5_2 = L5_2[1]
  L5_2 = L5_2 / 2
  L6_2 = A0_2.art_def
  L6_2 = L6_2.size
  L6_2 = L6_2[2]
  L6_2 = L6_2 / 2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.position
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.center_position = L3_2
  L3_2 = L3_1.depths_chaos_battle_settings
  L3_2 = L3_2.interact_radius
  L4_2 = L4_1
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.activator = L4_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.available
  if not L1_2 then
    return
  end
  L1_2 = A0_2.interacted
  if not L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.point_interact
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    A0_2.interacted = true
    L1_2 = A0_2.delegate
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.interact
      L1_2(L2_2)
    end
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end

L5_1.interact = L6_1

function L6_1(A0_2)
  local L1_2
  A0_2.available = true
end

L5_1.set_available = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.interacted
  L1_2 = not L1_2
  return L1_2
end

L5_1.is_reachable = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.activator
  if L2_2 then
    L2_2 = A0_2.interacted
    if not L2_2 then
      L2_2 = A0_2.activator
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L5_1.update = L6_1
return L5_1
