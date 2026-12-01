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
L4_1 = require
L5_1 = "model.shop_expedition"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)
L5_1.category = "guild_expedition"
L6_1 = L4_1.generate_items_param
L5_1.get_items_param = L6_1
L6_1 = L4_1.get_best_item
L5_1.get_best_item = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = nil
  return L2_2
end

L5_1.lost_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.config
    L2_2 = L2_2.new_level
    L2_2 = L2_2 ~= 0
  end
  return L2_2
end

L5_1.need_refresh = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = nil
  return L1_2
end

L5_1.get_next_refresh_time = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L5_2 = L3_2
  L4_2 = L3_2.get_key
  L6_2 = A0_2.name
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 ~= "config" then
      L11_2 = A0_2[L10_2]
      L11_2 = L11_2.id
      L12_2 = L1_1.items
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L11_2]
      if L12_2 then
        L13_2 = L12_2.category
        L14_2 = L2_1.item_category_types
        L14_2 = L14_2.soul_stone
        if L13_2 == L14_2 then
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L5_2
          L15_2 = L11_2
          L13_2(L14_2, L15_2)
        end
      end
      L14_2 = L3_2
      L13_2 = L3_2.remove_key
      L15_2 = A0_2.name
      L16_2 = L10_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.set_paid_reset
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  return L5_2
end

L5_1.reset = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if not A2_2 then
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_begin_of_local_day
  L6_2 = L1_1.settings
  L6_2 = L6_2.day_reset
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = nil
  L6_2 = A0_2.config
  L6_2 = L6_2.last_reset_at
  if L4_2 > L6_2 then
    L5_2 = 1
  else
    L6_2 = A0_2.config
    L6_2 = L6_2.reset_times
    L5_2 = L6_2 + 1
  end
  L6_2 = A0_2.config
  L6_2.last_reset_at = A1_2
  L6_2 = A0_2.config
  L6_2.reset_times = L5_2
end

L5_1.set_paid_reset = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_items
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.need_refresh
    L3_2 = L3_2(L4_2)
  end
  return L3_2
end

L5_1.is_exist = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.config
  L1_2 = L1_2.new_level
  L1_2 = L1_2 == 0
  return L1_2
end

L5_1.is_paid_refresh = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.is_paid_refresh
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_items_param
    L5_2 = A1_2
    L6_2 = A2_2
    return L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A0_2.config
  L4_2 = A0_2.config
  L4_2 = L4_2.new_level
  L3_2.level = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.get_items_param
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.config
  L4_2.new_level = 0
  return L3_2
end

L5_1.generate_items_param = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

L5_1.paid_reset_available = L6_1
return L5_1
