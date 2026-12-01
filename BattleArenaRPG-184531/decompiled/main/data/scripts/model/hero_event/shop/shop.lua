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
L7_1.category = "hero_event"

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
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.get_command_exec_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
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
  L1_2 = L1_1.hero_event_shop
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
  L2_2 = L1_1.hero_event_settings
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
        L17_2 = L17_2.soul_stone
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2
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
  L5_2 = L7_1.foreach_shop
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L7_1.get_shop
    L10_2 = A1_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.get_current_stones
      L12_2 = A1_2.exec_time
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = ipairs
      L12_2 = L10_2
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L4_2[L15_2] = true
      end
    end
  end
  L5_2 = {}
  L6_2 = {}
  L7_2 = pairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L1_1.items
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L10_2]
    if L12_2 then
      L13_2 = L12_2.category
      L14_2 = L2_1.item_category_types
      L14_2 = L14_2.soul_stone
      if L13_2 == L14_2 then
        L5_2[L10_2] = true
    end
    elseif L12_2 then
      L13_2 = L12_2.category
      L14_2 = L2_1.item_category_types
      L14_2 = L14_2.titan_soul_stone
      if L13_2 == L14_2 then
        L6_2[L10_2] = true
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_def
  L7_2 = L7_2(L8_2)
  L8_2 = nil
  L9_2 = nil
  L10_2 = nil
  L11_2 = nil
  L12_2 = ipairs
  L13_2 = L7_2.by_slot_id_sorted
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L16_2.slot_def
    L17_2 = L17_2.variants
    L17_2 = L17_2.by_id
    L17_2 = L17_2[1]
    L17_2 = L17_2.drop_type
    L18_2 = L2_1.drop_type
    L18_2 = L18_2.soul_stone
    if L17_2 == L18_2 then
      L8_2 = true
    else
      L18_2 = L2_1.drop_type
      L18_2 = L18_2.legend_soul_stone
      if L17_2 == L18_2 then
        L9_2 = true
      else
        L18_2 = L2_1.drop_type
        L18_2 = L18_2.titan_soul_stone
        if L17_2 == L18_2 then
          L10_2 = true
        else
          L18_2 = L2_1.drop_type
          L18_2 = L18_2.legend_titan_soul_stone
          if L17_2 == L18_2 then
            L11_2 = true
          end
        end
      end
    end
  end
  L13_2 = A0_2
  L12_2 = A0_2.get_seed
  L14_2 = A1_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L4_1
  L14_2 = L12_2
  L13_2 = L13_2(L14_2)
  L14_2 = {}
  L15_2 = {}
  L16_2 = {}
  L17_2 = ipairs
  L18_2 = L7_2.by_slot_id_sorted
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  for L20_2, L21_2 in L17_2, L18_2, L19_2 do
    L22_2 = L21_2.slot_type
    L23_2 = L14_2[L22_2]
    if not L23_2 then
      L23_2 = A2_2[L22_2]
      if not L23_2 then
        L23_2 = {}
      end
      L14_2[L22_2] = L23_2
    end
    L23_2 = L16_2[L22_2]
    if not L23_2 then
      L23_2 = {}
      L16_2[L22_2] = L23_2
    end
    L23_2 = L14_2[L22_2]
    L24_2 = L16_2[L22_2]
    L25_2 = {}
    L26_2 = {}
    L27_2 = nil
    L28_2 = L21_2.slot_def
    if L28_2 then
      L28_2 = ipairs
      L29_2 = L21_2.slot_def
      L29_2 = L29_2.variants
      L29_2 = L29_2.by_id_sorted
      L28_2, L29_2, L30_2 = L28_2(L29_2)
      for L31_2, L32_2 in L28_2, L29_2, L30_2 do
        L33_2 = L32_2.group
        L34_2 = L23_2[L33_2]
        if not L34_2 then
          L34_2 = table
          L34_2 = L34_2.insert
          L35_2 = L25_2
          L36_2 = L32_2
          L34_2(L35_2, L36_2)
        end
        L34_2 = L24_2[L33_2]
        if not L34_2 then
          L34_2 = table
          L34_2 = L34_2.insert
          L35_2 = L26_2
          L36_2 = L32_2
          L34_2(L35_2, L36_2)
        end
      end
      L28_2 = L25_2[1]
      if not L28_2 then
        L23_2 = L24_2
        L14_2[L22_2] = L23_2
        L28_2 = L26_2[1]
        if L28_2 then
          L25_2 = L26_2
        else
          L28_2 = L21_2.slot_def
          L28_2 = L28_2.variants
          L25_2 = L28_2.by_id_sorted
          L28_2 = {}
          L24_2 = L28_2
          L16_2[L22_2] = L24_2
        end
      end
      L29_2 = L13_2
      L28_2 = L13_2.random
      L30_2 = 1
      L31_2 = #L25_2
      L28_2 = L28_2(L29_2, L30_2, L31_2)
      L27_2 = L25_2[L28_2]
    end
    L28_2 = table
    L28_2 = L28_2.insert
    L29_2 = L15_2
    L30_2 = {}
    L31_2 = L21_2.slot_id
    L30_2.slot_id = L31_2
    L30_2.slot_type = L22_2
    L31_2 = L27_2.id
    L30_2.variant_id = L31_2
    L31_2 = L21_2.slot_def
    L30_2.slot_def = L31_2
    L30_2.variant_def = L27_2
    L31_2 = L27_2.group
    L30_2.variant_group = L31_2
    L31_2 = L27_2.available
    L30_2.variant_available = L31_2
    L28_2(L29_2, L30_2)
    L28_2 = L27_2.group
    L23_2[L28_2] = true
    L28_2 = L27_2.group
    L24_2[L28_2] = true
  end
  L17_2 = L2_1.drop_level_plus
  L18_2 = A1_2.ds
  L18_2 = L18_2.user
  L18_2 = L18_2.team
  L18_2 = L18_2.level
  L18_2 = L18_2 + L17_2
  L19_2 = A1_2.ds
  L19_2 = L19_2.user
  L19_2 = L19_2.pvp_arena
  L20_2 = L19_2
  L19_2 = L19_2.get_current_league_level
  L21_2 = A1_2.exec_time
  L19_2, L20_2 = L19_2(L20_2, L21_2)
  L21_2 = {}
  L22_2 = {}
  if L8_2 or L9_2 then
    L23_2 = L6_1.get_hero_variants
    L24_2 = A1_2
    L25_2 = A1_2.exec_time
    L26_2 = false
    L27_2 = false
    L28_2 = false
    L29_2 = 2
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    L21_2 = L23_2
  end
  if L10_2 or L11_2 then
    L23_2 = L6_1.get_titans_for_generation
    L24_2 = A1_2
    L25_2 = A1_2.exec_time
    L26_2 = false
    L27_2 = true
    L28_2 = 0
    L29_2 = true
    L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
    L22_2 = L23_2
  end
  L23_2 = {}
  L24_2 = {}
  L25_2 = table
  L25_2 = L25_2.sort
  L26_2 = L22_2
  L25_2(L26_2)
  L25_2 = ipairs
  L26_2 = L21_2
  L25_2, L26_2, L27_2 = L25_2(L26_2)
  for L28_2, L29_2 in L25_2, L26_2, L27_2 do
    L30_2 = L1_1.units
    L30_2 = L30_2.by_id
    L30_2 = L30_2[L29_2]
    L31_2 = table
    L31_2 = L31_2.insert
    L32_2 = L23_2
    L33_2 = L30_2
    L31_2(L32_2, L33_2)
  end
  L25_2 = ipairs
  L26_2 = L22_2
  L25_2, L26_2, L27_2 = L25_2(L26_2)
  for L28_2, L29_2 in L25_2, L26_2, L27_2 do
    L30_2 = L1_1.units
    L30_2 = L30_2.by_id
    L30_2 = L30_2[L29_2]
    L31_2 = table
    L31_2 = L31_2.insert
    L32_2 = L24_2
    L33_2 = L30_2
    L31_2(L32_2, L33_2)
  end
  L25_2 = {}
  L26_2 = A1_2.rand
  L25_2.rand = L26_2
  L25_2.max_level = L18_2
  L25_2.last_stones = L5_2
  L25_2.max_unit_level = L20_2
  L26_2 = L23_2[1]
  L26_2 = L23_2 or L26_2
  if not L26_2 or not L23_2 then
    L26_2 = nil
  end
  L25_2.variants = L26_2
  L26_2 = A1_2.exec_time
  L25_2.at = L26_2
  L26_2 = {}
  L27_2 = A1_2.rand
  L26_2.rand = L27_2
  L26_2.max_level = L18_2
  L26_2.last_stones = L6_2
  L26_2.max_unit_level = L20_2
  L27_2 = L24_2[1]
  L27_2 = L24_2 or L27_2
  if not L27_2 or not L24_2 then
    L27_2 = nil
  end
  L26_2.variants = L27_2
  L27_2 = A1_2.exec_time
  L26_2.at = L27_2
  L27_2 = L5_1
  L28_2 = L25_2
  L27_2 = L27_2(L28_2)
  L28_2 = A1_2.ds
  L27_2._ds = L28_2
  L28_2 = L5_1
  L29_2 = L26_2
  L28_2 = L28_2(L29_2)
  L29_2 = A1_2.ds
  L28_2._ds = L29_2
  L29_2 = ipairs
  L30_2 = L15_2
  L29_2, L30_2, L31_2 = L29_2(L30_2)
  for L32_2, L33_2 in L29_2, L30_2, L31_2 do
    L34_2 = "ressourse"
    L35_2 = L33_2.slot_def
    L35_2 = L35_2.variants
    L35_2 = L35_2.by_id
    L35_2 = L35_2[1]
    L35_2 = L35_2.drop_type
    L36_2 = L2_1.drop_type
    L36_2 = L36_2.titan_soul_stone
    if L35_2 ~= L36_2 then
      L36_2 = L2_1.drop_type
      L36_2 = L36_2.titan_soul_stone
      if L35_2 ~= L36_2 then
        goto lbl_350
      end
    end
    L37_2 = L28_2
    L36_2 = L28_2.generate
    L38_2 = L3_2
    L39_2 = L33_2.variant_def
    L36_2(L37_2, L38_2, L39_2)
    goto lbl_354
    ::lbl_350::
    L37_2 = L27_2
    L36_2 = L27_2.generate
    L38_2 = L3_2
    L39_2 = L33_2.variant_def
    L36_2(L37_2, L38_2, L39_2)
    ::lbl_354::
    L36_2 = #L3_2
    L36_2 = L3_2[L36_2]
    L37_2 = L36_2.type
    L38_2 = L2_1.reward_type
    L38_2 = L38_2.item
    if L37_2 ~= L38_2 then
      L37_2 = L36_2.type
      L38_2 = L2_1.reward_type
      L38_2 = L38_2.hero
      if L37_2 ~= L38_2 then
        L37_2 = L36_2.type
        L38_2 = L2_1.reward_type
        L38_2 = L38_2.titan
        if L37_2 ~= L38_2 then
          goto lbl_375
        end
      end
    end
    L34_2 = "item"
    L37_2 = L2_1.reward_type
    L37_2 = L37_2.item
    L36_2.type = L37_2
    ::lbl_375::
    L37_2 = L33_2.slot_type
    L36_2.slot_type = L37_2
    L37_2 = L33_2.variant_id
    L36_2.variant_id = L37_2
    L37_2 = L33_2.slot_id
    L36_2.slot_id = L37_2
    L37_2 = L33_2.slot_def
    L37_2 = L37_2.donate_id
    L36_2.donate_id = L37_2
    L37_2 = L33_2.variant_def
    L37_2 = L37_2.price
    L36_2.buy_price = L37_2
    L37_2 = L36_2.amount
    L36_2.count = L37_2
    L36_2.amount = nil
    L37_2 = L33_2.variant_group
    L36_2.group = L37_2
    L37_2 = L33_2.variant_available
    L36_2.available = L37_2
    L36_2.class_type = L34_2
  end
  L30_2 = A0_2
  L29_2 = A0_2.update_seed
  L31_2 = L13_2.seed
  L29_2(L30_2, L31_2)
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.hero_event_settings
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
  L6_2 = L1_1.hero_event_settings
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
  L4_2 = L1_1.hero_event_settings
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
  L3_2 = L1_1.hero_event_settings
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
  L1_2 = L1_2.he_coins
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
  L4_2 = L4_2.spend_he_coins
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
  L1_2 = L1_2.he_coins
  return L1_2
end

L7_1.get_currency = L8_1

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

function L8_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L7_1.have_titans_soul_stone = L8_1
return L7_1
