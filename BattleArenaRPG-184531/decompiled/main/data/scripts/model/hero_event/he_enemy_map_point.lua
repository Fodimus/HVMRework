local L0_1, L1_1, L2_1, L3_1, L4_1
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

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.type
  if L3_2 == "common" then
    L4_2 = A0_2
    L3_2 = A0_2.build_drop_list
    L5_2 = A2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.parent
    L4_2 = L4_2.state
    L4_2 = L4_2.common_types_counter
    L4_2 = L4_2 + 1
    L5_2 = #L3_2
    if L4_2 > L5_2 then
      L4_2 = 1
    end
    L5_2 = A0_2.parent
    L5_2 = L5_2.state
    L5_2.common_types_counter = L4_2
    L5_2 = L3_2[L4_2]
    A0_2[L5_2] = 1
  else
    L3_2 = A0_2.type
    if L3_2 == "boss" then
      A0_2.buffs = 1
      A0_2.tags = 1
    else
      L3_2 = A0_2.type
      if L3_2 == "recover" then
        L3_2 = A0_2.parent
        L3_2 = L3_2.state
        L3_2 = L3_2.recover_seed
        L3_2 = L3_2 * 100500
        L3_2 = A2_2 + L3_2
        L5_2 = A0_2
        L4_2 = A0_2.generate_recover_buffs
        L6_2 = A1_2
        L7_2 = L3_2
        L8_2 = nil
        L4_2(L5_2, L6_2, L7_2, L8_2)
      end
    end
  end
end

L3_1.set_drop = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A0_2.map_variant = A1_2
  L6_2 = A3_2.id
  A0_2.def_id = L6_2
  A0_2.type = A2_2
  A0_2.line = A5_2
  L6_2 = A0_2.type
  if L6_2 == "main_boss" then
    L6_2 = L1_1.hero_event_map_point_generate
    L6_2 = L6_2.by_type_sorted
    L7_2 = A0_2.type
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2[1]
    L7_2 = L6_2.level
    L7_2 = L7_2.by_id
    L7_2 = L7_2[A4_2]
    L8_2 = L7_2.generate_config
    L8_2 = L8_2[1]
    L9_2 = L7_2.rate
    L10_2 = assert
    L11_2 = L1_1.hero_event_map_enemies
    L11_2 = L11_2.by_id
    L11_2 = L11_2[L8_2]
    L10_2(L11_2)
    A0_2.generate_config = L8_2
    L10_2 = L9_2[A5_2]
    if not L10_2 then
      L10_2 = #L9_2
      L10_2 = L9_2[L10_2]
    end
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L10_2 * 100
    L11_2 = L11_2(L12_2)
    A0_2.rate = L11_2
  else
    L6_2 = A0_2.type
    if L6_2 ~= "boss" then
      L6_2 = A0_2.type
      if L6_2 ~= "common" then
        goto lbl_74
      end
    end
    L6_2 = L1_1.hero_event_map_point_generate
    L6_2 = L6_2.by_type_sorted
    L7_2 = A0_2.type
    L6_2 = L6_2[L7_2]
    L6_2 = L6_2[1]
    L7_2 = L6_2.level
    L7_2 = L7_2.by_id
    L7_2 = L7_2[A4_2]
    L8_2 = L7_2.generate_config
    L9_2 = L7_2.rate
    L10_2 = L8_2[A5_2]
    if not L10_2 then
      L10_2 = #L8_2
      L10_2 = L8_2[L10_2]
    end
    L11_2 = assert
    L12_2 = L1_1.hero_event_map_enemies
    L12_2 = L12_2.by_id
    L12_2 = L12_2[L10_2]
    L11_2(L12_2)
    A0_2.generate_config = L10_2
    L11_2 = L9_2[A5_2]
    if not L11_2 then
      L11_2 = #L9_2
      L11_2 = L9_2[L11_2]
    end
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = L11_2 * 100
    L12_2 = L12_2(L13_2)
    A0_2.rate = L12_2
  end
  ::lbl_74::
