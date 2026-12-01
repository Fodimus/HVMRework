local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.collectable"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.isometric_battle.engine"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.isometric_battle.activator"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  A0_2.destructible = false
  A0_2.available = true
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
  A0_2._battle = A1_2
  L3_2 = A0_2.art_def
  L3_2 = L3_2.size
  L3_2 = L3_2[1]
  L4_2 = L2_1.tile_size
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 ^ 2
  L4_2 = L3_1
  L5_2 = A0_2
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.activator = L4_2
  L4_2 = A2_2.interacted
  A0_2.interacted = L4_2
  L4_2 = L2_1.set_in_map
  L5_2 = A0_2._battle
  L5_2 = L5_2.map
  L6_2 = {}
  L7_2 = A0_2.art_def
  L7_2 = L7_2.size
  L6_2.size = L7_2
  L7_2 = A0_2.grid_position
  L6_2.position = L7_2
  L7_2 = 1
  L4_2(L5_2, L6_2, L7_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2, A2_2)
end

L4_1.do_die = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
end

L4_1.on_collect = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.is_reachable = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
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

L4_1.update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._battle
  L2_2 = L1_2
  L1_2 = L1_2.on_collect_item
  L3_2 = A0_2
  L4_2 = 1
  L5_2 = 0
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_dead
    L3_2 = 0
    L1_2(L2_2, L3_2)
  end
  A0_2.interacted = true
  L1_2 = A0_2._battle
  if L1_2 then
    L1_2 = L2_1.set_in_map
    L2_2 = A0_2._battle
    L2_2 = L2_2.map
    L3_2 = {}
    L4_2 = A0_2.grid_position
    L3_2.position = L4_2
    L4_2 = A0_2.size
    L3_2.size = L4_2
    L4_2 = 0
    L1_2(L2_2, L3_2, L4_2)
  end
end

L4_1.interact = L5_1
return L4_1
