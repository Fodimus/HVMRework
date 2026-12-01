local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.constants"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = {}
  L4_2 = {}
  if not A2_2 then
    L5_2 = A0_2.parent
    L6_2 = L5_2
    L5_2 = L5_2.check_ready
    L7_2 = A1_2
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = L3_2
      L6_2 = L4_2
      return L5_2, L6_2
    end
  end
  L5_2 = A0_2.defenders
  L6_2 = type
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  if L6_2 == "number" and L5_2 == 0 then
  else
    L6_2 = string
    L6_2 = L6_2.gmatch
    L7_2 = L5_2
    L8_2 = "([^;]+)"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    for L9_2 in L6_2, L7_2, L8_2 do
      L10_2 = 1
      L11_2 = nil
      L12_2 = {}
      L13_2 = string
      L13_2 = L13_2.gmatch
      L14_2 = L9_2
      L15_2 = "([^:]+)"
      L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
      for L16_2 in L13_2, L14_2, L15_2 do
        if L10_2 == 1 then
          L11_2 = L16_2
        else
          L17_2 = table
          L17_2 = L17_2.insert
          L18_2 = L12_2
          L19_2 = tonumber
          L20_2 = L16_2
          L19_2, L20_2 = L19_2(L20_2)
          L17_2(L18_2, L19_2, L20_2)
        end
        L10_2 = L10_2 + 1
      end
      if L11_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L3_2
        L15_2 = {}
        L15_2.uid = L11_2
        L15_2.teams = L12_2
        L13_2(L14_2, L15_2)
        L4_2[L11_2] = true
      end
    end
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

L2_1.get_defenders = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.uid
  L2_2 = type
  L3_2 = A0_2.teams
  L2_2 = L2_2(L3_2)
  if L2_2 == "string" then
    L2_2 = L1_2
    L3_2 = ":"
    L4_2 = A0_2.teams
    L1_2 = L2_2 .. L3_2 .. L4_2
  else
    L2_2 = type
    L3_2 = A0_2.teams
    L2_2 = L2_2(L3_2)
    if L2_2 == "number" then
      L2_2 = L1_2
      L3_2 = ":"
      L4_2 = A0_2.teams
      L1_2 = L2_2 .. L3_2 .. L4_2
    else
      L2_2 = ipairs
      L3_2 = A0_2.teams
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = L1_2
        L8_2 = ":"
        L9_2 = L6_2
        L1_2 = L7_2 .. L8_2 .. L9_2
      end
    end
  end
  return L1_2
end

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.def
  L1_2 = L1_2.is_titan
  if L1_2 then
    L1_2 = L0_1.clanwar_heroes_squads_count
    L1_2 = L1_2 + 1
    L2_2 = L0_1.clanwar_squads_count
    return L1_2, L2_2
  else
    L1_2 = 1
    L2_2 = L0_1.clanwar_heroes_squads_count
    return L1_2, L2_2
  end
end

L2_1.get_squads_idx = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = type
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 == "string" then
    L3_2 = string
    L3_2 = L3_2.gmatch
    L4_2 = A1_2
    L5_2 = "([^:]+)"
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    for L6_2 in L3_2, L4_2, L5_2 do
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L2_2
      L9_2 = tonumber
      L10_2 = L6_2
      L9_2, L10_2 = L9_2(L10_2)
      L7_2(L8_2, L9_2, L10_2)
    end
  else
    L3_2 = type
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    if L3_2 == "number" and A1_2 ~= 0 then
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = L2_2
      L5_2 = tonumber
      L6_2 = A1_2
      L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
      L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
  end
  L3_2 = #L2_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L8_2 = A0_2.def
    L8_2 = L8_2.is_titan
    if L8_2 then
      L8_2 = L0_1.clanwar_heroes_squads_count
      if L7_2 <= L8_2 then
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = L2_2
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
      end
    else
      L8_2 = L0_1.clanwar_heroes_squads_count
      if L7_2 > L8_2 then
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = L2_2
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ":"
  return L3_2(L4_2, L5_2)
end

L2_1.filter_dimention = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L5_2 = A0_2
  L4_2 = A0_2.filter_dimention
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L5_2.uid = A1_2
  L5_2.teams = L4_2
  L7_2 = A0_2
  L6_2 = A0_2.get_defenders
  L8_2 = A3_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = L6_2
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L8_2
    L16_2 = L3_1
    L17_2 = L13_2
    L16_2, L17_2 = L16_2(L17_2)
    L14_2(L15_2, L16_2, L17_2)
  end
  L9_2 = table
  L9_2 = L9_2.concat
  L10_2 = L8_2
  L11_2 = ";"
  L9_2 = L9_2(L10_2, L11_2)
  A0_2.defenders = L9_2
  L9_2 = A0_2.def
  L9_2 = L9_2.is_titan
  if L9_2 then
    L9_2 = "titans"
    if L9_2 then
      goto lbl_43
    end
  end
  L9_2 = "heroes"
  ::lbl_43::
  L10_2 = A0_2.root
  L10_2 = L10_2.clanwar_defenders
  L11_2 = L10_2
  L10_2 = L10_2.add_new_defender
  L12_2 = L9_2
  L13_2 = A1_2
  L10_2(L11_2, L12_2, L13_2)
