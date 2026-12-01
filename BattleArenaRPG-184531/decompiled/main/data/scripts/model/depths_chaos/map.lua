local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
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

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  if A2_2 then
    L4_2 = A0_2.state
    L4_2.map_variant = 0
  end
  L5_2 = A0_2
  L4_2 = A0_2.generate_maps
  L6_2 = A1_2
  L7_2 = true
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L3_1.do_reset = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  if not A3_2 then
    L4_2 = A0_2.state
    A3_2 = L4_2.stage
  end
  L4_2 = {}
  L5_2 = A0_2.state
  L5_2 = L5_2.map_variant
  L7_2 = A0_2
  L6_2 = A0_2.clear
  L6_2(L7_2)
  L6_2 = A1_2.exec_time
  L7_2 = L2_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.state
  L8_2.generate_seed = L6_2
  L8_2 = A0_2.state
  L8_2.stage = A3_2
  L8_2 = ipairs
  L9_2 = L1_1.depths_chaos_map
  L9_2 = L9_2.by_id_sorted
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.available
    if L13_2 then
      L13_2 = L12_2.id
      if L13_2 ~= L5_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L4_2
        L15_2 = L12_2.id
        L13_2(L14_2, L15_2)
      end
    end
  end
  L9_2 = L7_2
  L8_2 = L7_2.random_element
  L10_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.state
  L9_2.map_variant = L8_2
  L9_2 = L1_1.depths_chaos_map
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L8_2]
  L11_2 = A0_2
  L10_2 = A0_2.generate_point_types
  L12_2 = L7_2
  L13_2 = L9_2
  L14_2 = A3_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L12_2 = A0_2
  L11_2 = A0_2.generate_goblin
  L13_2 = A1_2
  L14_2 = L10_2
  L15_2 = A3_2
  L11_2(L12_2, L13_2, L14_2, L15_2)
  L11_2 = ipairs
  L12_2 = L9_2.point
  L12_2 = L12_2.by_id_sorted
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = A0_2[L14_2]
    L18_2 = L16_2
    L17_2 = L16_2.set_data
    L19_2 = L15_2.id
    L19_2 = L10_2[L19_2]
    L20_2 = A3_2
    L17_2(L18_2, L19_2, L20_2)
  end
  L11_2 = A0_2.root
  L11_2 = L11_2.depths_chaos
  L12_2 = L11_2
  L11_2 = L11_2.on_map_generate
  L11_2(L12_2)
end

