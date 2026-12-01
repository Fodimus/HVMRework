local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.battle.hero"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.pet"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.titan"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.hero"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.pet"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.titan"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.random"
L9_1 = L9_1(L10_1)
L10_1 = {}

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.unit_type
  L4_2 = L8_1.unit_type
  L4_2 = L4_2.pet
  if L3_2 == L4_2 then
    L3_2 = A0_2.pets
    L4_2 = tonumber
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2[L4_2]
    L4_2 = L8_1.unit_type
    L4_2 = L4_2.pet
    return L3_2, L4_2
  else
    L3_2 = L2_2.unit_type
    L4_2 = L8_1.unit_type
    L4_2 = L4_2.titan
    if L3_2 == L4_2 then
      L3_2 = A0_2.titans
      L4_2 = tonumber
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2[L4_2]
      L4_2 = L8_1.unit_type
      L4_2 = L4_2.titan
      return L3_2, L4_2
    else
      L3_2 = A0_2.heroes
      L4_2 = tonumber
      L5_2 = A1_2
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2[L4_2]
      L4_2 = L8_1.unit_type
      L4_2 = L4_2.hero
      return L3_2, L4_2
    end
  end
end

L10_1.get_unit_model = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L6_1
    return L2_2
  else
    L2_2 = L1_2.unit_type
    L3_2 = L8_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L2_2 = L7_1
      return L2_2
    else
      L2_2 = L5_1
      return L2_2
    end
  end
end

L10_1.get_unit_class = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.pet
  if L2_2 == L3_2 then
    L2_2 = L3_1
    L3_2 = A0_2
    return L2_2(L3_2)
  else
    L2_2 = L1_2.unit_type
    L3_2 = L8_1.unit_type
    L3_2 = L3_2.titan
    if L2_2 == L3_2 then
      L2_2 = L4_1
      L3_2 = A0_2
      return L2_2(L3_2)
    else
      L2_2 = L2_1
      L3_2 = A0_2
      return L2_2(L3_2)
    end
  end
end

L10_1.get_battle_unit = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.units
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L8_2 = L1_1
      L9_2 = L8_2
      L8_2 = L8_2.is_hero_disabled
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = L6_2.level
        if L8_2 then
          L8_2 = L6_2.level
          if 0 < L8_2 then
            L8_2 = L10_1.get_battle_unit
            L9_2 = L6_2
            L8_2 = L8_2(L9_2)
            L9_2 = L8_2.gs
            L1_2 = L1_2 + L9_2
          end
        end
      end
    end
  end
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L1_2
  return L2_2(L3_2)
end

L10_1.get_team_power = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.units
    L7_2 = L7_2.by_id
    L8_2 = L6_2.id
    L7_2 = L7_2[L8_2]
    if L7_2 then
      L8_2 = L1_1
      L9_2 = L8_2
      L8_2 = L8_2.is_hero_disabled
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = L6_2.level
        if L8_2 then
          L8_2 = L6_2.level
          if 0 < L8_2 then
            L8_2 = L2_1
            L9_2 = L6_2
            L8_2 = L8_2(L9_2)
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L1_2
            L11_2 = {}
            L12_2 = L6_2.id
            L11_2.id = L12_2
            L12_2 = L8_2.gs
            L11_2.power = L12_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.power
    L3_3 = A1_3.power
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L10_1.get_sorted_heroes_power = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = log
  L6_2 = L6_2.info
  L7_2 = "generate_low_level = "
  L8_2 = A3_2
  L6_2(L7_2, L8_2)
  L6_2 = {}
  if A3_2 then
    if A2_2 then
      L7_2 = A2_2
      L8_2 = A0_2
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    end
  else
    L7_2 = L10_1.get_heroes_for_generation
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = A2_2
    L11_2 = A4_2
    L12_2 = A5_2
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L6_2 = L7_2
  end
  L7_2 = A0_2.ds
  L7_2 = L7_2.actions
  L7_2 = L7_2.hero_event
  L8_2 = L7_2
  L7_2 = L7_2.get_info
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.active
  if L8_2 then
    L8_2 = L0_1.filter
    L9_2 = L6_2
    
    function L10_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = L10_1.is_drop_unlocked
      L2_3 = A0_3
      L3_3 = A1_2
      return L1_3(L2_3, L3_3)
    end
    
    L8_2(L9_2, L10_2)
  end
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "[unit_utils] result info = "
  L10_2 = #L6_2
  L8_2(L9_2, L10_2)
  L8_2 = log
  L8_2 = L8_2.debug
  L9_2 = "[unit_utils] result = "
  L10_2 = L0_1.tostring
  L11_2 = L6_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = #L6_2
  if L8_2 == 0 then
    L8_2 = L10_1.random_units
    L9_2 = A0_2
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
  end
  if not A4_2 then
    L8_2 = table
    L8_2 = L8_2.sort
    L9_2 = L6_2
    L8_2(L9_2)
  end
  return L6_2
end

