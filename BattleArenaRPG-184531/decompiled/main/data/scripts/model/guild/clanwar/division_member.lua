local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.members
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L1_2[L5_2] = L7_2
  end
  return L1_2
end

L2_1.get_full_divisions = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L0_1.clanwar_divisions
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.members
  L4_2[A1_2] = A2_2
  L4_2 = true
  return L4_2
end

L2_1.set_division = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.members
  L2_2 = L2_2[A1_2]
  L3_2 = tonumber
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  L3_2 = L0_1.clanwar_divisions
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    L2_2 = nil
  end
  return L2_2
end

L2_1.get_division = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.members
  L2_2[A1_2] = 0
  L2_2 = A0_2.squads
  L2_2[A1_2] = 0
  L2_2 = A0_2.squads_dimention
  L2_2[A1_2] = 0
  L2_2 = A0_2.leaders
  L2_2[A1_2] = 0
end

L2_1.delete_user_from_division = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.get_event_season
  L4_2 = A1_2
  L5_2 = "clanwar"
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.root
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.get_clanwar_season
  L3_2 = L3_2(L4_2)
  L4_2 = tonumber
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L4_2 = L2_2 == L4_2
  return L4_2
end

L2_1.divisions_is_ready = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_full_divisions
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    if L8_2 == A1_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L3_2
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
    end
  end
  return L3_2
end

L2_1.get_division_members = L3_1

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  if not A2_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.squads
  L4_2[A1_2] = A2_2
  L4_2 = A0_2.squads_dimention
  L4_2[A1_2] = A3_2
  L4_2 = true
  return L4_2
end

L2_1.on_send_squad = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.squads_dimention
  L2_2 = L2_2[A1_2]
  if L2_2 == 0 then
    L3_2 = nil
    return L3_2
  end
  return L2_2
end

L2_1.get_user_dimention = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if not A2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_user_dimention
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A0_2.squads
  L4_2 = L4_2[A1_2]
  L5_2 = tonumber
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L4_2 = L5_2
  L5_2 = A2_2 == L4_2
  return L5_2
end

L2_1.squad_is_ready = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A2_2 then
    L3_2 = true
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_user_dimention
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = type
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "string" then
    L5_2 = string
    L5_2 = L5_2.gmatch
    L6_2 = L3_2
    L7_2 = "([^:]+)"
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = tonumber
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L4_2[L9_2] = true
    end
  else
    L5_2 = type
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    if L5_2 == "number" and L3_2 ~= 0 then
      L5_2 = tonumber
      L6_2 = L3_2
      L5_2 = L5_2(L6_2)
      L4_2[L5_2] = true
    end
  end
  L5_2 = L1_1.clanwar_heroes_squads_count
  L5_2 = L5_2 + 1
  L6_2 = L1_1.clanwar_squads_count
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L4_2[L8_2]
    if L9_2 then
      L9_2 = true
      return L9_2
    end
  end
  L5_2 = false
  return L5_2
end

L2_1.squad_is_correct = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2.leaders
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.leaders
    L6_2[L4_2] = 0
  end
end

L2_1.clear_leaders = L3_1
return L2_1
