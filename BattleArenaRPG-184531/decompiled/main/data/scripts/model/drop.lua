local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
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
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.rune_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.titan_utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.rand
  A0_2._rand = L2_2
  L2_2 = A1_2.at
  if not L2_2 then
    L2_2 = 0
  end
  A0_2._generate_at = L2_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = "generate_"
  L4_2 = L2_1.drop_type
  L4_2 = L4_2._tostring
  L5_2 = A2_2.drop_type
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = A2_2.drop_type
    if not L4_2 then
      L4_2 = "nil"
    end
  end
  L3_2 = L3_2 .. L4_2
  L4_2 = assert
  L5_2 = A0_2[L3_2]
  L6_2 = "unknown drop "
  L7_2 = L3_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  return L4_2(L5_2, L6_2, L7_2)
end

L6_1.generate = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.filter
  if L3_2 then
    L3_2 = A2_2.filter
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = A1_2.no_drop
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L3_1.is_time_unlocked
  L4_2 = A1_2.id
  L5_2 = A0_2._generate_at
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L3_1.is_drop_unlocked
  L4_2 = A1_2.id
  L5_2 = A0_2._generate_at
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L3_1.is_unic
  L4_2 = A1_2.id
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "[drop]"
    L5_2 = "try drop unic unit"
    L3_2(L4_2, L5_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L6_1.filter_hero = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.filter_patched
  if not L3_2 then
    L3_2 = A2_2.filter
    if not L3_2 then
      L3_2 = L1_1
      L4_2 = L3_2
      L3_2 = L3_2.get_drop_filter
      L5_2 = A2_2
      L3_2 = L3_2(L4_2, L5_2)
    end
  end
  if L3_2 then
    L4_2 = L3_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = true
  return L4_2
end

L6_1.filter_item = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = A2_2.quality
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = ipairs
  L6_2 = L1_1.relics
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.no_drop
    if not L10_2 then
      if L4_2 ~= 0 then
        L10_2 = L9_2.quality
        if L10_2 ~= L4_2 then
          goto lbl_30
        end
      end
      L11_2 = A0_2
      L10_2 = A0_2.filter_item
      L12_2 = L9_2
      L13_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L3_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
    ::lbl_30::
  end
  return L3_2
end

L6_1.get_relics_list = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.get_items_by_category
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = error
    L7_2 = "not found any items with category "
    L8_2 = tostring
    L9_2 = L2_1.item_category_types
    L9_2 = L9_2[A1_2]
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.filter_item
    L13_2 = L10_2
    L14_2 = A3_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    if L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L4_2
end

L6_1.get_category_items_list = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L6_1.filters
    L2_3 = L2_3.quality
    L3_3 = A1_3.quality
    if not L3_3 then
      L3_3 = 0
    end
    L2_3 = L2_3(L3_3)
    L3_3 = L6_1.filters
    L3_3 = L3_3.uniq
    L4_3 = A1_3.exclusive_list
    if not L4_3 then
      L4_3 = A2_2
    end
    L3_3 = L3_3(L4_3)
    L4_3 = L2_3
    L5_3 = A0_3
    L6_3 = A1_3
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L4_3 = L3_3
      L5_3 = A0_3
      L6_3 = A1_3
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L4_3 = A1_3.filter
        if L4_3 then
          L4_3 = A1_3.filter
          L5_3 = A0_3
          L6_3 = A1_3
          return L4_3(L5_3, L6_3)
        else
          L4_3 = true
          return L4_3
        end
      end
    end
  end
  
  A1_2.filter_patched = L3_2
end

L6_1.add_default_filters = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = A3_2 or L5_2
  if not A3_2 then
    L5_2 = L1_1.units
    L5_2 = L5_2.data
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.can_be_dropped
    L12_2 = L10_2
    L13_2 = A0_2._generate_at
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.filter_hero
      L13_2 = L10_2
      L14_2 = A2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.check_hero_in_rewards
        L13_2 = A1_2
        L14_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if not L11_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
  return L4_2
end

L6_1.get_hero_list = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.units
  L5_2 = L5_2.data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.can_be_legend_dropped
    L10_2 = L8_2
    L11_2 = A0_2._generate_at
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.filter_hero
      L11_2 = L8_2
      L12_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.check_hero_in_rewards
        L11_2 = A1_2
        L12_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if not L9_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L3_2
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  return L3_2
end

L6_1.get_legend_hero_list = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.units
  L5_2 = L5_2.data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.pet_can_be_dropped
    L10_2 = L8_2
    L11_2 = A0_2._generate_at
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.filter_hero
      L11_2 = L8_2
      L12_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.check_hero_in_rewards
        L11_2 = A1_2
        L12_2 = L8_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        if not L9_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L3_2
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  return L3_2
end

L6_1.get_pet_list = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L2_1.reward_type
    L9_2 = L9_2.hero
    if L8_2 == L9_2 then
      L8_2 = L7_2.id
      L9_2 = A2_2.id
      if L8_2 == L9_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.check_hero_in_rewards = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L2_1.reward_type
    L9_2 = L9_2.titan
    if L8_2 == L9_2 then
      L8_2 = L7_2.id
      L9_2 = A2_2.id
      if L8_2 == L9_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L6_1.check_titan_in_rewards = L7_1

function L7_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A0_3._rand
    end
    L3_3(L4_3)
    L3_3 = setmetatable
    L4_3 = {}
    L5_3 = {}
    L5_3.__index = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    A2_3 = L3_3
    L4_3 = A0_3
    L3_3 = A0_3.add_default_filters
    L5_3 = A2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = L2_1.item_category_types
    L4_3 = A0_2
    L3_3 = L3_3[L4_3]
    L4_3 = A2_3.quality
    if not L4_3 then
      L4_3 = 0
    end
    L6_3 = A0_3
    L5_3 = A0_3.get_category_items_list
    L7_3 = L3_3
    L8_3 = A1_3
    L9_3 = A2_3
    L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
    L6_3 = #L5_3
    if 0 < L6_3 then
      L6_3 = table
      L6_3 = L6_3.insert
      L7_3 = A1_3
      L8_3 = {}
      L9_3 = L2_1.reward_type
      L9_3 = L9_3.item
      L8_3.type = L9_3
      L9_3 = A0_3._rand
      L10_3 = L9_3
      L9_3 = L9_3.random_element
      L11_3 = L5_3
      L9_3 = L9_3(L10_3, L11_3)
      L9_3 = L9_3.id
      L8_3.id = L9_3
      L9_3 = A2_3.count
      L8_3.amount = L9_3
      L6_3(L7_3, L8_3)
      L6_3 = 1
      return L6_3
    else
      L6_3 = log
      L6_3 = L6_3.error
      L7_3 = "not generated item for quality "
      L8_3 = L4_3
      L9_3 = " category "
      L10_3 = A0_2
      L7_3 = L7_3 .. L8_3 .. L9_3 .. L10_3
      L6_3(L7_3)
    end
  end
  
  return L1_2
end

L8_1 = L7_1
L9_1 = "exp"
L8_1 = L8_1(L9_1)
L6_1.generate_exp_item = L8_1
L8_1 = L7_1
L9_1 = "enchanting"
L8_1 = L8_1(L9_1)
L6_1.generate_ench_item = L8_1
L8_1 = L7_1
L9_1 = "fragment"
L8_1 = L8_1(L9_1)
L6_1.generate_fragment_item = L8_1
L8_1 = L7_1
L9_1 = "garbage"
L8_1 = L8_1(L9_1)
L6_1.generate_garbage_item = L8_1
L8_1 = L7_1
L9_1 = "synthetics"
L8_1 = L8_1(L9_1)
L6_1.generate_synthetics_item = L8_1
L8_1 = L7_1
L9_1 = "reel"
L8_1 = L8_1(L9_1)
L6_1.generate_reel_item = L8_1
L8_1 = L7_1
L9_1 = "parts"
L8_1 = L8_1(L9_1)
L6_1.generate_parts_item = L8_1
L8_1 = L7_1
L9_1 = "common_soul_stone"
L8_1 = L8_1(L9_1)
L6_1.generate_common_soul_stone = L8_1
L8_1 = L7_1
L9_1 = "legend_common_soul_stone"
L8_1 = L8_1(L9_1)
L6_1.generate_legend_common_soul_stone = L8_1
L8_1 = L7_1
L9_1 = "rune_spark"
L8_1 = L8_1(L9_1)
L6_1.generate_spark_item = L8_1
L8_1 = L7_1
L9_1 = "titan_exp"
L8_1 = L8_1(L9_1)
L6_1.generate_titan_exp_item = L8_1
L8_1 = L7_1
L9_1 = "titan_spark"
L8_1 = L8_1(L9_1)
L6_1.generate_titan_spark = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A0_2._full_amount
  L6_2 = A0_2._ds
  L6_2 = L6_2.user
  L7_2 = A2_2
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = ipairs
  L10_2 = A0_2._play_along
  if not L10_2 then
    L10_2 = {}
  end
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = {}
    L15_2 = ipairs
    L16_2 = L7_2.stat
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.tag
      L20_2 = L8_2[L20_2]
      if L20_2 == nil then
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = L14_2
        L22_2 = L19_2
        L20_2(L21_2, L22_2)
      end
    end
    L15_2 = nil
    if L12_2 == 1 then
      L16_2 = math
      L16_2 = L16_2.fmod
      L17_2 = L7_2.attempts
      L18_2 = 3
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 == 0 then
        L16_2 = ipairs
        L17_2 = L14_2
        L16_2, L17_2, L18_2 = L16_2(L17_2)
        for L19_2, L20_2 in L16_2, L17_2, L18_2 do
          if L15_2 ~= nil then
            L21_2 = L15_2.amount
            L22_2 = L20_2.amount
            if not (L21_2 > L22_2) then
              goto lbl_52
            end
          end
          L15_2 = L20_2
          ::lbl_52::
        end
    end
    else
      L16_2 = A0_2._rand
      L17_2 = L16_2
      L16_2 = L16_2.random_element
      L18_2 = L14_2
      L16_2 = L16_2(L17_2, L18_2)
      L15_2 = L16_2
    end
    L16_2 = L15_2.tag
    L17_2 = math
    L17_2 = L17_2.floor
    L18_2 = L5_2 * L13_2
    L18_2 = L18_2 / 100
    L18_2 = L18_2 + 0.5
    L17_2 = L17_2(L18_2)
    L8_2[L16_2] = L17_2
  end
  L9_2 = A3_2
  L10_2 = L6_2
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  L9_2 = pairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = A1_2
    L16_2 = {}
    L17_2 = L2_1.reward_type
    L17_2 = L17_2.item
    L16_2.type = L17_2
    L17_2 = A4_2
    L18_2 = L1_1
    L19_2 = L12_2
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.id = L17_2
    L16_2.amount = L13_2
    L14_2(L15_2, L16_2)
  end
  return A1_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L8_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A0_2._ds
  L6_2 = L6_2.user
  L6_2 = L6_2.get_common_stone_stat
  L7_2 = A0_2._ds
  L7_2 = L7_2.user
  L7_2 = L7_2.update_common_stone_stat
  L8_2 = L1_1.get_common_stone_for_tag
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L6_1.generate_common_soul_stone_rnd3 = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L8_1
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A0_2._ds
  L6_2 = L6_2.user
  L6_2 = L6_2.get_legend_common_stone_stat
  L7_2 = A0_2._ds
  L7_2 = L7_2.user
  L7_2 = L7_2.update_legend_common_stone_stat
  L8_2 = L1_1.get_legend_common_stone_for_tag
  return L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L6_1.generate_legend_common_soul_stone_rnd3 = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A2_2.reward_amount
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_items_by_category
  L6_2 = L2_1.item_category_types
  L6_2 = L6_2.common_soul_stone
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L10_2.id
    L11_2(L12_2, L13_2)
  end
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = A2_2.reward_variants
  if not L7_2 then
    L7_2 = 1
  end
  L8_2 = #L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0
  L8_2 = math
  L8_2 = L8_2.ceil
  L9_2 = L3_2 / L6_2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  L10_2 = L6_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L7_2 = L7_2 + L8_2
    L13_2 = L3_2 - L7_2
    if L13_2 < 0 then
      L8_2 = L8_2 + L13_2
    end
    if 0 < L8_2 then
      L14_2 = A0_2._rand
      L15_2 = L14_2
      L14_2 = L14_2.random
      L16_2 = 1
      L17_2 = #L5_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L5_2[L14_2]
      L16_2 = table
      L16_2 = L16_2.remove
      L17_2 = L5_2
      L18_2 = L14_2
      L16_2(L17_2, L18_2)
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = A1_2
      L18_2 = {}
      L18_2.id = L15_2
      L19_2 = L2_1.reward_type
      L19_2 = L19_2.item
      L18_2.type = L19_2
      L18_2.amount = L8_2
      L16_2(L17_2, L18_2)
    end
  end
  return A1_2
end

L6_1.generate_common_soul_stone_rnd = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2 == "legend"
  L3_2 = A0_2 == "unic"
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_with_stone
  L6_2 = A1_2.id
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    if A0_2 == "unic" then
      L5_2 = L3_1.is_unic
      L6_2 = L4_2.id
      return L5_2(L6_2)
    elseif A0_2 == "legend" then
      L5_2 = L3_1.is_legend
      L6_2 = L4_2.id
      return L5_2(L6_2)
    else
      L5_2 = L3_1.is_premium
      L6_2 = L4_2.id
      L5_2 = L5_2(L6_2)
      L5_2 = not L5_2
      return L5_2
    end
  end
end

function L10_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A0_3._rand
    end
    L3_3(L4_3)
    L3_3 = setmetatable
    L4_3 = {}
    L5_3 = {}
    L5_3.__index = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    A2_3 = L3_3
    L4_3 = A0_3
    L3_3 = A0_3.add_default_filters
    L5_3 = A2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A2_3.quality
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = L2_1.item_category_types
    L4_3 = L4_3.soul_stone
    L5_3 = L1_1
    L6_3 = L5_3
    L5_3 = L5_3.get_items_by_category
    L7_3 = L4_3
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = {}
    L7_3 = ipairs
    L8_3 = L5_3
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L12_3 = L9_1
      L13_3 = A0_2
      L14_3 = L11_3
      L12_3 = L12_3(L13_3, L14_3)
      if L12_3 then
        L13_3 = A0_3
        L12_3 = A0_3.filter_item
        L14_3 = L11_3
        L15_3 = A2_3
        L12_3 = L12_3(L13_3, L14_3, L15_3)
        if L12_3 then
          L12_3 = table
          L12_3 = L12_3.insert
          L13_3 = L6_3
          L14_3 = L11_3
          L12_3(L13_3, L14_3)
        end
      end
    end
    L7_3 = #L6_3
    if 0 < L7_3 then
      L7_3 = table
      L7_3 = L7_3.insert
      L8_3 = A1_3
      L9_3 = {}
      L10_3 = L2_1.reward_type
      L10_3 = L10_3.item
      L9_3.type = L10_3
      L10_3 = A0_3._rand
      L11_3 = L10_3
      L10_3 = L10_3.random_element
      L12_3 = L6_3
      L10_3 = L10_3(L11_3, L12_3)
      L10_3 = L10_3.id
      L9_3.id = L10_3
      L10_3 = A2_3.count
      L9_3.amount = L10_3
      L7_3(L8_3, L9_3)
      L7_3 = 1
      return L7_3
    else
      L7_3 = log
      L7_3 = L7_3.error
      L8_3 = "not generated item for quality "
      L9_3 = L3_3
      L10_3 = " category soul_stone"
      L8_3 = L8_3 .. L9_3 .. L10_3
      L7_3(L8_3)
    end
  end
  
  return L1_2
end

function L11_1()
  local L0_2, L1_2
  
  function L0_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A0_3._rand
    end
    L3_3(L4_3)
    L3_3 = setmetatable
    L4_3 = {}
    L5_3 = {}
    L5_3.__index = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    A2_3 = L3_3
    L4_3 = A0_3
    L3_3 = A0_3.add_default_filters
    L5_3 = A2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A2_3.quality
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = L2_1.item_category_types
    L4_3 = L4_3.pet_soul_stone
    L5_3 = L1_1.items
    L5_3 = L5_3.by_category_sorted
    L5_3 = L5_3[L4_3]
    L6_3 = {}
    L7_3 = ipairs
    L8_3 = L5_3
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L13_3 = A0_3
      L12_3 = A0_3.filter_item
      L14_3 = L11_3
      L15_3 = A2_3
      L12_3 = L12_3(L13_3, L14_3, L15_3)
      if L12_3 then
        L12_3 = table
        L12_3 = L12_3.insert
        L13_3 = L6_3
        L14_3 = L11_3
        L12_3(L13_3, L14_3)
      end
    end
    L7_3 = #L6_3
    if 0 < L7_3 then
      L7_3 = table
      L7_3 = L7_3.insert
      L8_3 = A1_3
      L9_3 = {}
      L10_3 = L2_1.reward_type
      L10_3 = L10_3.item
      L9_3.type = L10_3
      L10_3 = A0_3._rand
      L11_3 = L10_3
      L10_3 = L10_3.random_element
      L12_3 = L6_3
      L10_3 = L10_3(L11_3, L12_3)
      L10_3 = L10_3.id
      L9_3.id = L10_3
      L10_3 = A2_3.count
      L9_3.amount = L10_3
      L7_3(L8_3, L9_3)
      L7_3 = 1
      return L7_3
    else
      L7_3 = log
      L7_3 = L7_3.error
      L8_3 = "not generated item for quality "
      L9_3 = L3_3
      L10_3 = " category pet_soul_stone"
      L8_3 = L8_3 .. L9_3 .. L10_3
      L7_3(L8_3)
    end
  end
  
  return L0_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = A3_2
  if not L5_2 then
    L6_2 = {}
    L5_2 = L6_2
    L6_2 = pairs
    L7_2 = L1_1._titans_with_stone
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = L10_2[1]
      L11_2(L12_2, L13_2)
    end
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = L5_2
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.id
      L3_3 = A1_3.id
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L6_2(L7_2, L8_2)
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.titan_can_be_dropped
    L12_2 = L10_2
    L13_2 = A0_2._generate_at
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.filter_hero
      L13_2 = L10_2
      L14_2 = A2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.check_titan_in_rewards
        L13_2 = A1_2
        L14_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if not L11_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
  return L4_2
end

L6_1.get_titans_list = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = A3_2
  if not L5_2 then
    L6_2 = {}
    L5_2 = L6_2
    L6_2 = pairs
    L7_2 = L1_1._titans_with_stone
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L5_2
      L13_2 = L10_2[1]
      L11_2(L12_2, L13_2)
    end
    L6_2 = table
    L6_2 = L6_2.sort
    L7_2 = L5_2
    
    function L8_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.id
      L3_3 = A1_3.id
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    
    L6_2(L7_2, L8_2)
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L3_1.titan_can_be_legend_dropped
    L12_2 = L10_2
    L13_2 = A0_2._generate_at
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.filter_hero
      L13_2 = L10_2
      L14_2 = A2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = A0_2
        L11_2 = A0_2.check_titan_in_rewards
        L13_2 = A1_2
        L14_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if not L11_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2
          L14_2 = L10_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
  return L4_2
end

L6_1.get_legend_titans_list = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_titan_with_stone
  L4_2 = A1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    if A0_2 == "unic" then
      L3_2 = L3_1.is_unic
      L4_2 = L2_2.id
      return L3_2(L4_2)
    elseif A0_2 == "legend" then
      L3_2 = L3_1.is_legend
      L4_2 = L2_2.id
      return L3_2(L4_2)
    else
      L3_2 = L3_1.is_premium
      L4_2 = L2_2.id
      L3_2 = L3_2(L4_2)
      L3_2 = not L3_2
      return L3_2
    end
  end
end

function L13_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A0_3._rand
    end
    L3_3(L4_3)
    L3_3 = setmetatable
    L4_3 = {}
    L5_3 = {}
    L5_3.__index = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    A2_3 = L3_3
    L4_3 = A0_3
    L3_3 = A0_3.add_default_filters
    L5_3 = A2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = A2_3.quality
    if not L3_3 then
      L3_3 = 0
    end
    L4_3 = L2_1.item_category_types
    L4_3 = L4_3.titan_soul_stone
    L5_3 = L1_1.items
    L5_3 = L5_3.by_category_sorted
    L5_3 = L5_3[L4_3]
    L6_3 = {}
    L7_3 = ipairs
    L8_3 = L5_3
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L12_3 = L12_1
      L13_3 = A0_2
      L14_3 = L11_3
      L12_3 = L12_3(L13_3, L14_3)
      if L12_3 then
        L13_3 = A0_3
        L12_3 = A0_3.filter_item
        L14_3 = L11_3
        L15_3 = A2_3
        L12_3 = L12_3(L13_3, L14_3, L15_3)
        if L12_3 then
          L12_3 = table
          L12_3 = L12_3.insert
          L13_3 = L6_3
          L14_3 = L11_3
          L12_3(L13_3, L14_3)
        end
      end
    end
    L7_3 = #L6_3
    if 0 < L7_3 then
      L7_3 = table
      L7_3 = L7_3.insert
      L8_3 = A1_3
      L9_3 = {}
      L10_3 = L2_1.reward_type
      L10_3 = L10_3.item
      L9_3.type = L10_3
      L10_3 = A0_3._rand
      L11_3 = L10_3
      L10_3 = L10_3.random_element
      L12_3 = L6_3
      L10_3 = L10_3(L11_3, L12_3)
      L10_3 = L10_3.id
      L9_3.id = L10_3
      L10_3 = A2_3.count
      L9_3.amount = L10_3
      L7_3(L8_3, L9_3)
      L7_3 = 1
      return L7_3
    else
      L7_3 = log
      L7_3 = L7_3.error
      L8_3 = "not generated item for quality "
      L9_3 = L3_3
      L10_3 = " category titan_soul_stone"
      L8_3 = L8_3 .. L9_3 .. L10_3
      L7_3(L8_3)
    end
  end
  
  return L1_2
end

L14_1 = L10_1
L15_1 = "common"
L14_1 = L14_1(L15_1)
L6_1.generate_soul_stone = L14_1
L14_1 = L10_1
L15_1 = "legend"
L14_1 = L14_1(L15_1)
L6_1.generate_legend_soul_stone = L14_1
L14_1 = L11_1
L14_1 = L14_1()
L6_1.generate_pet_soul_stone = L14_1
L14_1 = L13_1
L15_1 = "common"
L14_1 = L14_1(L15_1)
L6_1.generate_titan_soul_stone = L14_1
L14_1 = L13_1
L15_1 = "legend"
L14_1 = L14_1(L15_1)
L6_1.generate_legend_titan_soul_stone = L14_1
L14_1 = L10_1
L15_1 = "unic"
L14_1 = L14_1(L15_1)
L6_1.generate_unic_soul_stone = L14_1
L14_1 = L13_1
L15_1 = "unic"
L14_1 = L14_1(L15_1)
L6_1.generate_unic_titan_soul_stone = L14_1

function L14_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A0_3._rand
    end
    L3_3(L4_3)
    L3_3 = setmetatable
    L4_3 = {}
    L5_3 = {}
    L5_3.__index = A2_3
    L3_3 = L3_3(L4_3, L5_3)
    A2_3 = L3_3
    L4_3 = A0_3
    L3_3 = A0_3.add_default_filters
    L5_3 = A2_3
    L6_3 = A1_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = L2_1.item_category_types
    L4_3 = A0_2
    L3_3 = L3_3[L4_3]
    L4_3 = A2_3.quality
    if not L4_3 then
      L4_3 = 0
    end
    L5_3 = {}
    L6_3 = L1_1.titans_items
    L6_3 = L6_3.by_category_sorted
    L6_3 = L6_3[L3_3]
    if not L6_3 then
      L7_3 = error
      L8_3 = "not found any titans_items with category "
      L9_3 = tostring
      L10_3 = L2_1.item_category_types
      L10_3 = L10_3[L3_3]
      L9_3 = L9_3(L10_3)
      L8_3 = L8_3 .. L9_3
      L7_3(L8_3)
    end
    L7_3 = ipairs
    L8_3 = L6_3
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L13_3 = A0_3
      L12_3 = A0_3.filter_item
      L14_3 = L11_3
      L15_3 = A2_3
      L12_3 = L12_3(L13_3, L14_3, L15_3)
      if L12_3 then
        L12_3 = table
        L12_3 = L12_3.insert
        L13_3 = L5_3
        L14_3 = L11_3
        L12_3(L13_3, L14_3)
      end
    end
    L7_3 = L5_3[1]
    if L7_3 then
      L7_3 = table
      L7_3 = L7_3.insert
      L8_3 = A1_3
      L9_3 = {}
      L10_3 = L2_1.reward_type
      L10_3 = L10_3.titan_item
      L9_3.type = L10_3
      L10_3 = A0_3._rand
      L11_3 = L10_3
      L10_3 = L10_3.random_element
      L12_3 = L5_3
      L10_3 = L10_3(L11_3, L12_3)
      L10_3 = L10_3.id
      L9_3.id = L10_3
      L10_3 = A2_3.count
      L9_3.amount = L10_3
      L7_3(L8_3, L9_3)
      L7_3 = 1
      return L7_3
    else
      L7_3 = log
      L7_3 = L7_3.error
      L8_3 = "not generated item for quality "
      L9_3 = L4_3
      L10_3 = " category "
      L11_3 = A0_2
      L8_3 = L8_3 .. L9_3 .. L10_3 .. L11_3
      L7_3(L8_3)
    end
  end
  
  return L1_2
end

L15_1 = L14_1
L16_1 = "titan_fragment"
L15_1 = L15_1(L16_1)
L6_1.generate_titan_fragment = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = setmetatable
  L5_2 = {}
  L6_2 = {}
  L6_2.__index = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  A2_2 = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.add_default_filters
  L6_2 = A2_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = L2_1.item_category_types
  L5_2 = L5_2.parts
  L6_2 = L2_1.item_category_types
  L6_2 = L6_2.synthetics
  L7_2 = L2_1.item_category_types
  L7_2 = L7_2.reel
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_category_items_list
    L12_2 = L9_2
    L13_2 = A1_2
    L14_2 = A2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = L0_1.iconcat
    L12_2 = L3_2
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L3_2 = L11_2
  end
  L5_2 = #L3_2
  if L5_2 == 0 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L3_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2
  L7_2 = {}
  L8_2 = L2_1.reward_type
  L8_2 = L8_2.item
  L7_2.type = L8_2
  L8_2 = A0_2._rand
  L9_2 = L8_2
  L8_2 = L8_2.random_element
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L8_2.id
  L7_2.id = L8_2
  L8_2 = A2_2.count
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  return L5_2
end

L6_1.generate_item = L15_1

function L15_1()
  local L0_2, L1_2
  
  function L0_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = L2_1.drop_type
    L3_3 = L3_3._tostring
    L4_3 = A2_3.drop_type
    L3_3 = L3_3[L4_3]
    L4_3 = table
    L4_3 = L4_3.insert
    L5_3 = A1_3
    L6_3 = {}
    L7_3 = L2_1.reward_type
    L7_3 = L7_3[L3_3]
    L6_3.type = L7_3
    L7_3 = A2_3.count
    L6_3.amount = L7_3
    L4_3(L5_3, L6_3)
    L4_3 = 1
    return L4_3
  end
  
  return L0_2
end

function L16_1()
  local L0_2, L1_2
  
  function L0_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = A1_3
    L5_3 = {}
    L6_3 = L2_1.reward_type
    L6_3 = L6_3.skin_coins
    L5_3.type = L6_3
    L6_3 = A2_3.count
    L5_3.amount = L6_3
    L3_3(L4_3, L5_3)
    L3_3 = 1
    return L3_3
  end
  
  return L0_2
end

L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_energy = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_dungeon_coins = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_relic_coins = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_elixir = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_attackpoints = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_boss_attackpoints = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_sign_chaos = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_sign_order = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_sign_nature = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_sign_darkness = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_sign_soul = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_personal_progress = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_guild_progress = L17_1
L17_1 = L16_1
L17_1 = L17_1()
L6_1.generate_skin_coins_rnd3 = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_assignments_keys = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_pet_coins = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_pet_fragments = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_paragon_mana = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_paragon_mana2 = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_essence = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_titan_attack = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_synergy = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_he_attack = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_money = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_depths_chaos_attack = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_depths_chaos_coins = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_depths_chaos_coins2 = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_titans_coins = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_titans_sign_chaos = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_titans_sign_nature = L17_1
L17_1 = L15_1
L17_1 = L17_1()
L6_1.generate_titans_sign_order = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.tag
  if L3_2 == "pair_chest" then
    L4_2 = assert
    L5_2 = A2_2.quality
    L4_2(L5_2)
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = L2_1.reward_type
  L7_2 = L7_2.none
  L6_2.type = L7_2
  L6_2.tag = L3_2
  L7_2 = A2_2.count
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.amount = L7_2
  L7_2 = A2_2.quality
  L6_2.id = L7_2
  L4_2(L5_2, L6_2)
end

L6_1.generate_chest = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A2_2.quality
  if L3_2 then
    L3_2 = A2_2.quality
    if L3_2 == 1 then
      L3_2 = L2_1.titans_skin_currency
      L4_2 = A0_2._rand
      L5_2 = L4_2
      L4_2 = L4_2.random
      L6_2 = 1
      L7_2 = L2_1.titans_skin_currency
      L7_2 = #L7_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L3_2 = L3_2[L4_2]
      L4_2 = table
      L4_2 = L4_2.insert
      L5_2 = A1_2
      L6_2 = {}
      L7_2 = L2_1.reward_type
      L7_2 = L7_2[L3_2]
      L6_2.type = L7_2
      L7_2 = A2_2.count
      L6_2.amount = L7_2
      L4_2(L5_2, L6_2)
  end
  else
    L3_2 = L5_1.get_rnd_skin_coins
    L4_2 = A2_2.count
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
end

L6_1.generate_titans_sign_coins_rnd = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.skin_currency
  L4_2 = A0_2._rand
  L5_2 = L4_2
  L4_2 = L4_2.random
  L6_2 = 1
  L7_2 = L2_1.skin_currency
  L7_2 = #L7_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L3_2 = L3_2[L4_2]
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = L2_1.reward_type
  L7_2 = L7_2[L3_2]
  L6_2.type = L7_2
  L7_2 = A2_2.count
  L6_2.amount = L7_2
  L4_2(L5_2, L6_2)
end

L6_1.generate_skin_coins_rnd = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.drop_type
  L3_2 = L3_2._tostring
  L4_2 = A2_2.drop_type
  L3_2 = L3_2[L4_2]
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = L2_1.extra_reward_type
  L7_2 = L7_2[L3_2]
  L6_2.type = L7_2
  L7_2 = A2_2.count
  L6_2.amount = L7_2
  L4_2(L5_2, L6_2)
end

L6_1.generate_skillpoints = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._ds
  L3_2 = L3_2.collection
  L4_2 = L3_2
  L3_2 = L3_2.generate_cards_drop
  L5_2 = A0_2._generate_at
  L6_2 = A0_2._rand
  L7_2 = A2_2.count
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = #L3_2
  if 0 < L4_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = 1
  return L4_2
end

L6_1.generate_collection_item = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._ds
  L3_2 = L3_2.cyber
  L4_2 = L3_2
  L3_2 = L3_2.generate_chip_drop
  L5_2 = A0_2._generate_at
  L6_2 = A0_2._rand
  L7_2 = A2_2.count
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = #L3_2
  if 0 < L4_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = 1
  return L4_2
end

L6_1.generate_cyber_item = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2._ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.festive_event
  L4_2 = L3_2
  L3_2 = L3_2.generate_festive_items_drop
  L5_2 = A0_2._generate_at
  L6_2 = A0_2._rand
  L7_2 = A2_2.count
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = L3_2[1]
  if L4_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = 1
  return L4_2
end

L6_1.generate_festive_item = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if 0 < L4_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A1_2
    L6_2 = {}
    L7_2 = L2_1.reward_type
    L7_2 = L7_2.hero
    L6_2.type = L7_2
    L7_2 = A0_2._rand
    L8_2 = L7_2
    L7_2 = L7_2.random_element
    L9_2 = L3_2
    L7_2 = L7_2(L8_2, L9_2)
    L7_2 = L7_2.id
    L6_2.id = L7_2
    L7_2 = A2_2.count
    L6_2.amount = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = 1
    return L4_2
  end
end

L6_1.generate_hero = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = #L3_2
  if 0 < L4_2 then
    L4_2 = A0_2._rand
    L5_2 = L4_2
    L4_2 = L4_2.random_element
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A1_2
    L7_2 = {}
    L8_2 = L2_1.reward_type
    L8_2 = L8_2.hero
    L7_2.type = L8_2
    L8_2 = L4_2.id
    L7_2.id = L8_2
    L7_2.amount = 1
    L5_2(L6_2, L7_2)
    L5_2 = L4_2.soul_stone
    if L5_2 then
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = A1_2
      L8_2 = {}
      L9_2 = L2_1.reward_type
      L9_2 = L9_2.item
      L8_2.type = L9_2
      L9_2 = L5_2.id
      L8_2.id = L9_2
      L9_2 = A2_2.count
      L8_2.amount = L9_2
      L6_2(L7_2, L8_2)
      L6_2 = 2
      return L6_2
    end
    L6_2 = 1
    return L6_2
  end
end

L6_1.generate_hero_and_stones = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.item
  L5_2.type = L6_2
  L6_2 = A2_2.quality
  L5_2.id = L6_2
  L6_2 = A2_2.count
  L5_2.amount = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = 1
  return L3_2
end

L6_1.generate_concrete_item = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.gems
  L5_2.type = L6_2
  L6_2 = A2_2.count
  L5_2.amount = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = 1
  return L3_2
end

L6_1.generate_gems = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.tournament_tickets
  L5_2.type = L6_2
  L6_2 = A2_2.count
  L5_2.amount = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = 1
  return L3_2
end

L6_1.generate_tournament_tickets = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = 1
  return L3_2
end

L6_1.generate_empty = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_relics_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2._rand
  L5_2 = L4_2
  L4_2 = L4_2.random_element
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = require
  L6_2 = "model.relic_cube"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.generate_tag
  L7_2 = A0_2._rand
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "generated relic: "
  L9_2 = L4_2.skill
  L9_2 = L9_2.name
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = table
  L7_2 = L7_2.insert
  L8_2 = A1_2
  L9_2 = {}
  L10_2 = L2_1.reward_type
  L10_2 = L10_2.relic
  L9_2.type = L10_2
  L10_2 = A2_2.count
  L9_2.amount = L10_2
  L9_2.tag = L6_2
  L10_2 = L4_2.id
  L9_2.id = L10_2
  L7_2(L8_2, L9_2)
  L7_2 = 1
  return L7_2
end

L6_1.generate_relic = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_skin_coins_stat
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = {}
  L7_2 = 60
  L8_2 = 30
  L9_2 = 10
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = ipairs
    L12_2 = L3_2.stat
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.currency
      L16_2 = L4_2[L16_2]
      if L16_2 == nil then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L10_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
    end
    L11_2 = nil
    if L8_2 == 1 then
      L12_2 = math
      L12_2 = L12_2.fmod
      L13_2 = L3_2.attempts
      L14_2 = 3
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 == 0 then
        L12_2 = pairs
        L13_2 = L10_2
        L12_2, L13_2, L14_2 = L12_2(L13_2)
        for L15_2, L16_2 in L12_2, L13_2, L14_2 do
          if L11_2 ~= nil then
            L17_2 = L11_2.amount
            L18_2 = L16_2.amount
            if not (L17_2 > L18_2) then
              goto lbl_51
            end
          end
          L11_2 = L16_2
          ::lbl_51::
        end
    end
    else
      L12_2 = A0_2._rand
      L13_2 = L12_2
      L12_2 = L12_2.random_element
      L14_2 = L10_2
      L12_2 = L12_2(L13_2, L14_2)
      L11_2 = L12_2
    end
    L12_2 = L11_2.currency
    L13_2 = math
    L13_2 = L13_2.floor
    L14_2 = A2_2 * L9_2
    L14_2 = L14_2 / 100
    L14_2 = L14_2 + 0.5
    L13_2 = L13_2(L14_2)
    L4_2[L12_2] = L13_2
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.update_skin_coins_stat
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L4_2
end

L6_1.generate_skin_coins = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1.get_rnd_skin
  L4_2 = A0_2._ctx
  L5_2 = A2_2.quality
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A1_2
  L6_2 = {}
  L7_2 = L2_1.reward_type
  L7_2 = L7_2.skin
  L6_2.type = L7_2
  L6_2.id = L3_2
  L7_2 = A2_2.count
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.amount = L7_2
  L4_2(L5_2, L6_2)
end

L6_1.generate_skin_rnd = L17_1

function L17_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A2_3.count
    end
    L3_3(L4_3)
    L3_3 = assert
    L4_3 = A2_3.quality
    if L4_3 then
      L4_3 = A0_3._rand
    end
    L3_3(L4_3)
    L3_3 = nil
    L4_3 = A0_2
    if L4_3 then
      L4_3 = L4_1.get_titans_rnd_runes
      L5_3 = nil
      L6_3 = A2_3.quality
      L7_3 = A2_3.count
      L8_3 = A0_3._rand
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
      L3_3 = L4_3
    else
      L4_3 = L4_1.get_rnd_runes
      L5_3 = nil
      L6_3 = A2_3.quality
      L7_3 = A2_3.count
      L8_3 = A0_3._rand
      L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
      L3_3 = L4_3
    end
    L4_3 = ipairs
    L5_3 = L3_3
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = table
      L9_3 = L9_3.insert
      L10_3 = A1_3
      L11_3 = {}
      L12_3 = L2_1.reward_type
      L12_3 = L12_3.rune
      L11_3.type = L12_3
      L12_3 = L8_3.id
      L11_3.id = L12_3
      L11_3.level = 1
      L12_3 = L8_3.amount
      L11_3.amount = L12_3
      L9_3(L10_3, L11_3)
    end
    L4_3 = 1
    return L4_3
  end
  
  return L1_2
end

L18_1 = L17_1
L19_1 = false
L18_1 = L18_1(L19_1)
L6_1.generate_rune_rnd = L18_1
L18_1 = L17_1
L19_1 = true
L18_1 = L18_1(L19_1)
L6_1.generate_titans_rune_rnd = L18_1

function L18_1()
  local L0_2, L1_2
  
  function L0_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A2_3.count
    end
    L3_3(L4_3)
    L3_3 = assert
    L4_3 = A0_3._rand
    if L4_3 then
      L4_3 = A0_3._ds
    end
    L3_3(L4_3)
    L3_3 = L5_1.generate_elemental_stone
    L4_3 = A0_3._ds
    L5_3 = A2_3.quality
    L6_3 = A2_3.count
    L7_3 = A0_3._rand
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    L4_3 = ipairs
    L5_3 = L3_3
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = table
      L9_3 = L9_3.insert
      L10_3 = A1_3
      L11_3 = {}
      L12_3 = L8_3.type
      L11_3.type = L12_3
      L12_3 = L8_3.amount
      L11_3.amount = L12_3
      L9_3(L10_3, L11_3)
    end
    L4_3 = 1
    return L4_3
  end
  
  return L0_2
end

L19_1 = L18_1
L19_1 = L19_1()
L6_1.generate_elemental_stone = L19_1

function L19_1()
  local L0_2, L1_2
  
  function L0_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = assert
    L4_3 = A0_3 or L4_3
    if A0_3 then
      L4_3 = A2_3.count
    end
    L3_3(L4_3)
    L3_3 = assert
    L4_3 = A0_3._rand
    if L4_3 then
      L4_3 = A0_3._ds
    end
    L3_3(L4_3)
    L3_3 = L5_1.get_rnd_stone
    L4_3 = A0_3._ds
    L5_3 = A2_3.count
    L6_3 = A0_3._rand
    L3_3 = L3_3(L4_3, L5_3, L6_3)
    L4_3 = table
    L4_3 = L4_3.insert
    L5_3 = A1_3
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
    L4_3 = 1
    return L4_3
  end
  
  return L0_2
end

L20_1 = L19_1
L20_1 = L20_1()
L6_1.generate_elemental_stone_rnd = L20_1
L20_1 = {}
L6_1.filters = L20_1
L20_1 = L6_1.filters

function L21_1(...)
  local L0_2, L1_2
  
  function L0_2(A0_3)
    local L1_3
    L1_3 = true
    return L1_3
  end
  
  return L0_2
end

L20_1.with_level = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 == "table"
  L1_2(L2_2)
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L0_1.is_element_in_table
    L3_3 = A0_2
    L4_3 = A0_3.soul_stone_id
    return L2_3(L3_3, L4_3)
  end
  
  return L1_2
end

L20_1.with_soul_stone_id = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 == "table"
  L1_2(L2_2)
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L0_1.is_element_in_table
    L3_3 = A0_2
    L4_3 = A0_3.initial_stars
    return L2_3(L3_3, L4_3)
  end
  
  return L1_2
end

L20_1.with_initial_stars = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 == "table"
  L1_2(L2_2)
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L0_1.is_element_in_table
    L3_3 = A0_2
    L4_3 = A0_3.id
    return L2_3(L3_3, L4_3)
  end
  
  return L1_2
end

L20_1.with_id = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 == "table"
  L1_2(L2_2)
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L0_1.is_element_in_table
    L3_3 = A0_2
    L4_3 = A0_3.id
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = not L2_3
    return L2_3
  end
  
  return L1_2
end

L20_1.not_with_id = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 == "number"
  L1_2(L2_2)
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.stars
    L3_3 = A0_2
    L2_3 = L2_3 == L3_3
    return L2_3
  end
  
  return L1_2
end

L20_1.stars = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_2
    if not L2_3 then
      L2_3 = A1_3.quality
      if not L2_3 then
        L2_3 = 0
      end
    end
    L3_3 = L2_3 == 0
    return L3_3
  end
  
  return L1_2
end

L20_1.quality = L21_1
L20_1 = L6_1.filters

function L21_1(A0_2)
  local L1_2
  
  function L1_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = A0_2
    if not L2_3 then
      L2_3 = A1_3.exclusive_list
      if not L2_3 then
        L2_3 = {}
      end
    end
    L3_3 = ipairs
    L4_3 = L2_3
    L3_3, L4_3, L5_3 = L3_3(L4_3)
    for L6_3, L7_3 in L3_3, L4_3, L5_3 do
      L8_3 = A0_3.id
      L9_3 = L7_3.id
      if L8_3 == L9_3 then
        L8_3 = false
        return L8_3
      end
    end
    L3_3 = true
    return L3_3
  end
  
  return L1_2
end

L20_1.uniq = L21_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.currency
  L1_2 = L1_2.gold
  if A0_2 == L1_2 then
    L1_2 = L2_1.reward_type
    L1_2 = L1_2.money
    return L1_2
  end
  L1_2 = L2_1.currency
  L1_2 = L1_2._tostring
  L1_2 = L1_2[A0_2]
  L2_2 = L2_1.reward_type
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L3_2 = error
    L4_2 = "unexpected currency "
    L5_2 = tostring
    L6_2 = L1_2
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
  return L2_2
end

L6_1.currency_to_reward_type = L20_1
L20_1 = nil

function L21_1()
  local L0_2, L1_2
  L0_2 = {}
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.ench_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.exp_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.soul_stone
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.fragment_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.garbage_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.concrete_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.parts_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.reel_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.synthetics_item
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.legend_soul_stone
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.new_hero_stones
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.hero_and_stones
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.month_hero_stones
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.pet_soul_stone
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.titan_soul_stone
  L0_2[L1_2] = true
  L1_2 = L2_1.drop_type
  L1_2 = L1_2.legend_titan_soul_stone
  L0_2[L1_2] = true
  L20_1 = L0_2
end

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L20_1
  if not L1_2 then
    L1_2 = L21_1
    L1_2()
  end
  L1_2 = L2_1.drop_type
  L1_2 = L1_2._tostring
  L1_2 = L1_2[A0_2]
  L2_2 = L2_1.reward_type
  L2_2 = L2_2[L1_2]
  if L2_2 then
    return L2_2
  end
  L3_2 = L20_1[A0_2]
  if L3_2 then
    L3_2 = L2_1.reward_type
    L3_2 = L3_2.item
    return L3_2
  end
  L3_2 = L2_1.drop_type
  L3_2 = L3_2.month_hero
  if A0_2 == L3_2 then
    L3_2 = L2_1.reward_type
    L3_2 = L3_2.hero
    return L3_2
  end
  L3_2 = L2_1.drop_type
  L3_2 = L3_2.empty
  if A0_2 ~= L3_2 then
    L3_2 = L2_1.drop_type
    L3_2 = L3_2.unknown
    if A0_2 ~= L3_2 then
      goto lbl_43
    end
  end
  L3_2 = error
  L4_2 = "try find reward_type for "
  L5_2 = tostring
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L3_2(L4_2)
  goto lbl_50
  ::lbl_43::
  L3_2 = error
  L4_2 = "unexpected reward_type for "
  L5_2 = tostring
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L4_2 = L4_2 .. L5_2
  L3_2(L4_2)
  ::lbl_50::
  return L2_2
end

L6_1.drop_type_to_reward_type = L22_1
return L6_1
