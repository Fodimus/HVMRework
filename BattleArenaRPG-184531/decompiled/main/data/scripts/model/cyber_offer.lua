local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.drop"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L2_2 < L3_2
  return L3_2
end

L2_1.is_available = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L3_2 - L2_2
  return L3_2
end

L2_1.get_available_count = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = A0_2
  L4_2 = A0_2.is_available
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A2_2.throw
    L5_2 = "not available"
    L4_2(L5_2)
    return
  end
  L4_2 = A0_2.taken_count
  L4_2 = L4_2 + 1
  A0_2.taken_count = L4_2
  L4_2 = L0_1
  L5_2 = {}
  L6_2 = A1_2.rand
  L5_2.rand = L6_2
  L6_2 = A1_2.exec_time
  L5_2.at = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.ds
  L4_2._ds = L5_2
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = A0_2.def
  L7_2 = L7_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L1_1.reward_type
    L12_2 = L12_2.cyber_item
    if L11_2 == L12_2 then
      L12_2 = L4_2
      L11_2 = L4_2.generate
      L13_2 = L5_2
      L14_2 = {}
      L15_2 = L1_1.drop_type
      L15_2 = L15_2.cyber_item
      L14_2.drop_type = L15_2
      L15_2 = L10_2.amount
      L14_2.count = L15_2
      L11_2(L12_2, L13_2, L14_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = #L5_2
  if 0 < L6_2 then
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
    A2_2.chips = L5_2
  end
end

L2_1.do_purchase = L3_1
return L2_1
