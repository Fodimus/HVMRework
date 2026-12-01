local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2 + 1
  L4_2 = A1_2.progress_target
  L5_2 = L4_2[L3_2]
  if not L5_2 then
    L5_2 = #L4_2
    L5_2 = L4_2[L5_2]
  end
  return L5_2
end

L1_1.get_chest_price = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = 0
  L4_2 = 0
  L5_2 = A2_2 - 1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_chest_price
    L10_2 = A1_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L3_2 = L3_2 + L8_2
  end
  return L3_2
end

L1_1.get_progress_endless_bank = L2_1
return L1_1
