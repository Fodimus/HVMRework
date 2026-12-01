local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A2_2.grid_position
  A0_2.grid_position = L3_2
  L3_2 = A2_2.size
  A0_2.size = L3_2
  A0_2.battle = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.set_block
  L3_2(L4_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = {}
    A0_2.prev_map = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.set_in_map
    L3_2 = A0_2.prev_map
    L4_2 = A0_2.battle
    L4_2 = L4_2.map
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = L1_1.set_in_map
    L2_2 = A0_2.battle
    L2_2 = L2_2.map
    L3_2 = {}
    L4_2 = A0_2.grid_position
    L3_2.position = L4_2
    L4_2 = A0_2.size
    L3_2.size = L4_2
    L4_2 = 1
    L1_2(L2_2, L3_2, L4_2)
  end
end

L2_1.set_block = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.battle
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.set_in_map
    L3_2 = A0_2.battle
    L3_2 = L3_2.map
    L4_2 = A0_2.prev_map
    L1_2(L2_2, L3_2, L4_2)
  end
end

L2_1.open = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.grid_position
  L3_2 = L3_2[1]
  L4_2 = A0_2.grid_position
  L4_2 = L4_2[2]
  L5_2 = L4_2
  L6_2 = A0_2.size
  L6_2 = L6_2[2]
  L6_2 = L4_2 + L6_2
  L6_2 = L6_2 - 1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2[L8_2]
    if not L9_2 then
      L9_2 = {}
      A1_2[L8_2] = L9_2
    end
    L9_2 = L3_2
    L10_2 = A0_2.size
    L10_2 = L10_2[1]
    L10_2 = L3_2 + L10_2
    L10_2 = L10_2 - 1
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = A1_2[L8_2]
      L14_2 = A2_2[L8_2]
      if L14_2 then
        L14_2 = A2_2[L8_2]
        L14_2 = L14_2[L12_2]
      end
      L13_2[L12_2] = L14_2
    end
  end
end

L2_1.set_in_map = L3_1
return L2_1