end

L2_1.set_defender = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.get_defenders
  L5_2 = A2_2
  L6_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L1_1.removeif
  L6_2 = L3_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.uid
    L2_3 = A1_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L3_1
    L14_2 = L10_2
    L13_2, L14_2 = L13_2(L14_2)
    L11_2(L12_2, L13_2, L14_2)
  end
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L5_2
  L8_2 = ";"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.defenders = L6_2
  L6_2 = A0_2.def
  L6_2 = L6_2.is_titan
  if L6_2 then
    L6_2 = "titans"
    if L6_2 then
      goto lbl_37
    end
  end
  L6_2 = "heroes"
  ::lbl_37::
  L7_2 = A0_2.root
  L7_2 = L7_2.clanwar_defenders
  L8_2 = L7_2
  L7_2 = L7_2.remove_defender
  L9_2 = L6_2
  L10_2 = A1_2
  L7_2(L8_2, L9_2, L10_2)
end

L2_1.delete_defender = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.def
  L1_2 = L1_2.is_titan
  if L1_2 then
    L1_2 = "titans"
    if L1_2 then
      goto lbl_9
    end
  end
  L1_2 = "heroes"
  ::lbl_9::
  L3_2 = A0_2
  L2_2 = A0_2.get_defenders
  L4_2 = nil
  L5_2 = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L8_2 = L8_2.clanwar_defenders
    L9_2 = L8_2
    L8_2 = L8_2.remove_defender
    L10_2 = L1_2
    L11_2 = L7_2.uid
    L8_2(L9_2, L10_2, L11_2)
  end
  A0_2.defenders = 0
end

L2_1.clear_defenders = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  L3_2 = A0_2.id
  L2_2.id = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_defenders
  L5_2 = A1_2
  L6_2 = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2.defenders = L3_2
  return L2_2
end

L2_1.dump = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L10_2 = L3_1
    L11_2 = L7_2
    L10_2, L11_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2)
  end
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ";"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.defenders = L3_2
end

L2_1.copy_defender = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.def
  L2_2 = L1_2.points_low_max
  L3_2 = A0_2.root
  L3_2 = L3_2.clanwar
  L4_2 = L3_2
  L3_2 = L3_2.is_hight_for_opponents
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L2_2 = L1_2.points_hight_max
  end
  L3_2 = L1_2.is_titan
  if L3_2 then
    L3_2 = L0_1.clanwar_titans_squads_count
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = L0_1.clanwar_heroes_squads_count
  ::lbl_17::
  L4_2 = L1_2.defense
  L4_2 = L2_2 * L4_2
  L4_2 = L4_2 * L3_2
  return L4_2
end

L2_1.get_max_points = L4_1

function L4_1(A0_2, A1_2)
  A0_2.state = A1_2
end

L2_1.set_state = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  return L1_2
end

L2_1.get_state = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = type
  L2_2 = A0_2.killed
  L1_2 = L1_2(L2_2)
  if L1_2 == "number" then
    L1_2 = A0_2.killed
    if L1_2 == 0 then
      L1_2 = {}
      return L1_2
    end
  end
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = tostring
  L4_2 = A0_2.killed
  L3_2 = L3_2(L4_2)
  L4_2 = "([^;]+)"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = nil
    L7_2 = {}
    L8_2 = string
    L8_2 = L8_2.gmatch
    L9_2 = L5_2
    L10_2 = "([^:]+)"
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      if not L6_2 then
        L6_2 = L11_2
      else
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L7_2
        L14_2 = tonumber
        L15_2 = L11_2
        L14_2, L15_2 = L14_2(L15_2)
        L12_2(L13_2, L14_2, L15_2)
      end
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L1_2
    L10_2 = {}
    L10_2.uid = L6_2
    L10_2.teams = L7_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

L2_1.get_killed = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.get_killed
  L3_2 = L3_2(L4_2)
  L4_2 = true
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.uid
    if L10_2 == A1_2 then
      L4_2 = nil
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L9_2.teams
      L12_2 = A2_2
      L10_2(L11_2, L12_2)
    end
  end
  if L4_2 then
    L5_2 = table
    L5_2 = L5_2.insert
    L6_2 = L3_2
    L7_2 = {}
    L7_2.uid = A1_2
    L8_2 = {}
    L9_2 = A2_2
    L8_2[1] = L9_2
    L7_2.teams = L8_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L3_1
    L14_2 = L10_2
    L13_2, L14_2 = L13_2(L14_2)
    L11_2(L12_2, L13_2, L14_2)
  end
  L6_2 = table
  L6_2 = L6_2.concat
  L7_2 = L5_2
  L8_2 = ";"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.killed = L6_2
