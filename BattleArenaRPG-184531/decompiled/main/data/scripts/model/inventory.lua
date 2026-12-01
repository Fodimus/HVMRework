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
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 == "string" then
    if A0_2 == "0" then
      L1_2 = "any"
      if L1_2 then
        goto lbl_12
      end
    end
    L1_2 = A0_2
    ::lbl_12::
    return L1_2
  end
  L1_2 = "any"
  return L1_2
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = L1_1.craft
  L2_2 = L2_2.by_item_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L3_1.is_craft = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = {}
  end
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_items_count
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2[A1_2]
  if not L7_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 + L5_2
  if L6_2 >= L7_2 then
    L4_2[A1_2] = L7_2
    L8_2 = true
    return L8_2
  end
  L4_2[A1_2] = L6_2
  L7_2 = L7_2 - L6_2
  L9_2 = A0_2
  L8_2 = A0_2.is_craft
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = ipairs
  L10_2 = L8_2.components
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.get_craft_item_available_recursive
    L16_2 = L13_2.id
    L17_2 = L13_2.count
    L17_2 = L17_2 * L7_2
    L18_2 = L4_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    if not L14_2 then
      L14_2 = false
      return L14_2
    end
  end
  L9_2 = true
  return L9_2
end

L3_1.get_craft_item_available_recursive = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_stages_with_item_reward
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L3_2 = L3_2.stages
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_2[L8_2]
    L11_2 = L9_2
    L10_2 = L9_2.is_available
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_unlocked
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = true
        return L10_2
      end
    end
  end
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.get_exercises_with_item_reward
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L5_2 = L5_2.special_stages
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L5_2[L10_2]
    L13_2 = L11_2
    L12_2 = L11_2.is_available
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L13_2 = L11_2
      L12_2 = L11_2.is_unlocked
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = true
        return L12_2
      end
    end
  end
  L6_2 = false
  return L6_2
end

L3_1.can_get_item = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A3_2 or nil
  if not A3_2 then
    L4_2 = {}
  end
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_items_count
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2[A1_2]
  if not L7_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 + L5_2
  if L6_2 >= L7_2 then
    L4_2[A1_2] = L7_2
    L8_2 = true
    return L8_2
  end
  L4_2[A1_2] = L6_2
  L7_2 = L7_2 - L6_2
  L9_2 = A0_2
  L8_2 = A0_2.can_get_item
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = true
    return L8_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.is_craft
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = ipairs
  L10_2 = L8_2.components
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = A0_2
    L14_2 = A0_2.can_get_missed_items_recursive
    L16_2 = L13_2.id
    L17_2 = L13_2.count
    L17_2 = L17_2 * L7_2
    L18_2 = L4_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    if not L14_2 then
      L14_2 = false
      return L14_2
    end
  end
  L9_2 = true
  return L9_2
end

L3_1.can_get_missed_items_recursive = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A4_2 or nil
  if not A4_2 then
    L5_2 = {}
  end
  L6_2 = A3_2 or L6_2
  if not A3_2 then
    L6_2 = 1
  end
  if A1_2 == A2_2 then
    L7_2 = L6_2
    L8_2 = true
    return L7_2, L8_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.get_items_count
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2[A1_2]
  if not L8_2 then
    L8_2 = 0
  end
  L8_2 = L8_2 + L6_2
  if L7_2 >= L8_2 then
    L5_2[A1_2] = L8_2
    L9_2 = 0
    L10_2 = true
    return L9_2, L10_2
  end
  L5_2[A1_2] = L7_2
  L8_2 = L8_2 - L7_2
  L10_2 = A0_2
  L9_2 = A0_2.is_craft
  L11_2 = A1_2
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    L10_2 = 0
    L11_2 = false
    return L10_2, L11_2
  end
  L10_2 = 0
  L11_2 = true
  L12_2 = ipairs
  L13_2 = L9_2.components
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L18_2 = A0_2
    L17_2 = A0_2.check_require_recursive
    L19_2 = L16_2.id
    L20_2 = A2_2
    L21_2 = L16_2.count
    L21_2 = L21_2 * L8_2
    L22_2 = L5_2
    L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    L10_2 = L10_2 + L17_2
    if L11_2 then
      L11_2 = L18_2
    end
  end
  L12_2 = L10_2
  L13_2 = L11_2
  return L12_2, L13_2
end

L3_1.check_require_recursive = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_items_count
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2[A1_2] = L3_2
  L3_2 = 0
  while true do
    L5_2 = A0_2
    L4_2 = A0_2.get_craft_item_available_recursive
    L6_2 = A1_2
    L7_2 = 1
    L8_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    if not L4_2 then
      break
    end
    L3_2 = L3_2 + 1
  end
  return L3_2
end

L3_1.get_craft_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2.components
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_craft_item_available_recursive
    L10_2 = L7_2.id
    L11_2 = L7_2.count
    L12_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    if not L8_2 then
      L8_2 = false
      return L8_2
    end
  end
  L3_2 = true
  return L3_2
