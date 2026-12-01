local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.map.spaceport_map"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A0_2
  L6_2 = L4_2
  L5_2 = L4_2.clear
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2._create_map
  L7_2 = A2_2
  L8_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = A2_2.opponents
  L8_2 = L4_2[0]
  L9_2 = L3_1.pack_cells
  L10_2 = L6_2[0]
  L9_2 = L9_2(L10_2)
  L8_2.cells = L9_2
  L9_2 = L5_2
  L8_2 = L5_2.set_cells
  L10_2 = L6_2[0]
  L11_2 = 0
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.opponent_id
    L13_2 = L4_2[L13_2]
    L14_2 = L3_1.pack_cells
    L15_2 = L6_2[L11_2]
    L14_2 = L14_2(L15_2)
    L13_2.cells = L14_2
    L13_2 = L12_2.opponent_id
    L13_2 = L4_2[L13_2]
    L14_2 = L1_1.hex_state
    L14_2 = L14_2.not_conquered
    L13_2.state = L14_2
    L14_2 = L5_2
    L13_2 = L5_2.set_cells
    L15_2 = L6_2[L11_2]
    L16_2 = L7_2[L11_2]
    L16_2 = L16_2.opponent_id
    L13_2(L14_2, L15_2, L16_2)
  end
  L8_2 = L2_1.spaceport_map_hexes
  L8_2 = L8_2.by_y
  L8_2 = L8_2[1]
  L8_2 = L8_2.row
  L8_2 = #L8_2
  L9_2 = A2_2.map_size
  L8_2 = L8_2 - L9_2
  L9_2 = A0_2.root
  L9_2 = L9_2.expedition
  L9_2 = L9_2.info
  L11_2 = A1_2
  L10_2 = A1_2.random
  L12_2 = 0
  L13_2 = L8_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2.map_offset = L10_2
  L10_2 = L5_2
  L9_2 = L5_2.dump
  L9_2(L10_2)
end

L3_1.create_map = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_state
  L4_2 = A1_2
  L5_2 = L1_1.hex_state
  L5_2 = L5_2.conquered
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_state
    L4_2 = A1_2
    L5_2 = L1_1.hex_state
    L5_2 = L5_2.reward_ready
    L2_2 = L2_2(L3_2, L4_2, L5_2)
  end
  return L2_2
end

L3_1.check_neighbour = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L1_2 = L1_2.expedition
  L1_2 = L1_2.info
  L1_2 = L1_2.last_level
  L2_2 = assert
  L3_2 = L2_1.expedition_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L1_2]
  L4_2 = "invalid level"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.spaceport_map_height
  L4_2 = L2_2.map_size
  L5_2 = L3_1.create_empty_map
  L6_2 = L4_2
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = L2_2.opponents
  L7_2 = #L7_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = L5_2
    L10_2 = L5_2.set_cells
    L13_2 = A0_2
    L12_2 = A0_2.get_cells
    L14_2 = L9_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L7_2 = L5_2
  L6_2 = L5_2.set_cells
  L9_2 = A0_2
  L8_2 = A0_2.get_cells
  L10_2 = 0
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 0
  L6_2(L7_2, L8_2, L9_2)
  return L5_2
end

L3_1.get_grid = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.expedition_levels
  L1_2 = L1_2.by_id
  L2_2 = A0_2.root
  L2_2 = L2_2.expedition
  L2_2 = L2_2.info
  L2_2 = L2_2.last_level
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L2_2 = 0
    L3_2 = 0
    return L2_2, L3_2
  end
  L2_2 = L1_2.opponents
  L2_2 = #L2_2
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L1_2.opponents
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.check_state
    L11_2 = L8_2.opponent_id
    L12_2 = L1_1.hex_state
    L12_2 = L12_2.conquered
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = L3_2
  L5_2 = L2_2
  return L4_2, L5_2
end

L3_1.get_conquered_count = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L2_1.expedition_levels
  L2_2 = L2_2.by_id
  L3_2 = A0_2.root
  L3_2 = L3_2.expedition
  L3_2 = L3_2.info
  L3_2 = L3_2.last_level
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L2_2.opponents
  L3_2 = #L3_2
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L2_2.opponents
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_state
    L12_2 = L9_2.opponent_id
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L1_1.hex_state
    L11_2 = L11_2.conquered
    if L10_2 ~= L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.opponent_locked
      L13_2 = L9_2.opponent_id
      L14_2 = A1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L12_2 = true
        return L12_2
      end
    end
  end
  L5_2 = false
  return L5_2
end

L3_1.has_active_battle = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tostring
    L10_2 = L8_2.locked_by
    L9_2 = L9_2(L10_2)
    if L9_2 == A2_2 then
      L8_2.locked_to = 0
      L8_2.locked_by = 0
    end
  end
  L4_2 = A0_2[A1_2]
  L4_2 = L4_2.locked_to
  if L4_2 ~= 0 and A3_2 < L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = A0_2[A1_2]
  L6_2 = L2_1.expedition_settings
  L6_2 = L6_2.zone_lock_timeout
  L6_2 = A3_2 + L6_2
  L5_2.locked_to = L6_2
  L5_2 = A0_2[A1_2]
  L5_2.locked_by = A2_2
  L5_2 = true
  return L5_2
end

L3_1.lock = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2[A1_2]
  L3_2 = L3_2.locked_to
  if L3_2 == 0 then
    L4_2 = true
    return L4_2
  end
  L4_2 = tostring
  L5_2 = A0_2[A1_2]
  L5_2 = L5_2.locked_by
  L4_2 = L4_2(L5_2)
  if L4_2 == A2_2 then
    L4_2 = A0_2[A1_2]
    L4_2.locked_to = 0
    L4_2 = A0_2[A1_2]
    L4_2.locked_by = 0
  end
  L4_2 = true
  return L4_2
end

L3_1.unlock = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2[A1_2]
  L3_2 = L3_2.locked_to
  if L3_2 == 0 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A2_2 <= L3_2
  L5_2 = A0_2[A1_2]
  L5_2 = L5_2.locked_by
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

L3_1.opponent_locked = L4_1
return L3_1
