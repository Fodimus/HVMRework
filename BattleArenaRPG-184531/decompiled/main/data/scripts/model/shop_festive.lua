local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.category = "festive"

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L1_1.festive_event
  L2_2 = L2_2.by_id_sorted
  L2_2 = #L2_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_1.festive_event
    L6_2 = L6_2.by_id_sorted
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.start_at
    if A0_2 >= L7_2 then
      L7_2 = L6_2.end_at
      if A0_2 <= L7_2 then
        L1_2 = L6_2
      else
        break
      end
    end
  end
  if L1_2 then
    L2_2 = L1_2.id
    L3_2 = L1_2
    return L2_2, L3_2
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = not L2_2
  L3_2 = not L3_2
  return L3_2
end

L4_1.is_summoned = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1
  L3_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2)
  if L3_2 then
    L4_2 = L3_2.end_at
    L4_2 = L4_2 - A1_2
    if L4_2 then
      goto lbl_11
    end
  end
  L4_2 = 0
  ::lbl_11::
  return L4_2
end

L4_1.lost_time = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L4_2 = L1_1.markets
  L4_2 = L4_2.by_name
  L5_2 = A0_2.category
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.slots
  L5_2 = L4_2[1]
  if L5_2 then
    L6_2 = A1_2.ds
    L6_2 = L6_2.actions
    L6_2 = L6_2.festive_event
    L8_2 = L6_2
    L7_2 = L6_2.generate_shop_elements
    L9_2 = A1_2.exec_time
    L10_2 = A1_2.rand
    L11_2 = L5_2.count
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L3_2
      L15_2 = {}
      L16_2 = L12_2.id
      L15_2.id = L16_2
      L16_2 = L5_2.id
      L15_2.slot_id = L16_2
      L16_2 = L2_1.shop_slot_type
      L16_2 = L16_2.festive_item
      L15_2.type = L16_2
      L16_2 = L12_2.amount
      L15_2.count = L16_2
      L16_2 = L1_1.festive_event_settings
      L16_2 = L16_2.shop_element_gems
      L15_2.buy_price = L16_2
      L16_2 = L2_1.currency
      L16_2 = L16_2.gems
      L15_2.currency = L16_2
      L13_2(L14_2, L15_2)
    end
  end
  return L3_2
end

L4_1.generate_items_param = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  return L2_2
end

L4_1.get_current_stones = L6_1
return L4_1
