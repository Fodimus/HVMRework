local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.shop_drop"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L3_1
L7_1 = L7_1(L8_1)
L7_1.category = "titans"

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  if L2_2 then
    L2_2 = A0_2[A1_2]
    L2_2 = L2_2.variant_id
    L2_2 = L2_2 ~= 0
  end
  return L2_2
end

L7_1.check_item_exist = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L1_2 = L1_2.titans_pve
  L2_2 = L1_2
  L1_2 = L1_2.is_unlocked
  return L1_2(L2_2)
end

L7_1.is_unlocked = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  return L1_2(L2_2)
end

L7_1.is_summoned = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_items
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L7_1.get_items_data = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L1_1.titans_shop
  return L1_2
end

L7_1.get_def = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_next_refresh_time
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2 >= L2_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L7_1.need_refresh = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_next_refresh_time_from
  L3_2 = A0_2.config
  L3_2 = L3_2.last_reset_at
  return L1_2(L2_2, L3_2)
end

L7_1.get_next_refresh_time = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1.titans_settings
  L2_2 = L2_2.shop_reset_time
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_begin_of_the_day
  L6_2 = L2_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2 + 86400
  return L5_2
end

L7_1.get_next_refresh_time_from = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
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
      L11_2 = L11_2.slot_type
      L12_2 = A0_2[L10_2]
      L12_2 = L12_2.group
      L13_2 = L5_2[L11_2]
      if not L13_2 then
        L13_2 = {}
        L5_2[L11_2] = L13_2
      end
      L13_2 = L5_2[L11_2]
      L13_2 = L13_2[L12_2]
      if not L13_2 then
        L13_2 = {}
      end
      L14_2 = A0_2[L10_2]
      L14_2 = L14_2.id
      L15_2 = L1_1.items
      L15_2 = L15_2.by_id
      L15_2 = L15_2[L14_2]
      if L15_2 then
        L16_2 = L15_2.category
        L17_2 = L2_1.item_category_types
        L17_2 = L17_2.titan_soul_stone
        if L16_2 == L17_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L13_2
          L18_2 = L14_2
          L16_2(L17_2, L18_2)
        end
      end
      L16_2 = L5_2[L11_2]
      L16_2[L12_2] = L13_2
      L17_2 = L3_2
      L16_2 = L3_2.remove_key
      L18_2 = A0_2.name
      L19_2 = L10_2
      L16_2(L17_2, L18_2, L19_2)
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

L7_1.reset = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.config
  L2_2 = L2_2.seed
  if L2_2 == 0 then
    L3_2 = A1_2.rand
    L4_2 = L3_2
    L3_2 = L3_2.rand32
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  return L2_2
end

L7_1.get_seed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.config
  L2_2.seed = A1_2
end

