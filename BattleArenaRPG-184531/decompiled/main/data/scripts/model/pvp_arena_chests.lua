local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = L2_1.pvp_arena_chest_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    L7_2 = L6_2
    L6_2 = L6_2.is_empty
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A0_2[L5_2]
      L7_2 = L6_2
      L6_2 = L6_2.is_locked
      L8_2 = A1_2
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L6_2 = true
        return L6_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.has_empty_slot = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 0
  L4_2 = 1
  L5_2 = L2_1.pvp_arena_chest_slots
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2[L7_2]
    L9_2 = L8_2
    L8_2 = L8_2.is_empty
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = A0_2[L7_2]
      L9_2 = L8_2
      L8_2 = L8_2.is_locked
      L10_2 = A2_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L3_2 = L7_2
        break
      end
    end
  end
  L4_2 = assert
  L5_2 = L3_2 ~= 0
  L6_2 = "not found empty slot"
  L4_2(L5_2, L6_2)
  L4_2 = A0_2[L3_2]
  L6_2 = L4_2
  L5_2 = L4_2.init
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  return L4_2
end

L3_1.add_chest = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = L2_1.pvp_arena_chest_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    L7_2 = L6_2
    L6_2 = L6_2.get_state
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L2_1.pvp_arena_chest_state
    L7_2 = L7_2.opening
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.is_any_opening = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = L2_1.pvp_arena_chest_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2[L5_2]
    L7_2 = L6_2
    L6_2 = L6_2.get_state
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L2_1.pvp_arena_chest_state
    L7_2 = L7_2.opened
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.is_any_opened = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.pvp_arena_chest_types
  L1_2 = L1_2.drop_list
  L2_2 = assert
  L3_2 = L1_2 or L3_2
  if L1_2 then
    L3_2 = next
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
  end
  L4_2 = "empty list configured"
  L2_2(L3_2, L4_2)
  L2_2 = "arena_chest_type"
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.drop_lists
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 + 1
  L4_2 = #L1_2
  if L3_2 > L4_2 then
    L3_2 = 1
  end
  L4_2 = A0_2.root
  L4_2 = L4_2.user
  L4_2 = L4_2.drop_lists
  L4_2[L2_2] = L3_2
  L4_2 = assert
  L5_2 = L1_2[L3_2]
  return L4_2(L5_2)
end

L3_1.generate_chest_type = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = nil
  L4_2 = 1
  L5_2 = L2_1.pvp_arena_chest_slots
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2[L7_2]
    L8_2 = L8_2.state
    L9_2 = L2_1.pvp_arena_chest_state
    L9_2 = L9_2.opening
    if L8_2 == L9_2 then
      L3_2 = L7_2
      break
    end
  end
  if not L3_2 then
    L4_2 = {}
    L5_2 = A0_2[A1_2]
    L5_2 = L5_2.state
    L4_2.state = L5_2
    return L4_2
  end
  L4_2 = L1_1.pvp_arena_chest_types
  L4_2 = L4_2.by_id
  L5_2 = A0_2[L3_2]
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.time_to_open
  L6_2 = A0_2[L3_2]
  L6_2 = L6_2.next_state_at
  L6_2 = L6_2 - L5_2
  L7_2 = false
  L8_2 = L3_2
  L9_2 = L2_1.pvp_arena_chest_slots
  L9_2 = L3_2 + L9_2
  L9_2 = L9_2 - 1
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L11_2 - 1
    L13_2 = L2_1.pvp_arena_chest_slots
    L12_2 = L12_2 % L13_2
    L12_2 = L12_2 + 1
    L13_2 = A0_2[L12_2]
    L13_2 = L13_2.state
    L14_2 = L2_1.pvp_arena_chest_state
    L14_2 = L14_2.opening
    if L13_2 ~= L14_2 then
      L13_2 = A0_2[L12_2]
      L13_2 = L13_2.state
      L14_2 = L2_1.pvp_arena_chest_state
      L14_2 = L14_2.closed
    end
    if L13_2 == L14_2 and not L7_2 then
      L13_2 = L1_1.pvp_arena_chest_types
      L13_2 = L13_2.by_id
      L14_2 = A0_2[L12_2]
      L14_2 = L14_2.id
      L4_2 = L13_2[L14_2]
      L5_2 = L4_2.time_to_open
      L6_2 = L6_2 + L5_2
      if A2_2 < L6_2 then
        L7_2 = true
        if L12_2 == A1_2 then
          L13_2 = {}
          L14_2 = L2_1.pvp_arena_chest_state
          L14_2 = L14_2.opening
          L13_2.state = L14_2
          L13_2.next_state_at = L6_2
          return L13_2
        end
      elseif L12_2 == A1_2 then
        L13_2 = {}
        L14_2 = L2_1.pvp_arena_chest_state
        L14_2 = L14_2.opened
        L13_2.state = L14_2
        return L13_2
      end
    elseif L12_2 == A1_2 then
      L13_2 = {}
      L14_2 = A0_2[L12_2]
      L14_2 = L14_2.state
      L13_2.state = L14_2
      return L13_2
    end
  end
end

L3_1.get_automode_chest_state = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = L2_1.pvp_arena_chest_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2
    L7_2 = L7_2.get_state_with_time
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L2_2[L6_2] = L7_2
  end
  L3_2 = 1
  L4_2 = L2_1.pvp_arena_chest_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.state
    L7_2.state = L8_2
    L7_2 = A0_2[L6_2]
    L8_2 = L2_2[L6_2]
    L8_2 = L8_2.next_state_at
    if not L8_2 then
      L8_2 = 0
    end
    L7_2.next_state_at = L8_2
  end
end

L3_1.update_states = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.root
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.is_automode
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = 1
  L4_2 = L2_1.pvp_arena_chest_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L8_2 = L7_2
    L7_2 = L7_2.get_state
    L9_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L2_1.pvp_arena_chest_state
    L8_2 = L8_2.opening
    if L7_2 == L8_2 then
      return
    end
  end
  L3_2 = 1
  L4_2 = L2_1.pvp_arena_chest_slots
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L7_2 = L7_2.state
    L8_2 = L2_1.pvp_arena_chest_state
    L8_2 = L8_2.closed
    if L7_2 == L8_2 then
      L7_2 = A0_2[L6_2]
      L8_2 = L7_2
      L7_2 = L7_2.start_opening
      L9_2 = A1_2
      L10_2 = A2_2
      L7_2(L8_2, L9_2, L10_2)
      return
    end
  end
end

L3_1.start_if_needed = L4_1
return L3_1
