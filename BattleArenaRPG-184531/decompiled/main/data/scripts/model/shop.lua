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
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.shop_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  if L2_2 then
    L2_2 = A0_2[A1_2]
    L2_2 = L2_2.id
    L2_2 = L2_2 ~= 0
  end
  return L2_2
end

L5_1.check_item_exist = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L5_1.can_summoned_permanently = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = L1_1.markets
  L2_2 = L2_2.by_name
  L3_2 = A0_2.category
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.unlock
  L3_2 = L2_2.unlock
  L3_2 = L1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = L2_2.unlock
  L3_2 = L3_2 == nil or L3_2
  return L3_2
end

L5_1.is_unlocked = L6_1

function L6_1(A0_2, ...)
  local L1_2
  L1_2 = true
  return L1_2
end

L5_1.is_summoned = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L5_1.need_remove = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.need_refresh
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = false
    L4_2 = A0_2
    L3_2 = A0_2.dump
    L3_2, L4_2 = L3_2(L4_2)
    return L2_2, L3_2, L4_2
  end
  L2_2 = true
  L4_2 = A0_2
  L3_2 = A0_2.dump
  L3_2, L4_2 = L3_2(L4_2)
  return L2_2, L3_2, L4_2
end

L5_1.get_items = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.markets
  L1_2 = L1_2.by_name
  L2_2 = A0_2.category
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_next_refresh_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 >= L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L5_1.need_refresh = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_next_refresh_time_from
  L3_2 = A0_2.config
  L3_2 = L3_2.last_reset_at
  return L1_2(L2_2, L3_2)
end

L5_1.get_next_refresh_time = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.tz
  L4_2 = A0_2
  L3_2 = A0_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1.day_start_time
  L5_2 = A1_2 + L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = L3_2.reset_time
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2 + L9_2
    L10_2 = L10_2 - L2_2
    if A1_2 < L10_2 then
      return L10_2
    end
  end
  L5_2 = L4_2 + 86400
  L6_2 = L3_2.reset_time
  L6_2 = L6_2[1]
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 - L2_2
  return L5_2
end

L5_1.get_next_refresh_time_from = L6_1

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
  L6_2 = A0_2.config
  L6_2.last_reset_at = A1_2
  return L5_2
end

L5_1.reset = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.need_refresh
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.is_summoned
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_13
    end
  end
  do return L2_2 end
  ::lbl_13::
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
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= "config" then
      L10_2 = A0_2[L9_2]
      L10_2 = L10_2.id
      L11_2 = L1_1.items
      L11_2 = L11_2.by_id
      L11_2 = L11_2[L10_2]
      if L11_2 then
        L12_2 = L11_2.category
        L13_2 = L2_1.item_category_types
        L13_2 = L13_2.soul_stone
        if L12_2 == L13_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L2_2
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
  return L2_2
end

L5_1.get_current_stones = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = A0_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.min_level
    if L9_2 then
      L9_2 = L8_2.min_level
      if not (L3_2 >= L9_2) then
        goto lbl_27
      end
    end
    L9_2 = L8_2.max_level
    if L9_2 then
      L9_2 = L8_2.max_level
      if not (L3_2 <= L9_2) then
        goto lbl_27
      end
    end
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    ::lbl_27::
  end
  return L2_2
end

L5_1._select_variants = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = nil
  L4_2 = type
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L4_2 = A1_2.name
    L3_2 = A1_2.id
    L2_2 = L4_2
  else
    L4_2 = string
    L4_2 = L4_2.match
    L5_2 = A1_2
    L6_2 = "^(.+)_(%d+)$"
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L3_2 = L5_2
    L2_2 = L4_2
    if not L2_2 then
      L2_2 = A1_2
    end
  end
  L4_2 = A0_2.ds
  L4_2 = L4_2[L2_2]
  if L3_2 then
    L4_2 = L4_2[L3_2]
  end
  L5_2 = assert
  L6_2 = L4_2
  L7_2 = "trying to access non-existent shop: "
  L8_2 = tostring
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 .. L8_2
  return L5_2(L6_2, L7_2)
end

L5_1.get_shop = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2
  L3_2 = "^(.+)_(%d+)$"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = tonumber
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
  end
  return L3_2
end

