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
L4_1 = "model.drop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L3_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = assert
  L3_2 = A1_2.max_level
  L2_2(L3_2)
  L2_2 = A1_2.max_level
  A0_2._max_level = L2_2
  L2_2 = A1_2.max_unit_level
  A0_2._max_unit_level = L2_2
  L2_2 = A1_2.last_stones
  A0_2._last_stones = L2_2
  L2_2 = A1_2.variants
  A0_2._variants = L2_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "[drop] shop generate"
  L6_2 = L2_1.drop_type
  L6_2 = L6_2._tostring
  L7_2 = A2_2.drop_type
  L6_2 = L6_2[L7_2]
  L7_2 = "quality:"
  L8_2 = A2_2.quality
  L9_2 = "level:"
  L10_2 = A0_2._max_level
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.soul_stone
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_stone_slot
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.pet_soul_stone
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_pet_stone_slot
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.legend_soul_stone
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_legend_stone_slot
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.chest
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_chest
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.titan_soul_stone
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_titan_stone_slot
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.legend_titan_soul_stone
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.generate_titan_legend_stone_slot
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.drop_type
  L5_2 = L2_1.drop_type
  L5_2 = L5_2.rune_rnd
  if L4_2 == L5_2 then
    L4_2 = L5_1.baseclass
    L4_2 = L4_2.generate
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    return L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A2_2.quality
  if L4_2 then
    L4_2 = A2_2.quality
    if L4_2 ~= 0 then
      goto lbl_98
    end
  end
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.generate
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  do return L4_2(L5_2, L6_2, L7_2) end
  ::lbl_98::
  L4_2 = A2_2.quality
  while true do
    L5_2 = setmetatable
    L6_2 = {}
    L7_2 = {}
    L7_2.__index = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L1_1
    L7_2 = L6_2
    L6_2 = L6_2.get_drop_filter
    L8_2 = A2_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.filter = L6_2
    L5_2.quality = L4_2
    L5_2.ally_repeat = A3_2
    L5_2.exclusive_list = A1_2
    L7_2 = L5_1.baseclass
    L7_2 = L7_2.generate
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L8_2 = log
      L8_2 = L8_2.debug
      L9_2 = "generated"
      L10_2 = L0_1.tostring
      L11_2 = #A1_2
      L11_2 = A1_2[L11_2]
      L10_2, L11_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2)
      return L7_2
    end
    L4_2 = L4_2 - 1
    if L4_2 < 1 then
      L8_2 = log
      L8_2 = L8_2.error
      L9_2 = "[drop] failed generate shop item for "
      L10_2 = L0_1.tostring
      L11_2 = A2_2
      L10_2, L11_2 = L10_2(L11_2)
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = nil
      return L8_2
    end
  end
end

L5_1.generate = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_list
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A0_2._variants
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[drop] not found any hero, filter _last_stones off"
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_random_hero_list
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[drop] not found any hero for level "
      L6_2 = A2_2.quality
      L4_2(L5_2, L6_2)
      L4_2 = nil
      return L4_2
    end
  end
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
  L8_2 = L4_2.soul_stone_id
  L7_2.id = L8_2
  L8_2 = A2_2.count
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  return L5_2
end

L5_1.generate_stone_slot = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_legend_hero_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[drop] not found any hero, filter _last_stones off"
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_random_hero_list
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[drop] not found any hero for level "
      L6_2 = A2_2.quality
      L4_2(L5_2, L6_2)
      L4_2 = nil
      return L4_2
    end
  end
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
  L8_2 = L4_2.soul_stone_id
  L7_2.id = L8_2
  L8_2 = A2_2.count
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  return L5_2
end

L5_1.generate_legend_stone_slot = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_pet_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[drop] not found any pet, filter _last_stones off"
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_random_pets_list
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[drop] not found any hero for level "
      L6_2 = A2_2.quality
      L4_2(L5_2, L6_2)
      L4_2 = nil
      return L4_2
    end
  end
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
  L8_2 = L8_2.pet
  L7_2.type = L8_2
  L8_2 = L4_2.soul_stone_id
  L7_2.id = L8_2
  L8_2 = A2_2.count
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  return L5_2
end

L5_1.generate_pet_stone_slot = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_titans_list
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A0_2._variants
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[drop] not found any titan, filter _last_stones off"
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_random_titan_list
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[drop] not found any titan for level "
      L6_2 = A2_2.quality
      L4_2(L5_2, L6_2)
      L4_2 = nil
      return L4_2
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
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
  L8_2 = L8_2.titan
  L7_2.type = L8_2
  L8_2 = L4_2.soul_stone_id
  L7_2.id = L8_2
  L8_2 = A2_2.count
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  return L5_2
end

