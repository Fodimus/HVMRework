local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "map.islands_map"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L2_1.is_revenge = true

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.islands
  L2_2 = L1_2
  L1_2 = L1_2.get_model
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.islands
  return L1_2
end

L2_1.get_islands_model = L3_1

function L3_1(A0_2, ...)
  local L1_2
end

L2_1.show_first_mine = L3_1
return L2_1