L5_1.get_shop_id = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.get_shop_id
  L2_2 = A0_2.name
  return L1_2(L2_2)
end

L5_1.get_id = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.category
  return L1_2
end

L5_1.get_category = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = "price_"
  L4_2 = L2_1.currency
  L4_2 = L4_2._tostring
  L5_2 = A2_2.currency
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2 .. L4_2
  L3_2 = A1_2[L3_2]
  return L3_2
end

L5_1.get_item_price = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.quality
  L4_2 = assert
  L5_2 = L1_1.chest_types
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.type
  L6_2 = pairs
  L7_2 = L1_1.chest_shops
  L7_2 = L7_2.by_type
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = ipairs
    L12_2 = L10_2.chests
    L12_2 = L12_2.by_num_sorted
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.chest_type_name
      if L16_2 == L5_2 then
        L16_2 = L15_2.currency
        L17_2 = A1_2.currency
        if L16_2 == L17_2 then
          L16_2 = L2_2.model
          L16_2 = L16_2.user
          L16_2 = L16_2.pvp_arena
          L17_2 = L16_2
          L16_2 = L16_2.get_current_league_level
          L18_2 = L2_2.exec_time
          L16_2, L17_2 = L16_2(L17_2, L18_2)
          L18_2 = L0_1.at_index_or_last
          L19_2 = L15_2.level_price
          L20_2 = L17_2
          return L18_2(L19_2, L20_2)
        end
      end
    end
  end
  L6_2 = error
  L7_2 = "not found chest price for id:"
  L8_2 = L3_2
  L7_2 = L7_2 .. L8_2
  L6_2(L7_2)
end

L5_1.get_chest_price = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.custom
  if L3_2 == "chest" then
    L3_2 = L1_1.chest_types
    L3_2 = L3_2.by_id
    L4_2 = A2_2.quality
    L3_2 = L3_2[L4_2]
    L4_2 = {}
    L5_2 = L3_2.id
    L4_2.id = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.get_chest_price
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.buy_price = L5_2
    L5_2 = A2_2.currency
    L4_2.currency = L5_2
    L4_2.count = 1
    L5_2 = assert
    L6_2 = A1_2.id
    L5_2 = L5_2(L6_2)
    L4_2.slot_id = L5_2
    L5_2 = L2_1.shop_slot_type
    L5_2 = L5_2.chest
    L4_2.type = L5_2
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "generated chest slot: "
    L7_2 = L4_2.slot_id
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    return L4_2
  end
  L3_2 = error
  L4_2 = "unknown custom shop slot "
  L5_2 = A2_2.custom
  L4_2 = L4_2 .. L5_2
  L3_2(L4_2)
end

