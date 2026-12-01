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

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2.season_seed = A1_2
end

L4_1.set_season_seed = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2.seed = A1_2
end

L4_1.set_seed = L5_1
L5_1 = 30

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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
    L16_2 = A0_2.last_used
    L17_2 = "common_"
    L18_2 = L14_2
    L17_2 = L17_2 .. L18_2
    L18_2 = table
    L18_2 = L18_2.concat
    L19_2 = L15_2
    L20_2 = ";"
    L18_2 = L18_2(L19_2, L20_2)
    L16_2[L17_2] = L18_2
  end
  L11_2 = ipairs
  L12_2 = L6_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = A0_2.last_used
    L17_2 = "legend_"
    L18_2 = L14_2
    L17_2 = L17_2 .. L18_2
    L18_2 = table
    L18_2 = L18_2.concat
    L19_2 = L15_2
    L20_2 = ";"
    L18_2 = L18_2(L19_2, L20_2)
    L16_2[L17_2] = L18_2
  end
end

L4_1.save_variants = L6_1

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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L4_2 = A1_2.ds
  L4_2 = L4_2.hero_event_squad
  L5_2 = L4_2
  L4_2 = L4_2.get_squad
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_all
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  if not A3_2 then
    L6_2 = A1_2.ds
    L6_2 = L6_2.actions
    L6_2 = L6_2.hero_event
    L7_2 = L6_2
    L6_2 = L6_2.get_season_def
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2.hero_def
    if L7_2 then
      L7_2 = L6_2.hero_def
      L7_2 = L7_2.id
      if L7_2 then
        goto lbl_46
      end
    end
    L7_2 = nil
    ::lbl_46::
    if L7_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L4_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = {}
  L7_2 = {}
  L8_2 = L3_1.get_legend_list
  L9_2 = A1_2.exec_time
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L10_2 = L0_1.filter
  L11_2 = L8_2
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L0_1.is_element_in_table
    L2_3 = L4_2
    L3_3 = A0_3
    L1_3 = L1_3(L2_3, L3_3)
    L1_3 = not L1_3
    return L1_3
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.get_used
  L10_2 = L10_2(L11_2)
  L11_2 = L1_1.pvp_arena_leagues
  L11_2 = L11_2.by_id_sorted
  L12_2 = #L11_2
  L12_2 = L11_2[L12_2]
  L12_2 = L12_2.id
  L13_2 = math
  L13_2 = L13_2.max
  L14_2 = L1_1.hero_event_settings
  L14_2 = L14_2.mercenary_arena
  L14_2 = L12_2 - L14_2
  L15_2 = 1
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L13_2
  L15_2 = L12_2
  L16_2 = 1
  for L17_2 = L14_2, L15_2, L16_2 do
    L18_2 = ipairs
    L19_2 = L1_1._heroes_by_league
    L19_2 = L19_2[L17_2]
    L18_2, L19_2, L20_2 = L18_2(L19_2)
    for L21_2, L22_2 in L18_2, L19_2, L20_2 do
      L23_2 = L3_1.is_unit_active
      L24_2 = L22_2
      L25_2 = A1_2.exec_time
      L23_2 = L23_2(L24_2, L25_2)
      if L23_2 then
        L23_2 = L0_1.is_element_in_table
        L24_2 = L4_2
        L25_2 = L22_2.id
        L23_2 = L23_2(L24_2, L25_2)
        if not L23_2 then
          L23_2 = table
          L23_2 = L23_2.insert
          L24_2 = L7_2
          L25_2 = L22_2.id
          L23_2(L24_2, L25_2)
          L23_2 = L22_2.id
          L23_2 = L10_2[L23_2]
          if not L23_2 then
            L23_2 = table
            L23_2 = L23_2.insert
            L24_2 = L6_2
            L25_2 = L22_2.id
            L23_2(L24_2, L25_2)
          end
        end
      end
    end
  end
  L14_2 = ipairs
  L15_2 = L8_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L10_2[L18_2]
    if not L19_2 then
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L9_2
      L21_2 = L18_2
      L19_2(L20_2, L21_2)
    end
  end
  L15_2 = A0_2
  L14_2 = A0_2.build_drop_list
  L16_2 = A0_2.state
  L16_2 = L16_2.season_seed
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = {}
  L15_2.heroes = L6_2
  L15_2.all_heroes = L7_2
  L15_2.legend_heroes = L9_2
  L15_2.all_legend_heroes = L8_2
  L15_2.drop_list = L14_2
  return L15_2
end

L4_1.generate_mercenary_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = L1_1.hero_event_settings
  L2_2 = L2_2.drop_common_hire_probe
  L3_2 = L1_1.hero_event_settings
  L3_2 = L3_2.drop_legend_hire_probe
  L4_2 = L2_2 + L3_2
  L5_2 = L2_1
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L9_2 = 1
  L10_2 = L4_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L7_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    if L12_2 <= L2_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L8_2
      L15_2 = "common"
      L13_2(L14_2, L15_2)
    else
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L8_2
      L15_2 = "legend"
      L13_2(L14_2, L15_2)
    end
  end
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = L5_2
    L14_2 = L5_2.random
    L16_2 = 1
    L17_2 = #L7_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = assert
    L16_2 = L7_2[L14_2]
    L15_2 = L15_2(L16_2)
    L6_2[L15_2] = L13_2
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L7_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L9_2 = L6_2[1]
  if L9_2 == "legend" then
    L6_2[1] = "common"
    L9_2 = 2
    L10_2 = L4_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L6_2[L12_2]
      if L13_2 == "common" then
        L6_2[L12_2] = "legend"
        break
      end
    end
  end
  return L6_2
