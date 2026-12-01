local L0_1, L1_1
L0_1 = {}

function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L2_2 < L3_2
  return L3_2
end

L0_1.is_available = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L3_2 - L2_2
  return L3_2
end

L0_1.get_available_count = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L4_2 = ipairs
  L5_2 = A0_2.def
  L5_2 = L5_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A2_2.rewards
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L0_1.do_purchase = L1_1
return L0_1
