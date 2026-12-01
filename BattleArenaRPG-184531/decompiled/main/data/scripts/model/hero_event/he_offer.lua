local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L2_2 < L3_2
  return L3_2
end

L1_1.is_available = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L2_2 = A0_2.taken_count
  L3_2 = L1_2.available_purchase_count
  L3_2 = L3_2 - L2_2
  return L3_2
end

L1_1.get_available_count = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "action not active for "
    L7_2 = A2_2.args
    L7_2 = L7_2.product_id
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = L4_2.current_season
  if L5_2 then
    L5_2 = L4_2.current_season
    L5_2 = L5_2.hero_def
    L5_2 = L5_2.soul_stone_id
    if L5_2 then
      goto lbl_26
    end
  end
  L5_2 = nil
  ::lbl_26::
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "no soul_stone_id for "
    L8_2 = A2_2.args
    L8_2 = L8_2.product_id
    L6_2(L7_2, L8_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.is_available
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A2_2.throw
    L7_2 = "not available"
    L6_2(L7_2)
    return
  end
  L6_2 = A0_2.taken_count
  L6_2 = L6_2 + 1
  A0_2.taken_count = L6_2
  L6_2 = ipairs
  L7_2 = A0_2.def
  L7_2 = L7_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L0_1.reward_type
    L12_2 = L12_2.item
    if L11_2 == L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = {}
      L14_2 = L10_2.type
      L13_2.type = L14_2
      L14_2 = L10_2.amount
      L13_2.amount = L14_2
      L13_2.id = L5_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A2_2.rewards
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L1_1.do_purchase = L2_1
return L1_1