end

L3_1.can_craft = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2.components
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_items_count
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2.count
    if L7_2 < L8_2 then
      L7_2 = false
      return L7_2
    end
  end
  L2_2 = true
  return L2_2
end

L3_1.can_craft_direct = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A3_2 or nil
  if not A3_2 then
    L5_2 = {}
  end
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = 1
  end
  L7_2 = A4_2 or L7_2
  if not A4_2 then
    L7_2 = {}
  end
  L9_2 = A0_2
  L8_2 = A0_2.get_items_count
  L10_2 = A1_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L5_2[A1_2]
  if not L9_2 then
    L9_2 = 0
  end
  L9_2 = L9_2 + L6_2
  if L8_2 >= L9_2 then
    L5_2[A1_2] = L9_2
    L10_2 = true
    L11_2 = 0
    L12_2 = L5_2
    L13_2 = L7_2
    return L10_2, L11_2, L12_2, L13_2
  end
  L5_2[A1_2] = L8_2
  L9_2 = L9_2 - L8_2
  L11_2 = A0_2
  L10_2 = A0_2.is_craft
  L12_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L11_2 = false
    return L11_2
  end
  L11_2 = L1_1.craft
  L11_2 = L11_2.by_item_id
  L11_2 = L11_2[A1_2]
  L11_2 = L11_2.price
  L11_2 = L11_2 * L9_2
  L12_2 = table
  L12_2 = L12_2.insert
  L13_2 = L7_2
  L14_2 = {}
  L14_2.item_id = A1_2
  L14_2.count = L9_2
  L15_2 = #L7_2
  L15_2 = L15_2 + 1
  L14_2.order = L15_2
  L12_2(L13_2, L14_2)
  L12_2 = ipairs
  L13_2 = L10_2.components
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L18_2 = A0_2
    L17_2 = A0_2.get_craft_order_recursive
    L19_2 = L16_2.id
    L20_2 = L16_2.count
    L20_2 = L20_2 * L9_2
    L21_2 = L5_2
    L22_2 = L7_2
    L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    if L17_2 then
      L11_2 = L11_2 + L18_2
    else
      L19_2 = false
      return L19_2
    end
  end
  L12_2 = true
  L13_2 = L11_2
  L14_2 = L5_2
  L15_2 = L7_2
  return L12_2, L13_2, L14_2, L15_2
end

L3_1.get_craft_order_recursive = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.get_craft_order_recursive
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if L5_2 then
    L9_2 = table
    L9_2 = L9_2.sort
    L10_2 = L8_2
    
    function L11_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.order
      L3_3 = A1_3.order
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L9_2(L10_2, L11_2)
  end
  L9_2 = L5_2
  L10_2 = L6_2
  L11_2 = L7_2
  L12_2 = L8_2
  return L9_2, L10_2, L11_2, L12_2
end

L3_1.get_craft_order_recursive_sorted = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L3_2 = assert
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = 0
    return L3_2
  end
  L3_2 = L2_2.soul_stone_id
  if L3_2 then
    L3_2 = L2_2.soul_stone_id
    if L3_2 ~= 0 then
      goto lbl_19
    end
  end
  L3_2 = 0
  do return L3_2 end
  ::lbl_19::
  L3_2 = A0_2.items
  L4_2 = L2_2.soul_stone_id
  L3_2 = L3_2[L4_2]
  return L3_2
end

L3_1.get_hero_stones = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.titans_items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L2_2 = not L2_2
  L2_2 = not L2_2
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_titans_items_count
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.items
  L4_2 = tonumber
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = 0
  end
  return L3_2
end

L3_1.get_items_count = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L4_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A2_2 = L3_2
  L3_2 = A0_2.relics
  L4_2 = A2_2
  L5_2 = "_"
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = 0
  end
  return L3_2
end

L3_1.get_relic_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.heroes
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L3_1.get_hero_drop = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.heroes
  L3_2[A1_2] = A2_2
end

L3_1.set_hero_drop = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.pets
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L3_1.get_pet_drop = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L1_1._pets_with_stone
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L5_2 ~= 0 then
      L7_2 = A0_2.items
      L7_2 = L7_2[L5_2]
      if 0 < L7_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L1_2
        L10_2 = {}
        L10_2.stone_id = L5_2
        L10_2.amount = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  return L1_2
end