end

L3_1.set_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = L1_1.hero_event_settings
  L2_2 = L2_2.drop_common_buffs_probe
  L3_2 = L1_1.hero_event_settings
  L3_2 = L3_2.drop_common_tags_probe
  L4_2 = L1_1.hero_event_settings
  L4_2 = L4_2.drop_common_ress_probe
  L5_2 = L2_2 + L3_2
  L5_2 = L5_2 + L4_2
  L6_2 = L2_1
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = {}
  L9_2 = {}
  L10_2 = 1
  L11_2 = L5_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L8_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    if L13_2 <= L2_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L9_2
      L16_2 = "buffs"
      L14_2(L15_2, L16_2)
    else
      L14_2 = L2_2 + L3_2
      if L13_2 <= L14_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L9_2
        L16_2 = "tags"
        L14_2(L15_2, L16_2)
      else
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L9_2
        L16_2 = "resources"
        L14_2(L15_2, L16_2)
      end
    end
  end
  L10_2 = ipairs
  L11_2 = L9_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L16_2 = L6_2
    L15_2 = L6_2.random
    L17_2 = 1
    L18_2 = #L8_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = assert
    L17_2 = L8_2[L15_2]
    L16_2 = L16_2(L17_2)
    L7_2[L16_2] = L14_2
    L16_2 = table
    L16_2 = L16_2.remove
    L17_2 = L8_2
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
  return L7_2
end

L3_1.build_drop_list = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = tonumber
  L4_2 = A0_2.key
  L3_2 = L3_2(L4_2)
  L2_2.id = L3_2
  L3_2 = L1_2.id
  L2_2.def_id = L3_2
  L3_2 = A0_2.type
  L2_2.type = L3_2
  L3_2 = {}
  L4_2 = L1_2.id
  L3_2.id = L4_2
  L4_2 = L1_2.protected_by
  L3_2.protected_by = L4_2
  L4_2 = L1_2.go_to
  L3_2.go_to = L4_2
  L4_2 = L1_2.level
  L3_2.level = L4_2
  L4_2 = A0_2.line
  L3_2.line = L4_2
  L2_2.def = L3_2
  L3_2 = L1_1.hero_event_map_enemies
  L3_2 = L3_2.by_id
  L4_2 = tonumber
  L5_2 = A0_2.generate_config
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L2_2.generate_info = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.is_completed
  L3_2 = L3_2(L4_2)
  L2_2.is_completed = L3_2
  L3_2 = A0_2.completed
  L3_2 = L3_2 == 1
  L2_2.is_locked = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buff_drop
  L3_2 = L3_2(L4_2)
  L2_2.drop_buff = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.is_tag_drop
  L3_2 = L3_2(L4_2)
  L2_2.drop_tag = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_recover_buffs_for_choose
  L3_2 = L3_2(L4_2)
  L2_2.recover_buffs = L3_2
  L3_2 = tonumber
  L4_2 = A0_2.map_variant
  L3_2 = L3_2(L4_2)
  L2_2.map = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_mercenary
  L3_2 = L3_2(L4_2)
  L2_2.mercenary = L3_2
  L3_2 = A0_2.rate
  L3_2 = L3_2 * 0.01
  L2_2.rate = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_fortune_rewards
  L3_2 = L3_2(L4_2)
  L2_2.fortune = L3_2
  L3_2 = A0_2.parent
  L4_2 = L3_2
  L3_2 = L3_2.get_next_map_level
  L3_2 = L3_2(L4_2)
  L3_2 = not L3_2
  L2_2.is_last = L3_2
  L3_2 = L2_2.id
  if 1 < L3_2 then
    L3_2 = {}
    L4_2 = {}
    L5_2 = L2_2.id
    L6_2 = L2_2.def_id
    L5_2 = L5_2 - L6_2
    L6_2 = A0_2.parent
    L7_2 = L6_2
    L6_2 = L6_2.get_all_in_line
    L8_2 = A0_2.line
    L8_2 = L8_2 - 1
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2[1]
    if L7_2 then
      L7_2 = A0_2.parent
      L8_2 = L6_2[1]
      L7_2 = L7_2[L8_2]
      L8_2 = A0_2.map_variant
      L9_2 = L7_2.map_variant
      if L8_2 ~= L9_2 then
        L3_2 = L6_2 or L3_2
        if not L6_2 then
          L8_2 = {}
          L3_2 = L8_2
        end
      else
        L8_2 = ipairs
        L9_2 = L2_2.def
        L9_2 = L9_2.protected_by
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L3_2
          L15_2 = L12_2 + L5_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    L7_2 = A0_2.parent
    L8_2 = L7_2
    L7_2 = L7_2.get_all_in_line
    L9_2 = A0_2.line
    L9_2 = L9_2 + 1
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2[1]
    if L8_2 then
      L8_2 = A0_2.parent
      L9_2 = L7_2[1]
      L8_2 = L8_2[L9_2]
      L9_2 = A0_2.map_variant
      L10_2 = L8_2.map_variant
      if L9_2 ~= L10_2 then
        L4_2 = L7_2 or L4_2
        if not L7_2 then
          L9_2 = {}
          L4_2 = L9_2
        end
      else
        L9_2 = ipairs
        L10_2 = L2_2.def
        L10_2 = L10_2.go_to
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L4_2
          L16_2 = L13_2 + L5_2
          L14_2(L15_2, L16_2)
        end
      end
    end
    L8_2 = L2_2.def
    L8_2.protected_by = L3_2
    L8_2 = L2_2.def
    L8_2.go_to = L4_2
  end
  L3_2 = L2_2.is_locked
  if not L3_2 then
    L3_2 = L2_2.def
    L3_2 = L3_2.protected_by
    L3_2 = L3_2[1]
    if not L3_2 then
      L2_2.is_available = true
    else
      L3_2 = ipairs
      L4_2 = L2_2.def
      L4_2 = L4_2.protected_by
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = A0_2.parent
        L8_2 = L8_2[L7_2]
        L10_2 = L8_2
        L9_2 = L8_2.is_completed
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L2_2.is_available = true
          break
        end
      end
    end
  end
  return L2_2
