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
L7_1.category = "bastion"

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
  L1_2 = L1_2.bastion
  L2_2 = L1_2
  L1_2 = L1_2.is_unlocked
  return L1_2(L2_2)
end

L7_1.is_unlocked = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2.config
    L2_2 = L2_2.season_id
    L3_2 = L1_1
    L4_2 = L3_2
    L3_2 = L3_2.get_bastion_season
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L2_2 == L3_2
  end
  return L2_2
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
  L1_2 = L1_1.bastion_shop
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.bastion_settings
  L2_2 = L2_2.shop_reset_time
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
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2 + L9_2
    if A1_2 < L10_2 then
      return L10_2
    end
  end
  L5_2 = L4_2 + 86400
  L6_2 = L2_2[1]
  L5_2 = L5_2 + L6_2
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
        L17_2 = L17_2.soul_stone
        if L16_2 ~= L17_2 then
          L16_2 = L15_2.category
          L17_2 = L2_1.item_category_types
          L17_2 = L17_2.pet_soul_stone
          if L16_2 ~= L17_2 then
            goto lbl_54
          end
        end
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L13_2
        L18_2 = L14_2
        L16_2(L17_2, L18_2)
      end
      ::lbl_54::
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
  L14_2 = L6_1.get_heroes_for_generation
  L15_2 = A1_2
  L16_2 = A1_2.exec_time
  L17_2 = false
  L18_2 = true
  L19_2 = -1
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
  L15_2 = table
  L15_2 = L15_2.sort
  L16_2 = L14_2
  L15_2(L16_2)
  L15_2 = {}
  L16_2 = ipairs
  L17_2 = L14_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = L1_1.units
    L21_2 = L21_2.by_id
    L21_2 = L21_2[L20_2]
    L22_2 = table
    L22_2 = L22_2.insert
    L23_2 = L15_2
    L24_2 = L21_2
    L22_2(L23_2, L24_2)
  end
  L16_2 = {}
  L17_2 = A1_2.rand
  L16_2.rand = L17_2
  L16_2.max_level = L11_2
  L16_2.max_unit_level = L13_2
  L16_2.last_stones = L4_2
  L17_2 = A1_2.exec_time
  L16_2.at = L17_2
  L16_2.variants = L15_2
  L17_2 = L5_1
  L18_2 = L16_2
  L17_2 = L17_2(L18_2)
  L18_2 = ipairs
  L19_2 = L9_2
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  for L21_2, L22_2 in L18_2, L19_2, L20_2 do
    L24_2 = L17_2
    L23_2 = L17_2.generate
    L25_2 = L3_2
    L26_2 = L22_2.variant_def
    L23_2(L24_2, L25_2, L26_2)
    L23_2 = #L3_2
    L23_2 = L3_2[L23_2]
    L24_2 = L23_2.type
    L25_2 = L2_1.reward_type
    L25_2 = L25_2.hero
    if L24_2 ~= L25_2 then
      L24_2 = L2_1.reward_type
      L24_2 = L24_2.pet
      if not L24_2 then
        goto lbl_228
      end
    end
    L24_2 = L1_1.items
    L24_2 = L24_2.by_id
    L25_2 = L23_2.id
    L24_2 = L24_2[L25_2]
    if L24_2 then
      L25_2 = L2_1.reward_type
      L25_2 = L25_2.item
      L23_2.type = L25_2
    end
    ::lbl_228::
    L24_2 = L22_2.slot_type
    L23_2.slot_type = L24_2
    L24_2 = L22_2.variant_id
    L23_2.variant_id = L24_2
    L24_2 = L22_2.slot_id
    L23_2.slot_id = L24_2
    L24_2 = L22_2.slot_def
    L24_2 = L24_2.is_donate
    if L24_2 then
      L24_2 = 1
      if L24_2 then
        goto lbl_242
      end
    end
    L24_2 = 0
    ::lbl_242::
    L23_2.is_donate = L24_2
    L24_2 = L22_2.variant_def
    L24_2 = L24_2.price
    L23_2.buy_price = L24_2
    L24_2 = L23_2.amount
    L23_2.count = L24_2
    L23_2.amount = nil
    L24_2 = L22_2.variant_group
    L23_2.group = L24_2
  end
  L19_2 = A0_2
  L18_2 = A0_2.update_seed
  L20_2 = L7_2.seed
  L18_2(L19_2, L20_2)
  return L3_2
end

L7_1.generate_items_param = L8_1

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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L5_2 = L1_1.bastion_settings
  L5_2 = L5_2.shop_reset_price
  L6_2 = L5_2[L4_2]
  if not L6_2 then
    L7_2 = #L5_2
    L6_2 = L5_2[L7_2]
  end
  L7_2 = L6_2
  L8_2 = L2_1.currency
  L8_2 = L8_2.bastion_soul
  return L7_2, L8_2
end

L7_1.get_paid_reset_price = L8_1

function L8_1(A0_2, A1_2, A2_2)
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

L7_1.set_paid_reset = L8_1

function L8_1(A0_2, A1_2)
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

L7_1.paid_reset_available = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.clear
  L2_2(L3_2)
  L2_2 = A0_2.config
  L2_2.season_id = A1_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.resources
  L2_2.bastion_soul = 0
end

L7_1.on_event_start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_summoned
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.root
    L2_2 = L2_2.user
    L2_2 = L2_2.resources
    L2_2 = L2_2.bastion_soul
    return L2_2
  end
  L2_2 = 0
  return L2_2
end

L7_1.get_coins = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.get_coins
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if A1_2 > L4_2 then
    L5_2 = false
    L6_2 = "need more coins"
    return L5_2, L6_2
  end
  L5_2 = A0_2.root
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_bastion_soul
  L7_2 = A1_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  L6_2 = nil
  return L5_2, L6_2
end

L7_1.spend_currency = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L2_1.currency
  L1_2 = L1_2.bastion_soul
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
  L5_2 = L1_1.bastion_seasons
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
return L7_1