L3_1.get_all_pets_stone = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = assert
  L5_2 = A3_2
  L4_2(L5_2)
  L4_2 = L1_1.settings
  L4_2 = L4_2.action_artifact_item_id
  if A1_2 == L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.get_command_exec_time
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.root
    L5_2 = L5_2.actions
    L5_2 = L5_2.artifact
    L6_2 = L5_2
    L5_2 = L5_2.is_silent
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.root
    L6_2 = L6_2.actions
    L6_2 = L6_2.skin_artifact
    L7_2 = L6_2
    L6_2 = L6_2.is_silent
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    if L5_2 then
      L7_2 = A0_2.root
      L7_2 = L7_2.actions
      L7_2 = L7_2.artifact
      L8_2 = L7_2
      L7_2 = L7_2.start_active
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
    elseif L6_2 then
      L7_2 = A0_2.root
      L7_2 = L7_2.actions
      L7_2 = L7_2.skin_artifact
      L8_2 = L7_2
      L7_2 = L7_2.start_active
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
    end
    return
  else
    L4_2 = L1_1.settings
    L4_2 = L4_2.campaign_bp_artifact
    if A1_2 == L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.get_command_exec_time
      L4_2 = L4_2(L5_2)
      L5_2 = A0_2.root
      L5_2 = L5_2.campaign_battle_pass
      L6_2 = L5_2
      L5_2 = L5_2.start
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    else
      L4_2 = L1_1.story_event_settings
      L4_2 = L4_2.book_id
      if A1_2 == L4_2 then
        L4_2 = A0_2.root
        L5_2 = L4_2
        L4_2 = L4_2.get_command_exec_time
        L4_2 = L4_2(L5_2)
        L5_2 = A0_2.root
        L5_2 = L5_2.actions
        L5_2 = L5_2.story_event
        L6_2 = L5_2
        L5_2 = L5_2.start
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
    end
  end
  if not A2_2 then
    A2_2 = 1
  end
  if 0 < A2_2 then
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = A2_2
    L6_2 = L2_1.item_count_limit
    L8_2 = A0_2
    L7_2 = A0_2.get_items_count
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2 - L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L1_1.items
    L5_2 = L5_2.by_id
    L6_2 = tonumber
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2[L6_2]
    L6_2 = L5_2.category
    L7_2 = L2_1.item_category_types
    L7_2 = L7_2.soul_stone
    L6_2 = L6_2 == L7_2
    if 0 < L4_2 then
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.get_context
      L7_2 = L7_2(L8_2)
      L7_2 = L7_2.data_storage
      L8_2 = L7_2
      L7_2 = L7_2.add
      L9_2 = "inventory"
      L10_2 = "items"
      L11_2 = A1_2
      L12_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L7_2 = L5_2.category
      L8_2 = L2_1.item_category_types
      L8_2 = L8_2.titan_exp
      if L7_2 == L8_2 then
        L8_2 = A3_2
        L7_2 = A3_2.emmit_quest_event
        L9_2 = "add_titan_exp"
        L10_2 = {}
        L10_2.count = A2_2
        L7_2(L8_2, L9_2, L10_2)
      else
        L7_2 = L5_2.category
        L8_2 = L2_1.item_category_types
        L8_2 = L8_2.titan_spark
        if L7_2 == L8_2 then
          L8_2 = A3_2
          L7_2 = A3_2.emmit_quest_event
          L9_2 = "add_titan_spark"
          L10_2 = {}
          L10_2.count = A2_2
          L7_2(L8_2, L9_2, L10_2)
        end
      end
    end
    if A3_2 and L6_2 then
      L7_2 = A3_2.add_stat_resources
      L8_2 = A3_2.add_stat_resources
      L8_2 = L8_2.soul_stone
      if not L8_2 then
        L8_2 = 0
      end
      L8_2 = L8_2 + A2_2
      L7_2.soul_stone = L8_2
      L8_2 = A3_2
      L7_2 = A3_2.emmit_quest_event
      L9_2 = "event_add_soul_stone"
      L10_2 = {}
      L10_2.count = A2_2
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L1_1
      L8_2 = L7_2
      L7_2 = L7_2.get_hero_with_stone
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L8_2 = require
        L9_2 = "utils.unit_utils"
        L8_2 = L8_2(L9_2)
        L9_2 = L8_2.is_premium
        L10_2 = L7_2.id
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = A3_2
          L9_2 = A3_2.emmit_quest_event
          L11_2 = "add_legend_hero_stone"
          L12_2 = {}
          L12_2.count = A2_2
          L9_2(L10_2, L11_2, L12_2)
        else
          L10_2 = A3_2
          L9_2 = A3_2.emmit_quest_event
          L11_2 = "add_normal_hero_stone"
          L12_2 = {}
          L12_2.count = A2_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
    L7_2 = L5_2.category
    L8_2 = L2_1.item_category_types
    L8_2 = L8_2.pet_soul_stone
    L7_2 = L7_2 == L8_2
    if A3_2 and L7_2 then
      L9_2 = A3_2
      L8_2 = A3_2.emmit_quest_event
      L10_2 = "event_add_pet_soul_stone"
      L11_2 = {}
      L11_2.count = A2_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = L5_2.category
    L9_2 = L2_1.item_category_types
    L9_2 = L9_2.titan_soul_stone
    L8_2 = L8_2 == L9_2
    if A3_2 and L8_2 then
      L9_2 = L1_1
      L10_2 = L9_2
      L9_2 = L9_2.get_titan_with_stone
      L11_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L10_2 = require
        L11_2 = "utils.unit_utils"
        L10_2 = L10_2(L11_2)
        L11_2 = L10_2.is_premium
        L12_2 = L9_2.id
        L11_2 = L11_2(L12_2)
        if not L11_2 then
          L12_2 = A3_2
          L11_2 = A3_2.emmit_quest_event
          L13_2 = "event_add_titan_soul_stone"
          L14_2 = {}
          L14_2.count = A2_2
          L11_2(L12_2, L13_2, L14_2)
        end
      end
    end
  elseif A2_2 < 0 then
    A2_2 = -A2_2
    L5_2 = A0_2
    L4_2 = A0_2.subtract_item
    L6_2 = A1_2
    L7_2 = A2_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.add_item = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = A3_2
  L6_2 = L2_1.item_count_limit
  L8_2 = A0_2
  L7_2 = A0_2.get_relic_count
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2 = L6_2 - L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A3_2 = L4_2
  if 0 < A3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.get_context
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2.data_storage
    L5_2 = L4_2
    L4_2 = L4_2.add
    L6_2 = "inventory"
    L7_2 = "relics"
    L8_2 = A2_2
    L9_2 = "_"
    L10_2 = A1_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.add_relic_to_inventory = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = assert
  L5_2 = A3_2
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_relic_to_inventory
  L6_2 = A1_2
  L7_2 = L4_1
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L8_2 = 1
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L3_1.return_relic = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = assert
  L6_2 = A4_2
  L5_2(L6_2)
  if not A3_2 then
    A3_2 = 1
  end
  L5_2 = L4_1
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  A2_2 = L5_2
  if 0 < A3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.add_relic_to_inventory
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L6_2 = A4_2
    L5_2 = A4_2.emmit_quest_event
    L7_2 = "event_add_relic"
    L8_2 = {}
    L8_2.count = A3_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = L1_1.relics
    L5_2 = L5_2.by_id
    L5_2 = L5_2[A1_2]
    if L5_2 then
      L6_2 = L5_2.quality
      if 5 <= L6_2 then
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.get_context
        L6_2 = L6_2(L7_2)
        L6_2 = L6_2.data_storage
        L7_2 = L6_2
        L6_2 = L6_2.add
        L8_2 = "user"
        L9_2 = "stats"
        L10_2 = "has_orange_relic"
        L11_2 = 1
        L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
      end
    end
  elseif A3_2 < 0 then
    A3_2 = -A3_2
    L6_2 = A0_2
    L5_2 = A0_2.subtract_relic
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.add_relic = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.subtract
  L5_2 = "inventory"
  L6_2 = "items"
  L7_2 = A1_2
  L8_2 = A2_2 or L8_2
  if not A2_2 then
    L8_2 = 1
  end
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.subtract_item = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L4_1
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A2_2 = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.get_context
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.subtract
  L6_2 = "inventory"
  L7_2 = "relics"
  L8_2 = A2_2
  L9_2 = "_"
  L10_2 = A1_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L9_2 = A3_2 or L9_2
  if not A3_2 then
    L9_2 = 1
  end
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L3_1.subtract_relic = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = A0_2.collection
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.get_context
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.data_storage
    L7_2 = L6_2
    L6_2 = L6_2.subtract
    L8_2 = "inventory"
    L9_2 = "collection"
    L10_2 = L4_2
    L11_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L3_1.clean_collection = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = "inventory"
  L6_2 = "collection"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.add_collection_item = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.subtract
  L5_2 = "inventory"
  L6_2 = "collection"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.subtract_collection_item = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = "inventory"
  L6_2 = "cyber"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.add_cyber_item = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.subtract
  L5_2 = "inventory"
  L6_2 = "cyber"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.subtract_cyber_item = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = A0_2.cyber
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.get_context
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.data_storage
    L7_2 = L6_2
    L6_2 = L6_2.subtract
    L8_2 = "inventory"
    L9_2 = "cyber"
    L10_2 = L4_2
    L11_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L3_1.clean_cyber = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.category
  L3_2 = L2_1.item_category_types
  L3_2 = L3_2.soul_stone
  if L2_2 ~= L3_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_with_stone
  L4_2 = A1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.heroes
    L4_2 = L2_2.id
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2.stars
    L5_2 = L2_1.max_unit_stars
    if L4_2 ~= L5_2 then
      L4_2 = false
      return L4_2
    end
  end
  L3_2 = true
  return L3_2