L5_1.generate_custom_slot = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2
  L5_2 = A0_2.category
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = "[shop]"
  L8_2 = "_generate_items"
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = 0
  L9_2 = L1_1.markets
  L9_2 = L9_2.by_name
  L9_2 = L9_2[L5_2]
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = A3_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L10_2[L15_2] = true
  end
  L11_2 = L5_1.foreach_shop
  L12_2 = A1_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2 in L11_2, L12_2, L13_2 do
    L15_2 = L5_1.get_shop
    L16_2 = A1_2
    L17_2 = L14_2
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L17_2 = L15_2
      L16_2 = L15_2.get_current_stones
      L18_2 = A1_2.exec_time
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = ipairs
      L18_2 = L16_2
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L10_2[L21_2] = true
      end
    end
  end
  L11_2 = A1_2.ds
  L11_2 = L11_2.user
  L11_2 = L11_2.team
  L11_2 = L11_2.level
  L12_2 = L2_1.drop_level_plus
  L11_2 = L11_2 + L12_2
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.pvp_arena
  L13_2 = L12_2
  L12_2 = L12_2.get_current_league_level
  L14_2 = A1_2.exec_time
  L12_2, L13_2 = L12_2(L13_2, L14_2)
  L14_2 = {}
  L15_2 = A1_2.rand
  L14_2.rand = L15_2
  L14_2.max_level = L11_2
  L14_2.max_unit_level = L13_2
  L14_2.last_stones = L10_2
  L15_2 = A1_2.exec_time
  L14_2.at = L15_2
  L15_2 = L4_1
  L16_2 = L14_2
  L15_2 = L15_2(L16_2)
  L16_2 = A4_2 or L16_2
  if not A4_2 then
    L16_2 = L9_2.slots
  end
  L17_2 = 1
  L18_2 = #L16_2
  L19_2 = 1
  for L20_2 = L17_2, L18_2, L19_2 do
    L21_2 = L16_2[L20_2]
    L22_2 = L5_1._select_variants
    L23_2 = A1_2
    L24_2 = L21_2.variants
    L22_2 = L22_2(L23_2, L24_2)
    L23_2 = L22_2[1]
    if L23_2 then
      L23_2 = 1
      L24_2 = L21_2.count
      L25_2 = 1
      for L26_2 = L23_2, L24_2, L25_2 do
        L27_2 = A1_2.rand
        L28_2 = L27_2
        L27_2 = L27_2.random
        L29_2 = 1
        L30_2 = #L22_2
        L27_2 = L27_2(L28_2, L29_2, L30_2)
        L28_2 = L22_2[L27_2]
        L29_2 = L28_2.custom
        if L29_2 then
          L29_2 = L28_2.custom
          if L29_2 ~= "" then
            L30_2 = A0_2
            L29_2 = A0_2.generate_custom_slot
            L31_2 = L21_2
            L32_2 = L28_2
            L29_2 = L29_2(L30_2, L31_2, L32_2)
            if L29_2 then
              L30_2 = table
              L30_2 = L30_2.insert
              L31_2 = L6_2
              L32_2 = L29_2
              L30_2(L31_2, L32_2)
            end
        end
        else
          while true do
            L30_2 = L15_2
            L29_2 = L15_2.generate
            L31_2 = L7_2
            L32_2 = L28_2
            L33_2 = A2_2
            L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
            if L29_2 then
              break
            end
            L29_2 = log
            L29_2 = L29_2.debug
            L30_2 = "shop item not generated for "
            L31_2 = L2_1.drop_type
            L31_2 = L31_2._tostring
            L32_2 = L28_2.drop_type
            L31_2 = L31_2[L32_2]
            L32_2 = " with quality "
            L33_2 = tostring
            L34_2 = L28_2.quality
            L33_2 = L33_2(L34_2)
            L30_2 = L30_2 .. L31_2 .. L32_2 .. L33_2
            L29_2(L30_2)
            L29_2 = table
            L29_2 = L29_2.remove
            L30_2 = L22_2
            L31_2 = L27_2
            L29_2(L30_2, L31_2)
            L29_2 = #L22_2
            if L29_2 == 0 then
              break
            end
            L29_2 = A1_2.rand
            L30_2 = L29_2
            L29_2 = L29_2.random
            L31_2 = 1
            L32_2 = #L22_2
            L29_2 = L29_2(L30_2, L31_2, L32_2)
            L27_2 = L29_2
            L28_2 = L22_2[L27_2]
          end
          L29_2 = #L22_2
          if L29_2 == 0 then
            break
          end
          L29_2 = #L7_2
          L29_2 = L7_2[L29_2]
          L30_2 = assert
          L31_2 = L1_1.items
          L31_2 = L31_2.by_id
          L32_2 = L29_2.id
          L31_2 = L31_2[L32_2]
          L32_2 = L29_2.id
          L30_2 = L30_2(L31_2, L32_2)
          L31_2 = L30_2.category
          L32_2 = L2_1.item_category_types
          L32_2 = L32_2.soul_stone
          if L31_2 == L32_2 then
            L31_2 = L29_2.id
            L10_2[L31_2] = true
          end
          L31_2 = table
          L31_2 = L31_2.insert
          L32_2 = L6_2
          L33_2 = {}
          L34_2 = L29_2.id
          L33_2.id = L34_2
          L34_2 = L21_2.id
          L33_2.slot_id = L34_2
          L34_2 = L2_1.shop_slot_type
          L34_2 = L34_2.item
          L33_2.type = L34_2
          L34_2 = L29_2.amount
          L33_2.count = L34_2
          L35_2 = A0_2
          L34_2 = A0_2.get_item_price
          L36_2 = L30_2
          L37_2 = L28_2
          L34_2 = L34_2(L35_2, L36_2, L37_2)
          L33_2.buy_price = L34_2
          L34_2 = L28_2.currency
          L33_2.currency = L34_2
          L31_2(L32_2, L33_2)
        end
      end
    end
  end
  L17_2 = L9_2.mix_slots
  if L17_2 then
    L17_2 = #L6_2
    L18_2 = 1
    L19_2 = L17_2
    L20_2 = 1
    for L21_2 = L18_2, L19_2, L20_2 do
      L22_2 = A1_2.rand
      L23_2 = L22_2
      L22_2 = L22_2.random
      L24_2 = 1
      L25_2 = L17_2
      L22_2 = L22_2(L23_2, L24_2, L25_2)
      if L21_2 ~= L22_2 then
        L23_2 = L6_2[L22_2]
        L24_2 = L6_2[L21_2]
        L6_2[L22_2] = L24_2
        L6_2[L21_2] = L23_2
      end
    end
  end
  return L6_2
