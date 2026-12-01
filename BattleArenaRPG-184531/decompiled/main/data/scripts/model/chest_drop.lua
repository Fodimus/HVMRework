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
L4_1 = "model.drop_with_arena"
L3_1 = L3_1(L4_1)
L4_1 = {}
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
  L2_2 = A1_2.ds
  A0_2._ds = L2_2
  L2_2 = A1_2.max_item_level
  A0_2._max_level = L2_2
  L2_2 = A1_2.full_amount
  A0_2._full_amount = L2_2
  L2_2 = A1_2.play_along
  A0_2._play_along = L2_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2.drop_type
  L4_2 = L2_1.drop_type
  L4_2 = L4_2.relic
  if L3_2 ~= L4_2 then
    L3_2 = A0_2._max_level
    if L3_2 then
      L3_2 = A1_2.level
      L4_2 = A0_2._max_level
      if L3_2 > L4_2 then
        L3_2 = false
        return L3_2
      end
    end
  end
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.filter_item
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L5_1.filter_item = L6_1

function L6_1(A0_2, A1_2, A2_2)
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
    L6_2.amount = 1
    L4_2(L5_2, L6_2)
    L4_2 = 1
    return L4_2
  end
end

L5_1.generate_hero = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.get_level
  L4_2 = A0_2._level
  if L3_2 > L4_2 then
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_list
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2._ds
    L11_2 = L11_2.heroes
    L12_2 = L10_2.id
    L11_2 = L11_2[L12_2]
    L13_2 = L11_2
    L12_2 = L11_2.is_unlocked
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L12_2 = A0_2._ds
      L12_2 = L12_2.inventory
      L13_2 = L12_2
      L12_2 = L12_2.get_items_count
      L14_2 = L10_2.soul_stone_id
      L12_2 = L12_2(L13_2, L14_2)
      L14_2 = L11_2
      L13_2 = L11_2.get_stones_for_evolve
      L13_2 = L13_2(L14_2)
      if not L13_2 then
        L13_2 = 0
      end
      L13_2 = L13_2 - L12_2
      if L13_2 < 0 then
        L13_2 = L13_2 + 100
      end
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L4_2
      L16_2 = {}
      L16_2.need = L13_2
      L16_2.def = L10_2
      L14_2(L15_2, L16_2)
    else
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
  end
  L6_2 = nil
  L7_2 = next
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A0_2._rand
    L8_2 = L7_2
    L7_2 = L7_2.random_element
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  else
    L7_2 = next
    L8_2 = L4_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.sort
      L8_2 = L4_2
      
      function L9_2(A0_3, A1_3)
        local L2_3, L3_3
        L2_3 = A0_3.need
        L3_3 = A1_3.need
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      
      L7_2(L8_2, L9_2)
      L7_2 = L4_2[1]
      L6_2 = L7_2.def
    end
  end
  if L6_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A1_2
    L9_2 = {}
    L10_2 = L2_1.reward_type
    L10_2 = L10_2.item
    L9_2.type = L10_2
    L10_2 = assert
    L11_2 = L6_2.soul_stone_id
    L10_2 = L10_2(L11_2)
    L9_2.id = L10_2
    L10_2 = A2_2.count
    L9_2.amount = L10_2
    L7_2(L8_2, L9_2)
    L7_2 = 1
    return L7_2
  end
end