end

L3_1.dump = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.hero_event_map
  L1_2 = L1_2.by_id
  L2_2 = A0_2.map_variant
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.point
  L2_2 = L2_2.by_id
  L3_2 = A0_2.def_id
  L2_2 = L2_2[L3_2]
  return L2_2
end

L3_1.get_def = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.completed
  L1_2 = L1_2 == 1
  return L1_2
end

L3_1.is_completed = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.buffs
  L1_2 = L1_2 == 1
  return L1_2
end

L3_1.is_buff_drop = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.tags
  L1_2 = L1_2 == 1
  return L1_2
end

L3_1.is_tag_drop = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.resources
  L1_2 = L1_2 == 1
  return L1_2
end

L3_1.is_resources_drop = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2.completed = 1
  L1_2 = A0_2.parent
  L2_2 = L1_2
  L1_2 = L1_2.get_all_map_variant_points
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_def
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.hero_event_map
  L3_2 = L3_2.by_id
  L4_2 = tonumber
  L5_2 = A0_2.map_variant
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2.roads
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.is_element_in_table
    L11_2 = L9_2.road
    L12_2 = L2_2.id
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L10_2 = ipairs
      L11_2 = L9_2.road
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L4_2[L14_2] = true
      end
    end
  end
  L5_2 = ipairs
  L6_2 = L1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def_id
    L10_2 = L4_2[L10_2]
    if not L10_2 then
      L9_2.locked = 1
    end
  end
end

