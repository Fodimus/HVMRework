local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.hero_equip_class"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.hero_info.hero_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.pets.pet_modal"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "can_improve_base"

function L9_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_advices
  L1_2(L2_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_lvlup
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_evolve
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_improve_skills
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_wear_equip
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_enchant
  L1_2(L2_2)
end

L8_1.setup_advices = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "button_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  L3_2 = L2_2.height
  L4_2 = L2_2.textSize
  L5_2 = L4_2.width
  L5_2 = L5_2 + 8
  L4_2.width = L5_2
  L5_2 = L4_2.height
  L5_2 = L5_2 + 4
  L4_2.height = L5_2
  L2_2.size = L4_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L2_2.left
  L7_2 = L2_2.top
  L8_2 = L2_2.height
  L8_2 = L3_2 - L8_2
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.position = L5_2
end

L8_1.enable_block = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.pet_check_lvlup
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hero_check_lvlup
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
end

L8_1.unit_check_lvlup = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.level
  if L2_2 then
    L2_2 = A1_2.exp
    if L2_2 then
      L2_2 = A1_2.level
      L3_2 = L2_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.get_hero_level_limit
      L3_2 = L3_2(L4_2)
      if L2_2 < L3_2 then
        L2_2 = L3_1.hero_levels
        L2_2 = L2_2.by_level
        L3_2 = A1_2.level
        L2_2 = L2_2[L3_2]
        L2_2 = L2_2.exp
        L3_2 = A1_2.exp
        L3_2 = L2_2 - L3_2
        L3_2 = L3_2 + 1
        L4_2 = L3_1.items
        L4_2 = L4_2.by_category
        L5_2 = L4_1.item_category_types
        L5_2 = L5_2.exp
        L4_2 = L4_2[L5_2]
        L5_2 = 0
        L6_2 = pairs
        L7_2 = L4_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = L2_1.instance
          L11_2 = L11_2.model
          L11_2 = L11_2.inventory
          L12_2 = L11_2
          L11_2 = L11_2.get_items_count
          L13_2 = L10_2.id
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = L10_2.exp
          L12_2 = L11_2 * L12_2
          L5_2 = L5_2 + L12_2
        end
        if L3_2 <= L5_2 then
          L7_2 = A0_2
          L6_2 = A0_2.enable_block
          L8_2 = "lvlup"
          L6_2(L7_2, L8_2)
          L6_2 = A1_2.id
          A0_2.lvlup_hero_id = L6_2
          L6_2 = true
          return L6_2
        end
      end
    end
  end
end

L8_1.hero_check_lvlup = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.level
  if L2_2 then
    L2_2 = A1_2.exp
    if L2_2 then
      L2_2 = A1_2.level
      L3_2 = L2_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.get_pet_level_limit
      L3_2 = L3_2(L4_2)
      if L2_2 < L3_2 then
        L2_2 = L3_1.pets_levels
        L2_2 = L2_2.by_level
        L3_2 = A1_2.level
        L2_2 = L2_2[L3_2]
        L2_2 = L2_2.exp
        L3_2 = A1_2.exp
        L3_2 = L2_2 - L3_2
        L3_2 = L3_2 + 1
        L4_2 = L3_1.items
        L4_2 = L4_2.by_category
        L5_2 = L4_1.item_category_types
        L5_2 = L5_2.exp
        L4_2 = L4_2[L5_2]
        L5_2 = 0
        L6_2 = pairs
        L7_2 = L4_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = L2_1.instance
          L11_2 = L11_2.model
          L11_2 = L11_2.inventory
          L12_2 = L11_2
          L11_2 = L11_2.get_items_count
          L13_2 = L10_2.id
          L11_2 = L11_2(L12_2, L13_2)
          L12_2 = L10_2.exp
          L12_2 = L11_2 * L12_2
          L5_2 = L5_2 + L12_2
        end
        if L3_2 <= L5_2 then
          L7_2 = A0_2
          L6_2 = A0_2.enable_block
          L8_2 = "lvlup"
          L6_2(L7_2, L8_2)
          L6_2 = A1_2.id
          A0_2.lvlup_hero_id = L6_2
          L6_2 = true
          return L6_2
        end
      end
    end
  end
end

L8_1.pet_check_lvlup = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = A1_2.stars
    if L2_2 then
      L2_2 = A1_2.stars
      L3_2 = L4_1.max_pet_stars
      if L2_2 < L3_2 then
        L3_2 = A0_2
        L2_2 = A0_2.enable_block
        L4_2 = "evolve"
        L2_2(L3_2, L4_2)
        L2_2 = A1_2.id
        A0_2.evolve_hero_id = L2_2
        L2_2 = true
        return L2_2
      end
    end
  else
    L2_2 = A1_2.stars
    if L2_2 then
      L2_2 = A1_2.stars
      L3_2 = L4_1.max_unit_stars
      if L2_2 < L3_2 then
        L3_2 = A0_2
        L2_2 = A0_2.enable_block
        L4_2 = "evolve"
        L2_2(L3_2, L4_2)
        L2_2 = A1_2.id
        A0_2.evolve_hero_id = L2_2
        L2_2 = true
        return L2_2
      end
    end
  end
end

L8_1.unit_check_evolve = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = false
    return L2_2
  else
    L2_2 = A1_2.level
    if L2_2 then
      L2_2 = A1_2.hero_model
      L3_2 = L2_2
      L2_2 = L2_2.has_skill_for_upgrade
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      if L2_2 then
        L6_2 = A0_2
        L5_2 = A0_2.enable_block
        L7_2 = "improve"
        L5_2(L6_2, L7_2)
        L5_2 = A1_2.id
        A0_2.improve_hero_id = L5_2
        L5_2 = true
        return L5_2
      end
    end
  end
end

L8_1.unit_check_improve_skills = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit_type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.pet_check_wear_equip
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  else
    L2_2 = A1_2.unit_type
    L3_2 = L4_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.titan_check_wear_equip
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    else
      L3_2 = A0_2
      L2_2 = A0_2.hero_check_wear_equip
      L4_2 = A1_2
      return L2_2(L3_2, L4_2)
    end
  end
end

L8_1.unit_check_wear_equip = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_or_can_find_equip_for_titan
  L4_2 = A1_2.hero_model
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.enable_block
    L5_2 = "wear"
    L3_2(L4_2, L5_2)
    L3_2 = A1_2.id
    A0_2.wear_hero_id = L3_2
    L3_2 = true
    return L3_2
  end
end

L8_1.titan_check_wear_equip = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_or_can_find_equip_for_hero
  L4_2 = A1_2.hero_model
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.enable_block
    L5_2 = "wear"
    L3_2(L4_2, L5_2)
    L3_2 = A1_2.id
    A0_2.wear_hero_id = L3_2
    L3_2 = true
    return L3_2
  end
end

L8_1.hero_check_wear_equip = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L3_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.get_all_pets_stones
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.pet_fragments
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.stone_id
    L11_2 = L2_2.soul_stone_id
    if L10_2 ~= L11_2 then
      L10_2 = L9_2.amount
      L4_2 = L4_2 + L10_2
    end
  end
  L5_2 = A1_2.hero_model
  L6_2 = L5_2
  L5_2 = L5_2.find_wear_equip
  L5_2 = L5_2(L6_2)
  if L5_2 and L4_2 >= L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.enable_block
    L8_2 = "wear"
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.id
    A0_2.wear_hero_id = L6_2
    L6_2 = true
    return L6_2
  end
end

L8_1.pet_check_wear_equip = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.type
  L3_2 = L4_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = false
    return L2_2
  else
    L2_2 = L2_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.user
    L3_2 = L2_2
    L2_2 = L2_2.check_area_unlock
    L4_2 = "enhance"
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      return
    end
    L2_2 = 1
    L3_2 = 6
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = A1_2.hero_model
      L7_2 = L6_2
      L6_2 = L6_2.get_equip_id
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 ~= 0 then
        L7_2 = L5_1.getTotalExp
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        L8_2 = A1_2.hero_model
        L9_2 = L8_2
        L8_2 = L8_2.get_equip_exp
        L10_2 = L5_2
        L8_2 = L8_2(L9_2, L10_2)
        if L7_2 > L8_2 then
          L10_2 = A0_2
          L9_2 = A0_2.enable_block
          L11_2 = "enchant"
          L9_2(L10_2, L11_2)
          A0_2.enchant_chosen_hero = A1_2
          L9_2 = true
          return L9_2
        end
      end
    end
  end
end

L8_1.unit_check_enchant = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = pairs
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.pets
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L3_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L5_2
    L14_2 = L11_2.id
    L12_2(L13_2, L14_2)
  end
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = L11_2.id
    L12_2(L13_2, L14_2)
  end
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L3_1.units
    L1_3 = L1_3.by_id
    L1_3 = L1_3[A0_3]
    L2_3 = L1_3.unit_type
    L3_3 = L4_1.unit_type
    L3_3 = L3_3.pet
    if L2_3 == L3_3 then
      L2_3 = L7_1
      L3_3 = L6_2
      L4_3 = A0_3
      return L2_3(L3_3, L4_3)
    else
      L2_3 = L6_1
      L3_3 = L5_2
      L4_3 = A0_3
      return L2_3(L3_3, L4_3)
    end
  end
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = L7_2
    L1_3 = A1_2
    L0_3 = L0_3(L1_3)
    L1_3 = A2_2
    L0_3.need_pointer = L1_3
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L10_2 = A0_2
  L9_2 = A0_2.plan_to_open
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

L8_1.open_hero_info = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2
  L2_2()
end

L8_1.plan_to_open = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = "button_click"
  L4_2 = A0_2.mechanics
  L5_2 = "_link"
  L4_2 = L4_2 .. L5_2
  L2_2.k1 = L4_2
  L2_2.k2 = A1_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L8_1.send_click_stat = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.send_click_stat
  L3_2 = "lvlup"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = A0_2.lvlup_hero_id
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.open_hero_info
    L3_2 = A0_2.lvlup_hero_id
    L4_2 = "exp"
    L1_2(L2_2, L3_2, L4_2)
  end
end

L8_1.on_button_lvlup_MouseButtonClick = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.send_click_stat
  L3_2 = "evolve"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = A0_2.evolve_hero_id
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.open_hero_info
    L3_2 = A0_2.evolve_hero_id
    L4_2 = "evolve"
    L1_2(L2_2, L3_2, L4_2)
  end
end

L8_1.on_button_evolve_MouseButtonClick = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.send_click_stat
  L3_2 = "skill_improve"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = A0_2.improve_hero_id
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.open_hero_info
    L3_2 = A0_2.improve_hero_id
    L4_2 = "skill"
    L1_2(L2_2, L3_2, L4_2)
  end
end

L8_1.on_button_improve_MouseButtonClick = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.send_click_stat
  L3_2 = "wear"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  A0_2.retry = false
  L1_2 = A0_2.wear_hero_id
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.open_hero_info
    L3_2 = A0_2.wear_hero_id
    L4_2 = "equip"
    L1_2(L2_2, L3_2, L4_2)
  end
end

L8_1.on_button_wear_MouseButtonClick = L9_1

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.send_click_stat
  L3_2 = "enchant"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = A0_2.enchant_chosen_hero
  if L1_2 then
    function L1_2()
      local L0_3, L1_3, L2_3, L3_3
      
      L0_3 = require
      L1_3 = "window.enchantment.choose_hero_modal"
      L0_3 = L0_3(L1_3)
      L0_3 = L0_3()
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.open_hero_with_pointer
      L3_3 = A0_2.enchant_chosen_hero
      L3_3 = L3_3.id
      L1_3(L2_3, L3_3)
    end
    
    L3_2 = A0_2
    L2_2 = A0_2.plan_to_open
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.on_button_enchant_MouseButtonClick = L9_1
return L8_1