end

L3_1.is_max_evolved_hero_soul_stone = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L1_1.hero_equipment_slots
  L4_2 = L4_2.by_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.ranks
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = 1
      L14_2 = L2_1.hero_equipment_slots
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L17_2 = "equip"
        L18_2 = L16_2
        L19_2 = "_id"
        L17_2 = L17_2 .. L18_2 .. L19_2
        L17_2 = L12_2[L17_2]
        L18_2 = A1_2.id
        if L17_2 == L18_2 then
          L18_2 = L1_1.units
          L18_2 = L18_2.by_id
          L18_2 = L18_2[L6_2]
          if L18_2 then
            L19_2 = L1_1
            L20_2 = L19_2
            L19_2 = L19_2.is_hero_disabled
            L21_2 = L18_2
            L19_2 = L19_2(L20_2, L21_2)
            if not L19_2 then
              L19_2 = table
              L19_2 = L19_2.insert
              L20_2 = L2_2
              L21_2 = {}
              L21_2.info = L18_2
              L21_2.id = L6_2
              L21_2.rank = L11_2
              L19_2(L20_2, L21_2)
          end
          else
            L19_2 = log
            L19_2 = L19_2.warning
            L20_2 = "info for hero_id "
            L21_2 = L6_2
            L22_2 = " is missing"
            L20_2 = L20_2 .. L21_2 .. L22_2
            L19_2(L20_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  L4_2 = L0_1.filter
  L5_2 = L2_2
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_3.id
    L2_3 = ":"
    L3_3 = A0_3.rank
    L1_3 = L1_3 .. L2_3 .. L3_3
    L1_3 = L3_2[L1_3]
    L1_3 = rawset
    L2_3 = L3_2
    L3_3 = A0_3.id
    L4_3 = ":"
    L5_3 = A0_3.rank
    L3_3 = L3_3 .. L4_3 .. L5_3
    L4_3 = true
    L1_3 = not L1_3 and L1_3
    return L1_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.rank
    L3_3 = A1_3.rank
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  return L2_2
end

L3_1.get_heroes_for_item = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L1_1.craft
  L4_2 = L4_2.by_item_id
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.components
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.id
      L14_2 = A1_2.id
      if L13_2 == L14_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L2_2
        L15_2 = {}
        L15_2.info = L7_2
        L15_2.id = L6_2
        L16_2 = L1_1.items
        L16_2 = L16_2.by_id
        L16_2 = L16_2[L6_2]
        L15_2.item = L16_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L3_2 = {}
  L4_2 = L0_1.filter
  L5_2 = L2_2
  
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.id
    L1_3 = L3_2[L1_3]
    L1_3 = rawset
    L2_3 = L3_2
    L3_3 = A0_3.id
    L4_3 = true
    L1_3 = not L1_3 and L1_3
    return L1_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L2_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.item
    L2_3 = L2_3.level
    L3_3 = A1_3.item
    L3_3 = L3_3.level
    if L2_3 == L3_3 then
      L2_3 = A0_3.id
      L3_3 = A1_3.id
    end
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  return L2_2
end

L3_1.get_crafts_for_item = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = L1_1.items
  L2_2 = L2_2.by_category
  L3_2 = L2_1.item_category_types
  L3_2 = L3_2.garbage
  L2_2 = L2_2[L3_2]
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_items_count
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    if 0 < L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = {}
      L12_2 = L7_2.id
      L11_2.id = L12_2
      L11_2.count = L8_2
      L11_2.def = L7_2
      L12_2 = L2_1.item_category_types
      L12_2 = L12_2.garbage
      L11_2.category = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  return L1_2
end

L3_1.get_sell_items = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L1_1.items
  L2_2 = L2_2.by_category
  L2_2 = L2_2[A1_2]
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_items_count
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    if 0 < L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.has_items_in_category = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = nil
  L2_2 = pairs
  L3_2 = A0_2.relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.relics
    L7_2 = L7_2.by_id
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2[L8_2]
    if L7_2 then
      if L1_2 then
        L8_2 = L7_2.level
        if not (L1_2 > L8_2) then
          goto lbl_20
        end
      end
      L1_2 = L7_2.level
    end
    ::lbl_20::
  end
  return L1_2
end

L3_1.get_relic_min_level = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2
  L3_2 = "^(.+)_(%d+)$"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = tonumber
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2
  return L3_2, L4_2
end

L3_1.parse_relic = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L3_1.parse_relic
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if L7_2 then
      L9_2 = L1_1.relics
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L1_2
        L12_2 = {}
        L12_2.id = L7_2
        L13_2 = L4_1
        L14_2 = L8_2
        L13_2 = L13_2(L14_2)
        L12_2.tag = L13_2
        L12_2.def = L9_2
        L12_2.count = L6_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L1_2
end

L3_1.get_relics = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2.relics
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L4_2
    L8_2 = "^(.+)_(%d+)$"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 and L7_2 then
      L8_2 = tonumber
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = L1_1.relics
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L8_2]
      if L9_2 then
        L10_2 = true
        return L10_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.has_relics = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.avatars
  L2_2[A1_2] = 1
