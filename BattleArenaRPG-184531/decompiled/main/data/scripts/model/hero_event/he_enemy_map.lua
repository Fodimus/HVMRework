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
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = 3
L5_1 = 5

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L3_2 = A0_2.state
    L3_2.fortune_negative = 0
    L3_2 = A0_2.state
    L3_2.fortune_counter = 0
    L3_2 = A1_2.ds
    L3_2 = L3_2.user
    L3_2 = L3_2.drop_lists
    L4_2 = L3_2
    L3_2 = L3_2.set
    L5_2 = "hero_event_fortune_drop"
    L6_2 = 0
    L3_2(L4_2, L5_2, L6_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.generate_maps
  L5_2 = A1_2
  L6_2 = 1
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L3_1.do_reset = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2
  L4_2 = A0_2.root
  L4_2 = L4_2.hero_event_fortune
  L5_2 = L4_2
  L4_2 = L4_2.clear
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.reset_enemies
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.state
  L4_2 = L4_2.common_types_counter
  L5_2 = A0_2.state
  L5_2 = L5_2.fortune_counter
  L6_2 = A0_2.state
  L6_2 = L6_2.team_level
  L7_2 = A0_2.state
  L7_2 = L7_2.protect
  L8_2 = A0_2.state
  L8_2 = L8_2.fortune_negative
  L10_2 = A0_2
  L9_2 = A0_2.clear
  L9_2(L10_2)
  L9_2 = A0_2.state
  L9_2.common_types_counter = L4_2
  L9_2 = A0_2.state
  L9_2.protect = L7_2
  L9_2 = A0_2.state
  L9_2.team_level = L6_2
  L9_2 = A0_2.state
  L9_2.fortune_counter = L5_2
  L9_2 = A0_2.state
  L9_2.fortune_negative = L8_2
  L9_2 = A1_2.exec_time
  L10_2 = L2_1
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  L11_2 = A0_2.state
  L11_2.generate_seed = L9_2
  L11_2 = A0_2.state
  L11_2.level = A2_2
  if A3_2 then
    L11_2 = A0_2.state
    L12_2 = A1_2.ds
    L12_2 = L12_2.user
    L13_2 = L12_2
    L12_2 = L12_2.get_team_level
    L12_2 = L12_2(L13_2)
    L11_2.team_level = L12_2
    L11_2 = A0_2.state
    L11_2.protect = 0
  end
  L11_2 = {}
  L12_2 = {}
  L13_2 = {}
  L14_2 = {}
  L15_2 = ipairs
  L16_2 = L1_1.hero_event_map
  L16_2 = L16_2.by_id_sorted
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L19_2.available
    if L20_2 then
      L20_2 = L19_2.with_start
      if L20_2 then
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = L13_2
        L22_2 = L19_2.id
        L20_2(L21_2, L22_2)
      end
      L20_2 = L19_2.with_finish
      if L20_2 then
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = L14_2
        L22_2 = L19_2.id
        L20_2(L21_2, L22_2)
      end
      L20_2 = table
      L20_2 = L20_2.insert
      L21_2 = L12_2
      L22_2 = L19_2.id
      L20_2(L21_2, L22_2)
    end
  end
  L16_2 = L10_2
  L15_2 = L10_2.random_element
  L17_2 = L13_2
  L15_2 = L15_2(L16_2, L17_2)
  L11_2[1] = L15_2
  L15_2 = L0_1.filter
  L16_2 = L14_2
  
  function L17_2(A0_3)
    local L1_3
    L1_3 = L11_2[1]
    L1_3 = A0_3 ~= L1_3
    return L1_3
  end
  
  L15_2(L16_2, L17_2)
  L16_2 = L10_2
  L15_2 = L10_2.random_element
  L17_2 = L14_2
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L0_1.filter
  L17_2 = L12_2
  
  function L18_2(A0_3)
    local L1_3
    L1_3 = L11_2[1]
    L1_3 = A0_3 ~= L1_3
    return L1_3
  end
  
  L16_2(L17_2, L18_2)
  L16_2 = 2
  L17_2 = L4_1
  L17_2 = L17_2 - 1
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L21_2 = L10_2
    L20_2 = L10_2.random
    L22_2 = 1
    L23_2 = #L12_2
    L20_2 = L20_2(L21_2, L22_2, L23_2)
    L21_2 = L12_2[L20_2]
    L22_2 = table
    L22_2 = L22_2.insert
    L23_2 = L11_2
    L24_2 = L21_2
    L22_2(L23_2, L24_2)
    L22_2 = table
    L22_2 = L22_2.remove
    L23_2 = L12_2
    L24_2 = L20_2
    L22_2(L23_2, L24_2)
  end
  L16_2 = table
  L16_2 = L16_2.insert
  L17_2 = L11_2
  L18_2 = L15_2
  L16_2(L17_2, L18_2)
  L16_2 = 0
  L17_2 = 0
  L18_2 = 0
  L19_2 = 1
  L20_2 = 1
  L21_2 = L4_1
  L22_2 = 1
  for L23_2 = L20_2, L21_2, L22_2 do
    L24_2 = L11_2[L23_2]
    L25_2 = L1_1.hero_event_map
    L25_2 = L25_2.by_id
    L25_2 = L25_2[L24_2]
    L26_2 = nil
    L28_2 = A0_2
    L27_2 = A0_2.generate_point_types
    L29_2 = L10_2
    L30_2 = L23_2
    L31_2 = L25_2
    L32_2 = L19_2
    L27_2, L28_2 = L27_2(L28_2, L29_2, L30_2, L31_2, L32_2)
    L19_2 = L28_2
    L26_2 = L27_2
    L27_2 = ipairs
    L28_2 = L25_2.point
    L28_2 = L28_2.by_id_sorted
    L27_2, L28_2, L29_2 = L27_2(L28_2)
    for L30_2, L31_2 in L27_2, L28_2, L29_2 do
      L16_2 = L16_2 + 1
      L32_2 = A0_2[L16_2]
      L33_2 = L31_2.line
      if L18_2 ~= L33_2 then
        L18_2 = L31_2.line
        L17_2 = L17_2 + 1
      end
      L34_2 = L32_2
      L33_2 = L32_2.set_data
      L35_2 = L24_2
      L36_2 = L31_2.id
      L36_2 = L26_2[L36_2]
      L37_2 = L31_2
      L38_2 = A2_2
      L39_2 = L17_2
      L33_2(L34_2, L35_2, L36_2, L37_2, L38_2, L39_2)
      L34_2 = L32_2
      L33_2 = L32_2.set_drop
      L35_2 = A1_2
      L36_2 = L9_2
      L33_2(L34_2, L35_2, L36_2)
    end
  end
end

L3_1.generate_maps = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L5_2 = {}
  L6_2 = {}
  L7_2 = {}
  L8_2 = {}
  L8_2.hire = 0
  L8_2.common = 0
  L8_2.recover = 0
  L9_2 = ipairs
  L10_2 = A3_2.point
  L10_2 = L10_2.by_id_sorted
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L4_1
    L14_2 = A3_2.point
    L14_2 = L14_2.by_id_sorted
    L15_2 = L12_2 + 1
    L14_2 = L14_2[L15_2]
    L14_2 = A2_2 == L14_2 and L14_2
    L15_2 = A3_2.point
    L15_2 = L15_2.by_id_sorted
    L16_2 = L12_2 - 1
    L15_2 = L15_2[L16_2]
    L15_2 = A2_2 == 1 and L15_2
    if L15_2 then
      L17_2 = A1_2
      L16_2 = A1_2.random_element
      L18_2 = {}
      L19_2 = "hire"
      L20_2 = "common"
      L21_2 = "recover"
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L18_2[3] = L21_2
      L16_2 = L16_2(L17_2, L18_2)
      L8_2[L16_2] = 1
      L17_2 = L13_2.id
      L5_2[L17_2] = L16_2
    elseif L14_2 then
      L16_2 = L13_2.id
      L5_2[L16_2] = "main_boss"
    else
      L16_2 = L13_2.fix_type
      if L16_2 then
        L16_2 = L13_2.id
        L17_2 = L13_2.fix_type
        L5_2[L16_2] = L17_2
      else
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L6_2
        L18_2 = {}
        L19_2 = L13_2.line
        L18_2.line = L19_2
        L18_2.type = nil
        L16_2(L17_2, L18_2)
      end
    end
  end
  L9_2 = table
  L9_2 = L9_2.sort
  L10_2 = L6_2
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.line
    L3_3 = A1_3.line
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = A3_2.min_battles
  L10_2 = A3_2.max_battles
  L11_2 = L8_2.common
  L10_2 = L10_2 - L11_2
  L11_2 = 0
  L12_2 = 0
  L13_2 = {}
  L14_2 = ipairs
  L15_2 = L6_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.line
    if L19_2 ~= L12_2 then
      L12_2 = L18_2.line
      L18_2.type = "common"
      L11_2 = L11_2 + 1
    else
      L19_2 = table
      L19_2 = L19_2.insert
      L20_2 = L13_2
      L21_2 = L18_2
      L19_2(L20_2, L21_2)
    end
  end
  L14_2 = L9_2 - L11_2
  L15_2 = L10_2 - L11_2
  if L14_2 < 0 then
    L14_2 = 0
  end
  L17_2 = A1_2
  L16_2 = A1_2.random
  L18_2 = L14_2
  L19_2 = L15_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = math
  L17_2 = L17_2.min
  L18_2 = L16_2
  L19_2 = #L13_2
  L17_2 = L17_2(L18_2, L19_2)
  L16_2 = L17_2
  L17_2 = 1
  L18_2 = L16_2
  L19_2 = 1
  for L20_2 = L17_2, L18_2, L19_2 do
    L22_2 = A1_2
    L21_2 = A1_2.random
    L23_2 = 1
    L24_2 = #L13_2
    L21_2 = L21_2(L22_2, L23_2, L24_2)
    L22_2 = L13_2[L21_2]
    L22_2.type = "common"
    L23_2 = table
    L23_2 = L23_2.remove
    L24_2 = L13_2
    L25_2 = L21_2
    L23_2(L24_2, L25_2)
  end
  L18_2 = A0_2
  L17_2 = A0_2.build_types_list
  L17_2 = L17_2(L18_2)
  L18_2 = {}
  L19_2 = nil
  L20_2 = ipairs
  L21_2 = L17_2
  L20_2, L21_2, L22_2 = L20_2(L21_2)
  for L23_2, L24_2 in L20_2, L21_2, L22_2 do
    L25_2 = L8_2[L24_2]
    if not L25_2 then
      L25_2 = 0
    end
    if not L19_2 and 0 < L25_2 then
      L19_2 = true
    else
      L26_2 = table
      L26_2 = L26_2.insert
      L27_2 = L18_2
      L28_2 = L24_2
      L26_2(L27_2, L28_2)
    end
  end
  L16_2 = #L13_2
  L20_2 = math
  L20_2 = L20_2.min
  L21_2 = A4_2
  L22_2 = #L18_2
  L20_2 = L20_2(L21_2, L22_2)
  L21_2 = 1
  L22_2 = L16_2
  L23_2 = 1
  for L24_2 = L21_2, L22_2, L23_2 do
    L26_2 = A1_2
    L25_2 = A1_2.random
    L27_2 = 1
    L28_2 = #L13_2
    L25_2 = L25_2(L26_2, L27_2, L28_2)
    L26_2 = L13_2[L25_2]
    L27_2 = L18_2[L20_2]
    L26_2.type = L27_2
    L27_2 = table
    L27_2 = L27_2.remove
    L28_2 = L13_2
    L29_2 = L25_2
    L27_2(L28_2, L29_2)
    L20_2 = L20_2 + 1
    L27_2 = #L18_2
    if L20_2 > L27_2 then
      L20_2 = 1
      L18_2 = L17_2
    end
  end
  A4_2 = L20_2
  L21_2 = ipairs
  L22_2 = L6_2
  L21_2, L22_2, L23_2 = L21_2(L22_2)
  for L24_2, L25_2 in L21_2, L22_2, L23_2 do
    L26_2 = L25_2.line
    L26_2 = L7_2[L26_2]
    if not L26_2 then
      L26_2 = L25_2.line
      L27_2 = {}
      L7_2[L26_2] = L27_2
    end
    L26_2 = table
    L26_2 = L26_2.insert
    L27_2 = L25_2.line
    L27_2 = L7_2[L27_2]
    L28_2 = L25_2.type
    L26_2(L27_2, L28_2)
  end
  L21_2 = ipairs
  L22_2 = A3_2.point
  L22_2 = L22_2.by_id_sorted
  L21_2, L22_2, L23_2 = L21_2(L22_2)
  for L24_2, L25_2 in L21_2, L22_2, L23_2 do
    L26_2 = L25_2.id
    L26_2 = L5_2[L26_2]
    if not L26_2 then
      L26_2 = L25_2.line
      L26_2 = L7_2[L26_2]
      L28_2 = A1_2
      L27_2 = A1_2.random
      L29_2 = 1
      L30_2 = #L26_2
      L27_2 = L27_2(L28_2, L29_2, L30_2)
      L28_2 = L25_2.id
      L29_2 = L26_2[L27_2]
      L5_2[L28_2] = L29_2
      L28_2 = table
      L28_2 = L28_2.remove
      L29_2 = L26_2
      L30_2 = L27_2
      L28_2(L29_2, L30_2)
    end
  end
  L21_2 = L5_2
  L22_2 = A4_2
  return L21_2, L22_2
end

L3_1.generate_point_types = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L1_1.hero_event_settings
  L1_2 = L1_2.hire_probability
  L2_2 = L1_1.hero_event_settings
  L2_2 = L2_2.recover_probability
  L3_2 = L1_1.hero_event_settings
  L3_2 = L3_2.fortune_probability
  L4_2 = L1_2 + L2_2
  L4_2 = L4_2 + L3_2
  L5_2 = L2_1
  L6_2 = A0_2.state
  L6_2 = L6_2.generate_seed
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
    if L12_2 <= L1_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L8_2
      L15_2 = "hire"
      L13_2(L14_2, L15_2)
    else
      L13_2 = L1_2 + L2_2
      if L12_2 <= L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L8_2
        L15_2 = "recover"
        L13_2(L14_2, L15_2)
      else
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L8_2
        L15_2 = "fortune"
        L13_2(L14_2, L15_2)
      end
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
  return L6_2
end

L3_1.build_types_list = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = tonumber
  L3_2 = A1_2.map_variant
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_def
  L3_2 = L3_2(L4_2)
  L4_2 = tonumber
  L5_2 = A1_2.key
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.id
  L5_2 = L5_2 - 1
  L4_2 = L4_2 - L5_2
  L5_2 = L1_1.hero_event_map
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L2_2]
  L6_2 = L5_2.point
  L6_2 = L6_2.by_id_sorted
  L6_2 = #L6_2
  L6_2 = L4_2 + L6_2
  L6_2 = L6_2 - 1
  L7_2 = {}
  L8_2 = L4_2
  L9_2 = L6_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L7_2
    L14_2 = A0_2[L11_2]
    L12_2(L13_2, L14_2)
  end
  return L7_2
