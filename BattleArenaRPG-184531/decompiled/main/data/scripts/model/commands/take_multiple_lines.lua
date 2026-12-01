local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "take_multiple_lines"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.bingo_combinations
    L4_2 = {}
    A0_2.rewards = L4_2
    L4_2 = ipairs
    L5_2 = L2_1.bingo_grid_combinations
    L5_2 = L5_2.by_id_sorted
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L3_2
      L9_2 = L3_2.get
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2.collected
      if L10_2 == 0 then
        L10_2 = L9_2.completed
        if L10_2 == 1 then
          L11_2 = L9_2
          L10_2 = L9_2.collect
          L12_2 = A0_2
          L13_2 = A1_2.exec_time
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
    L4_2 = ipairs
    L5_2 = A0_2.rewards
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = A0_2
      L9_2 = A0_2.add_item
      L11_2 = A1_2
      L12_2 = L8_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

L3_1.execute_impl = L4_1
return L3_1