end

L3_1.add_avatar = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.avatars
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2 == 1
  return L2_2
end

L3_1.has_avatar = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = string
    L7_2 = L7_2.match
    L8_2 = L5_2
    L9_2 = "^(.+)_(%d+)$"
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    if L7_2 and L8_2 then
      L9_2 = tonumber
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = L1_1.relics
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L9_2]
      if L10_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L1_2
        L13_2 = L9_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.relics
    L8_2 = "0_"
    L9_2 = L6_2
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L8_2 = A0_2.relics
    L9_2 = "0_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L8_2[L9_2] = 0
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.get_context
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2.data_storage
    L9_2 = L8_2
    L8_2 = L8_2.add
    L10_2 = "inventory"
    L11_2 = "relics"
    L12_2 = "any_"
    L13_2 = L6_2
    L12_2 = L12_2 .. L13_2
    L13_2 = L7_2
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
end

L3_1.fix_relics = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.relics
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.parse_relic
    L9_2 = L6_2
    L8_2, L9_2 = L8_2(L9_2)
    if L8_2 then
      L10_2 = L1_1.relics
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L8_2]
      if L10_2 then
        L11_2 = L10_2.skill_id
        L12_2 = A1_2.skill_id
        if L11_2 == L12_2 then
          L11_2 = true
          return L11_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.has_same_relic = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = tostring
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = "_"
  L4_2 = tostring
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L2_2 = L2_2 .. L3_2 .. L4_2
  return L2_2