L10_1.get_hero_variants = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L5_2 = {}
  L6_2 = pairs
  L7_2 = A0_2.model
  L7_2 = L7_2.item_requests
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L9_2 ~= "stat" then
      L11_2 = L1_1
      L12_2 = L11_2
      L11_2 = L11_2.get_hero_with_stone
      L13_2 = L10_2.item_id
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L11_2.id
      L13_2 = L10_1.is_hero_under_generate_conditions
      L14_2 = A0_2
      L15_2 = L11_2.id
      L16_2 = A1_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L5_2[L12_2] = L13_2
    end
  end
  L6_2 = A0_2.model
  L6_2 = L6_2.squad
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.dump
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L10_1.is_hero_under_generate_conditions
    L13_2 = A0_2
    L14_2 = L11_2
    L15_2 = A1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L5_2[L11_2] = L12_2
  end
  L7_2 = A0_2.model
  L7_2 = L7_2.squad
  L7_2 = L7_2.tournament
  L8_2 = L7_2
  L7_2 = L7_2.dump
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L10_1.is_hero_under_generate_conditions
    L13_2 = A0_2
    L14_2 = L11_2
    L15_2 = A1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L5_2[L11_2] = L12_2
  end
  L7_2 = 1
  L8_2 = L8_1.bastion_battles_count
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2.model
    L11_2 = L11_2.bastion_squad
    L11_2 = L11_2[L10_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L11_2 = L11_2(L12_2)
    L6_2 = L11_2
    L11_2 = ipairs
    L12_2 = L6_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L10_1.is_hero_under_generate_conditions
      L17_2 = A0_2
      L18_2 = L15_2
      L19_2 = A1_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L5_2[L15_2] = L16_2
    end
  end
  L7_2 = {}
  L8_2 = pairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    if L12_2 and L11_2 ~= "mercenary" then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = tonumber
      L16_2 = L11_2
      L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L15_2(L16_2)
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L7_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = A0_2.model
    L2_3 = L2_3.heroes
    L2_3 = L2_3[A0_3]
    L3_3 = L2_3
    L2_3 = L2_3.get_stones_for_evolve
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2.model
    L3_3 = L3_3.heroes
    L3_3 = L3_3[A1_3]
    L4_3 = L3_3
    L3_3 = L3_3.get_stones_for_evolve
    L3_3 = L3_3(L4_3)
    L4_3 = A0_2.model
    L4_3 = L4_3.inventory
    L5_3 = L4_3
    L4_3 = L4_3.get_hero_stones
    L6_3 = A0_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A0_2.model
    L5_3 = L5_3.inventory
    L6_3 = L5_3
    L5_3 = L5_3.get_hero_stones
    L7_3 = A1_3
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L2_3 - L4_3
    L7_3 = L3_3 - L5_3
    if L6_3 ~= L7_3 then
      L8_3 = L6_3 < L7_3
      return L8_3
    else
      L8_3 = A1_3 < A0_3
      return L8_3
    end
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = log
  L8_2 = L8_2.info
  L9_2 = "[unit.utils] variants = "
  L10_2 = L0_1.tostring
  L11_2 = L7_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  if not A4_2 then
    L8_2 = {}
    L9_2 = A0_2.model
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_team_level
    L9_2 = L9_2(L10_2)
    L10_2 = A0_2.model
    L10_2 = L10_2.heroes
    L11_2 = pairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L17_2 = L15_2
      L16_2 = L15_2.is_unlocked
      L16_2 = L16_2(L17_2)
      if L16_2 then
        L16_2 = L10_1.is_hero_under_generate_conditions
        L17_2 = A0_2
        L18_2 = L15_2.id
        L19_2 = A1_2
        L16_2 = L16_2(L17_2, L18_2, L19_2)
        if L16_2 then
          L16_2 = L15_2.id
          L16_2 = L5_2[L16_2]
          if not L16_2 then
            L16_2 = {}
            L18_2 = L15_2
            L17_2 = L15_2.dump
            L19_2 = L16_2
            L17_2 = L17_2(L18_2, L19_2)
            L16_2 = L17_2
            L17_2 = L5_1.get_ideal_stars
            L18_2 = L9_2
            L17_2 = L17_2(L18_2)
            L16_2.stars = L17_2
            L17_2 = L2_1
            L18_2 = L16_2
            L17_2 = L17_2(L18_2)
            L17_2 = L17_2.gs
            L18_2 = L5_1.get_ideal
            L19_2 = L15_2.id
            L20_2 = L9_2
            L18_2 = L18_2(L19_2, L20_2)
            L19_2 = L2_1
            L20_2 = L18_2
            L19_2 = L19_2(L20_2)
            L19_2 = L19_2.gs
            L20_2 = 0
            if L17_2 and L19_2 and 0 < L19_2 then
              L21_2 = math
              L21_2 = L21_2.floor
              L22_2 = L17_2 / L19_2
              L22_2 = L22_2 * 100
              L21_2 = L21_2(L22_2)
              L20_2 = L21_2
            end
            L21_2 = L1_1.action_settings
            L21_2 = L21_2.weekly_hero_min_power_prc
            if L20_2 > L21_2 then
              L21_2 = table
              L21_2 = L21_2.insert
              L22_2 = L8_2
              L23_2 = {}
              L24_2 = L15_2.id
              L23_2.id = L24_2
              L24_2 = L15_2.level
              L23_2.level = L24_2
              L23_2.gs = L17_2
              L23_2.max_gs = L19_2
              L23_2.percent = L20_2
              L21_2(L22_2, L23_2)
            end
          end
        end
      end
    end
    L11_2 = table
    L11_2 = L11_2.sort
    L12_2 = L8_2
    
    function L13_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      if L2_3 ~= L3_3 then
        L2_3 = A0_3.level
        L3_3 = A1_3.level
        L2_3 = L2_3 > L3_3
        return L2_3
      else
        L2_3 = A0_3.percent
        L3_3 = A1_3.percent
        if L2_3 ~= L3_3 then
          L2_3 = A0_3.percent
          L3_3 = A1_3.percent
          L2_3 = L2_3 > L3_3
          return L2_3
        else
          L2_3 = A0_3.id
          L3_3 = A1_3.id
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      end
    end
    
    L11_2(L12_2, L13_2)
    L11_2 = log
    L11_2 = L11_2.info
    L12_2 = "[unit.utils] secondary variants info = "
    L13_2 = #L8_2
    L11_2(L12_2, L13_2)
    L11_2 = log
    L11_2 = L11_2.debug
    L12_2 = "[unit.utils] secondary variants = "
    L13_2 = L0_1.tostring
    L14_2 = L8_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L13_2(L14_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L11_2 = #L8_2
    L12_2 = 1
    L13_2 = L11_2
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L7_2
      L18_2 = L8_2[L15_2]
      L18_2 = L18_2.id
      L16_2(L17_2, L18_2)
    end
  else
    L8_2 = L7_2[1]
    if not L8_2 then
      L8_2 = A0_2.ds
      L8_2 = L8_2.user
      L8_2 = L8_2.pvp_arena
      L9_2 = L8_2
      L8_2 = L8_2.get_current_league_level
      L10_2 = A1_2
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      L10_2 = L1_1.pvp_arena_leagues
      L10_2 = L10_2.by_id_sorted
      L11_2 = L10_2[1]
      L11_2 = L11_2.id
      L12_2 = #L10_2
      L12_2 = L10_2[L12_2]
      L12_2 = L12_2.id
      L13_2 = math
      L13_2 = L13_2.min
      L14_2 = math
      L14_2 = L14_2.max
      L15_2 = L8_2 + A4_2
      L16_2 = L11_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L8_2 = L13_2
      L13_2 = {}
      L14_2 = pairs
      L15_2 = L1_1.units
      L15_2 = L15_2.by_id
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = L18_2.get_level
        if L19_2 == L8_2 then
          L19_2 = L10_1.can_be_dropped
          L20_2 = L18_2
          L21_2 = A1_2
          L19_2 = L19_2(L20_2, L21_2)
          if L19_2 then
            L19_2 = L18_2.no_drop
            if not L19_2 then
              L19_2 = L10_1.is_hero_under_generate_conditions
              L20_2 = A0_2
              L21_2 = L18_2.id
              L22_2 = A1_2
              L19_2 = L19_2(L20_2, L21_2, L22_2)
              if not L19_2 then
                L19_2 = table
                L19_2 = L19_2.insert
                L20_2 = L7_2
                L21_2 = L18_2.id
                L19_2(L20_2, L21_2)
              else
                L19_2 = table
                L19_2 = L19_2.insert
                L20_2 = L13_2
                L21_2 = L18_2.id
                L19_2(L20_2, L21_2)
              end
            end
          end
        end
      end
      L14_2 = L7_2[1]
      if not L14_2 then
        L7_2 = L13_2
      end
      L14_2 = log
      L14_2 = L14_2.info
      L15_2 = "[unit.utils] up_league variants info = "
      L16_2 = #L7_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = {}
  L9_2 = #L7_2
  if 0 < L9_2 and not A3_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L8_2
    L11_2 = L7_2[1]
    L9_2(L10_2, L11_2)
  else
    L8_2 = L7_2
  end
  L9_2 = #L8_2
  if L9_2 == 0 and A2_2 then
    L9_2 = A2_2
    L10_2 = A0_2
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2 = L9_2
  end
  return L8_2
end

L10_1.get_heroes_for_generation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 == "mercenary" then
    L3_2 = false
    return L3_2
  end
  L3_2 = L10_1.is_drop_unlocked
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.was_hero_used_recently
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.model
  L3_2 = L3_2.heroes
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.stars
  L5_2 = L1_1.action_settings
  L5_2 = L5_2.generated_hero_max_stars
  if L4_2 > L5_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_stones_for_evolve
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_stones
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = L4_2 - L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.settings
  L7_2 = L7_2.weekly_hero_minimum_lack
  if L6_2 <= L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = L10_1.is_premium
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = true
  return L7_2
end

L10_1.is_hero_under_generate_conditions = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L1_1.units
  L5_2 = L5_2.by_id
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L10_1.can_be_dropped
    L10_2 = L8_2
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = L8_2.no_drop
      if not L9_2 then
        L9_2 = A0_2.ds
        L9_2 = L9_2.user
        L9_2 = L9_2.pvp_arena
        L10_2 = L9_2
        L9_2 = L9_2.get_current_league_level
        L11_2 = A0_2.exec_time
        L9_2, L10_2 = L9_2(L10_2, L11_2)
        L11_2 = L10_1.is_hero_under_generate_conditions
        L12_2 = A0_2
        L13_2 = L8_2.id
        L14_2 = A1_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        if not L11_2 then
          L11_2 = L8_2.get_level
          if L10_2 >= L11_2 then
            L11_2 = table
            L11_2 = L11_2.insert
            L12_2 = L2_2
            L13_2 = L8_2.id
            L11_2(L12_2, L13_2)
        end
        else
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2
          L13_2 = L8_2.id
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  L4_2 = #L2_2
  if L4_2 == 0 then
    L2_2 = L3_2
  end
  L4_2 = log
  L4_2 = L4_2.info
  L5_2 = "[hero generation] generated random unit"
  L4_2(L5_2)
  return L2_2
end

L10_1.random_units = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L3_2 = L2_2.unlocked_at
    L4_2 = A1_2 > L3_2
    return L4_2
  end
  L3_2 = true
  return L3_2
end

L10_1.is_time_unlocked = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L1_1.units
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L3_2 = L2_2.lock_drop_to
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = A1_2 >= L3_2
    return L4_2
  end
  L3_2 = true
  return L3_2
end

L10_1.is_drop_unlocked = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.hero
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.unit_type
    L3_2 = L8_1.unit_type
    L3_2 = L3_2.pet
    if L2_2 ~= L3_2 then
      L2_2 = A0_2.unit_type
      L3_2 = L8_1.unit_type
      L3_2 = L3_2.titan
      if L2_2 ~= L3_2 then
        goto lbl_30
      end
    end
  end
  L2_2 = L1_1
  L3_2 = L2_2
  L2_2 = L2_2.is_hero_disabled
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = L10_1.is_time_unlocked
    L3_2 = A0_2.id
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  ::lbl_30::
  L2_2 = false
  return L2_2
end

L10_1.is_unit_active = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  if L1_2 then
    L2_2 = L1_2.class_type
    L3_2 = L8_1.unit_class_type
    L3_2 = L3_2.legend
    L2_2 = L2_2 == L3_2
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L10_1.is_legend = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.units
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  if L1_2 then
    L2_2 = L1_2.class_type
    L3_2 = L8_1.unit_class_type
    L3_2 = L3_2.unic
    L2_2 = L2_2 == L3_2
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L10_1.is_unic = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.is_legend
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = true
    L2_2 = "legend"
    return L1_2, L2_2
  else
    L1_2 = L10_1.is_unic
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = true
      L2_2 = "unic"
      return L1_2, L2_2
    end
  end
  L1_2 = false
  L2_2 = ""
  return L1_2, L2_2
end

L10_1.is_premium = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.hero
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L10_1.is_drop_unlocked
    L3_2 = A0_2.id
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = L10_1.is_premium
      L3_2 = A0_2.id
      L2_2 = L2_2(L3_2)
      L2_2 = L2_2 == L3_2 and L2_2
    end
  end
  return L2_2
end

L10_1.can_be_dropped = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.hero
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L10_1.is_drop_unlocked
    L3_2 = A0_2.id
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = L10_1.is_legend
      L3_2 = A0_2.id
      L2_2 = L2_2 == L3_2 and L2_2
    end
  end
  return L2_2
end

L10_1.can_be_legend_dropped = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.hero
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L10_1.is_drop_unlocked
    L3_2 = A0_2.id
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = L10_1.is_unic
      L3_2 = A0_2.id
      L2_2 = L2_2 == L3_2 and L2_2
    end
  end
  return L2_2
end

L10_1.can_be_unic_dropped = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.pet
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2 == L3_2 and L2_2
  return L2_2
end

L10_1.pet_can_be_dropped = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.titan
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L10_1.is_premium
    L3_2 = A0_2.id
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2 == L3_2 and L2_2
  end
  return L2_2
end

L10_1.titan_can_be_dropped = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.titan
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L10_1.is_legend
    L3_2 = A0_2.id
    L2_2 = L2_2 == L3_2 and L2_2
  end
  return L2_2
end

L10_1.titan_can_be_legend_dropped = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_type
  L3_2 = L8_1.unit_type
  L3_2 = L3_2.titan
  L2_2 = L10_1.is_unit_active
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L10_1.is_unic
    L3_2 = A0_2.id
    L2_2 = L2_2 == L3_2 and L2_2
  end
  return L2_2
end

L10_1.titan_can_be_unic_dropped = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.units
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.unit_type
    L8_2 = L8_1.unit_type
    L8_2 = L8_2.hero
    if L7_2 ~= L8_2 then
      L7_2 = L6_2.unit_type
      L8_2 = L8_1.unit_type
      L8_2 = L8_2.pet
      if L7_2 ~= L8_2 then
        goto lbl_28
      end
    end
    L7_2 = L6_2.get_level
    if L7_2 then
      L7_2 = L6_2.get_level
      if A0_2 >= L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2.id
        L7_2(L8_2, L9_2)
      end
    end
    ::lbl_28::
  end
  return L1_2
end

L10_1.available_by_league = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1._legend_heroes
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L10_1.is_unit_active
    L8_2 = L6_2
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L10_1.is_drop_unlocked
      L8_2 = L6_2.id
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2.id
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L1_2
end

L10_1.get_legend_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1._unic_heroes
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L10_1.is_unit_active
    L8_2 = L6_2
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = L10_1.is_drop_unlocked
      L8_2 = L6_2.id
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2.id
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L1_2
end

L10_1.get_unic_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1._legend_titans
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L10_1.is_unit_active
    L8_2 = L6_2
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2.id
      L7_2(L8_2, L9_2)
    end
  end
  return L1_2
end

L10_1.get_legend_titans_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1._unic_titans
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L10_1.is_unit_active
    L8_2 = L6_2
    L9_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = L6_2.id
      L7_2(L8_2, L9_2)
    end
  end
  return L1_2
end

L10_1.get_unic_titans_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.units
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.unit_type
    L8_2 = L8_1.unit_type
    L8_2 = L8_2.titan
    if L7_2 == L8_2 then
      L7_2 = L10_1.is_unit_active
      L8_2 = L6_2
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = L10_1.is_premium
        L8_2 = L6_2.id
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L7_2 = table
          L7_2 = L7_2.insert
          L8_2 = L1_2
          L9_2 = L6_2.id
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  return L1_2
end

L10_1.get_titans_list = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L1_1.units
  L3_2 = L3_2.by_id_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.unit_type
    L8_2 = L8_1.unit_type
    L8_2 = L8_2.pet
    if L7_2 == L8_2 then
      L7_2 = L10_1.is_unit_active
      L8_2 = L6_2
      L9_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L1_2
        L9_2 = L6_2.id
        L7_2(L8_2, L9_2)
      end
    end
  end
  return L1_2
end

L10_1.get_pets_list = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 == "mercenary" then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.was_hero_skin_used_recently
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L10_1.is_premium
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = true
  return L3_2
end

L10_1.is_hero_skin_generate = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.model
  L2_2 = L2_2.heroes
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_team_level
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.team_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.max_hero_level
  L5_2 = L2_2.level
  if L4_2 > L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L1_1.skins_artifact_rank
  L5_2 = L5_2.by_level_sorted
  L5_2 = #L5_2
  L6_2 = L5_2
  L7_2 = 1
  L8_2 = -1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L1_1.skins_artifact_rank
    L10_2 = L10_2.by_level_sorted
    L10_2 = L10_2[L9_2]
    L11_2 = L2_2.level
    L12_2 = L10_2.level
    if L11_2 >= L12_2 then
      L11_2 = L2_2.rank
      L12_2 = L10_2.rank
      L11_2 = L11_2 >= L12_2
      return L11_2
    end
  end
end

L10_1.is_hero_skin_generate_check_rank = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.model
  L4_2 = L4_2.item_requests
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= "stat" then
      L8_2 = L1_1
      L9_2 = L8_2
      L8_2 = L8_2.get_hero_with_stone
      L10_2 = L7_2.item_id
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2.id
      L10_2 = L10_1.is_hero_skin_generate
      L11_2 = A0_2
      L12_2 = L8_2.id
      L13_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L2_2[L9_2] = L10_2
    end
  end
  L3_2 = A0_2.model
  L3_2 = L3_2.squad
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L10_1.is_hero_skin_generate
    L10_2 = A0_2
    L11_2 = L8_2
    L12_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L2_2[L8_2] = L9_2
  end
  L4_2 = A0_2.model
  L4_2 = L4_2.squad
  L4_2 = L4_2.tournament
  L5_2 = L4_2
  L4_2 = L4_2.dump
  L4_2 = L4_2(L5_2)
  L3_2 = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L10_1.is_hero_skin_generate
    L10_2 = A0_2
    L11_2 = L8_2
    L12_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L2_2[L8_2] = L9_2
  end
  L4_2 = 1
  L5_2 = L8_1.bastion_battles_count
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.model
    L8_2 = L8_2.bastion_squad
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.dump
    L8_2 = L8_2(L9_2)
    L3_2 = L8_2
    L8_2 = ipairs
    L9_2 = L3_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L10_1.is_hero_skin_generate
      L14_2 = A0_2
      L15_2 = L12_2
      L16_2 = A1_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L2_2[L12_2] = L13_2
    end
  end
  return L2_2
end

L10_1.get_need_heroes_for_skin_generation = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = {}
  L3_2 = L10_1.get_need_heroes_for_skin_generation
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.model
  L4_2 = L4_2.heroes
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L1_1.units
  L12_2 = L12_2.by_id_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.unit_type
    L17_2 = L8_1.unit_type
    L17_2 = L17_2.hero
    if L16_2 == L17_2 then
      L16_2 = L10_1.is_unit_active
      L17_2 = L15_2
      L18_2 = A1_2
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L16_2 = L10_1.is_drop_unlocked
        L17_2 = L15_2.id
        L18_2 = A1_2
        L16_2 = L16_2(L17_2, L18_2)
        if L16_2 then
          L16_2 = L15_2.id
          L16_2 = L4_2[L16_2]
          L18_2 = L16_2
          L17_2 = L16_2.is_unlocked
          L17_2 = L17_2(L18_2)
          if L17_2 then
            L17_2 = L10_1.is_hero_skin_generate
            L18_2 = A0_2
            L19_2 = L16_2.id
            L20_2 = A1_2
            L17_2 = L17_2(L18_2, L19_2, L20_2)
            if L17_2 then
              L17_2 = L16_2.id
              L17_2 = L3_2[L17_2]
              if not L17_2 then
                L17_2 = L16_2.id
                L18_2 = L10_1.is_hero_skin_generate_check_rank
                L19_2 = A0_2
                L20_2 = L16_2.id
                L18_2 = L18_2(L19_2, L20_2)
                L3_2[L17_2] = L18_2
              end
              L17_2 = L1_1.skins
              L17_2 = L17_2.by_hero_id
              L18_2 = L16_2.id
              L17_2 = L17_2[L18_2]
              L18_2 = pairs
              L19_2 = L17_2 or L19_2
              if not L17_2 then
                L19_2 = {}
              end
              L18_2, L19_2, L20_2 = L18_2(L19_2)
              for L21_2, L22_2 in L18_2, L19_2, L20_2 do
                L23_2 = L22_2.available_for_sale
                if L23_2 then
                  L24_2 = L16_2
                  L23_2 = L16_2.get_skin_level
                  L25_2 = L22_2.id
                  L23_2 = L23_2(L24_2, L25_2)
                  if L23_2 == 0 then
                    L24_2 = L22_2.type
                    L25_2 = L8_1.skin_types
                    L25_2 = L25_2.rare
                    if L24_2 == L25_2 then
                      L24_2 = L16_2.id
                      L24_2 = L9_2[L24_2]
                      if not L24_2 then
                        L24_2 = table
                        L24_2 = L24_2.insert
                        L25_2 = L6_2
                        L26_2 = L16_2.id
                        L24_2(L25_2, L26_2)
                        L24_2 = L16_2.id
                        L9_2[L24_2] = true
                        L24_2 = L16_2.id
                        L24_2 = L3_2[L24_2]
                        if L24_2 then
                          L24_2 = table
                          L24_2 = L24_2.insert
                          L25_2 = L5_2
                          L26_2 = L16_2.id
                          L24_2(L25_2, L26_2)
                        end
                    end
                    else
                      L24_2 = L22_2.type
                      L25_2 = L8_1.skin_types
                      L25_2 = L25_2.epic
                      if L24_2 == L25_2 then
                        L24_2 = L16_2.id
                        L24_2 = L10_2[L24_2]
                        if not L24_2 then
                          L24_2 = table
                          L24_2 = L24_2.insert
                          L25_2 = L8_2
                          L26_2 = L16_2.id
                          L24_2(L25_2, L26_2)
                          L24_2 = L16_2.id
                          L10_2[L24_2] = true
                          L24_2 = L16_2.id
                          L24_2 = L3_2[L24_2]
                          if L24_2 then
                            L24_2 = table
                            L24_2 = L24_2.insert
                            L25_2 = L7_2
                            L26_2 = L16_2.id
                            L24_2(L25_2, L26_2)
                          end
                        end
                      end
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L11_2 = log
  L11_2 = L11_2.info
  L12_2 = "[unit_utils] get_skin_variants: rare info = "
  L13_2 = #L5_2
  L14_2 = " epic info = "
  L15_2 = #L7_2
  L16_2 = " ex_rare info = "
  L17_2 = #L6_2
  L18_2 = " ex_epic info = "
  L19_2 = #L8_2
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L11_2 = log
  L11_2 = L11_2.debug
  L12_2 = "[unit_utils] get_skin_variants: rare = "
  L13_2 = L0_1.tostring
  L14_2 = L5_2
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L13_2(L14_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L11_2 = log
  L11_2 = L11_2.debug
  L12_2 = "[unit_utils] get_skin_variants: epic = "
  L13_2 = L0_1.tostring
  L14_2 = L7_2
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L13_2(L14_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L11_2 = log
  L11_2 = L11_2.debug
  L12_2 = "[unit_utils] get_skin_variants: ex_rare = "
  L13_2 = L0_1.tostring
  L14_2 = L6_2
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L13_2(L14_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L11_2 = log
  L11_2 = L11_2.debug
  L12_2 = "[unit_utils] get_skin_variants: ex_epic = "
  L13_2 = L0_1.tostring
  L14_2 = L8_2
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L13_2(L14_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L11_2 = {}
  L11_2.rare = L5_2
  L11_2.epic = L7_2
  L11_2.ex_rare = L6_2
  L11_2.ex_epic = L8_2
  L2_2 = L11_2
  return L2_2
end

L10_1.get_skin_variants = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L1_1.skins
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L1_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.hero_id
    L11_2 = L11_2[L12_2]
    L12_2 = L10_2.available_for_sale
    if L12_2 then
      L12_2 = L10_1.can_be_dropped
      L13_2 = L11_2
      L14_2 = A1_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = L10_1.is_hero_skin_generate
        L13_2 = A0_2
        L14_2 = L10_2.hero_id
        L15_2 = A1_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        if L12_2 then
          L12_2 = L10_2.type
          L13_2 = L8_1.skin_types
          L13_2 = L13_2.rare
          if L12_2 == L13_2 then
            L12_2 = L10_2.hero_id
            L12_2 = L4_2[L12_2]
            if not L12_2 then
              L12_2 = table
              L12_2 = L12_2.insert
              L13_2 = L2_2
              L14_2 = L10_2.hero_id
              L12_2(L13_2, L14_2)
              L12_2 = L10_2.hero_id
              L4_2[L12_2] = true
          end
          else
            L12_2 = L10_2.type
            L13_2 = L8_1.skin_types
            L13_2 = L13_2.epic
            if L12_2 == L13_2 then
              L12_2 = L10_2.hero_id
              L12_2 = L5_2[L12_2]
              if not L12_2 then
                L12_2 = table
                L12_2 = L12_2.insert
                L13_2 = L3_2
                L14_2 = L10_2.hero_id
                L12_2(L13_2, L14_2)
                L12_2 = L10_2.hero_id
                L5_2[L12_2] = true
              end
            end
          end
        end
      end
    end
  end
  L6_2 = L0_1.merge_unique_items
  L7_2 = L2_2
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = log
  L7_2 = L7_2.info
  L8_2 = "[unit_utils] get_skins_by_type: rare result = "
  L9_2 = #L2_2
  L10_2 = " epic result = "
  L11_2 = #L3_2
  L12_2 = " epic result = "
  L13_2 = #L3_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "[unit_utils] get_skins_by_type: rare result = "
  L9_2 = L0_1.tostring
  L10_2 = L2_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "[unit_utils] get_skins_by_type: epic result = "
  L9_2 = L0_1.tostring
  L10_2 = L3_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "[unit_utils] get_skins_by_type: free result = "
  L9_2 = L0_1.tostring
  L10_2 = L6_2
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = {}
  L7_2.rare = L2_2
  L7_2.epic = L3_2
  L7_2.free = L6_2
  return L7_2
end

L10_1.get_skins_by_type = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L1_1.skins_random_lists
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = {}
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L2_2.skins
  L6_2 = L6_2.by_variant_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.skin
    L11_2 = L10_2.id
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L3_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.ds
    L12_2 = L12_2.heroes
    L13_2 = L10_2.hero_id
    L12_2 = L12_2[L13_2]
    L14_2 = L12_2
    L13_2 = L12_2.is_unlocked
    L13_2 = L13_2(L14_2)
    if L13_2 then
      L14_2 = L12_2
      L13_2 = L12_2.get_skin_level
      L15_2 = L11_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 == 0 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L4_2
        L16_2 = L11_2
        L14_2(L15_2, L16_2)
      end
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
  end
  L5_2 = A0_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_rnd_skin_seed
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L9_1
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.update_rnd_skin_seed
  L9_2 = A0_2
  L7_2(L8_2, L9_2)
  L7_2 = next
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.random
    L9_2 = 1
    L10_2 = #L4_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L4_2[L7_2]
    return L8_2
  else
    L8_2 = L6_2
    L7_2 = L6_2.random
    L9_2 = 1
    L10_2 = #L3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L3_2[L7_2]
    return L8_2
  end
end

L10_1.get_rnd_skin = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.skins_random_lists
  L1_2 = L1_2.by_id
  L1_2 = L1_2[A0_2]
  L2_2 = ipairs
  L3_2 = L1_2.skins
  L3_2 = L3_2.by_variant_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.skin
    L8_2 = L10_1.is_premium
    L9_2 = L7_2.hero
    L9_2 = L9_2.id
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L2_2 = false
  return L2_2
end

L10_1.has_legend_hero_skin_in_rnd = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L1_1.units_settings
  L1_2 = L1_2.potential_add_by_rank
  L2_2 = A0_2.rank
  if not L2_2 then
    L2_2 = 0
  end
  L1_2 = L1_2 * L2_2
  L2_2 = L1_1.units_settings
  L2_2 = L2_2.potential_add_by_star
  L3_2 = A0_2.stars
  if not L3_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 * L3_2
  L3_2 = L1_1.units_settings
  L3_2 = L3_2.potential_add_by_paragon
  L4_2 = A0_2.paragon
  if not L4_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 * L4_2
  L4_2 = 0
  L5_2 = L1_1.units
  L5_2 = L5_2.by_id
  L6_2 = A0_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.skill_slots
  L6_2 = L6_2.by_id
  L7_2 = A0_2.id
  L6_2 = L6_2[L7_2]
  if L5_2 and L6_2 then
    L7_2 = ipairs
    L8_2 = L6_2.groups
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L5_2.basic_skill
      L12_2 = L12_2.id
      L13_2 = L11_2.skill_id
      if L12_2 ~= L13_2 then
        L12_2 = A0_2.skills
        L12_2 = L12_2[L10_2]
        if not L12_2 then
          L12_2 = 0
        end
        L4_2 = L4_2 + L12_2
      end
    end
  end
  L7_2 = L1_1.units_settings
  L7_2 = L7_2.potential_add_by_skill
  L7_2 = L7_2 * L4_2
  L8_2 = L1_2 + L2_2
  L8_2 = L8_2 + L3_2
  L8_2 = L8_2 + L7_2
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = L1_1.hero_potential
  L11_2 = L11_2.by_level_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.points
    if not L15_2 then
      break
    end
    L15_2 = L14_2.price
    if not L15_2 then
      break
    end
    L15_2 = L14_2.points
    if L8_2 >= L15_2 then
      L9_2 = L14_2.level
    else
      break
    end
  end
  return L9_2
end

L10_1.calc_hero_max_potential = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.legend_soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_legend_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.unic_soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_unic_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.pet_soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_pet_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.titan_soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_titan_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.legend_titan_soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_legend_titan_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = require
  L4_2 = "model.drop_with_arena"
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A0_2.rand
  L6_2.rand = L7_2
  L6_2.level = L4_2
  L7_2 = A0_2.exec_time
  L6_2.at = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.ds
  L5_2._ds = L6_2
  L6_2 = A1_2.variants
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = {}
  L8_2 = 1
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.generate
    L14_2 = L7_2
    L15_2 = {}
    L16_2 = L8_1.drop_type
    L16_2 = L16_2.unic_titan_soul_stone
    L15_2.drop_type = L16_2
    L16_2 = A1_2.amount
    L15_2.count = L16_2
    L12_2(L13_2, L14_2, L15_2)
  end
  if A2_2 then
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = A2_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L10_1.drop_unic_titan_soul_stone_rnd = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.was_titan_used_recently
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.model
  L3_2 = L3_2.titans
  L3_2 = L3_2[A1_2]
  L4_2 = L3_2.stars
  L5_2 = L1_1.action_settings
  L5_2 = L5_2.generated_titan_max_stars
  if L4_2 > L5_2 then
    L4_2 = false
    return L4_2
  end
  L5_2 = L3_2
  L4_2 = L3_2.get_stones_for_evolve
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.model
  L5_2 = L5_2.inventory
  L6_2 = L5_2
  L5_2 = L5_2.get_hero_stones
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = L4_2 - L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.settings
  L7_2 = L7_2.weekly_titan_minimum_lack
  if L6_2 <= L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = L10_1.is_premium
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = true
  return L7_2
end

L10_1.is_titan_under_generate_conditions = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L6_2 = {}
  L7_2 = A0_2.model
  L7_2 = L7_2.squad
  L7_2 = L7_2.titans_pve_titans
  L8_2 = L7_2
  L7_2 = L7_2.dump
  L7_2 = L7_2(L8_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L10_1.is_titan_under_generate_conditions
    L14_2 = A0_2
    L15_2 = L12_2
    L16_2 = A1_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L6_2[L12_2] = L13_2
  end
  L8_2 = {}
  L9_2 = pairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    if L13_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2
      L16_2 = tonumber
      L17_2 = L12_2
      L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L16_2(L17_2)
      L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    end
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L8_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = A0_2.model
    L2_3 = L2_3.titans
    L2_3 = L2_3[A0_3]
    L3_3 = L2_3
    L2_3 = L2_3.get_stones_for_evolve
    L2_3 = L2_3(L3_3)
    L3_3 = A0_2.model
    L3_3 = L3_3.titans
    L3_3 = L3_3[A1_3]
    L4_3 = L3_3
    L3_3 = L3_3.get_stones_for_evolve
    L3_3 = L3_3(L4_3)
    L4_3 = A0_2.model
    L4_3 = L4_3.inventory
    L5_3 = L4_3
    L4_3 = L4_3.get_hero_stones
    L6_3 = A0_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = A0_2.model
    L5_3 = L5_3.inventory
    L6_3 = L5_3
    L5_3 = L5_3.get_hero_stones
    L7_3 = A1_3
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L2_3 - L4_3
    L7_3 = L3_3 - L5_3
    if L6_3 ~= L7_3 then
      L8_3 = L6_3 < L7_3
      return L8_3
    else
      L8_3 = A1_3 < A0_3
      return L8_3
    end
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = log
  L9_2 = L9_2.info
  L10_2 = "[unit.utils] titans variants = "
  L11_2 = L0_1.tostring
  L12_2 = L8_2
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L11_2(L12_2)
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  if not A4_2 then
    L9_2 = {}
    L10_2 = A0_2.model
    L10_2 = L10_2.user
    L11_2 = L10_2
    L10_2 = L10_2.get_team_level
    L10_2 = L10_2(L11_2)
    L11_2 = A0_2.model
    L11_2 = L11_2.titans
    L12_2 = pairs
    L13_2 = L11_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L18_2 = L16_2
      L17_2 = L16_2.is_unlocked
      L17_2 = L17_2(L18_2)
      if L17_2 then
        L17_2 = L10_1.is_titan_under_generate_conditions
        L18_2 = A0_2
        L19_2 = L16_2.id
        L20_2 = A1_2
        L17_2 = L17_2(L18_2, L19_2, L20_2)
        if L17_2 then
          L17_2 = L16_2.id
          L17_2 = L6_2[L17_2]
          if not L17_2 then
            L18_2 = L16_2
            L17_2 = L16_2.dump
            L17_2 = L17_2(L18_2)
            L18_2 = L7_1.get_ideal_stars
            L19_2 = L10_2
            L18_2 = L18_2(L19_2)
            L17_2.stars = L18_2
            L18_2 = L4_1
            L19_2 = L17_2
            L18_2 = L18_2(L19_2)
            L18_2 = L18_2.gs
            L19_2 = L7_1.get_ideal
            L20_2 = L16_2.id
            L21_2 = L10_2
            L19_2 = L19_2(L20_2, L21_2)
            L20_2 = L4_1
            L21_2 = L19_2
            L20_2 = L20_2(L21_2)
            L20_2 = L20_2.gs
            L21_2 = 0
            if L18_2 and L20_2 and 0 < L20_2 then
              L22_2 = math
              L22_2 = L22_2.floor
              L23_2 = L18_2 / L20_2
              L23_2 = L23_2 * 100
              L22_2 = L22_2(L23_2)
              L21_2 = L22_2
            end
            L22_2 = L1_1.action_settings
            L22_2 = L22_2.weekly_titan_min_power_prc
            if L21_2 > L22_2 then
              L22_2 = table
              L22_2 = L22_2.insert
              L23_2 = L9_2
              L24_2 = {}
              L25_2 = L16_2.id
              L24_2.id = L25_2
              L25_2 = L16_2.level
              L24_2.level = L25_2
              L24_2.gs = L18_2
              L24_2.max_gs = L20_2
              L24_2.percent = L21_2
              L22_2(L23_2, L24_2)
            end
          end
        end
      end
    end
    L12_2 = table
    L12_2 = L12_2.sort
    L13_2 = L9_2
    
    function L14_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.level
      L3_3 = A1_3.level
      if L2_3 ~= L3_3 then
        L2_3 = A0_3.level
        L3_3 = A1_3.level
        L2_3 = L2_3 > L3_3
        return L2_3
      else
        L2_3 = A0_3.percent
        L3_3 = A1_3.percent
        if L2_3 ~= L3_3 then
          L2_3 = A0_3.percent
          L3_3 = A1_3.percent
          L2_3 = L2_3 > L3_3
          return L2_3
        else
          L2_3 = A0_3.id
          L3_3 = A1_3.id
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      end
    end
    
    L12_2(L13_2, L14_2)
    L12_2 = log
    L12_2 = L12_2.info
    L13_2 = "[unit.utils] titans secondary variants info = "
    L14_2 = #L9_2
    L12_2(L13_2, L14_2)
    L12_2 = log
    L12_2 = L12_2.debug
    L13_2 = "[unit.utils] titans secondary variants = "
    L14_2 = L0_1.tostring
    L15_2 = L9_2
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L14_2(L15_2)
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    L12_2 = #L9_2
    L13_2 = 1
    L14_2 = L12_2
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L8_2
      L19_2 = L9_2[L16_2]
      L19_2 = L19_2.id
      L17_2(L18_2, L19_2)
    end
  else
    L9_2 = L8_2[1]
    if not L9_2 then
      L9_2 = A0_2.ds
      L9_2 = L9_2.user
      L9_2 = L9_2.pvp_arena
      L10_2 = L9_2
      L9_2 = L9_2.get_current_league_level
      L11_2 = A1_2
      L9_2, L10_2 = L9_2(L10_2, L11_2)
      L11_2 = L1_1.pvp_arena_leagues
      L11_2 = L11_2.by_id_sorted
      L12_2 = L11_2[1]
      L12_2 = L12_2.id
      L13_2 = #L11_2
      L13_2 = L11_2[L13_2]
      L13_2 = L13_2.id
      L14_2 = math
      L14_2 = L14_2.min
      L15_2 = math
      L15_2 = L15_2.max
      L16_2 = L9_2 + A4_2
      L17_2 = L12_2
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      L9_2 = L14_2
      L14_2 = {}
      L15_2 = pairs
      L16_2 = L1_1._titans_with_stone
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = L19_2[1]
        if A5_2 then
          L21_2 = L20_2.get_level
          if L9_2 >= L21_2 then
            goto lbl_194
          end
        end
        L21_2 = L20_2.get_level
        ::lbl_194::
        if L21_2 == L9_2 then
          L21_2 = L10_1.titan_can_be_dropped
          L22_2 = L20_2
          L23_2 = A1_2
          L21_2 = L21_2(L22_2, L23_2)
          if L21_2 then
            L21_2 = L20_2.no_drop
            if not L21_2 then
              L21_2 = L10_1.is_titan_under_generate_conditions
              L22_2 = A0_2
              L23_2 = L20_2.id
              L24_2 = A1_2
              L21_2 = L21_2(L22_2, L23_2, L24_2)
              if not L21_2 then
                L21_2 = table
                L21_2 = L21_2.insert
                L22_2 = L8_2
                L23_2 = L20_2.id
                L21_2(L22_2, L23_2)
              else
                L21_2 = table
                L21_2 = L21_2.insert
                L22_2 = L14_2
                L23_2 = L20_2.id
                L21_2(L22_2, L23_2)
              end
            end
          end
        end
      end
      L15_2 = L8_2[1]
      if not L15_2 then
        L8_2 = L14_2
      end
      L15_2 = log
      L15_2 = L15_2.info
      L16_2 = "[unit.utils] up_league variants info = "
      L17_2 = #L8_2
      L15_2(L16_2, L17_2)
    end
  end
  L9_2 = {}
  L10_2 = #L8_2
  if 0 < L10_2 and not A3_2 then
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L9_2
    L12_2 = L8_2[1]
    L10_2(L11_2, L12_2)
  else
    L9_2 = L8_2
  end
  L10_2 = #L9_2
  if L10_2 == 0 and A2_2 then
    L10_2 = A2_2
    L11_2 = A0_2
    L12_2 = A1_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2 = L10_2
  end
  return L9_2
end

L10_1.get_titans_for_generation = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = {}
  L6_2 = A0_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.get_current_league_level
  L8_2 = A1_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_1.pvp_arena_leagues
  L8_2 = L8_2.by_id_sorted
  L9_2 = #L8_2
  L9_2 = L8_2[L9_2]
  L9_2 = L9_2.id
  L10_2 = L8_2[1]
  L10_2 = L10_2.id
  L11_2 = L9_2 or L11_2
  if not A4_2 or not L9_2 then
    L11_2 = math
    L11_2 = L11_2.min
    L12_2 = L9_2
    L13_2 = A3_2 or L13_2
    if not A3_2 then
      L13_2 = 0
    end
    L13_2 = L6_2 + L13_2
    L11_2 = L11_2(L12_2, L13_2)
  end
  
  function L12_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3 = 1
    for L5_3 = L2_3, L3_3, L4_3 do
      L6_3 = ipairs
      L7_3 = L1_1._pets_by_league
      L7_3 = L7_3[L5_3]
      if not L7_3 then
        L7_3 = {}
      end
      L6_3, L7_3, L8_3 = L6_3(L7_3)
      for L9_3, L10_3 in L6_3, L7_3, L8_3 do
        L11_3 = L10_1.pet_can_be_dropped
        L12_3 = L10_3
        L13_3 = A1_2
        L11_3 = L11_3(L12_3, L13_3)
        if L11_3 then
          L11_3 = A0_2.model
          L11_3 = L11_3.pets
          L12_3 = L10_3.id
          L11_3 = L11_3[L12_3]
          L12_3 = 0
          L14_3 = L11_3
          L13_3 = L11_3.is_unlocked
          L13_3 = L13_3(L14_3)
          if L13_3 then
            L13_3 = A0_2.model
            L13_3 = L13_3.inventory
            L14_3 = L13_3
            L13_3 = L13_3.get_items_count
            L16_3 = L11_3
            L15_3 = L11_3.get_stone_item_id
            L15_3, L16_3 = L15_3(L16_3)
            L13_3 = L13_3(L14_3, L15_3, L16_3)
            L15_3 = L11_3
            L14_3 = L11_3.get_stones_for_evolve
            L14_3 = L14_3(L15_3)
            if L14_3 then
              L12_3 = L13_3 / L14_3
            end
          end
          L13_3 = table
          L13_3 = L13_3.insert
          L14_3 = L5_2
          L15_3 = {}
          L16_3 = L10_3.id
          L15_3.id = L16_3
          L15_3.priority = L12_3
          L13_3(L14_3, L15_3)
        end
      end
    end
  end
  
  L13_2 = L12_2
  L14_2 = L10_2
  L15_2 = L11_2
  L13_2(L14_2, L15_2)
  L13_2 = L5_2[1]
  if not L13_2 then
    L13_2 = L12_2
    L14_2 = L11_2 + 1
    L15_2 = L9_2
    L13_2(L14_2, L15_2)
  end
  L13_2 = table
  L13_2 = L13_2.sort
  L14_2 = L5_2
  
  function L15_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.id
      L3_3 = A1_3.id
      L2_3 = L2_3 > L3_3
      return L2_3
    else
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      L2_3 = L2_3 > L3_3
      return L2_3
    end
  end
  
  L13_2(L14_2, L15_2)
  L13_2 = {}
  if A2_2 then
    L14_2 = ipairs
    L15_2 = L5_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L13_2
      L21_2 = L18_2.id
      L19_2(L20_2, L21_2)
    end
  else
    L14_2 = L5_2[1]
    if L14_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L13_2
      L16_2 = L5_2[1]
      L16_2 = L16_2.id
      L14_2(L15_2, L16_2)
    end
  end
  return L13_2
end

L10_1.get_pets_for_generation = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  if A1_2 then
    if A2_2 < 1 then
      A2_2 = 1
    end
    L4_2 = ipairs
    L5_2 = A1_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L1_1.units
      L9_2 = L9_2.by_id
      L9_2 = L9_2[L8_2]
      L10_2 = L9_2.get_level
      if not L10_2 then
        L10_2 = 1
      end
      if A2_2 >= L10_2 then
        L11_2 = L10_1.is_drop_unlocked
        L12_2 = L8_2
        L13_2 = A0_2
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L11_2 = table
          L11_2 = L11_2.insert
          L12_2 = L3_2
          L13_2 = L8_2
          L11_2(L12_2, L13_2)
        end
      end
    end
  end
  return L3_2
end

L10_1.filter_units_by_arena = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_1.units
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L10_1.is_unit_active
    L9_2 = L7_2
    L10_2 = A0_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L7_2.unit_type
      L9_2 = L8_1.unit_type
      L9_2 = L9_2.hero
      if L8_2 == L9_2 then
        L8_2 = L10_1.is_drop_unlocked
        L9_2 = L7_2.id
        L10_2 = A0_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          L8_2 = L10_1.is_premium
          L9_2 = L7_2.id
          L8_2 = L8_2(L9_2)
          if not L8_2 then
            L8_2 = table
            L8_2 = L8_2.insert
            L9_2 = L2_2
            L10_2 = L7_2.id
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L3_2 = L10_1.filter_units_by_arena
  L4_2 = A0_2
  L5_2 = L2_2
  L6_2 = A1_2
  return L3_2(L4_2, L5_2, L6_2)
end

L10_1.get_normal_hero_list_filtered_by_arena = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.filter_units_by_arena
  L3_2 = A0_2
  L4_2 = L10_1.get_titans_list
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L10_1.get_titans_list_filtered_by_arena = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.filter_units_by_arena
  L3_2 = A0_2
  L4_2 = L10_1.get_pets_list
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L10_1.get_pets_list_filtered_by_arena = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2.relic
  if not L3_2 then
    L3_2 = A2_2
  end
  A1_2.relic = L3_2
  L3_2 = A0_2.relic_tag
  if not L3_2 then
    L3_2 = A2_2
  end
  A1_2.relic_tag = L3_2
  L3_2 = 1
  while true do
    L4_2 = L0_1.is_element_in_table
    L5_2 = L8_1.hero_fields
    L6_2 = "relic_slot_"
    L7_2 = L3_2
    L6_2 = L6_2 .. L7_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      break
    end
    L4_2 = "relic_slot_"
    L5_2 = L3_2
    L4_2 = L4_2 .. L5_2
    L5_2 = "relic_slot_"
    L6_2 = L3_2
    L5_2 = L5_2 .. L6_2
    L5_2 = A0_2[L5_2]
    if not L5_2 then
      L5_2 = A2_2
    end
    A1_2[L4_2] = L5_2
    L3_2 = L3_2 + 1
  end
end

L10_1.copy_all_relics = L11_1
return L10_1