L7_1.update_seed = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = pairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = ipairs
      L16_2 = L14_2
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L4_2[L19_2] = true
      end
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_def
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_seed
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = {}
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L5_2.by_slot_id_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.slot_type
    L17_2 = L8_2[L16_2]
    if not L17_2 then
      L17_2 = A2_2[L16_2]
      if not L17_2 then
        L17_2 = {}
      end
      L8_2[L16_2] = L17_2
    end
    L17_2 = L10_2[L16_2]
    if not L17_2 then
      L17_2 = {}
      L10_2[L16_2] = L17_2
    end
    L17_2 = L8_2[L16_2]
    L18_2 = L10_2[L16_2]
    L19_2 = {}
    L20_2 = {}
    L21_2 = nil
    L22_2 = L15_2.slot_def
    if L22_2 then
      L22_2 = ipairs
      L23_2 = L15_2.slot_def
      L23_2 = L23_2.variants
      L23_2 = L23_2.by_id_sorted
      L22_2, L23_2, L24_2 = L22_2(L23_2)
      for L25_2, L26_2 in L22_2, L23_2, L24_2 do
        L27_2 = L26_2.group
        L28_2 = L17_2[L27_2]
        if not L28_2 then
          L28_2 = table
          L28_2 = L28_2.insert
          L29_2 = L19_2
          L30_2 = L26_2
          L28_2(L29_2, L30_2)
        end
        L28_2 = L18_2[L27_2]
        if not L28_2 then
          L28_2 = table
          L28_2 = L28_2.insert
          L29_2 = L20_2
          L30_2 = L26_2
          L28_2(L29_2, L30_2)
        end
      end
      L22_2 = next
      L23_2 = L19_2
      L22_2 = L22_2(L23_2)
      if not L22_2 then
        L17_2 = L18_2
        L8_2[L16_2] = L17_2
        L22_2 = L20_2[1]
        if L22_2 then
          L19_2 = L20_2
        else
          L22_2 = L15_2.slot_def
          L22_2 = L22_2.variants
          L19_2 = L22_2.by_id_sorted
          L22_2 = {}
          L18_2 = L22_2
          L10_2[L16_2] = L18_2
        end
      end
      L23_2 = L7_2
      L22_2 = L7_2.random
      L24_2 = 1
      L25_2 = #L19_2
      L22_2 = L22_2(L23_2, L24_2, L25_2)
      L21_2 = L19_2[L22_2]
    end
    L22_2 = table
    L22_2 = L22_2.insert
    L23_2 = L9_2
    L24_2 = {}
    L25_2 = L15_2.slot_id
    L24_2.slot_id = L25_2
    L24_2.slot_type = L16_2
    L25_2 = L21_2.id
    L24_2.variant_id = L25_2
    L25_2 = L15_2.slot_def
    L24_2.slot_def = L25_2
    L24_2.variant_def = L21_2
    L25_2 = L21_2.group
    L24_2.variant_group = L25_2
    L25_2 = L21_2.available
    L24_2.variant_available = L25_2
    L22_2(L23_2, L24_2)
    L22_2 = L21_2.group
    L17_2[L22_2] = true
    L22_2 = L21_2.group
    L18_2[L22_2] = true
  end
  L11_2 = L7_1.foreach_shop
  L12_2 = A1_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2 in L11_2, L12_2, L13_2 do
    L15_2 = L7_1.get_shop
    L16_2 = A1_2
    L17_2 = L14_2
    L15_2 = L15_2(L16_2, L17_2)
    if L15_2 then
      L17_2 = L15_2
      L16_2 = L15_2.have_titans_soul_stone
      L16_2 = L16_2(L17_2)
      if L16_2 then
        L17_2 = L15_2
        L16_2 = L15_2.get_current_stones
        L18_2 = A1_2.exec_time
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = ipairs
        L18_2 = L16_2
        L17_2, L18_2, L19_2 = L17_2(L18_2)
        for L20_2, L21_2 in L17_2, L18_2, L19_2 do
          L4_2[L21_2] = true
        end
      end
    end
  end
  L11_2 = 200
  L12_2 = A1_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.team
  L12_2 = L12_2.level
  L12_2 = L12_2 + L11_2
  L13_2 = A1_2.ds
  L13_2 = L13_2.user
  L13_2 = L13_2.pvp_arena
  L14_2 = L13_2
  L13_2 = L13_2.get_current_league_level
  L15_2 = A1_2.exec_time
  L13_2, L14_2 = L13_2(L14_2, L15_2)
  L15_2 = L6_1.get_titans_for_generation
  L16_2 = A1_2
  L17_2 = A1_2.exec_time
  L18_2 = false
  L19_2 = true
  L20_2 = 0
  L21_2 = true
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L16_2 = table
  L16_2 = L16_2.sort
  L17_2 = L15_2
  L16_2(L17_2)
  L16_2 = {}
  L17_2 = ipairs
  L18_2 = L15_2
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L1_1.units
    L22_2 = L22_2.by_id
    L22_2 = L22_2[L21_2]
    L23_2 = table
    L23_2 = L23_2.insert
    L24_2 = L16_2
    L25_2 = L22_2
    L23_2(L24_2, L25_2)
  end
  L17_2 = {}
  L18_2 = A1_2.rand
  L17_2.rand = L18_2
  L17_2.max_level = L12_2
  L17_2.max_unit_level = L14_2
  L17_2.last_stones = L4_2
  L18_2 = A1_2.exec_time
  L17_2.at = L18_2
  L17_2.variants = L16_2
  L18_2 = L5_1
  L19_2 = L17_2
  L18_2 = L18_2(L19_2)
  L19_2 = A1_2.ds
  L18_2._ds = L19_2
  L19_2 = ipairs
  L20_2 = L9_2
  L19_2, L20_2, L21_2 = L19_2(L20_2)
  for L22_2, L23_2 in L19_2, L20_2, L21_2 do
    L24_2 = "ressourse"
    L26_2 = L18_2
    L25_2 = L18_2.generate
    L27_2 = L3_2
    L28_2 = L23_2.variant_def
    L25_2(L26_2, L27_2, L28_2)
    L25_2 = #L3_2
    L25_2 = L3_2[L25_2]
    L26_2 = L25_2.type
    L27_2 = L2_1.reward_type
    L27_2 = L27_2.titan
    if L26_2 == L27_2 then
      L26_2 = L1_1.items
      L26_2 = L26_2.by_id
      L27_2 = L25_2.id
      L26_2 = L26_2[L27_2]
      if L26_2 then
        L27_2 = L2_1.reward_type
        L27_2 = L27_2.item
        L25_2.type = L27_2
      end
    else
      L26_2 = L25_2.type
      L27_2 = L2_1.reward_type
      L27_2 = L27_2.titan_item
      if L26_2 == L27_2 then
        L24_2 = "titan_item"
      end
    end
    L26_2 = L25_2.type
    L27_2 = L2_1.reward_type
    L27_2 = L27_2.item
    if L26_2 == L27_2 then
      L24_2 = "item"
    end
    L26_2 = L23_2.slot_type
    L25_2.slot_type = L26_2
    L26_2 = L23_2.variant_id
    L25_2.variant_id = L26_2
    L26_2 = L23_2.slot_id
    L25_2.slot_id = L26_2
    L26_2 = L23_2.slot_def
    L26_2 = L26_2.donate_id
    L25_2.donate_id = L26_2
    L26_2 = L23_2.variant_def
    L26_2 = L26_2.price
    L25_2.buy_price = L26_2
    L26_2 = L25_2.amount
    L25_2.count = L26_2
    L25_2.amount = nil
    L26_2 = L23_2.variant_group
    L25_2.group = L26_2
    L26_2 = L23_2.variant_available
    L25_2.available = L26_2
    L25_2.class_type = L24_2
  end
  L20_2 = A0_2
  L19_2 = A0_2.update_seed
  L21_2 = L7_2.seed
  L19_2(L20_2, L21_2)
  return L3_2