end

L3_1.fill_rune_name = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = assert
  L6_2 = A4_2
  L5_2(L6_2)
  if not A3_2 then
    A3_2 = 1
  end
  if not A2_2 or A2_2 == 0 then
    A2_2 = 1
  end
  if 0 < A3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.add_rune_to_inventory
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L10_2 = A4_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  elseif A3_2 < 0 then
    A3_2 = -A3_2
    L6_2 = A0_2
    L5_2 = A0_2.subtract_rune
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.add_rune = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = A3_2
  L7_2 = L2_1.item_count_limit
  L9_2 = A0_2
  L8_2 = A0_2.get_rune_count
  L10_2 = A1_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2 = L7_2 - L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A3_2 = L5_2
  if 0 < A3_2 then
    L5_2 = L3_1.fill_rune_name
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.get_context
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.data_storage
    L7_2 = L6_2
    L6_2 = L6_2.add
    L8_2 = "inventory"
    L9_2 = "runes"
    L10_2 = L5_2
    L11_2 = A3_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    if A4_2 then
      L6_2 = A4_2.add_used_rune
      if not L6_2 then
        L6_2 = L1_1.runes
        L6_2 = L6_2.by_id
        L6_2 = L6_2[A1_2]
        L8_2 = A4_2
        L7_2 = A4_2.emmit_quest_event
        L9_2 = "event_rune_add_"
        L10_2 = L6_2.quality
        L9_2 = L9_2 .. L10_2
        L10_2 = {}
        L10_2.count = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

L3_1.add_rune_to_inventory = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L3_1.fill_rune_name
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.runes
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = 0
  end
  return L4_2
end

L3_1.get_rune_count = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L3_1.fill_rune_name
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.get_context
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.data_storage
  L6_2 = L5_2
  L5_2 = L5_2.subtract
  L7_2 = "inventory"
  L8_2 = "runes"
  L9_2 = L4_2
  L10_2 = A3_2 or L10_2
  if not A3_2 then
    L10_2 = 1
  end
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L3_1.subtract_rune = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = string
  L1_2 = L1_2.match
  L2_2 = A0_2
  L3_2 = "^(.+)_(%d+)$"
  L1_2, L2_2 = L1_2(L2_2, L3_2)
  if not L1_2 or not L2_2 then
    L3_2 = nil
    L4_2 = nil
    return L3_2, L4_2
  end
  L3_2 = tonumber
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L4_2 = tonumber
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = 1
  end
  return L3_2, L4_2
end

L3_1.parse_rune = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.runes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L3_1.parse_rune
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if L7_2 then
      L9_2 = L1_1.runes
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L1_2
        L12_2 = {}
        L12_2.id = L7_2
        L12_2.def = L9_2
        L12_2.count = L6_2
        L12_2.level = L8_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L1_2
end

L3_1.get_runes = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.filter
  L4_2 = L2_2
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.type
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L3_1.get_runes_by_type = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.clanwar_buff
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = {}
    L10_2 = tonumber
    L11_2 = L5_2
    L10_2 = L10_2(L11_2)
    L9_2.id = L10_2
    L10_2 = tonumber
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L9_2.amount = L10_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L3_1.get_clanwar_buffs = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = A0_2.clanwar_buff
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.get_context
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.data_storage
    L7_2 = L6_2
    L6_2 = L6_2.subtract
    L8_2 = "inventory"
    L9_2 = "clanwar_buff"
    L10_2 = L4_2
    L11_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L3_1.clean_clanwar_buff = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = "inventory"
  L6_2 = "clanwar_buff"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.add_clanwar_buff = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.subtract
  L5_2 = "inventory"
  L6_2 = "clanwar_buff"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.subtract_clanwar_buff = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.clanwar_buff
  L3_2 = tostring
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L3_1.get_clanwar_buff_count = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.titans
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L3_1.get_titan_drop = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.titans_items
  L3_2 = tonumber
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = 0
  end
  return L2_2
end

