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
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  L4_2 = L1_1.action_settings
  L4_2 = L4_2.event_sale_hero_arena
  L5_2 = ipairs
  L6_2 = L1_1.units
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.get_level
    if L10_2 then
      L10_2 = L9_2.get_level
      if L4_2 <= L10_2 then
        L10_2 = L9_2.unit_type
        L11_2 = L2_1.unit_type
        L11_2 = L11_2.hero
        if L10_2 == L11_2 then
          L10_2 = L3_1.is_unit_active
          L11_2 = L9_2
          L12_2 = A2_2
          L10_2 = L10_2(L11_2, L12_2)
          if L10_2 then
            L10_2 = L3_1.is_premium
            L11_2 = L9_2.id
            L10_2 = L10_2(L11_2)
            if not L10_2 then
              L10_2 = L3_1.is_drop_unlocked
              L11_2 = L9_2.id
              L12_2 = A2_2
              L10_2 = L10_2(L11_2, L12_2)
              if L10_2 then
                L10_2 = L0_1.is_element_in_table
                L11_2 = A1_2
                L12_2 = L9_2.soul_stone_id
                L10_2 = L10_2(L11_2, L12_2)
                if not L10_2 then
                  L10_2 = table
                  L10_2 = L10_2.insert
                  L11_2 = L3_2
                  L12_2 = L9_2.soul_stone_id
                  L10_2(L11_2, L12_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L5_2 = A0_2.rand
  L6_2 = L5_2
  L5_2 = L5_2.random_element
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  return L5_2
end

L4_1.hero_generator = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.units
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.unit_type
    L10_2 = L2_1.unit_type
    L10_2 = L10_2.pet
    if L9_2 == L10_2 then
      L9_2 = L3_1.is_unit_active
      L10_2 = L8_2
      L11_2 = A2_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L0_1.is_element_in_table
        L10_2 = A1_2
        L11_2 = L8_2.soul_stone_id
        L9_2 = L9_2(L10_2, L11_2)
        if not L9_2 then
          L9_2 = table
          L9_2 = L9_2.insert
          L10_2 = L3_2
          L11_2 = L8_2.soul_stone_id
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  L4_2 = A0_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random_element
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  return L4_2
end

L4_1.pet_generator = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_1.event_sale_relics
  L5_2 = L5_2.by_n_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L0_1.is_element_in_table
    L10_2 = A1_2
    L11_2 = L8_2.id
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A0_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random_element
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.id
  return L5_2
end

L4_1.relic_generator = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = {}
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = A0_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.league
  L6_2 = 1
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L1_1.event_sale_skins
  L6_2 = L6_2.by_n_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L1_1.skins
    L10_2 = L10_2.by_id
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L1_1.units
    L11_2 = L11_2.by_id
    L12_2 = L10_2.hero_id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2.get_level
    if L4_2 >= L12_2 then
      L12_2 = L0_1.is_element_in_table
      L13_2 = A1_2
      L14_2 = L9_2.id
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L3_2
        L14_2 = L9_2.id
        L12_2(L13_2, L14_2)
      end
    end
  end
  L5_2 = 0
  L6_2 = #L3_2
  if L6_2 == 0 and A1_2 then
    L6_2 = A1_2[1]
    if L6_2 then
      L5_2 = A1_2[1]
    end
  end
  L6_2 = #L3_2
  L6_2 = L5_2 or L6_2
  if L6_2 ~= 0 or not L5_2 then
    L6_2 = A0_2.rand
    L7_2 = L6_2
    L6_2 = L6_2.random_element
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  return L6_2
end

L4_1.skin_generator = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.event_sale_items
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = A0_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random
  L6_2 = 1
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

L4_1.item_generator = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L1_1.event_sale_good_items
  L3_2 = L3_2.by_id_sorted
  L3_2 = #L3_2
  L4_2 = A0_2.rand
  L5_2 = L4_2
  L4_2 = L4_2.random
  L6_2 = 1
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  return L4_2
end

L4_1.good_item_generator = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.generated_at
  L2_2 = A1_2 > L2_2
  return L2_2
end

L4_1.need_generate = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A3_2.rewards
  L4_2 = #L4_2
  L5_2 = {}
  L6_2 = L2_1.generate_type
  L6_2 = L6_2._tostring
  L7_2 = A3_2.generate_type
  L6_2 = L6_2[L7_2]
  L7_2 = 1
  L8_2 = L4_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = tonumber
    L12_2 = "id"
    L13_2 = L10_2
    L12_2 = L12_2 .. L13_2
    L12_2 = A0_2[L12_2]
    L11_2 = L11_2(L12_2)
    if L11_2 and L11_2 ~= 0 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = A3_2.free_id
  if L7_2 then
    L7_2 = A1_2.ds
    L7_2 = L7_2.actions
    L7_2 = L7_2.event_sale
    L8_2 = L7_2
    L7_2 = L7_2.unset_free_reward
    L9_2 = A3_2.free_id
    L10_2 = A2_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = 1
  L8_2 = L4_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L6_2
    L12_2 = "_generator"
    L11_2 = L11_2 .. L12_2
    L11_2 = L4_1[L11_2]
    L12_2 = A1_2
    L13_2 = L5_2
    L14_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = "id"
    L13_2 = L10_2
    L12_2 = L12_2 .. L13_2
    A0_2[L12_2] = L11_2
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L5_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = A1_2.ds
  L7_2 = L7_2.actions
  L7_2 = L7_2.event_sale
  L8_2 = L7_2
  L7_2 = L7_2.get_info
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.def
  L8_2 = L8_2.start_at
  A0_2.generated_at = L8_2
end

L4_1.generate = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = nil
  L3_2 = A1_2.generate_type
  L4_2 = L2_1.generate_type
  L4_2 = L4_2.hero
  if L3_2 ~= L4_2 then
    L3_2 = A1_2.generate_type
    L4_2 = L2_1.generate_type
    L4_2 = L4_2.pet
    if L3_2 ~= L4_2 then
      goto lbl_15
    end
  end
  L3_2 = L2_1.reward_type
  L2_2 = L3_2.item
  goto lbl_30
  ::lbl_15::
  L3_2 = A1_2.generate_type
  L4_2 = L2_1.generate_type
  L4_2 = L4_2.relic
  if L3_2 == L4_2 then
    L3_2 = L2_1.reward_type
    L2_2 = L3_2.relic
  else
    L3_2 = A1_2.generate_type
    L4_2 = L2_1.generate_type
    L4_2 = L4_2.skin
    if L3_2 == L4_2 then
      L3_2 = L2_1.reward_type
      L2_2 = L3_2.skin
    end
  end
  ::lbl_30::
  L3_2 = {}
  L4_2 = A1_2.generate_type
  L5_2 = L2_1.generate_type
  L5_2 = L5_2.item
  if L4_2 == L5_2 then
    L4_2 = A0_2.id1
    L5_2 = L1_1.event_sale_items
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = A0_2.insert_res
    L7_2 = L3_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  else
    L4_2 = A1_2.generate_type
    L5_2 = L2_1.generate_type
    L5_2 = L5_2.good_item
    if L4_2 == L5_2 then
      L4_2 = A0_2.id1
      L5_2 = L1_1.event_sale_good_items
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L6_2 = A0_2.insert_res
      L7_2 = L3_2
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    else
      L4_2 = ipairs
      L5_2 = A1_2.rewards
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = {}
        L11_2.type = L2_2
        L12_2 = tonumber
        L13_2 = "id"
        L14_2 = L7_2
        L13_2 = L13_2 .. L14_2
        L13_2 = A0_2[L13_2]
        L12_2 = L12_2(L13_2)
        L11_2.id = L12_2
        L12_2 = L8_2.amount
        L11_2.amount = L12_2
        L12_2 = L8_2.tag
        L11_2.tag = L12_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  return L3_2
end

L4_1.dump = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A1_2.rewards
  L3_2 = L3_2.by_n_sorted
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2
    L9_2 = {}
    L10_2 = L6_2.amount
    L9_2.amount = L10_2
    L10_2 = L6_2.type
    L9_2.type = L10_2
    L10_2 = L6_2.tag
    L9_2.tag = L10_2
    L10_2 = L6_2.id
    L9_2.id = L10_2
    L7_2(L8_2, L9_2)
  end
end

L4_1.insert_res = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = nil
  L3_2 = A1_2.generate_type
  if L3_2 then
    L3_2 = A1_2.generate_type
    L4_2 = L2_1.generate_type
    L4_2 = L4_2.none
    if L3_2 ~= L4_2 then
      L3_2 = A1_2.free_id
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.dump
        L5_2 = A1_2
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = L1_1.skins
        L4_2 = L4_2.by_id
        L5_2 = L3_2[1]
        L5_2 = L5_2.id
        L4_2 = L4_2[L5_2]
        L5_2 = L4_2.type
        L6_2 = L2_1.skin_types
        L6_2 = L6_2.epic
        if L5_2 == L6_2 then
          L5_2 = L1_1.settings
          L5_2 = L5_2.event_sale_epic_skin_free_price
          if L5_2 then
            goto lbl_31
            L2_2 = L5_2 or L2_2
          end
        end
        L2_2 = nil
      end
    end
  end
  ::lbl_31::
  return L2_2
end

L4_1.get_free_price = L5_1
return L4_1
