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
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.category = "expedition"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._lost_time
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L4_1.lost_time = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.config
  L2_2 = L2_2.last_reset_at
  L2_2 = A0_2.config
  L2_2 = L2_2.last_reset_at
  L3_2 = A0_2
  L2_2 = A0_2.is_summoned
  L4_2 = A1_2
  L2_2 = not L2_2 or L2_2
  return L2_2
end

L4_1.need_refresh = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.markets
  L2_2 = L2_2.by_name
  L3_2 = A0_2.category
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = error
    L4_2 = "unknown shop def: "
    L5_2 = tostring
    L6_2 = L4_1.category
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
  L3_2 = A0_2.config
  L3_2 = L3_2.last_appear_at
  L4_2 = L2_2.open_time
  L3_2 = L3_2 + L4_2
  L3_2 = A1_2 <= L3_2
  return L3_2
end

L4_1.is_summoned = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.markets
  L2_2 = L2_2.by_name
  L3_2 = A0_2.category
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = error
    L4_2 = "unknown shop def: "
    L5_2 = tostring
    L6_2 = L4_1.category
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
  L3_2 = A0_2.config
  L3_2 = L3_2.last_appear_at
  L3_2 = L3_2 ~= 0
  return L3_2
end

L4_1.need_remove = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.last_appear_at
  if L1_2 then
    L1_2 = A0_2.config
    L1_2 = L1_2.last_appear_at
    L1_2 = 0 < L1_2
  end
  return L1_2
end

L4_1.is_exist = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = L1_1.markets
  L3_2 = L3_2.by_name
  L4_2 = A0_2.category
  L3_2 = L3_2[L4_2]
  L4_2 = assert
  L5_2 = L1_1.expedition_levels
  L5_2 = L5_2.by_id
  L6_2 = A0_2.config
  L6_2 = L6_2.level
  L5_2 = L5_2[L6_2]
  L6_2 = "not found expedition level: "
  L7_2 = A0_2.config
  L7_2 = L7_2.level
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.expedition_stage_lines
  L5_2 = L5_2.by_id
  L6_2 = A0_2.config
  L6_2 = L6_2.line
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L7_2 = 1
  L8_2 = L3_2.slots
  L8_2 = #L8_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L0_1.copy_table
    L12_2 = L3_2.slots
    L12_2 = L12_2[L10_2]
    L11_2 = L11_2(L12_2)
    L12_2 = {}
    L11_2.variants = L12_2
    L12_2 = ipairs
    L13_2 = L3_2.slots
    L13_2 = L13_2[L10_2]
    L13_2 = L13_2.variants
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L11_2.variants
      L19_2 = L0_1.copy_table
      L20_2 = L16_2
      L19_2, L20_2, L21_2, L22_2, L23_2 = L19_2(L20_2)
      L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    end
    L12_2 = L11_2.variants
    L12_2 = L12_2[1]
    L13_2 = L12_2.drop_type
    L14_2 = L2_1.drop_type
    L14_2 = L14_2.concrete_item
    if L13_2 == L14_2 then
      L13_2 = L4_2.market_slots
      L13_2 = L13_2[L10_2]
      L14_2 = A0_2.config
      L14_2 = L14_2.level
      L14_2 = L14_2 - L13_2
      L14_2 = L14_2 + 1
      if L14_2 < 1 then
        L14_2 = 1
      end
      L15_2 = L5_2.items_list
      L16_2 = 1
      L17_2 = L13_2
      L18_2 = 1
      for L19_2 = L16_2, L17_2, L18_2 do
        L20_2 = L0_1.at_index_or_last
        L21_2 = L15_2
        L22_2 = L14_2 + L19_2
        L22_2 = L22_2 - 1
        L20_2 = L20_2(L21_2, L22_2)
        L12_2.quality = L20_2
        L20_2 = L11_2.variants
        L20_2[1] = L12_2
        L11_2.real_slot_id = L10_2
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = L6_2
        L22_2 = L0_1.copy_safe
        L23_2 = L11_2
        L22_2, L23_2 = L22_2(L23_2)
        L20_2(L21_2, L22_2, L23_2)
      end
    else
      L13_2 = L4_2.market_slots
      L13_2 = L13_2[L10_2]
      if 0 < L13_2 then
        L13_2 = L4_2.market_slots
        L13_2 = L13_2[L10_2]
        L11_2.count = L13_2
        L11_2.real_slot_id = L10_2
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L6_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2._generate_items
  L9_2 = A1_2
  L10_2 = true
  L11_2 = A2_2
  L12_2 = L6_2
  return L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
end

L4_1.generate_items_param = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.expedition_stage_lines
  L1_2 = L1_2.by_id
  L2_2 = A0_2.config
  L2_2 = L2_2.line
  L1_2 = L1_2[L2_2]
  L2_2 = L0_1.at_index_or_last
  L3_2 = L1_2.items_list
  L4_2 = A0_2.config
  L4_2 = L4_2.level
  return L2_2(L3_2, L4_2)
end

L4_1.get_best_item = L5_1
return L4_1