L5_1.generate_new_hero_stones = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2.quality
  while true do
    L6_2 = A0_2
    L5_2 = A0_2.generate
    L7_2 = A1_2
    L8_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      break
    end
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "[drop] not generated for "
    L7_2 = L2_1.drop_type
    L7_2 = L7_2._tostring
    L8_2 = A2_2.drop_type
    L7_2 = L7_2[L8_2]
    L8_2 = " with quality "
    L9_2 = tostring
    L10_2 = A2_2.quality
    L9_2 = L9_2(L10_2)
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L5_2(L6_2)
    L5_2 = A2_2.quality
    if L5_2 then
      L5_2 = A2_2.quality
      if 0 < L5_2 then
        L5_2 = A2_2.quality
        L5_2 = L5_2 - 1
        A2_2.quality = L5_2
        L5_2 = A2_2.quality
        L6_2 = math
        L6_2 = L6_2.max
        L7_2 = A3_2
        L8_2 = 1
        L6_2 = L6_2(L7_2, L8_2)
        if L5_2 < L6_2 then
          L5_2 = A0_2._max_level
          if L5_2 < 100 then
            L5_2 = log
            L5_2 = L5_2.warning
            L6_2 = "[drop] increase level limit"
            L7_2 = A0_2._max_level
            L5_2(L6_2, L7_2)
            L5_2 = A0_2._max_level
            L5_2 = L5_2 + 10
            A0_2._max_level = L5_2
            A2_2.quality = L4_2
          else
            L5_2 = log
            L5_2 = L5_2.error
            L6_2 = "[drop] generate failed"
            L5_2(L6_2)
            L5_2 = false
            return L5_2
          end
        end
        L5_2 = log
        L5_2 = L5_2.debug
        L6_2 = "[drop] decrease quality:"
        L7_2 = A2_2.quality
        L5_2(L6_2, L7_2)
    end
    else
      L5_2 = false
      return L5_2
    end
  end
  L5_2 = true
  return L5_2
end

function L7_1(A0_2)
  local L1_2
  if A0_2 then
    L1_2 = A0_2[1]
    if L1_2 then
      return A0_2
    end
  end
  L1_2 = nil
  return L1_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2)
  local L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  L7_2 = A1_2.drop_list
  L8_2 = assert
  L9_2 = L7_2 or L9_2
  if L7_2 then
    L9_2 = next
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
  end
  L10_2 = "empty list configured"
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.level_count
  L8_2 = L8_2[A2_2]
  if not L8_2 then
    L8_2 = A1_2.level_count
    L9_2 = A1_2.level_count
    L9_2 = #L9_2
    L8_2 = L8_2[L9_2]
  end
  L9_2 = L7_1
  L10_2 = A1_2.play_along
  L9_2 = L9_2(L10_2)
  L10_2 = A6_2 or L10_2
  if not A6_2 then
    L10_2 = A0_2.rand
  end
  L11_2 = {}
  L11_2.rand = L10_2
  L12_2 = A0_2.ds
  L11_2.ds = L12_2
  L11_2.max_item_level = A5_2
  L11_2.level = A2_2
  L12_2 = A0_2.exec_time
  L11_2.at = L12_2
  L11_2.full_amount = L8_2
  L11_2.play_along = L9_2
  L12_2 = L5_1
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L13_2 = A1_2.min_variants
  if L13_2 then
    L13_2 = A1_2.min_variants
    if 0 < L13_2 then
      L13_2 = A1_2.min_variants
      if L13_2 then
        goto lbl_47
      end
    end
  end
  L13_2 = 1
  ::lbl_47::
  L14_2 = A1_2.max_variants
  if L14_2 then
    L14_2 = A1_2.max_variants
    if 0 < L14_2 then
      L14_2 = A1_2.max_variants
      if L14_2 then
        goto lbl_57
      end
    end
  end
  L14_2 = 1
  ::lbl_57::
  L16_2 = L10_2
  L15_2 = L10_2.random
  L17_2 = L13_2
  L18_2 = L14_2
  L15_2 = L15_2(L16_2, L17_2, L18_2)
  L16_2 = {}
  L17_2 = false
  L18_2 = A3_2
  L19_2 = "_slot_"
  L20_2 = A1_2.id
  L18_2 = L18_2 .. L19_2 .. L20_2
  L19_2 = A0_2.ds
  L19_2 = L19_2.user
  L19_2 = L19_2.drop_lists
  L20_2 = L19_2
  L19_2 = L19_2.get
  L21_2 = L18_2
  L19_2 = L19_2(L20_2, L21_2)
  if not L19_2 then
    L19_2 = 0
  end
  L19_2 = L19_2 + 1
  L20_2 = #L7_2
  if L19_2 > L20_2 then
    L19_2 = 1
  end
  if 0 < L8_2 then
    L20_2 = 1
    L21_2 = L15_2
    L22_2 = 1
    for L23_2 = L20_2, L21_2, L22_2 do
      L24_2 = assert
      L25_2 = L7_2[L19_2]
      L24_2 = L24_2(L25_2)
      L25_2 = L1_1
      L26_2 = L25_2
      L25_2 = L25_2.get_drop_filter
      L27_2 = L24_2
      L25_2 = L25_2(L26_2, L27_2)
      L26_2 = setmetatable
      L27_2 = {}
      L28_2 = {}
      L28_2.__index = L24_2
      L26_2 = L26_2(L27_2, L28_2)
      L26_2.filter = L25_2
      L27_2 = log
      L27_2 = L27_2.debug
      L28_2 = "[drop]"
      L29_2 = "drop"
      L30_2 = L2_1.drop_type
      L30_2 = L30_2._tostring
      L31_2 = L26_2.drop_type
      L30_2 = L30_2[L31_2]
      L27_2(L28_2, L29_2, L30_2)
      L27_2 = L6_1
      L28_2 = L12_2
      L29_2 = L16_2
      L30_2 = L26_2
      L31_2 = A1_2.min_quality
      L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
      if not L27_2 then
        break
      end
      L17_2 = true
      L27_2 = #L16_2
      if not (L8_2 <= L27_2) and L23_2 ~= L15_2 then
        L19_2 = L19_2 + 1
        L27_2 = #L7_2
        if L19_2 > L27_2 then
          L19_2 = 1
        end
      else
        break
      end
    end
    L20_2 = #L16_2
    if 0 < L20_2 and not L9_2 then
      L20_2 = #L16_2
      L8_2 = L8_2 - L20_2
      L20_2 = 0
      while 0 < L8_2 do
        L21_2 = 1
        L22_2 = A1_2.uniformly
        if L22_2 then
          L20_2 = L20_2 + 1
          L22_2 = #L16_2
          if L20_2 > L22_2 then
            L20_2 = 1
          end
          L21_2 = L20_2
        else
          L23_2 = L10_2
          L22_2 = L10_2.random
          L24_2 = 1
          L25_2 = #L16_2
          L22_2 = L22_2(L23_2, L24_2, L25_2)
          L21_2 = L22_2
        end
        L22_2 = L16_2[L21_2]
        L23_2 = L16_2[L21_2]
        L23_2 = L23_2.amount
        L23_2 = L23_2 + 1
        L22_2.amount = L23_2
        L8_2 = L8_2 - 1
      end
    end
    L20_2 = ipairs
    L21_2 = L16_2
    L20_2, L21_2, L22_2 = L20_2(L21_2)
    for L23_2, L24_2 in L20_2, L21_2, L22_2 do
      L25_2 = table
      L25_2 = L25_2.insert
      L26_2 = A4_2
      L27_2 = L24_2
      L25_2(L26_2, L27_2)
    end
    if L17_2 then
      L20_2 = A0_2.ds
      L20_2 = L20_2.user
      L20_2 = L20_2.drop_lists
      L21_2 = L20_2
      L20_2 = L20_2.set
      L22_2 = L18_2
      L23_2 = L19_2
      L20_2(L21_2, L22_2, L23_2)
    end
  end