L3_1.set_completed = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = A3_2 or L6_2
  if not A3_2 then
    L6_2 = {}
  end
  L7_2 = ipairs
  L8_2 = L1_1.hero_event_recover_buffs
  L8_2 = L8_2.by_id_sorted
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.id
    L12_2 = L6_2[L12_2]
    if not L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2.id
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = L2_1
  L8_2 = A2_2
  L7_2 = L7_2(L8_2)
  L8_2 = #L5_2
  if L8_2 < 3 then
    L9_2 = A0_2
    L8_2 = A0_2.get_recover_buffs_for_choose
    L8_2 = L8_2(L9_2)
    L10_2 = L7_2
    L9_2 = L7_2.random_element
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L5_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  L8_2 = 1
  L9_2 = 3
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L7_2
    L12_2 = L7_2.random
    L14_2 = 1
    L15_2 = #L5_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L5_2[L12_2]
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.remove
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L8_2 = table
  L8_2 = L8_2.concat
  L9_2 = L4_2
  L10_2 = ";"
  L8_2 = L8_2(L9_2, L10_2)
  A0_2.recover_buffs = L8_2
  L8_2 = A0_2.parent
  L8_2 = L8_2.state
  L9_2 = A0_2.parent
  L9_2 = L9_2.state
  L9_2 = L9_2.recover_seed
  L9_2 = L9_2 + 1
  L8_2.recover_seed = L9_2
end

L3_1.generate_recover_buffs = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.type
  if L1_2 ~= "recover" then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = A0_2.recover_buffs
  if L2_2 == 0 then
    return L1_2
  else
    L2_2 = string
    L2_2 = L2_2.gmatch
    L3_2 = A0_2.recover_buffs
    L4_2 = "([^;]+)"
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L1_2
      L8_2 = tonumber
      L9_2 = L5_2
      L8_2, L9_2 = L8_2(L9_2)
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  return L1_2
end

L3_1.get_recover_buffs_for_choose = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_recover_buffs_for_choose
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2[L8_2] = true
  end
  L4_2 = A0_2.parent
  L4_2 = L4_2.state
  L4_2 = L4_2.recover_seed
  L4_2 = L4_2 * 100500
  L6_2 = A0_2
  L5_2 = A0_2.generate_recover_buffs
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = L2_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L3_1.reroll_buff_variants = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.type
  L1_2 = L1_2 ~= 0
  return L1_2
end

L3_1.is_exist = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = A1_2
  L4_2 = ";"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.mercenary = L2_2
end

L3_1.set_mercenary = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.type
  if L1_2 ~= "hire" then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = A0_2.mercenary
  if L2_2 == 0 then
    L2_2 = nil
    return L2_2
  else
    L2_2 = string
    L2_2 = L2_2.gmatch
    L3_2 = A0_2.mercenary
    L4_2 = "([^;]+)"
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    for L5_2 in L2_2, L3_2, L4_2 do
      L6_2 = table
      L6_2 = L6_2.insert
      L7_2 = L1_2
      L8_2 = tonumber
      L9_2 = L5_2
      L8_2, L9_2 = L8_2(L9_2)
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  return L1_2
end

L3_1.get_mercenary = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.parent
  L3_2 = L2_2
  L2_2 = L2_2.get_fortune_seed
  L2_2 = L2_2(L3_2)
  L3_2 = tonumber
  L4_2 = A0_2.key
  L3_2 = L3_2(L4_2)
  L3_2 = 100500 * L3_2
  L2_2 = L2_2 + L3_2
  L3_2 = A0_2.root
  L3_2 = L3_2.hero_event_fortune
  L4_2 = A0_2.key
  L3_2 = L3_2[L4_2]
  L4_2 = ipairs
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L3_2
    L9_2 = L3_2.generate_slot
    L11_2 = L2_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L3_1.set_fortune = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.type
  if L1_2 ~= "fortune" then
    return
  end
  L1_2 = A0_2.root
  L1_2 = L1_2.hero_event_fortune
  L2_2 = A0_2.key
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.get_rewards
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L2_2[1]
  if not L4_2 or not L3_2 then
    L4_2 = nil
    return L4_2
  end
  return L2_2
end

L3_1.get_fortune_rewards = L4_1
return L3_1
