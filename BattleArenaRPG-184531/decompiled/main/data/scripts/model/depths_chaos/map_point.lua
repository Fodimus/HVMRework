local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = "model.random"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L1_1.depths_chaos_battle_generate
  L3_2 = L3_2.by_type_sorted
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2[1]
  L4_2 = L3_2.level
  L4_2 = L4_2.by_id
  L4_2 = L4_2[A1_2]
  L5_2 = L4_2.generate_config
  L6_2 = L5_2[A2_2]
  if not L6_2 then
    L7_2 = #L5_2
    L6_2 = L5_2[L7_2]
  end
  L7_2 = assert
  L8_2 = L1_1.depths_chaos_enemy_generate
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L6_2]
  L7_2(L8_2)
  return L6_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = A1_2.rooms
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.rooms = L3_2
  L3_2 = A1_2.quality
  A0_2.quality = L3_2
  L3_2 = nil
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.battle_type
  if L5_2 then
    L5_2 = A1_2.battle_type
    A0_2.battle_type = L5_2
    L5_2 = L5_1
    L6_2 = A1_2.battle_type
    L7_2 = A2_2
    L8_2 = L4_2.line
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    A0_2.boss_generate = L5_2
  else
    L5_2 = L0_1.is_element_in_table
    L6_2 = A1_2.rooms
    L7_2 = "battle"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = L5_1
      L6_2 = "common"
      L7_2 = A2_2
      L8_2 = L4_2.line
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L3_2 = L5_2
    end
  end
  A0_2.battle_generate = L3_2
  L5_2 = A1_2.goblin
  if L5_2 then
    L5_2 = A1_2.goblin
    A0_2.goblin = L5_2
  end
end

L4_1.set_data = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = tonumber
  L4_2 = A0_2.key
  L3_2 = L3_2(L4_2)
  L2_2.id = L3_2
  L2_2.def = L1_2
  L3_2 = tonumber
  L4_2 = A0_2.quality
  L3_2 = L3_2(L4_2)
  L2_2.quality = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_debuffs
  L3_2 = L3_2(L4_2)
  L2_2.debuffs = L3_2
  L3_2 = L1_1.depths_chaos_enemy_generate
  L3_2 = L3_2.by_id
  L4_2 = tonumber
  L5_2 = A0_2.battle_generate
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L2_2.generate_info = L3_2
  L3_2 = L1_1.depths_chaos_enemy_generate
  L3_2 = L3_2.by_id
  L4_2 = tonumber
  L5_2 = A0_2.boss_generate
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L2_2.boss_generate_info = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.is_completed
  L3_2 = L3_2(L4_2)
  L2_2.is_completed = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rooms
  L3_2 = L3_2(L4_2)
  L2_2.rooms = L3_2
  L3_2 = A0_2.battle_type
  if L3_2 ~= 0 then
    L3_2 = A0_2.battle_type
    L2_2.battle_type = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_complete_rooms
  L3_2, L4_2 = L3_2(L4_2)
  L2_2.complete_rooms_bool = L4_2
  L2_2.complete_rooms = L3_2
  L3_2 = A0_2.parent
  L4_2 = L2_2.id
  L4_2 = L4_2 + 1
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.is_exist
  L4_2 = L4_2(L5_2)
  L4_2 = not L4_2
  L2_2.is_last = L4_2
  L4_2 = L2_2.def
  L4_2 = L4_2.protected_by
  L4_2 = L4_2[1]
  if not L4_2 then
    L2_2.is_available = true
  else
    L4_2 = ipairs
    L5_2 = L2_2.def
    L5_2 = L5_2.protected_by
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A0_2.parent
      L9_2 = L9_2[L8_2]
      L11_2 = L9_2
      L10_2 = L9_2.is_completed
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L2_2.is_available = true
        break
      end
    end
  end
  L4_2 = tonumber
  L5_2 = A0_2.parent
  L5_2 = L5_2.state
  L5_2 = L5_2.stage
  L4_2 = L4_2(L5_2)
  L5_2 = L1_1.depths_chaos_settings
  L5_2 = L5_2.battle_price
  L6_2 = L5_2[L4_2]
  if not L6_2 then
    L7_2 = #L5_2
    L6_2 = L5_2[L7_2]
  end
  L2_2.enter_price = L6_2
  L8_2 = A0_2
  L7_2 = A0_2.get_complete_rating
  L7_2 = L7_2(L8_2)
  L2_2.top_points = L7_2
  L7_2 = A0_2.goblin
  if L7_2 ~= 0 then
    L7_2 = A0_2.goblin
    L2_2.goblin = L7_2
    L7_2 = A0_2.goblin_state
    if L7_2 ~= 0 then
      L7_2 = A0_2.goblin_state
      L2_2.goblin_state = L7_2
    end
  end
  return L2_2