end

L4_1.generate_slot_rewards = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
  L3_2 = {}
  L4_2 = assert
  L5_2 = L1_1.chest_types
  L5_2 = L5_2.by_type
  L6_2 = A1_2.type
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.level
  L6_2 = L1_1.get_level
  L7_2 = L4_2.levels
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L6_2.slots
    if L7_2 then
      goto lbl_19
    end
  end
  L7_2 = {}
  ::lbl_19::
  L8_2 = A1_2.mechanics
  L9_2 = A0_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.team
  L9_2 = L9_2.level
  L10_2 = L2_1.drop_level_plus
  L9_2 = L9_2 + L10_2
  L10_2 = log
  L10_2 = L10_2.debug
  L11_2 = "[drop]"
  L12_2 = "generate for"
  L13_2 = A1_2.type
  L14_2 = "level:"
  L15_2 = L5_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L4_2.rewards
  if L10_2 and L5_2 then
    L10_2 = L1_1.get_level_rewards
    L11_2 = L4_2.rewards
    L12_2 = L5_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = ipairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = log
      L16_2 = L16_2.debug
      L17_2 = "[drop]"
      L18_2 = "add static reward"
      L19_2 = L15_2.type
      L20_2 = L15_2.id
      L21_2 = L15_2.amount
      L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
      L16_2 = L15_2.type
      L17_2 = L2_1.reward_type
      L17_2 = L17_2.skin_coins_rnd3
      if L16_2 == L17_2 then
        L16_2 = L5_1
        L17_2 = {}
        L18_2 = A0_2.rand
        L17_2.rand = L18_2
        L18_2 = A0_2.ds
        L17_2.ds = L18_2
        L16_2 = L16_2(L17_2)
        L18_2 = L16_2
        L17_2 = L16_2.generate_skin_coins
        L19_2 = A0_2
        L20_2 = L15_2.amount
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        L18_2 = pairs
        L19_2 = L17_2
        L18_2, L19_2, L20_2 = L18_2(L19_2)
        for L21_2, L22_2 in L18_2, L19_2, L20_2 do
          L23_2 = table
          L23_2 = L23_2.insert
          L24_2 = L10_2
          L25_2 = {}
          L26_2 = L2_1.reward_type
          L26_2 = L26_2[L21_2]
          L25_2.type = L26_2
          L25_2.amount = L22_2
          L23_2(L24_2, L25_2)
        end
      else
        L16_2 = L15_2.type
        L17_2 = L2_1.reward_type
        L17_2 = L17_2.titans_sign_coins_rnd
        if L16_2 == L17_2 then
          L16_2 = L5_1
          L17_2 = {}
          L18_2 = A0_2.rand
          L17_2.rand = L18_2
          L18_2 = A0_2.ds
          L17_2.ds = L18_2
          L16_2 = L16_2(L17_2)
          L18_2 = L16_2
          L17_2 = L16_2.generate_titans_sign_coins_rnd
          L19_2 = L10_2
          L20_2 = {}
          L21_2 = L2_1.drop_type
          L21_2 = L21_2.titans_sign_coins_rnd
          L20_2.drop_type = L21_2
          L21_2 = L15_2.amount
          L20_2.count = L21_2
          L20_2.quality = 1
          L17_2(L18_2, L19_2, L20_2)
        else
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L3_2
          L18_2 = {}
          L19_2 = L15_2.type
          L18_2.type = L19_2
          L19_2 = L15_2.id
          L18_2.id = L19_2
          L19_2 = L15_2.amount
          L18_2.amount = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  L10_2 = L8_2
  L11_2 = A1_2.submechanics
  if not L11_2 then
    L11_2 = ""
  end
  L10_2 = L10_2 .. L11_2
  L11_2 = L4_2.drop_line
  L12_2 = A0_2.ds
  L12_2 = L12_2.user
  L12_2 = L12_2.stats
  L13_2 = L12_2
  L12_2 = L12_2.get_guaranteed_chest_drop_def
  L14_2 = L10_2
  L15_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  if not L12_2 then
    L13_2 = ipairs
    L14_2 = L7_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L1_1.chest_slots
      L18_2 = L18_2.by_id
      L18_2 = L18_2[L17_2]
      L19_2 = log
      L19_2 = L19_2.debug
      L20_2 = "[drop]"
      L21_2 = "slot"
      L22_2 = L18_2.id
      L19_2(L20_2, L21_2, L22_2)
      L19_2 = L18_2.action
      if L19_2 then
        L19_2 = L4_1.slot_action_active
        L20_2 = L18_2.action
        L21_2 = A0_2
        L19_2 = L19_2(L20_2, L21_2)
        if not L19_2 then
          goto lbl_170
        end
      end
      L19_2 = L4_1.generate_slot_rewards
      L20_2 = A0_2
      L21_2 = L18_2
      L22_2 = L5_2
      L23_2 = L8_2
      L24_2 = L3_2
      L25_2 = L9_2
      L26_2 = A1_2.drop_rand
      L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
      ::lbl_170::
    end
  else
    L13_2 = L12_2.slots
    L14_2 = ipairs
    L15_2 = L13_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L1_1.chest_slots
      L19_2 = L19_2.by_id
      L19_2 = L19_2[L18_2]
      L20_2 = L19_2.drop_list
      L21_2 = log
      L21_2 = L21_2.debug
      L22_2 = "[drop]"
      L23_2 = "slot"
      L24_2 = L19_2.id
      L21_2(L22_2, L23_2, L24_2)
      L21_2 = {}
      L22_2 = A0_2.rand
      L21_2.rand = L22_2
      L22_2 = A0_2.ds
      L21_2.ds = L22_2
      L21_2.max_item_level = L9_2
      L21_2.level = L5_2
      L22_2 = A0_2.exec_time
      L21_2.at = L22_2
      L22_2 = L5_1
      L23_2 = L21_2
      L22_2 = L22_2(L23_2)
      L23_2 = L19_2.level_count
      L23_2 = L23_2[L5_2]
      if not L23_2 then
        L23_2 = L19_2.level_count
        L24_2 = L19_2.level_count
        L24_2 = #L24_2
        L23_2 = L23_2[L24_2]
      end
      L24_2 = L0_1.wraptable
      L25_2 = assert
      L26_2 = L20_2[1]
      L25_2 = L25_2(L26_2)
      L26_2 = {}
      L26_2.count = L23_2
      L24_2 = L24_2(L25_2, L26_2)
      L25_2 = log
      L25_2 = L25_2.debug
      L26_2 = "[drop]"
      L27_2 = "drop"
      L28_2 = L2_1.drop_type
      L28_2 = L28_2._tostring
      L29_2 = L24_2.drop_type
      L28_2 = L28_2[L29_2]
      L25_2(L26_2, L27_2, L28_2)
      L25_2 = L6_1
      L26_2 = L22_2
      L27_2 = L3_2
      L28_2 = L24_2
      L29_2 = L19_2.min_quality
      L25_2(L26_2, L27_2, L28_2, L29_2)
    end
  end
  L13_2 = L4_1.add_artifact_item
  L14_2 = A0_2
  L15_2 = L3_2
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.ds
  L13_2 = L13_2.user
  L13_2 = L13_2.stats
  L14_2 = L13_2
  L13_2 = L13_2.on_chest_opened
  L15_2 = L10_2
  L16_2 = L11_2
  L17_2 = L12_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  if A2_2 then
    L13_2 = L4_2.quest_events
    if L13_2 then
      L13_2 = ipairs
      L14_2 = L4_2.quest_events
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L19_2 = A2_2
        L18_2 = A2_2.emmit_quest_event
        L20_2 = L17_2
        L21_2 = {}
        L21_2.count = 1
        L18_2(L19_2, L20_2, L21_2)
      end
    end
  end
  return L3_2