L3_1.generate_maps = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1.copy_list
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.removeif
  L4_2 = L2_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A1_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = L1_1.depths_chaos_settings
  L4_2 = L4_2.rooms_in_stage
  L5_2 = 0
  while true do
    L6_2 = L5_2 * L4_2
    if not (A0_2 > L6_2) then
      break
    end
    L5_2 = L5_2 + 1
  end
  L6_2 = L5_2 - 1
  L6_2 = L6_2 * L4_2
  L5_2 = L6_2 + 1
  L6_2 = 0
  L7_2 = L5_2
  L8_2 = L5_2 + L4_2
  L8_2 = L8_2 - 1
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A2_2[L10_2]
    if L11_2 then
      L11_2 = A2_2[L10_2]
      if L11_2 == A1_2 then
        L6_2 = L6_2 + 1
      end
    end
  end
  L7_2 = L4_2 - 1
  if L6_2 >= L7_2 then
    L7_2 = L5_2
    L8_2 = L5_2 + L4_2
    L8_2 = L8_2 - 1
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = A2_2[L10_2]
      if not L11_2 then
        L11_2 = L0_1.removeif
        L12_2 = A3_2
        
        function L13_2(A0_3)
          local L1_3
          L1_3 = L10_2
          L1_3 = A0_3 == L1_3
          return L1_3
        end
        
        L11_2(L12_2, L13_2)
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = L1_1.depths_chaos_settings
  L4_2 = L4_2.rooms_in_stage
  L5_2 = {}
  L6_2 = 0
  while true do
    L7_2 = L6_2 * L4_2
    if not (A1_2 > L7_2) then
      break
    end
    L6_2 = L6_2 + 1
  end
  L7_2 = L6_2 - 1
  L7_2 = L7_2 * L4_2
  L6_2 = L7_2 + 1
  L7_2 = ipairs
  L8_2 = A2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = 0
    L13_2 = L6_2
    L14_2 = L6_2 + L4_2
    L14_2 = L14_2 - 1
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L17_2 = A0_2[L16_2]
      if L17_2 then
        L17_2 = A0_2[L16_2]
        if L17_2 == L11_2 then
          L12_2 = L12_2 + 1
          if L11_2 == "arena" then
            L12_2 = L12_2 + L4_2
          end
        end
      end
    end
    L13_2 = ipairs
    L14_2 = A3_2 or L14_2
    if not A3_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      if L17_2 == L11_2 then
        L12_2 = L12_2 + 1
      end
    end
    L13_2 = L4_2 - 1
    if L12_2 < L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = L5_2[1]
  if not L7_2 then
    return A2_2
  end
  return L5_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = {}
  L6_2 = L0_1.copy_list
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = 1
  L8_2 = A2_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L6_2[1]
    if not L11_2 then
      return
    end
    L12_2 = A0_2
    L11_2 = A0_2.random
    L13_2 = 1
    L14_2 = #L6_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L6_2[L11_2]
    A3_2[L12_2] = A4_2
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L6_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
    L13_2 = L0_1.removeif
    L14_2 = A1_2
    
    function L15_2(A0_3)
      local L1_3
      L1_3 = L12_2
      L1_3 = A0_3 == L1_3
      return L1_3
    end
    
    L13_2(L14_2, L15_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L5_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = L5_1
    L14_2 = L12_2
    L15_2 = A4_2
    L16_2 = A3_2
    L17_2 = L6_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  return L5_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L4_2 = L1_1.depths_chaos_settings
  L4_2 = L4_2.stages_count
  L5_2 = L1_1.depths_chaos_settings
  L5_2 = L5_2.rooms_in_stage
  L6_2 = {}
  L7_2 = {}
  L8_2 = 1
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = A2_2.point
  L11_2 = L11_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.fix_type
    if L15_2 then
      L6_2[L8_2] = "battle"
      L8_2 = L8_2 + 1
    else
      L15_2 = 1
      L16_2 = L5_2
      L17_2 = 1
      for L18_2 = L15_2, L16_2, L17_2 do
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L7_2
        L21_2 = L8_2
        L19_2(L20_2, L21_2)
        L8_2 = L8_2 + 1
      end
    end
    L15_2 = L14_2.line
    if L15_2 == 1 then
      L9_2 = L9_2 + 1
    end
  end
  L11_2 = A1_2
  L10_2 = A1_2.random
  L12_2 = L1_1.depths_chaos_settings
  L12_2 = L12_2.min_hire_rooms
  if not L12_2 then
    L12_2 = 1
  end
  L13_2 = L1_1.depths_chaos_settings
  L13_2 = L13_2.max_hire_rooms
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L7_1
  L12_2 = A1_2
  L13_2 = L7_2
  L14_2 = L10_2
  L15_2 = L6_2
  L16_2 = "hire"
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = {}
  L12_2 = {}
  L13_2 = "buff"
  L14_2 = "shop"
  L15_2 = "bonfire"
  L16_2 = "battle"
  L17_2 = "arena"
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L12_2[5] = L17_2
  L13_2 = L4_1
  L14_2 = L12_2
  L15_2 = "shop"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L9_2 * L5_2
  L15_2 = ipairs
  L16_2 = L7_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L13_2 or L20_2
    if not (L19_2 <= L14_2) or not L13_2 then
      L20_2 = L12_2
    end
    L21_2 = L6_1
    L22_2 = L6_2
    L23_2 = L19_2
    L24_2 = L20_2
    L21_2 = L21_2(L22_2, L23_2, L24_2)
    L23_2 = A1_2
    L22_2 = A1_2.random_element
    L24_2 = L21_2
    L22_2 = L22_2(L23_2, L24_2)
    L6_2[L19_2] = L22_2
  end
  L15_2 = ipairs
  L16_2 = A2_2.point
  L16_2 = L16_2.by_id_sorted
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = {}
    L21_2 = L19_2.id
    L11_2[L21_2] = L20_2
    L21_2 = nil
    L22_2 = A2_2.point
    L22_2 = L22_2.by_id_sorted
    L23_2 = L18_2 + 1
    L22_2 = L22_2[L23_2]
    L22_2 = A3_2 == L4_2 and L22_2
    L23_2 = L19_2.fix_type
    if L23_2 then
      if L22_2 then
        L23_2 = "main_boss"
        if L23_2 then
          goto lbl_114
          L21_2 = L23_2 or L21_2
        end
      end
      L21_2 = L19_2.fix_type
    end
    ::lbl_114::
    L23_2 = {}
    L24_2 = L18_2 - 1
    L24_2 = L24_2 * L5_2
    L24_2 = L24_2 + 1
    L25_2 = L18_2 * L5_2
    L26_2 = 1
    for L27_2 = L24_2, L25_2, L26_2 do
      L28_2 = L6_2[L27_2]
      if L28_2 then
        L28_2 = table
        L28_2 = L28_2.insert
        L29_2 = L23_2
        L30_2 = L6_2[L27_2]
        L28_2(L29_2, L30_2)
      end
    end
    L20_2.rooms = L23_2
    L24_2 = 0
    L25_2 = {}
    L26_2 = {}
    L20_2.battle_type = L21_2
    L28_2 = A1_2
    L27_2 = A1_2.random
    L29_2 = 1
    L30_2 = 3
    L27_2 = L27_2(L28_2, L29_2, L30_2)
    L20_2.quality = L27_2
    L27_2 = L19_2.line
    if L27_2 == 1 then
      L27_2 = L20_2.quality
      L27_2 = L27_2 % 2
      L27_2 = L27_2 + 1
      L20_2.quality = L27_2
    end
    L27_2 = A2_2.point
    L27_2 = L27_2.by_id_sorted
    L28_2 = L18_2 + 1
    L27_2 = L27_2[L28_2]
    if not L27_2 then
      L20_2.quality = 3
    end
  end
  return L11_2
end

L3_1.generate_point_types = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.state
  L1_2 = L1_2.map_variant
  L2_2 = L1_1.depths_chaos_map
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L3_1.get_map_variant = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_map_variant
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = ipairs
  L5_2 = L3_2.point
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    L9_2 = A0_2[L9_2]
    L11_2 = L9_2
    L10_2 = L9_2.is_exist
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = L8_2.id
      L10_2(L11_2, L12_2)
    end
  end
  return L1_2
end

L3_1.get_stage_points = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.state
  L2_2 = L2_2.stage
  L2_2 = L2_2 + 1
  L3_2 = L1_1.depths_chaos_settings
  L3_2 = L3_2.stages_count
  if L2_2 > L3_2 then
    L3_2 = L1_1.depths_chaos_settings
    L2_2 = L3_2.stages_count
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.generate_maps
  L5_2 = A1_2
  L6_2 = nil
  L7_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L3_2 = A0_2.prepear_points_rooms
  L5_2 = A1_2
  L6_2 = 1
  L3_2(L4_2, L5_2, L6_2)
end

L3_1.do_next_stage = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L1_2 = L1_2.stage
  L2_2 = L1_1.depths_chaos_settings
  L2_2 = L2_2.stages_count
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L3_1.last_stage = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.generate_mercenary
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.generate_buffs
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.generate_debuffs
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L3_1.prepear_points_rooms = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_stage_points
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  L2_2 = L1_2[L2_2]
  L3_2 = A0_2[L2_2]
  return L3_2
end

L3_1.get_last_point = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_map_variant
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = ipairs
  L6_2 = L4_2.point
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.line
    if L10_2 == A1_2 then
      L10_2 = L9_2.id
      L10_2 = A0_2[L10_2]
      L12_2 = L10_2
      L11_2 = L10_2.is_exist
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L2_2
        L13_2 = L9_2.id
        L11_2(L12_2, L13_2)
      end
    else
      L10_2 = L9_2.line
      if A1_2 < L10_2 then
        break
      end
    end
  end
  return L2_2
end

L3_1.get_points_in_line = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.state
  L1_2 = L1_2.stage
  L2_2 = L1_1.depths_chaos_settings
  L2_2 = L2_2.stages_count
  if L1_2 >= L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_last_point
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.dump
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.is_completed
    return L3_2
  end
  L1_2 = false
  return L1_2
end

L3_1.is_completed = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_mercenary
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.get_points_in_line
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2[L10_2]
    L13_2 = L11_2
    L12_2 = L11_2.have_room_by_type
    L14_2 = "hire"
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L12_2 = L11_2.mercenary
      if L12_2 == 0 then
        if not L4_2 then
          L13_2 = L3_2
          L12_2 = L3_2.generate_mercenary_data
          L14_2 = A1_2
          L15_2 = nil
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L4_2 = L12_2
        end
        L13_2 = L3_2
        L12_2 = L3_2.choose_mercenary
        L14_2 = L4_2
        L15_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L14_2 = L11_2
        L13_2 = L11_2.set_mercenary
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

L3_1.generate_mercenary = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_battle_buffs
  L5_2 = A0_2
  L4_2 = A0_2.get_points_in_line
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2[L9_2]
    L12_2 = L10_2
    L11_2 = L10_2.have_room_by_type
    L13_2 = "buff"
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L11_2 = L10_2.battle_buffs
      if L11_2 == 0 then
        L12_2 = L3_2
        L11_2 = L3_2.generate_buff_variants
        L13_2 = A1_2
        L14_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L13_2 = L10_2
        L12_2 = L10_2.set_buffs
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
end

L3_1.generate_buffs = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos_battle_debuffs
  L5_2 = A0_2
  L4_2 = A0_2.get_points_in_line
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2[L9_2]
    L11_2 = tonumber
    L12_2 = L10_2.quality
    L11_2 = L11_2(L12_2)
    if L11_2 == 3 then
      L11_2 = L10_2.battle_debuffs
      if L11_2 ~= 0 then
        L11_2 = L10_2.battle_debuffs
        if L11_2 ~= "0" then
          goto lbl_29
        end
      end
      L12_2 = L3_2
      L11_2 = L3_2.generate_debuff_variants
      L13_2 = A1_2
      L14_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L13_2 = L10_2
      L12_2 = L10_2.set_debuffs
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
    ::lbl_29::
  end
end

L3_1.generate_debuffs = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.state
  L4_2 = A0_2.state
  L4_2 = L4_2.coins
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 0
  end
  L4_2 = L4_2 + L5_2
  L3_2.coins = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.emmit_event
  L5_2 = {}
  L5_2.name = "depths_chaos_add_coins"
  L5_2.count = A2_2
  L3_2(L4_2, L5_2)
end

L3_1.on_add_coins = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.state
  L4_2 = A0_2.state
  L4_2 = L4_2.coins2
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 0
  end
  L4_2 = L4_2 + L5_2
  L3_2.coins2 = L4_2
  L4_2 = A1_2
  L3_2 = A1_2.emmit_event
  L5_2 = {}
  L5_2.name = "depths_chaos_add_coins2"
  L5_2.count = A2_2
  L3_2(L4_2, L5_2)
end

L3_1.on_add_coins2 = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.state
  L4_2 = A0_2.state
  L4_2 = L4_2.scores
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = 0
  end
  L4_2 = L4_2 + L5_2
  L3_2.scores = L4_2
  L4_2 = A2_2
  L3_2 = A2_2.emmit_event
  L5_2 = {}
  L5_2.name = "depths_chaos_add_top_scores"
  L5_2.count = A1_2
  L3_2(L4_2, L5_2)
end

L3_1.on_add_top_scores = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_point
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_def
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.find_ready_point
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A0_2[L3_2]
  L5_2 = L4_2
  L4_2 = L4_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.depths_chaos_settings
  L5_2 = L5_2.stages_count
  L6_2 = L4_2.line
  L7_2 = L2_2.line
  return L5_2, L6_2, L7_2
end

L3_1.get_info_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_point
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.line
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A0_2
    L7_2 = A0_2.get_points_in_line
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = A0_2[L12_2]
      L15_2 = L13_2
      L14_2 = L13_2.dump
      L14_2 = L14_2(L15_2)
      L15_2 = L14_2.is_available
      if L15_2 then
        return L12_2
      end
    end
  end
  L3_2 = 1
  return L3_2
end

L3_1.find_ready_point = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2.battle_mult = A1_2
end

L3_1.set_battle_mult = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  L1_2 = L1_2.battle_mult
  if L1_2 == 0 then
    L1_2 = 1
    return L1_2
  end
  L1_2 = A0_2.state
  L1_2 = L1_2.battle_mult
  return L1_2
end

L3_1.get_battle_mult = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.state
  L2_2.last_point = A1_2
end

L3_1.set_last_completed_point = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = A0_2.state
  L2_2 = L2_2.last_point
  return L1_2(L2_2)
end

L3_1.get_last_completed_point = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = #A2_2
  L4_2 = L4_2 - 1
  L5_2 = L1_1.depths_chaos_settings
  L5_2 = L5_2.goblin_rooms
  L6_2 = L5_2[A3_2]
  if not L6_2 then
    L7_2 = #L5_2
    L7_2 = L5_2[L7_2]
    L6_2 = L7_2 or L6_2
    if not L7_2 then
      L6_2 = 0
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.build_goblin_list
  L9_2 = A1_2
  L10_2 = false
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2.state
  L8_2 = L8_2.generate_seed
  L9_2 = L2_1
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L11_2 = 1
  L12_2 = L4_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = table
    L15_2 = L15_2.insert
    L16_2 = L10_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  L11_2 = A1_2.ds
  L11_2 = L11_2.depths_chaos
  L12_2 = L11_2.state
  L12_2 = L12_2.goblin_counter
  L13_2 = 1
  L14_2 = L6_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L12_2 = L12_2 + 1
    L17_2 = #L7_2
    if L12_2 > L17_2 then
      L12_2 = 1
      L18_2 = A0_2
      L17_2 = A0_2.build_goblin_list
      L19_2 = A1_2
      L20_2 = true
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L7_2 = L17_2
    end
    L18_2 = L9_2
    L17_2 = L9_2.random
    L19_2 = 1
    L20_2 = #L10_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L18_2 = L10_2[L17_2]
    L18_2 = A2_2[L18_2]
    L19_2 = L7_2[L12_2]
    L18_2.goblin = L19_2
    L19_2 = table
    L19_2 = L19_2.remove
    L20_2 = L10_2
    L21_2 = L17_2
    L19_2(L20_2, L21_2)
  end
  L13_2 = L11_2.state
  L13_2.goblin_counter = L12_2
end

L3_1.generate_goblin = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.depths_chaos
  L3_2 = L3_2.state
  L3_2 = L3_2.goblin_seed
  if A2_2 then
    L3_2 = A1_2.exec_time
    L4_2 = A1_2.ds
    L4_2 = L4_2.depths_chaos
    L4_2 = L4_2.state
    L4_2.goblin_seed = L3_2
  end
  L4_2 = L2_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.depths_chaos_settings
  L5_2 = L5_2.goblin_legend_rand
  L6_2 = L5_2[1]
  L7_2 = L5_2[2]
  L8_2 = L5_2[3]
  if L8_2 then
    L9_2 = L4_2
    L8_2 = L4_2.rand
    L8_2 = L8_2(L9_2)
    if 0.5 < L8_2 then
      L7_2 = L5_2[3]
    end
  end
  L8_2 = {}
  L9_2 = {}
  L10_2 = 1
  L11_2 = L6_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L8_2
    L16_2 = "common"
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L9_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L10_2 = 1
  L11_2 = L7_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L4_2
    L14_2 = L4_2.random
    L16_2 = 1
    L17_2 = #L9_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L9_2[L14_2]
    L8_2[L15_2] = "legend"
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L9_2
    L17_2 = L14_2
    L15_2(L16_2, L17_2)
  end
  return L8_2
end

L3_1.build_goblin_list = L8_1
return L3_1
