local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.random"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.unit_utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = 30

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = L7_2.id
    L8_2(L9_2, L10_2)
    L8_2 = L7_2.id
    L2_2[L8_2] = true
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_all = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L10_2 = L6_2
    L9_2 = L6_2.dump
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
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

L4_1.dump_all = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.do_reborn
    L6_2(L7_2)
  end
end

L4_1.do_reborn = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.depths_chaos_squad
  L3_2 = L2_2
  L2_2 = L2_2.get_squad
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_all
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = {}
  L6_2 = L1_1.depths_chaos_available_units
  L6_2 = L6_2.by_id
  L7_2 = A1_2.ds
  L7_2 = L7_2.depths_chaos
  L8_2 = L7_2
  L7_2 = L7_2.get_season_units
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = L3_1.get_legend_list
  L10_2 = A1_2.exec_time
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = L0_1.filter
  L12_2 = L9_2
  
  function L13_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L6_2[A0_3]
    if L1_3 then
      L1_3 = L8_2[A0_3]
      L1_3 = L0_1.is_element_in_table
      L2_3 = L2_2
      L3_3 = A0_3
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = not L1_3 and L1_3
    end
    return L1_3
  end
  
  L11_2(L12_2, L13_2)
  L12_2 = A0_2
  L11_2 = A0_2.get_used
  L11_2 = L11_2(L12_2)
  L12_2 = L1_1.pvp_arena_leagues
  L12_2 = L12_2.by_id_sorted
  L13_2 = #L12_2
  L13_2 = L12_2[L13_2]
  L13_2 = L13_2.id
  L14_2 = math
  L14_2 = L14_2.max
  L15_2 = L1_1.depths_chaos_settings
  L15_2 = L15_2.mercenary_arena
  L15_2 = L13_2 - L15_2
  L16_2 = 1
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L14_2
  L16_2 = L13_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = ipairs
    L20_2 = L1_1._heroes_by_league
    L20_2 = L20_2[L18_2]
    if not L20_2 then
      L20_2 = {}
    end
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = L23_2.id
      L24_2 = L6_2[L24_2]
      if L24_2 then
        L24_2 = L23_2.id
        L24_2 = L8_2[L24_2]
        if not L24_2 then
          L24_2 = L3_1.is_unit_active
          L25_2 = L23_2
          L26_2 = A1_2.exec_time
          L24_2 = L24_2(L25_2, L26_2)
          if L24_2 then
            L24_2 = L0_1.is_element_in_table
            L25_2 = L2_2
            L26_2 = L23_2.id
            L24_2 = L24_2(L25_2, L26_2)
            if not L24_2 then
              L24_2 = table
              L24_2 = L24_2.insert
              L25_2 = L5_2
              L26_2 = L23_2.id
              L24_2(L25_2, L26_2)
              L24_2 = L23_2.id
              L24_2 = L11_2[L24_2]
              if not L24_2 then
                L24_2 = L0_1.is_element_in_table
                L25_2 = L3_2
                L26_2 = L23_2.id
                L24_2 = L24_2(L25_2, L26_2)
                if not L24_2 then
                  L24_2 = table
                  L24_2 = L24_2.insert
                  L25_2 = L4_2
                  L26_2 = L23_2.id
                  L24_2(L25_2, L26_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L15_2 = L5_2[1]
  if not L15_2 then
    L15_2 = 1
    L16_2 = L14_2 - 1
    L17_2 = 1
    for L18_2 = L15_2, L16_2, L17_2 do
      L19_2 = ipairs
      L20_2 = L1_1._heroes_by_league
      L20_2 = L20_2[L18_2]
      L19_2, L20_2, L21_2 = L19_2(L20_2)
      for L22_2, L23_2 in L19_2, L20_2, L21_2 do
        L24_2 = L23_2.id
        L24_2 = L6_2[L24_2]
        if L24_2 then
          L24_2 = L23_2.id
          L24_2 = L8_2[L24_2]
          if not L24_2 then
            L24_2 = L3_1.is_unit_active
            L25_2 = L23_2
            L26_2 = A1_2.exec_time
            L24_2 = L24_2(L25_2, L26_2)
            if L24_2 then
              L24_2 = L0_1.is_element_in_table
              L25_2 = L2_2
              L26_2 = L23_2.id
              L24_2 = L24_2(L25_2, L26_2)
              if not L24_2 then
                L24_2 = table
                L24_2 = L24_2.insert
                L25_2 = L5_2
                L26_2 = L23_2.id
                L24_2(L25_2, L26_2)
                L24_2 = L23_2.id
                L24_2 = L11_2[L24_2]
                if not L24_2 then
                  L24_2 = L0_1.is_element_in_table
                  L25_2 = L3_2
                  L26_2 = L23_2.id
                  L24_2 = L24_2(L25_2, L26_2)
                  if not L24_2 then
                    L24_2 = table
                    L24_2 = L24_2.insert
                    L25_2 = L4_2
                    L26_2 = L23_2.id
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
  L15_2 = ipairs
  L16_2 = L9_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L11_2[L19_2]
    if not L20_2 then
      L20_2 = L0_1.is_element_in_table
      L21_2 = L3_2
      L22_2 = L19_2
      L20_2 = L20_2(L21_2, L22_2)
      if not L20_2 then
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = L10_2
        L22_2 = L19_2
        L20_2(L21_2, L22_2)
      end
    end
  end
  L15_2 = {}
  L15_2.heroes = L4_2
  L15_2.all_heroes = L5_2
  L15_2.legend_heroes = L10_2
  L15_2.all_legend_heroes = L9_2
  return L15_2
end

L4_1.generate_mercenary_data = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = nil
  L6_2 = A2_2
  L5_2 = A2_2.get_rooms_by_type
  L7_2 = "hire"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = tonumber
  L7_2 = A2_2.quality
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = L1_1.depths_chaos_mercenary
  L7_2 = L7_2.by_quality
  L7_2 = L7_2[L6_2]
  if not L7_2 then
    L7_2 = L1_1.depths_chaos_mercenary
    L7_2 = L7_2.by_quality
    L7_2 = L7_2[1]
  end
  L8_2 = L7_2.is_legend
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.do_choose_mercenary
    L10_2 = A1_2.all_legend_heroes
    L11_2 = A1_2.legend_heroes
    L12_2 = L7_2.count
    L13_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L4_2 = L9_2
    L3_2 = L8_2
  else
    L9_2 = A0_2
    L8_2 = A0_2.do_choose_mercenary
    L10_2 = A1_2.all_heroes
    L11_2 = A1_2.heroes
    L12_2 = L7_2.count
    L13_2 = L5_2
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L4_2 = L9_2
    L3_2 = L8_2
  end
  L8_2 = L7_2.is_legend
  if L8_2 then
    L8_2 = "legend"
    if L8_2 then
      goto lbl_47
    end
  end
  L8_2 = "common"
  ::lbl_47::
  L10_2 = A0_2
  L9_2 = A0_2.save_variants
  L11_2 = L3_2
  L12_2 = L8_2 or L12_2
  if not L4_2 or not L8_2 then
    L12_2 = nil
  end
  L9_2(L10_2, L11_2, L12_2)
  return L3_2
end

L4_1.choose_mercenary = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L5_2 = nil
  L6_2 = {}
  L7_2 = {}
  L8_2 = A0_2.root
  L8_2 = L8_2.depths_chaos_map
  L9_2 = L2_1
  L10_2 = L8_2.state
  L10_2 = L10_2.generate_seed
  L9_2 = L9_2(L10_2)
  L10_2 = ipairs
  L11_2 = A4_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = 1
    L16_2 = A3_2
    L17_2 = 1
    for L18_2 = L15_2, L16_2, L17_2 do
      L19_2 = A2_2[1]
      if not L19_2 then
        L5_2 = true
        L19_2 = ipairs
        L20_2 = A1_2
        L19_2, L20_2, L21_2 = L19_2(L20_2)
        for L22_2, L23_2 in L19_2, L20_2, L21_2 do
          L24_2 = L7_2[L23_2]
          if not L24_2 then
            L24_2 = table
            L24_2 = L24_2.insert
            L25_2 = A2_2
            L26_2 = L23_2
            L24_2(L25_2, L26_2)
          end
        end
        L19_2 = A2_2[1]
        if not L19_2 then
          L19_2 = log
          L19_2 = L19_2.info
          L20_2 = "depths_chaos choose mercenary - use dublicate"
          L19_2(L20_2)
          L19_2 = L0_1.copy
          L20_2 = A1_2
          L19_2 = L19_2(L20_2)
          A2_2 = L19_2
        end
      end
      L20_2 = L9_2
      L19_2 = L9_2.random
      L21_2 = 1
      L22_2 = #A2_2
      L19_2 = L19_2(L20_2, L21_2, L22_2)
      L20_2 = A2_2[L19_2]
      L7_2[L20_2] = true
      L21_2 = table
      L21_2 = L21_2.insert
      L22_2 = L6_2
      L23_2 = L20_2
      L21_2(L22_2, L23_2)
      L21_2 = table
      L21_2 = L21_2.remove
      L22_2 = A2_2
      L23_2 = L19_2
      L21_2(L22_2, L23_2)
    end
  end
  L10_2 = L6_2
  L11_2 = L5_2
  return L10_2, L11_2
end

L4_1.do_choose_mercenary = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = true
  L4_2 = 1
  while L3_2 do
    L5_2 = A0_2.last_used
    L6_2 = A1_2
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L5_2 = L5_2[L6_2]
    if L5_2 == 0 then
      L3_2 = false
    else
      L6_2 = string
      L6_2 = L6_2.gmatch
      L7_2 = L5_2
      L8_2 = "([^;]+)"
      L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
      for L9_2 in L6_2, L7_2, L8_2 do
        L10_2 = tonumber
        L11_2 = L9_2
        L10_2 = L10_2(L11_2)
        A2_2[L10_2] = true
      end
      L4_2 = L4_2 + 1
    end
  end
end

L4_1.get_used_heroes = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_used_heroes
  L4_2 = "common_"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_used_heroes
  L4_2 = "legend_"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  return L1_2
end

L4_1.get_used = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if A2_2 then
    L3_2 = true
    L4_2 = 1
    while L3_2 do
      L5_2 = A0_2.last_used
      L6_2 = A2_2
      L7_2 = "_"
      L8_2 = L4_2
      L6_2 = L6_2 .. L7_2 .. L8_2
      L5_2 = L5_2[L6_2]
      if L5_2 == 0 then
        L3_2 = false
      else
        L6_2 = A0_2.last_used
        L7_2 = A2_2
        L8_2 = "_"
        L9_2 = L4_2
        L7_2 = L7_2 .. L8_2 .. L9_2
        L6_2[L7_2] = 0
        L4_2 = L4_2 + 1
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_used
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = pairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L4_2
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
  end
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L3_2[L9_2]
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L3_2[L9_2] = true
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  L5_2(L6_2)
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L9_2 = 1
  L10_2 = 1
  L11_2 = ipairs
  L12_2 = L4_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L3_1.is_premium
    L17_2 = L15_2
    L16_2 = L16_2(L17_2)
    if L16_2 then
      L16_2 = L6_2[L10_2]
      if not L16_2 then
        L16_2 = {}
        L6_2[L10_2] = L16_2
      end
      L8_2 = L8_2 + 1
      L16_2 = L6_2[L10_2]
      L16_2[L8_2] = L15_2
      L16_2 = L5_1
      if L8_2 >= L16_2 then
        L8_2 = 0
        L10_2 = L10_2 + 1
      end
    else
      L16_2 = L5_2[L9_2]
      if not L16_2 then
        L16_2 = {}
        L5_2[L9_2] = L16_2
      end
      L7_2 = L7_2 + 1
      L16_2 = L5_2[L9_2]
      L16_2[L7_2] = L15_2
      L16_2 = L5_1
      if L7_2 >= L16_2 then
        L7_2 = 0
        L9_2 = L9_2 + 1
      end
    end
  end
  L11_2 = ipairs
  L12_2 = L5_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.set_variant_list
    L18_2 = "common_"
    L19_2 = L14_2
    L18_2 = L18_2 .. L19_2
    L19_2 = L15_2
    L16_2(L17_2, L18_2, L19_2)
  end
  L11_2 = ipairs
  L12_2 = L6_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = A0_2
    L16_2 = A0_2.set_variant_list
    L18_2 = "legend_"
    L19_2 = L14_2
    L18_2 = L18_2 .. L19_2
    L19_2 = L15_2
    L16_2(L17_2, L18_2, L19_2)
  end
end

L4_1.save_variants = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = #A2_2
  if L3_2 == 1 then
    L3_2 = A0_2.last_used
    L4_2 = tonumber
    L5_2 = A2_2[1]
    L4_2 = L4_2(L5_2)
    L3_2[A1_2] = L4_2
  else
    L3_2 = #A2_2
    if 1 < L3_2 then
      L3_2 = A0_2.last_used
      L4_2 = table
      L4_2 = L4_2.concat
      L5_2 = A2_2
      L6_2 = ";"
      L4_2 = L4_2(L5_2, L6_2)
      L3_2[A1_2] = L4_2
    end
  end
end

L4_1.set_variant_list = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = nil
  L5_2 = L2_1
  L6_2 = A3_2
  L5_2 = L5_2(L6_2)
  L6_2 = A2_2[1]
  if not L6_2 then
    L4_2 = true
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "depths_chaos choose mercenary - use dublicate"
    L6_2(L7_2)
    L6_2 = L0_1.copy
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    A2_2 = L6_2
  end
  L7_2 = L5_2
  L6_2 = L5_2.random
  L8_2 = 1
  L9_2 = #A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A2_2[L6_2]
  L8_2 = L7_2
  L9_2 = L4_2
  return L8_2, L9_2
end

L4_1.do_choose_shop_mercenary = L6_1
return L4_1