end

L4_1.dump = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.parent
  L2_2 = L1_2
  L1_2 = L1_2.get_map_variant
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = tonumber
  L4_2 = A0_2.key
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.point
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  return L4_2
end

L4_1.get_def = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.completed
  L1_2 = L1_2 == 1
  return L1_2
end

L4_1.is_completed = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2.rooms
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L1_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  return L1_2
end

L4_1.get_rooms = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_complete_rooms
  L2_2 = L2_2(L3_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.complete_rooms_id = L3_2
  return L2_2
end

L4_1.add_complete_room = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.complete_rooms_id
  if L3_2 ~= 0 then
    L3_2 = A0_2.complete_rooms_id
    if L3_2 ~= "0" then
      goto lbl_12
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  do return L3_2, L4_2 end
  ::lbl_12::
  L3_2 = string
  L3_2 = L3_2.gmatch
  L4_2 = A0_2.complete_rooms_id
  L5_2 = "([^;]+)"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2, L10_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = tonumber
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L2_2[L7_2] = true
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_complete_rooms = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_complete_rooms
    L2_2, L3_2 = L2_2(L3_2)
    L5_2 = A0_2
    L4_2 = A0_2.get_rooms
    L4_2 = L4_2(L5_2)
    L5_2 = 1
    L6_2 = #L4_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L3_2[L8_2]
      if not L9_2 then
        A1_2 = L8_2
        break
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.dump_room_by_id
  L4_2 = A1_2 or L4_2
  if not A1_2 then
    L4_2 = 1
  end
  return L2_2(L3_2, L4_2)
end

L4_1.dump_current_room = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rooms
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = tonumber
  L5_2 = A0_2.key
  L4_2 = L4_2(L5_2)
  L3_2.point_id = L4_2
  L3_2.room_id = A1_2
  L4_2 = L2_2[A1_2]
  L3_2.type = L4_2
  L4_2 = L3_2.type
  if L4_2 == "battle" then
    L4_2 = nil
    L5_2 = A0_2.battle_type
    if L5_2 ~= 0 then
      L5_2 = #L2_2
      if A1_2 == L5_2 then
        L4_2 = A0_2.boss_generate
        L3_2.boss_battle = true
    end
    else
      L4_2 = A0_2.battle_generate
    end
    L5_2 = L1_1.depths_chaos_enemy_generate
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L3_2.battle_generate = L5_2
    L5_2 = tonumber
    L6_2 = A0_2.quality
    L5_2 = L5_2(L6_2)
    L3_2.quality = L5_2
  end
  return L3_2
end

L4_1.dump_room_by_id = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.get_rooms
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_complete_room
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = #L3_2
  L6_2 = #L4_2
  if L5_2 == L6_2 then
    L6_2 = A0_2
    L5_2 = A0_2.set_completed
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
  end
end

L4_1.complete_room = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.completed = 1
  L2_2 = A0_2.parent
  L3_2 = L2_2
  L2_2 = L2_2.set_last_completed_point
  L4_2 = tonumber
  L5_2 = A0_2.key
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = A0_2.parent
  L3_2 = L2_2
  L2_2 = L2_2.get_stage_points
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.parent
  L4_2 = #L2_2
  L4_2 = L2_2[L4_2]
  L3_2 = L3_2[L4_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_def
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_def
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.line
  L7_2 = L5_2.line
  L6_2 = L6_2 == L7_2
  if L6_2 then
  else
    L7_2 = A0_2.parent
    L8_2 = L7_2
    L7_2 = L7_2.prepear_points_rooms
    L9_2 = A1_2
    L10_2 = L4_2.line
    L10_2 = L10_2 + 1
    L7_2(L8_2, L9_2, L10_2)
  end
end

L4_1.set_completed = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2.rooms
  L1_2 = L1_2 ~= 0
  return L1_2
end

L4_1.is_exist = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rooms
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.is_element_in_table
  L4_2 = L2_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L4_1.have_room_by_type = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_rooms
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 == A1_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L4_1.get_rooms_by_type = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rooms_by_type
  L4_2 = "hire"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = tonumber
  L4_2 = A0_2.quality
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = L1_1.depths_chaos_mercenary
  L4_2 = L4_2.by_quality
  L4_2 = L4_2[L3_2]
  if not L4_2 then
    L4_2 = L1_1.depths_chaos_mercenary
    L4_2 = L4_2.by_quality
    L4_2 = L4_2[1]
  end
  L5_2 = {}
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2
    L13_2 = 1
    L14_2 = L4_2.count
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L6_2 = L6_2 + 1
      L17_2 = L12_2
      L18_2 = ":"
      L19_2 = A1_2[L6_2]
      L12_2 = L17_2 .. L18_2 .. L19_2
    end
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L5_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
  L7_2 = table
  L7_2 = L7_2.concat
  L8_2 = L5_2
  L9_2 = ";"
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.mercenary = L7_2
end

L4_1.set_mercenary = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.mercenary
  if L1_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.mercenary
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = nil
    L7_2 = string
    L7_2 = L7_2.gmatch
    L8_2 = L5_2
    L9_2 = "([^:]+)"
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    for L10_2 in L7_2, L8_2, L9_2 do
      if not L6_2 then
        L11_2 = tonumber
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        L6_2 = L11_2
        L11_2 = {}
        L1_2[L6_2] = L11_2
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L1_2[L6_2]
        L13_2 = tonumber
        L14_2 = L10_2
        L13_2, L14_2 = L13_2(L14_2)
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
  return L1_2
end

L4_1.get_mercenary = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_mercenary
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2[A1_2]
  return L3_2
end

L4_1.get_room_mercenary = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L2_2 = A0_2.get_rooms_by_type
  L4_2 = "buff"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2
    L10_2 = A1_2[L8_2]
    L11_2 = 1
    L12_2 = 3
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L15_2 = L9_2
      L16_2 = ":"
      L17_2 = L10_2[L14_2]
      L9_2 = L15_2 .. L16_2 .. L17_2
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  L4_2 = table
  L4_2 = L4_2.concat
  L5_2 = L3_2
  L6_2 = ";"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.battle_buffs = L4_2
end

L4_1.set_buffs = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.battle_buffs
  if L1_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.battle_buffs
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = nil
    L7_2 = string
    L7_2 = L7_2.gmatch
    L8_2 = L5_2
    L9_2 = "([^:]+)"
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    for L10_2 in L7_2, L8_2, L9_2 do
      if not L6_2 then
        L11_2 = tonumber
        L12_2 = L10_2
        L11_2 = L11_2(L12_2)
        L6_2 = L11_2
        L11_2 = {}
        L1_2[L6_2] = L11_2
      else
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L1_2[L6_2]
        L13_2 = tonumber
        L14_2 = L10_2
        L13_2, L14_2 = L13_2(L14_2)
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
  return L1_2
end

L4_1.get_buffs = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2[2]
  if not L2_2 then
    L2_2 = tonumber
    L3_2 = A1_2[1]
    L2_2 = L2_2(L3_2)
    A0_2.battle_debuffs = L2_2
  else
    L2_2 = table
    L2_2 = L2_2.concat
    L3_2 = A1_2
    L4_2 = ";"
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.battle_debuffs = L2_2
  end
end

L4_1.set_debuffs = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.battle_debuffs
  if L1_2 == 0 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.battle_debuffs
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L1_1.depths_chaos_battle_debuffs
    L6_2 = L6_2.by_id
    L7_2 = tonumber
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L6_2 = L6_2[L7_2]
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  return L1_2
end

L4_1.get_debuffs = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_room_buff_quality
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_buffs
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2[A1_2]
  L5_2 = L2_2
  return L4_2, L5_2
end

L4_1.get_room_buffs = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = tonumber
  L3_2 = A0_2.key
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.parent
  L3_2 = L3_2.state
  L3_2 = L3_2.generate_seed
  L4_2 = L2_2 * 100
  L3_2 = L3_2 + L4_2
  L4_2 = A1_2 * 123
  L3_2 = L3_2 + L4_2
  L4_2 = L1_1.depths_chaos_settings
  L5_2 = "point_buff_quality_"
  L6_2 = A0_2.quality
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L3_1
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.random_element
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = 1
  end
  return L6_2
end

L4_1.get_room_buff_quality = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = L1_1.depths_chaos_chest
  L2_2 = L2_2.by_quality
  L2_2 = L2_2[A1_2]
  return L2_2
end

L4_1.get_chest = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.quality
  L2_2 = L1_1.depths_chaos_bonfire
  L2_2 = L2_2.by_quality
  L2_2 = L2_2[L1_2]
  L3_2 = {}
  L4_2 = string
  L4_2 = L4_2.gmatch
  L5_2 = tostring
  L6_2 = L2_2.tag
  if not L6_2 then
    L6_2 = ""
  end
  L5_2 = L5_2(L6_2)
  L6_2 = "([^;]+)"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = string
    L8_2 = L8_2.match
    L9_2 = L7_2
    L10_2 = "(%w+):(%d+)"
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = {}
    L12_2.type = L8_2
    L13_2 = tonumber
    L14_2 = L9_2
    L13_2 = L13_2(L14_2)
    L12_2.value = L13_2
    L10_2(L11_2, L12_2)
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.get_room_bonfire = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = L2_1.battle_result_code
  L3_2 = L3_2._tostring
  L3_2 = L3_2[A1_2]
  A0_2.battle_result = L3_2
  A0_2.battle_result_room = A2_2
end

L4_1.set_battle_result = L6_1

function L6_1(A0_2)
  local L1_2
  A0_2.battle_result = 0
  A0_2.battle_result_room = 0
end

L4_1.reset_battle_result = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L1_2 = L1_2.depths_chaos_map
  L1_2 = L1_2.state
  L1_2 = L1_2.stage
  L2_2 = L1_1.depths_chaos_point_rewards
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L3_2 = L2_2.quality
    L3_2 = L3_2.by_id
    L4_2 = A0_2.quality
    L3_2 = L3_2[L4_2]
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = nil
  ::lbl_17::
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.get_def
    L4_2 = L4_2(L5_2)
    L5_2 = L3_2.top
    L6_2 = L4_2.line
    L5_2 = L5_2[L6_2]
    if not L5_2 then
      L5_2 = L3_2.top
      L6_2 = L3_2.top
      L6_2 = #L6_2
      L5_2 = L5_2[L6_2]
    end
    return L5_2
  end
end

L4_1.get_complete_rating = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.concat
  L3_2 = A1_2
  L4_2 = ";"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.collected_chests = L2_2
end

L4_1.set_collected_chests = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.collected_chests
  if L3_2 ~= 0 then
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = tostring
    L5_2 = A0_2.collected_chests
    L4_2 = L4_2(L5_2)
    L5_2 = "([^;]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L1_2
      L9_2 = tonumber
      L10_2 = L6_2
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = tonumber
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = tonumber
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L8_2 = L2_2[L8_2]
      if not L8_2 then
        L8_2 = 0
      end
      L8_2 = L8_2 + 1
      L2_2[L7_2] = L8_2
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

L4_1.get_collected_chests = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.battle_type
  if L2_2 == "main_boss" then
    L2_2 = A0_2.root
    L2_2 = L2_2.depths_chaos
    L3_2 = tonumber
    L4_2 = L2_2.state
    L4_2 = L4_2.map_win
    L3_2 = L3_2(L4_2)
    if L3_2 == 0 then
      L4_2 = ipairs
      L5_2 = L1_1.depths_chaos_first_rewards
      L5_2 = L5_2.by_num_sorted
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = A1_2.rewards
        L11_2 = {}
        L12_2 = L8_2.type
        L11_2.type = L12_2
        L12_2 = L8_2.amount
        L11_2.amount = L12_2
        L9_2(L10_2, L11_2)
        L9_2 = L8_2.type
        L10_2 = L2_1.reward_type
        L10_2 = L10_2.depths_chaos_coins2
        if L9_2 == L10_2 then
          L9_2 = A1_2.final_boss_coins
          if not L9_2 then
            L9_2 = 0
          end
          L10_2 = L8_2.amount
          L9_2 = L9_2 + L10_2
          A1_2.final_boss_coins = L9_2
        end
      end
      L5_2 = L2_2
      L4_2 = L2_2.on_first_map_complete
      L4_2(L5_2)
    end
  end
end

L4_1.add_first_complete_rewards = L6_1
return L4_1