end

L4_1.generate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.artifact
  L3_2 = A0_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.skin_artifact
  L4_2 = nil
  L6_2 = L2_2
  L5_2 = L2_2.is_silent
  L7_2 = A0_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = L2_2.opened_chests
    L5_2 = L5_2 + 1
    L2_2.opened_chests = L5_2
    L5_2 = L2_2.opened_chests
    L6_2 = L2_2.chosen_chest
    if L5_2 == L6_2 then
      L4_2 = true
    end
  else
    L6_2 = L3_2
    L5_2 = L3_2.is_silent
    L7_2 = A0_2.exec_time
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = L3_2.opened_chests
      L5_2 = L5_2 + 1
      L3_2.opened_chests = L5_2
      L5_2 = L3_2.opened_chests
      L6_2 = L3_2.chosen_chest
      if L5_2 == L6_2 then
        L4_2 = true
      end
    end
  end
  if L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = A1_2
    L7_2 = 1
    L8_2 = {}
    L9_2 = L2_1.reward_type
    L9_2 = L9_2.item
    L8_2.type = L9_2
    L9_2 = L1_1.settings
    L9_2 = L9_2.action_artifact_item_id
    L8_2.id = L9_2
    L8_2.amount = 1
    L5_2(L6_2, L7_2, L8_2)
  end
end

L4_1.add_artifact_item = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A0_2 then
    L2_2 = A1_2.ds
    L2_2 = L2_2.actions
    L2_2 = L2_2[A0_2]
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.is_active
      L5_2 = A1_2.exec_time
      L6_2 = A1_2
      return L3_2(L4_2, L5_2, L6_2)
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.slot_action_active = L8_1
return L4_1