L3_1.get_titans_items_count = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.get_context
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.subtract
  L6_2 = "inventory"
  L7_2 = "titans_items"
  L8_2 = A2_2
  L9_2 = A3_2 or L9_2
  if not A3_2 then
    L9_2 = 1
  end
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  if A1_2 then
    L5_2 = A1_2
    L4_2 = A1_2.emmit_quest_event
    L6_2 = "spend_titan_fragment"
    L7_2 = {}
    L7_2.count = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.subtract_titans_item = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A2_2 then
    A2_2 = 1
  end
  if 0 < A2_2 then
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = A2_2
    L6_2 = L2_1.item_count_limit
    L8_2 = A0_2
    L7_2 = A0_2.get_titans_items_count
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2 - L7_2
    L4_2 = L4_2(L5_2, L6_2)
    if 0 < L4_2 then
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.get_context
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2.data_storage
      L6_2 = L5_2
      L5_2 = L5_2.add
      L7_2 = "inventory"
      L8_2 = "titans_items"
      L9_2 = A1_2
      L10_2 = L4_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      L5_2 = L1_1.titans_items
      L5_2 = L5_2.by_id
      L6_2 = tonumber
      L7_2 = A1_2
      L6_2 = L6_2(L7_2)
      L5_2 = L5_2[L6_2]
      L6_2 = L5_2.category
      L7_2 = L2_1.item_category_types
      L7_2 = L7_2.titan_fragment
      if L6_2 == L7_2 then
        L7_2 = A3_2
        L6_2 = A3_2.emmit_quest_event
        L8_2 = "add_titan_fragment"
        L9_2 = {}
        L9_2.count = A2_2
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  elseif A2_2 < 0 then
    A2_2 = -A2_2
    L5_2 = A0_2
    L4_2 = A0_2.subtract_titans_item
    L6_2 = A3_2
    L7_2 = A1_2
    L8_2 = A2_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

L3_1.add_titans_item = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L1_1._titans_fragments_to_craft_map
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2[1]
  L3_2 = L1_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L1_1.titans_items_evolve
  L4_2 = L4_2.by_id
  L5_2 = L3_2.min_star
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.quality
  L5_2 = L5_2.by_id
  L6_2 = L3_2.quality
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L6_2 = L4_2.quality
    L6_2 = L6_2.by_id_sorted
    L7_2 = L4_2.quality
    L7_2 = L7_2.by_id_sorted
    L7_2 = #L7_2
    L5_2 = L6_2[L7_2]
  end
  L6_2 = {}
  L6_2.info = L5_2
  L6_2.item_id = L2_2
  L6_2.item = L3_2
  return L6_2
end

L3_1.get_titan_craft_item_for_fragment = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.add
  L5_2 = "inventory"
  L6_2 = "festive_items"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.add_festive_item = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A2_2 then
    A2_2 = 1
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.get_context
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.subtract
  L5_2 = "inventory"
  L6_2 = "festive_items"
  L7_2 = tostring
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L8_2 = A2_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.subtract_festive_item = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.festive_items
  L2_2 = L2_2[A1_2]
  L3_2 = tonumber
  L4_2 = L2_2
  return L3_2(L4_2)
end

L3_1.get_festive_item_count = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.festive_items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.festive_items
    L6_2[L4_2] = 0
  end
end

L3_1.clear_festive_items = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.titans_runes
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L3_1.parse_rune
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if L7_2 then
      L9_2 = L1_1.titans_runes
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L1_2
        L12_2 = {}
        L12_2.id = L7_2
        L12_2.def = L9_2
        L12_2.count = L6_2
        L12_2.level = L8_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L1_2
end

L3_1.titans_get_runes = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.titans_get_runes
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.filter
  L4_2 = L2_2
  
  function L5_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.type
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L3_1.get_titans_runes_by_type = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L3_1.fill_rune_name
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.titans_runes
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = 0
  end
  return L4_2
end

L3_1.get_titans_rune_count = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = A3_2
  L7_2 = L2_1.item_count_limit
  L9_2 = A0_2
  L8_2 = A0_2.get_rune_count
  L10_2 = A1_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2 = L7_2 - L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A3_2 = L5_2
  if 0 < A3_2 then
    L5_2 = L3_1.fill_rune_name
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.get_context
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.data_storage
    L7_2 = L6_2
    L6_2 = L6_2.add
    L8_2 = "inventory"
    L9_2 = "titans_runes"
    L10_2 = L5_2
    L11_2 = A3_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    if A4_2 then
      L6_2 = A4_2.add_used_rune
      if not L6_2 then
        L6_2 = L1_1.titans_runes
        L6_2 = L6_2.by_id
        L6_2 = L6_2[A1_2]
        L8_2 = A4_2
        L7_2 = A4_2.emmit_quest_event
        L9_2 = "event_titans_rune_add_"
        L10_2 = L6_2.quality
        L9_2 = L9_2 .. L10_2
        L10_2 = {}
        L10_2.count = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