end

L5_1._generate_items = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2._generate_items
  L5_2 = A1_2
  L6_2 = false
  L7_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2, L7_2)
end

L5_1.generate_items_param = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.generate_items_param
  L6_2 = A1_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.apply_actions
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = pairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = A1_2.data_storage
      L16_2 = L15_2
      L15_2 = L15_2.set
      L17_2 = A0_2.name
      L18_2 = L8_2
      L19_2 = L13_2
      L20_2 = L14_2
      L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
    end
    L10_2 = A0_2[L8_2]
    L11_2 = L10_2
    L10_2 = L10_2.update_class
    L10_2(L11_2)
  end
end

L5_1.generate_items = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "discount_high_quality_items"
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.mul
    L5_2 = L5_2 * 100
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "[shop] discount"
    L8_2 = L5_2
    L9_2 = "for orange, red and violett"
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = ipairs
    L7_2 = A2_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      L12_2 = L2_1.shop_slot_type
      L12_2 = L12_2.item
      if L11_2 == L12_2 then
        L11_2 = L1_1.items
        L11_2 = L11_2.by_id
        L12_2 = L10_2.id
        L11_2 = L11_2[L12_2]
        L12_2 = L11_2.category
        L13_2 = L2_1.item_category_types
        L13_2 = L13_2.parts
        if L12_2 ~= L13_2 then
          L12_2 = L11_2.category
          L13_2 = L2_1.item_category_types
          L13_2 = L13_2.synthetics
          if L12_2 ~= L13_2 then
            L12_2 = L11_2.category
            L13_2 = L2_1.item_category_types
            L13_2 = L13_2.reel
            if L12_2 ~= L13_2 then
              goto lbl_62
            end
          end
        end
        L12_2 = L11_2.quality
        if L12_2 ~= 4 then
          L12_2 = L11_2.quality
          if L12_2 ~= 5 then
            L12_2 = L11_2.quality
            if L12_2 ~= 6 then
              goto lbl_62
            end
          end
        end
        L12_2 = log
        L12_2 = L12_2.debug
        L13_2 = "[shop] set discount for item "
        L14_2 = L11_2.id
        L12_2(L13_2, L14_2)
        L10_2.discount = L5_2
        goto lbl_72
        ::lbl_62::
        L12_2 = log
        L12_2 = L12_2.debug
        L13_2 = "[shop] no discount item: "
        L14_2 = L11_2.id
        L15_2 = L2_1.item_category_types
        L15_2 = L15_2._tostring
        L16_2 = L11_2.category
        L15_2 = L15_2[L16_2]
        L16_2 = L11_2.quality
        L12_2(L13_2, L14_2, L15_2, L16_2)
      end
      ::lbl_72::
    end
  end
end

L5_1.apply_actions = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L5_1.get_cell_item = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = {}
  L2_2 = 1
  while true do
    L4_2 = A0_2
    L3_2 = A0_2.check_item_exist
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      break
    end
    L4_2 = A0_2
    L3_2 = A0_2.get_cell_item
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = L1_2
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
    L2_2 = L2_2 + 1
  end
  return L1_2
end

