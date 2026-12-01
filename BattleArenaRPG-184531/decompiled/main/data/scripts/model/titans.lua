local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = 3

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.is_unlocked
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = true
      return L6_2
    end
  end
  L1_2 = false
  return L1_2
end

L2_1.have_titan = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L0_1.titans_settings
  L1_2 = L1_2.start_titans
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2[L6_2]
    L9_2 = L7_2
    L8_2 = L7_2.is_unlocked
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.accept
      L8_2(L9_2)
    end
  end
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.update_team_power
  L2_2(L3_2)
end

L2_1.add_first_titans = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = 0
  L4_2 = A0_2
  L5_2 = A1_2 - 1
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L0_1.titans_levels
    L8_2 = L8_2.by_level
    L8_2 = L8_2[L7_2]
    L9_2 = L8_2.exp
    L3_2 = L3_2 + L9_2
  end
  L4_2 = L0_1
  L5_2 = L4_2
  L4_2 = L4_2.get_items_by_category
  L6_2 = L1_1.item_category_types
  L6_2 = L6_2.titan_exp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.quality
    L3_3 = A1_3.quality
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L10_2.exp
    L12_2 = L3_2 / L12_2
    L11_2 = L11_2(L12_2)
    L12_2 = L10_2.quality
    if L12_2 == 1 and L11_2 < 1 then
      L11_2 = 1
    end
    L12_2 = L10_2.exp
    L12_2 = L12_2 * L11_2
    L3_2 = L3_2 - L12_2
    L12_2 = L10_2.quality
    if L12_2 == 1 and 0 < L3_2 then
      L11_2 = L11_2 + 1
    end
    if 0 < L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L2_2
      L14_2 = {}
      L15_2 = L10_2.id
      L14_2.id = L15_2
      L14_2.amount = L11_2
      L15_2 = L1_1.reward_type
      L15_2 = L15_2.item
      L14_2.type = L15_2
      L12_2(L13_2, L14_2)
    end
    if L3_2 <= 0 then
      break
    end
  end
  return L2_2
end

L2_1.calc_exp_items = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = {}
  L4_2 = L0_1.titan_evolution
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A0_2]
  L5_2 = L4_2.equipment_slots
  L5_2 = L5_2.ranks
  L5_2 = L5_2[A2_2]
  L6_2 = 1
  L7_2 = L3_1
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = "equip"
    L11_2 = L9_2
    L10_2 = L10_2 .. L11_2
    L11_2 = L5_2[L10_2]
    L12_2 = L11_2.level
    if A1_2 >= L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L3_2
      L14_2 = {}
      L15_2 = L11_2.id
      L14_2.id = L15_2
      L15_2 = L1_1.reward_type
      L15_2 = L15_2.titan_item
      L14_2.type = L15_2
      L14_2.amount = 1
      L12_2(L13_2, L14_2)
      L12_2 = L0_1.titans_items_quality
      L12_2 = L12_2.by_id
      L13_2 = L11_2.quality
      L12_2 = L12_2[L13_2]
      L13_2 = L12_2.max_star
      L14_2 = 0
      L15_2 = 2
      L16_2 = L13_2
      L17_2 = 1
      for L18_2 = L15_2, L16_2, L17_2 do
        L19_2 = L0_1.titans_items_evolve
        L19_2 = L19_2.by_id
        L19_2 = L19_2[L18_2]
        L20_2 = L19_2.quality
        L20_2 = L20_2.by_id
        L21_2 = L11_2.quality
        L20_2 = L20_2[L21_2]
        if not L20_2 then
          L21_2 = L19_2.quality
          L21_2 = L21_2.by_id_sorted
          L22_2 = L19_2.quality
          L22_2 = L22_2.by_id_sorted
          L22_2 = #L22_2
          L20_2 = L21_2[L22_2]
        end
        L21_2 = L20_2.need_fragments
        L14_2 = L14_2 + L21_2
      end
      if 0 < L14_2 then
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L3_2
        L17_2 = {}
        L18_2 = L11_2.fragment_id
        L17_2.id = L18_2
        L18_2 = L1_1.reward_type
        L18_2 = L18_2.titan_item
        L17_2.type = L18_2
        L17_2.amount = L14_2
        L15_2(L16_2, L17_2)
      end
      L15_2 = L12_2.max_level
      L16_2 = L0_1
      L17_2 = L16_2
      L16_2 = L16_2.get_items_by_category
      L18_2 = L1_1.item_category_types
      L18_2 = L18_2.titan_spark
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = ipairs
      L18_2 = L16_2
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L21_2.quality
        L23_2 = L11_2.quality
        if L22_2 == L23_2 then
          L22_2 = 0
          L23_2 = 1
          L24_2 = L15_2
          L25_2 = 1
          for L26_2 = L23_2, L24_2, L25_2 do
            L27_2 = L0_1.titans_items_level_up
            L27_2 = L27_2.by_id
            L27_2 = L27_2[L26_2]
            L28_2 = L27_2.spark
            L22_2 = L22_2 + L28_2
          end
          L23_2 = table
          L23_2 = L23_2.insert
          L24_2 = L3_2
          L25_2 = {}
          L26_2 = L21_2.id
          L25_2.id = L26_2
          L26_2 = L1_1.reward_type
          L26_2 = L26_2.item
          L25_2.type = L26_2
          L26_2 = math
          L26_2 = L26_2.ceil
          L27_2 = L21_2.enhance_value
          L27_2 = L22_2 / L27_2
          L26_2 = L26_2(L27_2)
          L25_2.amount = L26_2
          L23_2(L24_2, L25_2)
          break
        end
      end
    end
  end
  return L3_2
end

L2_1.calc_eq_items = L4_1
return L2_1