L5_1.generate_titan_stone_slot = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.get_legend_titans_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[drop] not found any titan, filter _last_stones off"
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_random_legend_titan_list
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
    L4_2 = next
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "[drop] not found any titan for level "
      L6_2 = A2_2.quality
      L4_2(L5_2, L6_2)
      L4_2 = nil
      return L4_2
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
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
  L8_2 = L8_2.titan
  L7_2.type = L8_2
  L8_2 = L4_2.soul_stone_id
  L7_2.id = L8_2
  L8_2 = A2_2.count
  L7_2.amount = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = 1
  return L5_2
end

L5_1.generate_titan_legend_stone_slot = L6_1

function L6_1(A0_2, A1_2, A2_2)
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
      L9_2 = A2_2.soul_stone_id
      if L8_2 == L9_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

L5_1.check_hero_in_rewards = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.units
  L5_2 = L5_2.data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L4_1.pet_can_be_dropped
    L10_2 = L8_2
    L11_2 = A0_2._generate_at
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.level_filter_hero
      L11_2 = L8_2
      L12_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      if L9_2 then
        L10_2 = A0_2
        L9_2 = A0_2.check_titan_in_rewards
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

L5_1.get_random_pets_list = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.units
  L5_2 = L5_2.data
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L4_1.can_be_dropped
    L10_2 = L8_2
    L11_2 = A0_2._generate_at
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = A0_2
      L9_2 = A0_2.level_filter_hero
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

L5_1.get_random_hero_list = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L1_1._titans_with_stone
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2[1]
    L10_2(L11_2, L12_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_1.titan_can_be_dropped
    L11_2 = L9_2
    L12_2 = A0_2._generate_at
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.level_filter_hero
      L12_2 = L9_2
      L13_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.check_titan_in_rewards
        L12_2 = A1_2
        L13_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        if not L10_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2
          L13_2 = L9_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  return L3_2
end

L5_1.get_random_titan_list = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L1_1._titans_with_stone
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2[1]
    L10_2(L11_2, L12_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_1.titan_can_be_legend_dropped
    L11_2 = L9_2
    L12_2 = A0_2._generate_at
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.level_filter_hero
      L12_2 = L9_2
      L13_2 = A2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      if L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.check_titan_in_rewards
        L12_2 = A1_2
        L13_2 = L9_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        if not L10_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2
          L13_2 = L9_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  return L3_2
end

L5_1.get_random_legend_titan_list = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.get_level
  if L3_2 then
    L3_2 = A1_2.get_level
    L4_2 = A0_2._max_unit_level
    if not (L3_2 > L4_2) then
      goto lbl_10
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_10::
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.filter_hero
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.level_filter_hero = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.get_level
  if L3_2 then
    L3_2 = A1_2.get_level
    L4_2 = A0_2._max_unit_level
    if not (L3_2 > L4_2) then
      goto lbl_10
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_10::
  L3_2 = A0_2._last_stones
  L4_2 = A1_2.soul_stone_id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.filter_hero
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.filter_hero = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.level
  L4_2 = A0_2._max_level
  if L3_2 > L4_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = false
  L4_2 = A2_2.currency
  if L4_2 then
    L4_2 = A1_2.currencies
    if L4_2 then
      L4_2 = A1_2.currencies
      L4_2 = #L4_2
      if 0 < L4_2 then
        L4_2 = ipairs
        L5_2 = A1_2.currencies
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L9_2 = A2_2.currency
          if L8_2 == L9_2 then
            L3_2 = true
          end
        end
    end
  end
  else
    L3_2 = true
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.filter_item
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  return L4_2(L5_2, L6_2, L7_2)
end

L5_1.filter_item = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L5_1.filters
    L2_3 = L2_3.quality
    L3_3 = A1_3.quality
    if not L3_3 then
      L3_3 = 0
    end
    L2_3 = L2_3(L3_3)
    L3_3 = A1_3.ally_repeat
    if L3_3 then
      L3_3 = {}
      if L3_3 then
        goto lbl_15
      end
    end
    L3_3 = A2_2
    ::lbl_15::
    L4_3 = L5_1.filters
    L4_3 = L4_3.uniq
    L5_3 = L3_3
    L4_3 = L4_3(L5_3)
    L5_3 = L2_3
    L6_3 = A0_3
    L7_3 = A1_3
    L5_3 = L5_3(L6_3, L7_3)
    if L5_3 then
      L5_3 = L4_3
      L6_3 = A0_3
      L7_3 = A1_3
      L5_3 = L5_3(L6_3, L7_3)
      if L5_3 then
        L5_3 = A1_3.filter
        if L5_3 then
          L5_3 = A1_3.filter
          L6_3 = A0_3
          L7_3 = A1_3
          return L5_3(L6_3, L7_3)
        else
          L5_3 = true
          return L5_3
        end
      end
    end
  end
  
  A1_2.filter_patched = L3_2
end

L5_1.add_default_filters = L6_1
return L5_1