L5_1.dump = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = L1_1.settings
  L5_2 = L5_2.day_reset
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = A0_2.config
  L5_2 = L5_2.last_reset_at
  if L3_2 > L5_2 then
    L4_2 = 0
  else
    L5_2 = A0_2.config
    L4_2 = L5_2.reset_times
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_vip_level_settings
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.max_shop_refreshes
  if L4_2 < L6_2 then
    L6_2 = true
    return L6_2
  end
  L6_2 = ipairs
  L7_2 = L1_1.vip_levels
  L7_2 = L7_2.by_level_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.level
    if L11_2 ~= 0 then
      L11_2 = L10_2.max_shop_refreshes
      if L4_2 < L11_2 then
        L11_2 = false
        L12_2 = L10_2.level
        return L11_2, L12_2
      end
    end
  end
  L6_2 = false
  return L6_2
end

L5_1.paid_reset_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_begin_of_local_day
  L5_2 = L1_1.settings
  L5_2 = L5_2.day_reset
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = nil
  L5_2 = A0_2.config
  L5_2 = L5_2.last_reset_at
  if L3_2 > L5_2 then
    L4_2 = 1
  else
    L5_2 = A0_2.config
    L5_2 = L5_2.reset_times
    L4_2 = L5_2 + 1
  end
  L5_2 = L1_1.markets
  L5_2 = L5_2.by_name
  L6_2 = A0_2.category
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.refreshes
  L6_2 = L6_2[1]
  L6_2 = L6_2.price
  L7_2 = ipairs
  L8_2 = L5_2.refreshes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.num_from
    if L4_2 < L12_2 then
      L12_2 = L6_2
      L13_2 = L5_2.refresh_coins
      return L12_2, L13_2
    end
    L6_2 = L11_2.price
  end
  L7_2 = L6_2
  L8_2 = L5_2.refresh_coins
  return L7_2, L8_2
end

L5_1.get_paid_reset_price = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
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
    L5_2 = 0
  else
    L6_2 = A0_2.config
    L5_2 = L6_2.reset_times
  end
  if A2_2 then
    L5_2 = L5_2 + 1
  end
  L6_2 = A0_2.config
  L6_2.reset_times = L5_2
end

L5_1.set_paid_reset = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = 1
  L3_2 = 2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = "merchant_"
    L7_2 = L5_2
    L6_2 = L6_2 .. L7_2
    L6_2 = A1_2[L6_2]
    L7_2 = L2_1.special_shops
    L7_2 = L7_2._tostring
    L7_2 = L7_2[L6_2]
    L8_2 = log
    L8_2 = L8_2.debug
    L9_2 = "category_name"
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = L7_2 or L8_2
    if L7_2 then
      L8_2 = A0_2.ds
      L9_2 = "shop_"
      L10_2 = L7_2
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
    end
    if L8_2 then
      L10_2 = L8_2
      L9_2 = L8_2.check_roll
      L11_2 = A0_2
      L9_2, L10_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L11_2 = L1_1.markets
        L11_2 = L11_2.by_name
        L12_2 = L8_2.category
        L11_2 = L11_2[L12_2]
        L12_2 = L11_2.drop_list
        L13_2 = assert
        L14_2 = L12_2 or L14_2
        if L12_2 then
          L14_2 = next
          L15_2 = L12_2
          L14_2 = L14_2(L15_2)
        end
        L15_2 = "empty list configured"
        L13_2(L14_2, L15_2)
        L13_2 = L8_2.root
        L13_2 = L13_2.user
        L13_2 = L13_2.drop_lists
        L13_2 = L13_2[L7_2]
        if not L13_2 then
          L13_2 = 0
        end
        L13_2 = L13_2 + 1
        L14_2 = #L12_2
        if L13_2 > L14_2 then
          L13_2 = 1
        end
        L14_2 = L8_2.root
        L14_2 = L14_2.user
        L14_2 = L14_2.drop_lists
        L14_2[L7_2] = L13_2
        L14_2 = assert
        L15_2 = L12_2[L13_2]
        L14_2 = L14_2(L15_2)
        L15_2 = L14_2.value
        if L15_2 then
          L16_2 = L8_2
          L15_2 = L8_2.roll
          L17_2 = A0_2
          L18_2 = L10_2
          L15_2(L16_2, L17_2, L18_2)
        end
      end
    end
  end
end