L3_1.add_titans_rune_to_inventory = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L3_1.fill_rune_name
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.get_context
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.data_storage
  L6_2 = L5_2
  L5_2 = L5_2.subtract
  L7_2 = "inventory"
  L8_2 = "titans_runes"
  L9_2 = L4_2
  L10_2 = A3_2 or L10_2
  if not A3_2 then
    L10_2 = 1
  end
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L3_1.subtract_titans_rune = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = assert
  L6_2 = A4_2
  L5_2(L6_2)
  if not A3_2 then
    A3_2 = 1
  end
  if not A2_2 or A2_2 == 0 then
    A2_2 = 1
  end
  if 0 < A3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.add_titans_rune_to_inventory
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L10_2 = A4_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  elseif A3_2 < 0 then
    A3_2 = -A3_2
    L6_2 = A0_2
    L5_2 = A0_2.subtract_titans_rune
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.add_titans_rune = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.titans_relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L3_1.parse_relic
    L8_2 = L5_2
    L7_2, L8_2 = L7_2(L8_2)
    if L7_2 then
      L9_2 = L1_1.titans_relics
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L7_2]
      if L9_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L1_2
        L12_2 = {}
        L12_2.id = L7_2
        L13_2 = L4_1
        L14_2 = L8_2
        L13_2 = L13_2(L14_2)
        L12_2.tag = L13_2
        L12_2.def = L9_2
        L12_2.count = L6_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L1_2
end

L3_1.get_titans_relics = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = pairs
  L2_2 = A0_2.titans_relics
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = string
    L6_2 = L6_2.match
    L7_2 = L4_2
    L8_2 = "^(.+)_(%d+)$"
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 and L7_2 then
      L8_2 = tonumber
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = L1_1.titans_relics
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L8_2]
      if L9_2 then
        L10_2 = true
        return L10_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

L3_1.has_titans_relics = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.titans_relics
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.parse_relic
    L9_2 = L6_2
    L8_2, L9_2 = L8_2(L9_2)
    if L8_2 then
      L10_2 = L1_1.titans_relics
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L8_2]
      if L10_2 then
        L11_2 = L10_2.skill_id
        L12_2 = A1_2.skill_id
        if L11_2 == L12_2 then
          L11_2 = true
          return L11_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L3_1.has_same_titans_relic = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L4_1
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  A2_2 = L3_2
  L3_2 = A0_2.titans_relics
  L4_2 = A2_2
  L5_2 = "_"
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L3_2 = 0
  end
  return L3_2
end

L3_1.get_titans_relic_count = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = nil
  L2_2 = pairs
  L3_2 = A0_2.titans_relics
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.relics
    L7_2 = L7_2.by_id
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2[L8_2]
    if L7_2 then
      if L1_2 then
        L8_2 = L7_2.level
        if not (L1_2 > L8_2) then
          goto lbl_20
        end
      end
      L1_2 = L7_2.level
    end
    ::lbl_20::
  end
  return L1_2
end

L3_1.get_titans_relic_min_level = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = assert
  L6_2 = A4_2
  L5_2(L6_2)
  if not A3_2 then
    A3_2 = 1
  end
  L5_2 = L4_1
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  A2_2 = L5_2
  if 0 < A3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.add_titans_relic_to_inventory
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L6_2 = A4_2
    L5_2 = A4_2.emmit_quest_event
    L7_2 = "event_add_titans_relic"
    L8_2 = {}
    L8_2.count = A3_2
    L5_2(L6_2, L7_2, L8_2)
  elseif A3_2 < 0 then
    A3_2 = -A3_2
    L6_2 = A0_2
    L5_2 = A0_2.subtract_titans_relic
    L7_2 = A1_2
    L8_2 = A2_2
    L9_2 = A3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.add_titans_relic = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L4_1
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A2_2 = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.get_context
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.data_storage
  L5_2 = L4_2
  L4_2 = L4_2.subtract
  L6_2 = "inventory"
  L7_2 = "titans_relics"
  L8_2 = A2_2
  L9_2 = "_"
  L10_2 = A1_2
  L8_2 = L8_2 .. L9_2 .. L10_2
  L9_2 = A3_2 or L9_2
  if not A3_2 then
    L9_2 = 1
  end
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L3_1.subtract_titans_relic = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = math
  L4_2 = L4_2.min
  L5_2 = A3_2
  L6_2 = L2_1.item_count_limit
  L8_2 = A0_2
  L7_2 = A0_2.get_titans_relic_count
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2 = L6_2 - L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A3_2 = L4_2
  if 0 < A3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.get_context
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2.data_storage
    L5_2 = L4_2
    L4_2 = L4_2.add
    L6_2 = "inventory"
    L7_2 = "titans_relics"
    L8_2 = A2_2
    L9_2 = "_"
    L10_2 = A1_2
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end

L3_1.add_titans_relic_to_inventory = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = assert
  L5_2 = A3_2
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_titans_relic_to_inventory
  L6_2 = A1_2
  L7_2 = L4_1
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L8_2 = 1
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L3_1.return_titans_relic = L5_1
return L3_1
