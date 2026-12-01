local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L0_1.bingo_grid_combinations
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get
    L8_2 = L5_2.id
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.activate
    L7_2(L8_2)
  end
end

L1_1.generate = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L1_1.get = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.generate
  L1_2(L2_2)
end

L1_1.on_season_start = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_1.bingo_grid_combinations
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.id
    L7_2 = A0_2[L7_2]
    L8_2 = L7_2.collected
    if 0 < L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L1_2
end

L1_1.get_completed_lines = L2_1
return L1_1