L5_1.check_special_shop_available = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = "shop_"
  L3_2 = A0_2.category
  L2_2 = L2_2 .. L3_2
  L3_2 = L1_1.markets
  L3_2 = L3_2.by_name
  L4_2 = A0_2.category
  L3_2 = L3_2[L4_2]
  L5_2 = A0_2
  L4_2 = A0_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A1_2.exec_time
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.is_summoned
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = false
    return L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.need_refresh
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2.config
  L5_2 = L5_2.appear_count
  L7_2 = A1_2
  L6_2 = A1_2.get_begin_of_local_day
  L8_2 = L1_1.settings
  L8_2 = L8_2.day_reset
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2.config
  L7_2 = L7_2.last_appear_at
  if L6_2 > L7_2 then
    L5_2 = 0
  end
  L7_2 = L3_2.max_appear_count
  if L5_2 >= L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = true
  L8_2 = L5_2
  return L7_2, L8_2
end

L5_1._special_shop_available_for_roll = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = "shop_"
  L4_2 = A0_2.category
  L3_2 = L3_2 .. L4_2
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "_roll_special_shop"
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.exec_time
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.server_time
    L4_2 = L4_2(L5_2)
  end
  A2_2 = A2_2 + 1
  L5_2 = A1_2.data_storage
  L6_2 = L5_2
  L5_2 = L5_2.set
  L7_2 = L3_2
  L8_2 = "config"
  L9_2 = "appear_count"
  L10_2 = A2_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = A1_2.data_storage
  L6_2 = L5_2
  L5_2 = L5_2.set
  L7_2 = L3_2
  L8_2 = "config"
  L9_2 = "last_appear_at"
  L10_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.emmit_event
  L7_2 = {}
  L7_2.name = "open_special_shop"
  L8_2 = A0_2.category
  L7_2.shop_category = L8_2
  L5_2(L6_2, L7_2)
end

L5_1._roll_special_shop = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.markets
  L2_2 = L2_2.by_name
  L3_2 = A0_2.category
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = error
    L4_2 = "unknown shop def: "
    L5_2 = tostring
    L6_2 = L5_1.category
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
  L3_2 = A0_2.config
  L3_2 = L3_2.summon_permanently
  L3_2 = L3_2 ~= 0
  return L3_2
end

L5_1._is_special_summoned = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.markets
  L2_2 = L2_2.by_name
  L3_2 = A0_2.category
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = error
    L4_2 = "unknown shop def: "
    L5_2 = tostring
    L6_2 = A0_2.category
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
  L3_2 = A0_2.config
  L3_2 = L3_2.last_appear_at
  L4_2 = L2_2.open_time
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 - A1_2
  return L3_2
end

L5_1._lost_time = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_context
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.vip_level
  L3_2 = L1_1.vip_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  L4_2 = "summon_"
  L5_2 = A0_2.category
  L4_2 = L4_2 .. L5_2
  L4_2 = L3_2[L4_2]
  if not L4_2 then
    L4_2 = false
  end
  return L4_2
end

L5_1._can_summon_special_shop = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = "shop_"
  L3_2 = A0_2.category
  L2_2 = L2_2 .. L3_2
  L3_2 = L1_1.markets
  L3_2 = L3_2.by_name
  L4_2 = A0_2.category
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.get_context
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_currency
  L7_2 = L3_2.summon_currency
  L8_2 = L3_2.summon_price
  L9_2 = A1_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L4_2.data_storage
  L6_2 = L5_2
  L5_2 = L5_2.set
  L7_2 = L2_2
  L8_2 = "config"
  L9_2 = "summon_permanently"
  L10_2 = 1
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L5_1._summon_permanently_special_shop = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.data_storage
  L2_2 = L1_2
  L1_2 = L1_2.get_key
  L3_2 = nil
  L4_2 = nil
  L5_2 = -1
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = L0_1.filter
  L3_2 = L1_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = string
    L1_3 = L1_3.match
    L2_3 = A0_3
    L3_3 = "^shop"
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L1_3 = L5_1.get_shop
      L2_3 = A0_2
      L3_3 = A0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L1_3 = true
        return L1_3
      end
    end
    L1_3 = false
    return L1_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = #L1_2
  L2_2 = L2_2 + 1
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = L2_2
    L0_3 = L0_3 - 1
    L2_2 = L0_3
    L0_3 = L2_2
    L0_3 = L1_2[L0_3]
    return L0_3
  end
  
  return L3_2
end

L5_1.foreach_shop = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L5_1.have_titans_soul_stone = L6_1
return L5_1
