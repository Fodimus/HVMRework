local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = require
L5_1 = "window.islands.mine_heroes_slot"
L4_1 = L4_1(L5_1)
L3_1.slot_class = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  A0_2.slots = L3_2
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = 1
  L5_2 = L2_1.islands_mine_slots
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.slot_class
    L9_2 = A1_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.load_layout
    L11_2 = A2_2
    L9_2(L10_2, L11_2)
    L9_2 = L8_2.root
    L9_2.position = L3_2
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.slots
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = L3_2[2]
    L10_2 = tonumber
    L12_2 = A2_2
    L11_2 = A2_2.getUserString
    L13_2 = "Step"
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L9_2 = L9_2 + L10_2
    L3_2[2] = L9_2
  end
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = ipairs
  L3_2 = A0_2.slots
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.fill
    L10_2 = A1_2
    L9_2 = A1_2.get_defenders
    L11_2 = L6_2.idx
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

L3_1.fill = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2.slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.fill
    L8_2 = {}
    L6_2(L7_2, L8_2)
  end
end

L3_1.clear = L4_1
return L3_1