end

L2_1.add_killed = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A0_2.def
  L5_2 = L4_2.immortal
  if L5_2 then
    L5_2 = A2_2 + A3_2
    A0_2.locked_to = L5_2
    A0_2.locked_by = A1_2
    L5_2 = true
    return L5_2
  end
  L5_2 = A0_2.locked_to
  if L5_2 ~= 0 and A2_2 < L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = A2_2 + A3_2
  A0_2.locked_to = L6_2
  A0_2.locked_by = A1_2
  L6_2 = true
  return L6_2
end

L2_1.lock = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.locked_to
  if L2_2 == 0 then
    L3_2 = true
    return L3_2
  end
  L3_2 = tostring
  L4_2 = A0_2.locked_by
  L3_2 = L3_2(L4_2)
  if L3_2 == A1_2 then
    A0_2.locked_to = 0
    A0_2.locked_by = 0
  end
  L3_2 = true
  return L3_2
end

L2_1.unlock = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.def
  L3_2 = L2_2.immortal
  if L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A0_2.locked_to
  if L3_2 == 0 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A1_2 <= L3_2
  L5_2 = A0_2.locked_by
  L6_2 = L3_2
  return L4_2, L5_2, L6_2
end

L2_1.is_locked = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = L0_1.clanwar_zone_state
  L2_2 = L2_2.looted
  L1_2 = L1_2 == L2_2
  return L1_2
end

L2_1.is_looted = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.def
  L2_2 = L1_2.protected_by
  L2_2 = L2_2[1]
  if not L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = ipairs
  L3_2 = L1_2.protected_by
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.parent
    L8_2 = L7_2
    L7_2 = L7_2.get_zone
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.is_looted
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = true
      return L8_2
    end
  end
  L2_2 = false
  return L2_2
end

L2_1.is_unlock_defend = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_state
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 == A1_2
  return L2_2
end

L2_1.check_state = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = A0_2
  L2_2 = A0_2.get_defenders
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_killed
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = nil
    L10_2 = ipairs
    L11_2 = L3_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L8_2.uid
      L16_2 = L14_2.uid
      if L15_2 == L16_2 then
        L9_2 = true
        L15_2 = ipairs
        L16_2 = L8_2.teams
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L1_1.is_element_in_table
          L21_2 = L14_2.teams
          L22_2 = L19_2
          L20_2 = L20_2(L21_2, L22_2)
          if not L20_2 then
            L20_2 = true
            return L20_2
          end
        end
      end
    end
    if not L9_2 then
      L10_2 = true
      return L10_2
    end
  end
  L4_2 = false
  return L4_2
end

L2_1.have_alive_defenders = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0
  L4_2 = A0_2
  L3_2 = A0_2.get_state
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.clanwar_zone_state
  L4_2 = L4_2.defended
  if L3_2 == L4_2 then
    L4_2 = A0_2.root
    L4_2 = L4_2.clanwar
    L5_2 = L4_2
    L4_2 = L4_2.calc_scores
    L6_2 = A0_2.id
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2 = L4_2
    L4_2 = tonumber
    L5_2 = A0_2.points
    L4_2 = L4_2(L5_2)
    if L2_2 > L4_2 then
      L2_2 = L4_2
    end
    L5_2 = L4_2 - L2_2
    A0_2.points = L5_2
  else
    L4_2 = L0_1.clanwar_zone_state
    L4_2 = L4_2.boss
    if L3_2 == L4_2 then
    end
  end
  return L2_2
end

L2_1.on_battle_win = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.def
  L3_2 = tonumber
  L4_2 = A0_2.points
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.boss_max_lost_points
  if L3_2 > L4_2 then
    L3_2 = L2_2.boss_max_lost_points
  end
  L4_2 = 0
  L5_2 = 1
  L6_2 = A1_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_2.boss_points
    L9_2 = L9_2[L8_2]
    if not L9_2 then
      L9_2 = L2_2.boss_points
      L10_2 = L2_2.boss_points
      L10_2 = #L10_2
      L9_2 = L9_2[L10_2]
    end
    L4_2 = L4_2 + L9_2
  end
  L5_2 = L2_2.boss_max_points
  if L4_2 > L5_2 then
    L4_2 = L2_2.boss_max_points
  end
  L3_2 = L3_2 + L4_2
  return L3_2
end

L2_1.calc_boss_scores = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.calc_boss_scores
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.def
  L4_2 = L3_2.immortal
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.set_state
    L6_2 = L0_1.clanwar_zone_state
    L6_2 = L6_2.looted
    L4_2(L5_2, L6_2)
    A0_2.points = 0
  end
  return L2_2
end

L2_1.on_boss_win = L4_1
return L2_1