end

L3_1.get_all_map_variant_points = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = true
  while L3_2 do
    L4_2 = A0_2[L2_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_exist
    L5_2 = L5_2(L6_2)
    L3_2 = L5_2
    if L3_2 then
      L5_2 = table
      L5_2 = L5_2.insert
      L6_2 = L1_2
      L8_2 = L4_2
      L7_2 = L4_2.dump
      L7_2, L8_2 = L7_2(L8_2)
      L5_2(L6_2, L7_2, L8_2)
      L2_2 = L2_2 + 1
    end
  end
  return L1_2
end

L3_1.get_all = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = true
  while L3_2 do
    L4_2 = A0_2[L2_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_exist
    L5_2 = L5_2(L6_2)
    L3_2 = L5_2
    if L3_2 then
      L6_2 = L4_2
      L5_2 = L4_2.dump
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2.def
      L6_2 = L6_2.line
      L6_2 = L1_2[L6_2]
      if not L6_2 then
        L6_2 = L5_2.def
        L6_2 = L6_2.line
        L7_2 = {}
        L1_2[L6_2] = L7_2
      end
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L5_2.def
      L7_2 = L7_2.line
      L7_2 = L1_2[L7_2]
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
      L2_2 = L2_2 + 1
    end
  end
  return L1_2
end

L3_1.get_all_data_by_line = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = true
  while L4_2 do
    L5_2 = A0_2[L3_2]
    L7_2 = L5_2
    L6_2 = L5_2.is_exist
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2
    if L4_2 then
      L6_2 = tonumber
      L7_2 = L5_2.line
      L6_2 = L6_2(L7_2)
      if L6_2 == A1_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = L2_2
        L8_2 = tonumber
        L9_2 = L5_2.key
        L8_2, L9_2 = L8_2(L9_2)
        L6_2(L7_2, L8_2, L9_2)
      end
      L3_2 = L3_2 + 1
    end
  end
  return L2_2
end

L3_1.get_all_in_line = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = nil
  L2_2 = 1
  L3_2 = true
  while L3_2 do
    L4_2 = A0_2[L2_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_exist
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.dump
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2.is_available
      if L6_2 then
        L1_2 = L2_2
        L3_2 = false
      end
      L2_2 = L2_2 + 1
    else
      L3_2 = false
    end
  end
  L4_2 = L1_2 or L4_2
  if not L1_2 then
    L4_2 = L2_2 - 1
  end
  return L4_2
end

L3_1.find_ready_point = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = nil
  L2_2 = 1
  L3_2 = true
  while L3_2 do
    L4_2 = A0_2[L2_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_exist
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.dump
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2.is_completed
      if L6_2 then
        L1_2 = L2_2
      else
        L6_2 = L5_2.is_available
        if L6_2 then
          L3_2 = false
        end
      end
      L2_2 = L2_2 + 1
    else
      L3_2 = false
    end
  end
  L4_2 = L1_2 or L4_2
  if not L1_2 then
    L4_2 = 0
  end
  return L4_2
end

L3_1.find_last_win_point = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2[A1_2]
  L3_2 = L2_2
  L2_2 = L2_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.is_available
  if not L3_2 then
    L3_2 = L2_2.is_completed
    if not L3_2 then
      goto lbl_11
    end
  end
  do return A1_2 end
  ::lbl_11::
  L3_2 = L2_2.def
  L3_2 = L3_2.line
  L5_2 = A0_2
  L4_2 = A0_2.get_all_data_by_line
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2 - 1
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = ipairs
    L10_2 = L4_2[L8_2]
    if not L10_2 then
      L10_2 = {}
    end
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.is_available
      if L14_2 then
        L14_2 = L2_2.is_locked
        if not L14_2 then
          L14_2 = L0_1.is_element_in_table
          L15_2 = L13_2.def
          L15_2 = L15_2.go_to
          L16_2 = L2_2.id
          L14_2 = L14_2(L15_2, L16_2)
          if not L14_2 then
            goto lbl_41
          end
        end
        L14_2 = L13_2.id
        return L14_2
      end
      ::lbl_41::
    end
  end
  L5_2 = 1
  return L5_2
end

L3_1.find_prev_point = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = 20
  L2_2 = true
  while L2_2 do
    L1_2 = L1_2 + 1
    L3_2 = A0_2[L1_2]
    L4_2 = L3_2
    L3_2 = L3_2.is_exist
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = L1_2 - 1
  L3_2 = A0_2[L3_2]
  return L3_2
end

L3_1.get_last_point = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.level
  return L1_2
end

L3_1.get_current_level = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2 = L1_2.level
  L1_2 = L1_2 + 1
  L2_2 = L5_1
  if L1_2 > L2_2 then
    L2_2 = nil
    return L2_2
  end
  return L1_2
end

L3_1.get_next_map_level = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.hero_event_mercenary
  L4_2 = A0_2[A2_2]
  L6_2 = A0_2
  L5_2 = A0_2.get_all_in_line
  L7_2 = L4_2.line
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2[L11_2]
    L13_2 = L12_2.type
    if L13_2 == "hire" then
      L14_2 = L12_2
      L13_2 = L12_2.get_mercenary
      L13_2 = L13_2(L14_2)
      L14_2 = ipairs
      L15_2 = L13_2 or L15_2
      if not L13_2 then
        L15_2 = {}
      end
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      for L17_2, L18_2 in L14_2, L15_2, L16_2 do
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L6_2
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
      end
    end
  end
  L8_2 = L3_2
  L7_2 = L3_2.generate_mercenary_data
  L9_2 = A1_2
  L10_2 = L6_2
  L11_2 = nil
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = L4_2.type
  if L8_2 == "hire" then
    L9_2 = L3_2
    L8_2 = L3_2.choose_mercenary
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L4_2
    L9_2 = L4_2.set_mercenary
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L3_1.reroll_mercenary = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.hero_event_mercenary
  L4_2 = A1_2.ds
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L5_2 = nil
  L7_2 = L4_2
  L6_2 = L4_2.can_pity_mercenary
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.get_season_def
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2.hero_def
    if L7_2 then
      L7_2 = L6_2.hero_def
      L7_2 = L7_2.id
      if L7_2 then
        goto lbl_22
        L5_2 = L7_2 or L5_2
      end
    end
    L5_2 = nil
  end
  ::lbl_22::
  L6_2 = nil
  L8_2 = A0_2
  L7_2 = A0_2.get_all_in_line
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = A0_2[L12_2]
    L14_2 = L13_2.type
    if L14_2 == "hire" then
      L14_2 = L13_2.mercenary
      if L14_2 == 0 then
        if not L6_2 then
          L15_2 = L3_2
          L14_2 = L3_2.generate_mercenary_data
          L16_2 = A1_2
          L17_2 = nil
          L18_2 = L5_2
          L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
          L6_2 = L14_2
        end
        L15_2 = L3_2
        L14_2 = L3_2.choose_mercenary
        L16_2 = L6_2
        L17_2 = L5_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L16_2 = L13_2
        L15_2 = L13_2.set_mercenary
        L17_2 = L14_2
        L15_2(L16_2, L17_2)
        L16_2 = L4_2
        L15_2 = L4_2.on_pity_mercenary
        L15_2(L16_2)
      end
    end
  end
end

L3_1.generate_mercenary = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.protect
  return L1_2
end

L3_1.get_protect = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = A0_2.state
  L2_2 = L2_2.protect
  L2_2 = L2_2 - 1
  L1_2.protect = L2_2
end

L3_1.spend_protect = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = A0_2.state
  L2_2 = L2_2.protect
  L2_2 = L2_2 + 1
  L1_2.protect = L2_2
end

L3_1.add_protect = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2[A1_2]
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.generate_info
  if A2_2 then
    L5_2 = A0_2.root
    L5_2 = L5_2.actions
    L5_2 = L5_2.hero_event
    L6_2 = L5_2
    L5_2 = L5_2.get_modifier
    L7_2 = A2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      goto lbl_16
    end
  end
  L5_2 = 1
  ::lbl_16::
  L6_2 = {}
  L6_2.dump = L3_2
  L7_2 = L3_2.is_available
  L6_2.is_available = L7_2
  L7_2 = L3_2.is_completed
  L6_2.is_completed = L7_2
  L7_2 = L3_2.is_locked
  L6_2.is_locked = L7_2
  if L4_2 then
    L7_2 = L4_2.attack_price
    L6_2.price = L7_2
    L7_2 = L4_2.top_points
    L6_2.top_points = L7_2
    L7_2 = L4_2.exp
    L6_2.exp = L7_2
    L7_2 = math
    L7_2 = L7_2.ceil
    L8_2 = L4_2.coins
    L8_2 = L8_2 * L5_2
    L7_2 = L7_2(L8_2)
    L6_2.coins = L7_2
    L7_2 = 1 < L5_2
    L6_2.is_mod = L7_2
    L7_2 = L3_2.is_last
    if L7_2 then
      L7_2 = L3_2.type
      if L7_2 == "main_boss" then
        L7_2 = L1_1.hero_event_settings
        L7_2 = L7_2.final_boss_coins
        L7_2 = L7_2 * L5_2
        L6_2.boss_coins = L7_2
      end
    end
  end
  return L6_2
end

L3_1.get_point_info = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2.battle_id = A1_2
end

L3_1.on_battle_start = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2[A2_2]
  L6_2 = L4_2
  L5_2 = L4_2.set_completed
  L5_2(L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.dump
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.generate_info
  L7_2 = A0_2.state
  L7_2 = L7_2.level
  L8_2 = A0_2.state
  L8_2 = L8_2.generate_seed
  L7_2 = L7_2 * L8_2
  L7_2 = L7_2 * A2_2
  L8_2 = L6_2.buffs_drop_params
  if L8_2 then
    L9_2 = L4_2
    L8_2 = L4_2.is_buff_drop
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.hero_event_battle_buffs
      L9_2 = L8_2
      L8_2 = L8_2.generate_buff_variants
      L10_2 = A1_2
      L11_2 = L7_2
      L12_2 = L6_2.buffs_drop_params
      L13_2 = nil
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L8_2 = L6_2.tags_drop_params
  if L8_2 then
    L9_2 = L4_2
    L8_2 = L4_2.is_tag_drop
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = A1_2.ds
      L8_2 = L8_2.hero_event_battle_tags
      L9_2 = L8_2
      L8_2 = L8_2.generate_buff_variants
      L10_2 = A1_2
      L11_2 = L7_2
      L12_2 = L6_2.tags_drop_params
      L13_2 = nil
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L9_2 = L4_2
  L8_2 = L4_2.is_resources_drop
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = A0_2.state
    L8_2.resources_point = A2_2
  end
  L8_2 = L4_2.line
  L8_2 = L8_2 + 1
  L10_2 = A0_2
  L9_2 = A0_2.on_point_complete
  L11_2 = A1_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.state
  L10_2 = A0_2.state
  L10_2 = L10_2.scores
  L11_2 = A3_2 or L11_2
  if not A3_2 then
    L11_2 = 0
  end
  L10_2 = L10_2 + L11_2
  L9_2.scores = L10_2
  L9_2 = L6_2.waves
  if not L9_2 then
    L9_2 = 3
  end
  L10_2 = 1
  L11_2 = L9_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = A2_2
    L15_2 = "_wave_"
    L16_2 = L13_2
    L14_2 = L14_2 .. L15_2 .. L16_2
    L15_2 = A1_2.data_storage
    L16_2 = L15_2
    L15_2 = L15_2.remove_key
    L17_2 = "hero_event_enemies_"
    L18_2 = tostring
    L19_2 = L14_2
    L18_2 = L18_2(L19_2)
    L17_2 = L17_2 .. L18_2
    L15_2(L16_2, L17_2)
  end
end

L3_1.on_win_battle = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_last_point
  L2_2 = L2_2(L3_2)
  L3_2 = tonumber
  L4_2 = L2_2.key
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = 1
    L9_2 = 3
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L12_2 = L7_2
      L13_2 = "_wave_"
      L14_2 = L11_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L13_2 = A1_2.ds
      L14_2 = L13_2
      L13_2 = L13_2.remove_key
      L15_2 = "hero_event_enemies_"
      L16_2 = tostring
      L17_2 = L12_2
      L16_2 = L16_2(L17_2)
      L15_2 = L15_2 .. L16_2
      L13_2(L14_2, L15_2)
    end
  end
end

L3_1.reset_enemies = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.generate_mercenary
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.generate_fortune
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L3_1.on_point_complete = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.get_all_in_line
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2[L8_2]
    L10_2 = L9_2.type
    if L10_2 == "fortune" then
      L11_2 = A0_2
      L10_2 = A0_2.generate_fortune_data
      L12_2 = A1_2
      L10_2 = L10_2(L11_2, L12_2)
      L12_2 = L9_2
      L11_2 = L9_2.set_fortune
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      L11_2 = A0_2.state
      L12_2 = A0_2.state
      L12_2 = L12_2.fortune_counter
      L12_2 = L12_2 + 1
      L11_2.fortune_counter = L12_2
    end
  end
end

L3_1.generate_fortune = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2 = L1_2.generate_seed
  L2_2 = A0_2.state
  L2_2 = L2_2.fortune_counter
  L2_2 = L2_2 * 100
  L1_2 = L1_2 + L2_2
  return L1_2
end

L3_1.get_fortune_seed = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = A0_2.state
  L4_2 = L4_2.generate_seed
  L6_2 = A0_2
  L5_2 = A0_2.build_fortune_buff_drop_list
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "hero_event_fortune_drop"
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.drop_lists
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = 0
  end
  L7_2 = L7_2 + 1
  L8_2 = #L5_2
  if L7_2 > L8_2 then
    L7_2 = 1
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.drop_lists
  L9_2 = L8_2
  L8_2 = L8_2.set
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L5_2[L7_2]
  L9_2 = L8_2.type
  if L9_2 == "negative" then
    L10_2 = A0_2
    L9_2 = A0_2.check_fortune_negative
    L11_2 = A1_2
    L12_2 = L5_2
    L13_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L8_2 = L9_2
  end
  L9_2 = L2_1
  L11_2 = A0_2
  L10_2 = A0_2.get_fortune_seed
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2 = L10_2(L11_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2)
  L11_2 = L9_2
  L10_2 = L9_2.random_element
  L12_2 = L8_2.buff
  L12_2 = L12_2.by_id_sorted
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L8_2.type
  L12_2 = {}
  L3_2[L11_2] = L12_2
  L11_2 = L8_2.type
  L11_2 = L3_2[L11_2]
  L12_2 = L10_2.id
  L11_2[L12_2] = true
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = L1_1.hero_event_fortune_slots
  L13_2 = L13_2.by_id_sorted
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = {}
    L18_2 = {}
    L19_2 = 1
    L20_2 = L16_2.type
    L20_2 = L3_2[L20_2]
    if not L20_2 then
      L20_2 = L16_2.type
      L21_2 = {}
      L3_2[L20_2] = L21_2
    end
    L20_2 = L16_2.count
    L21_2 = L16_2.id
    L22_2 = L8_2.id
    if L21_2 == L22_2 then
      L21_2 = 1
      if L21_2 then
        goto lbl_80
      end
    end
    L21_2 = 0
    ::lbl_80::
    L20_2 = L20_2 - L21_2
    L21_2 = 1
    L22_2 = L20_2
    L23_2 = 1
    for L24_2 = L21_2, L22_2, L23_2 do
      L18_2[L24_2] = L24_2
      L25_2 = {}
      L26_2 = ipairs
      L27_2 = L16_2.buff
      L27_2 = L27_2.by_id_sorted
      L26_2, L27_2, L28_2 = L26_2(L27_2)
      for L29_2, L30_2 in L26_2, L27_2, L28_2 do
        L31_2 = L16_2.type
        L31_2 = L3_2[L31_2]
        L32_2 = L30_2.id
        L31_2 = L31_2[L32_2]
        if not L31_2 then
          L31_2 = table
          L31_2 = L31_2.insert
          L32_2 = L25_2
          L33_2 = L30_2
          L31_2(L32_2, L33_2)
        end
      end
      L27_2 = L9_2
      L26_2 = L9_2.random_element
      L28_2 = L25_2
      L26_2 = L26_2(L27_2, L28_2)
      L27_2 = L16_2.type
      L27_2 = L3_2[L27_2]
      L28_2 = L26_2.id
      L27_2[L28_2] = true
      L17_2[L19_2] = L26_2
      L19_2 = L19_2 + 1
    end
    L21_2 = L16_2.id
    L22_2 = L8_2.id
    if L21_2 == L22_2 then
      L17_2[L19_2] = L10_2
      L21_2 = L20_2 + 1
      L22_2 = L20_2 + 1
      L18_2[L21_2] = L22_2
    end
    L21_2 = {}
    L22_2 = ipairs
    L23_2 = L17_2
    L22_2, L23_2, L24_2 = L22_2(L23_2)
    for L25_2, L26_2 in L22_2, L23_2, L24_2 do
      L28_2 = L9_2
      L27_2 = L9_2.random
      L29_2 = 1
      L30_2 = #L18_2
      L27_2 = L27_2(L28_2, L29_2, L30_2)
      L28_2 = assert
      L29_2 = L18_2[L27_2]
      L28_2 = L28_2(L29_2)
      L21_2[L28_2] = L26_2
      L28_2 = table
      L28_2 = L28_2.remove
      L29_2 = L18_2
      L30_2 = L27_2
      L28_2(L29_2, L30_2)
    end
    L22_2 = L16_2.type
    L11_2[L22_2] = L21_2
  end
  L12_2 = ipairs
  L13_2 = L1_1.hero_event_fortune_slots
  L13_2 = L13_2.by_id_sorted
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = ipairs
    L18_2 = L16_2.type
    L18_2 = L11_2[L18_2]
    if not L18_2 then
      L18_2 = {}
    end
    L17_2, L18_2, L19_2 = L17_2(L18_2)
    for L20_2, L21_2 in L17_2, L18_2, L19_2 do
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L2_2
      L24_2 = {}
      L25_2 = L16_2.id
      L24_2.slot_id = L25_2
      L24_2.buff_def = L21_2
      L25_2 = L21_2 == L10_2
      L24_2.is_win = L25_2
      L22_2(L23_2, L24_2)
    end
  end
  return L2_2
end

L3_1.generate_fortune_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = {}
  L3_2 = 0
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L1_1.hero_event_fortune_slots
  L7_2 = L7_2.by_id_sorted
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = 1
    L12_2 = L10_2.count
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = 1
      L16_2 = L10_2.probe
      L17_2 = 1
      for L18_2 = L15_2, L16_2, L17_2 do
        L3_2 = L3_2 + 1
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L4_2
        L21_2 = L3_2
        L19_2(L20_2, L21_2)
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L5_2
        L21_2 = L10_2
        L19_2(L20_2, L21_2)
      end
    end
  end
  L6_2 = L2_1
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L6_2
    L12_2 = L6_2.random
    L14_2 = 1
    L15_2 = #L4_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = assert
    L14_2 = L4_2[L12_2]
    L13_2 = L13_2(L14_2)
    L2_2[L13_2] = L11_2
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L4_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  return L2_2
end

L3_1.build_fortune_buff_drop_list = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2.state
  L4_2 = L4_2.fortune_negative
  L5_2 = L1_1.hero_event_settings
  L5_2 = L5_2.fortune_negative
  if L4_2 < L5_2 then
    return A3_2
  end
  L6_2 = "hero_event_fortune_drop"
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L7_2 = L7_2.drop_lists
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = 0
  end
  while true do
    L8_2 = A3_2.type
    if L8_2 ~= "negative" then
      break
    end
    L7_2 = L7_2 + 1
    L8_2 = #A2_2
    if L7_2 > L8_2 then
      L7_2 = 1
    end
    A3_2 = A2_2[L7_2]
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.drop_lists
  L9_2 = L8_2
  L8_2 = L8_2.set
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
  return A3_2
end

L3_1.check_fortune_negative = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = A0_2.state
  L2_2 = L2_2.fortune_negative
  L2_2 = L2_2 + 1
  L1_2.fortune_negative = L2_2
end

L3_1.on_negative_fortune = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2.fortune_negative = 0
end

L3_1.on_positive_fortune = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_point
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.find_ready_point
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = A0_2[L2_2]
  L4_2 = L5_1
  L5_2 = L3_2.line
  L6_2 = L1_2.line
  return L4_2, L5_2, L6_2
end

L3_1.get_info_data = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.state
  L3_2 = A0_2.state
  L3_2 = L3_2.coins
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 + L4_2
  L2_2.coins = L3_2
end

L3_1.on_add_coins = L6_1
return L3_1