end

L7_1.generate_items_param = L8_1

function L8_1(A0_2, A1_2)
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
        if L12_2 ~= L13_2 then
          L12_2 = L11_2.category
          L13_2 = L2_1.item_category_types
          L13_2 = L13_2.titan_soul_stone
          if L12_2 ~= L13_2 then
            goto lbl_51
          end
        end
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L2_2
        L14_2 = L10_2
        L12_2(L13_2, L14_2)
      end
    end
    ::lbl_51::
  end
  return L2_2
end

L7_1.get_current_stones = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L5_2 = A0_2
  L4_2 = A0_2.generate_items_param
  L6_2 = A1_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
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
  end
end

L7_1.generate_items = L8_1

function L8_1(A0_2)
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

L7_1.dump = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.titans_settings
  L3_2 = L3_2.shop_reset_time
  L5_2 = L2_2
  L4_2 = L2_2.get_begin_of_the_day
  L6_2 = L3_2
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
  L6_2 = L1_1.titans_settings
  L6_2 = L6_2.shop_reset_price
  L7_2 = L6_2[L5_2]
  if not L7_2 then
    L8_2 = #L6_2
    L7_2 = L6_2[L8_2]
  end
  L8_2 = L7_2
  L9_2 = L2_1.currency
  L9_2 = L9_2.gems
  return L8_2, L9_2
end

L7_1.get_paid_reset_price = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.titans_settings
  L4_2 = L4_2.shop_reset_time
  L6_2 = L3_2
  L5_2 = L3_2.get_begin_of_the_day
  L7_2 = L4_2
  L8_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = nil
  L7_2 = A0_2.config
  L7_2 = L7_2.last_reset_at
  if L5_2 > L7_2 then
    L6_2 = 0
  else
    L7_2 = A0_2.config
    L6_2 = L7_2.reset_times
  end
  if A2_2 then
    L6_2 = L6_2 + 1
  end
  L7_2 = A0_2.config
  L7_2.reset_times = L6_2
end

L7_1.set_paid_reset = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.titans_settings
  L3_2 = L3_2.shop_reset_time
  L5_2 = L2_2
  L4_2 = L2_2.get_begin_of_the_day
  L6_2 = L3_2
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
  L6_2 = A0_2.root
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_vip_level_settings
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.max_shop_refreshes
  if L5_2 < L7_2 then
    L7_2 = true
    return L7_2
  end
  L7_2 = ipairs
  L8_2 = L1_1.vip_levels
  L8_2 = L8_2.by_level_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.level
    if L12_2 ~= 0 then
      L12_2 = L11_2.max_shop_refreshes
      if L5_2 < L12_2 then
        L12_2 = false
        L13_2 = L11_2.level
        return L12_2, L13_2
      end
    end
  end
  L7_2 = false
  return L7_2
end

L7_1.paid_reset_available = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  L1_2 = L1_2.user
  L1_2 = L1_2.resources
  L1_2 = L1_2.titans_coins
  return L1_2
end

L7_1.get_coins = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_coins
  L3_2 = L3_2(L4_2)
  if A1_2 > L3_2 then
    L4_2 = false
    L5_2 = "need more coins"
    return L4_2, L5_2
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.spend_titans_coins
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = true
  L5_2 = nil
  return L4_2, L5_2
end

L7_1.spend_currency = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L2_1.currency
  L1_2 = L1_2.titans_coins
  return L1_2
end

L7_1.get_currency = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.is_summoned
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = 0
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.need_refresh
  L4_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = 0
    return L4_2
  end
  L4_2 = A0_2.config
  L4_2 = L4_2.season_id
  L5_2 = L1_1.titans_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L5_2.to
  L7_2 = L7_2 - A1_2
  L8_2 = L3_2 - A1_2
  return L6_2(L7_2, L8_2)
end

L7_1.lost_time = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L7_1.have_titans_soul_stone = L8_1
return L7_1