end

L4_1.build_drop_list = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = nil
  L5_2 = A0_2.state
  L5_2 = L5_2.drop_count
  L5_2 = L5_2 + 1
  L6_2 = A1_2.drop_list
  L6_2 = L6_2[L5_2]
  if not L6_2 then
    L5_2 = 1
    L7_2 = A1_2.drop_list
    L6_2 = L7_2[L5_2]
  end
  L7_2 = A0_2.state
  L7_2.drop_count = L5_2
  if A2_2 then
    L7_2 = L3_1.is_premium
    L8_2 = A2_2
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L0_1.is_element_in_table
      L9_2 = A1_2.all_legend_heroes
      L10_2 = A2_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L6_2 = "legend"
      else
        A2_2 = nil
      end
    else
      L8_2 = L0_1.is_element_in_table
      L9_2 = A1_2.all_heroes
      L10_2 = A2_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L6_2 = "common"
      else
        A2_2 = nil
      end
    end
  end
  if L6_2 == "legend" then
    L8_2 = A0_2
    L7_2 = A0_2.do_choose_mercenary
    L9_2 = A1_2.all_legend_heroes
    L10_2 = A1_2.legend_heroes
    L11_2 = A2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L4_2 = L8_2
    L3_2 = L7_2
  else
    L8_2 = A0_2
    L7_2 = A0_2.do_choose_mercenary
    L9_2 = A1_2.all_heroes
    L10_2 = A1_2.heroes
    L11_2 = A2_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L4_2 = L8_2
    L3_2 = L7_2
  end
  L8_2 = A0_2
  L7_2 = A0_2.save_variants
  L9_2 = L3_2
  L10_2 = L6_2 or L10_2
  if not L4_2 or not L6_2 then
    L10_2 = nil
  end
  L7_2(L8_2, L9_2, L10_2)
  return L3_2
end

L4_1.choose_mercenary = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = nil
  L5_2 = {}
  L6_2 = {}
  L7_2 = L2_1
  L8_2 = A0_2.state
  L8_2 = L8_2.seed
  L7_2 = L7_2(L8_2)
  L8_2 = 1
  if A3_2 then
    L6_2[A3_2] = true
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L5_2
    L11_2 = A3_2
    L9_2(L10_2, L11_2)
    L9_2 = L0_1.filter
    L10_2 = A2_2
    
    function L11_2(A0_3)
      local L1_3
      L1_3 = A3_2
      L1_3 = A0_3 ~= L1_3
      return L1_3
    end
    
    L9_2(L10_2, L11_2)
    L8_2 = 2
  end
  L9_2 = L8_2
  L10_2 = 3
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = A2_2[1]
    if not L13_2 then
      L4_2 = true
      L13_2 = ipairs
      L14_2 = A1_2
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = L6_2[L17_2]
        if not L18_2 then
          L18_2 = table
          L18_2 = L18_2.insert
          L19_2 = A2_2
          L20_2 = L17_2
          L18_2(L19_2, L20_2)
        end
      end
      L13_2 = A2_2[1]
      if not L13_2 then
        L13_2 = log
        L13_2 = L13_2.info
        L14_2 = "he choose mercenary - use dublicate"
        L13_2(L14_2)
        L13_2 = L0_1.copy
        L14_2 = A1_2
        L13_2 = L13_2(L14_2)
        A2_2 = L13_2
      end
    end
    L14_2 = L7_2
    L13_2 = L7_2.random
    L15_2 = 1
    L16_2 = #A2_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = A2_2[L13_2]
    L6_2[L14_2] = true
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L5_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = A2_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
  L9_2 = L5_2
  L10_2 = L4_2
  return L9_2, L10_2
end

L4_1.do_choose_mercenary = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.get_context
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.generate_mercenary_data
  L5_2 = L2_2
  L6_2 = nil
  L7_2 = nil
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = L1_1.hero_event_settings
  L4_2 = L4_2.drop_common_hire_probe
  L5_2 = L1_1.hero_event_settings
  L5_2 = L5_2.drop_legend_hire_probe
  L6_2 = L4_2 + L5_2
  L7_2 = L2_1
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.random
  L10_2 = 1
  L11_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = nil
  if L4_2 >= L8_2 then
    L9_2 = L3_2.heroes
    L10_2 = L9_2[1]
    if not L10_2 then
      L9_2 = L3_2.all_heroes
    end
  else
    L9_2 = L3_2.legend_heroes
    L10_2 = L9_2[1]
    if not L10_2 then
      L9_2 = L3_2.all_legend_heroes
    end
  end
  L11_2 = L7_2
  L10_2 = L7_2.random
  L12_2 = 1
  L13_2 = #L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L9_2[L10_2]
  return L11_2
end

L4_1.get_random_mercenary = L6_1
return L4_1
