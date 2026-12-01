local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2)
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

L1_1.check_ready = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.check_ready
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = L2_2
    L5_2 = L3_2
    return L4_2, L5_2
  end
  L4_2 = pairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.get_defenders
    L11_2 = A1_2
    L12_2 = true
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = ipairs
    L12_2 = L9_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L2_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
      L16_2 = L15_2.uid
      L3_2[L16_2] = true
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L1_1.get_defenders = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L1_1.get_zone = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.clear
  L1_2(L2_2)
end

L1_1.on_division_set = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L11_2 = L7_2
    L10_2 = L7_2.dump
    L12_2 = A1_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.id
    L3_3 = A1_3.id
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L1_1.dump = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.get_defenders
    L10_2 = A2_2
    L11_2 = true
    L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L9_2[A1_2]
    if L10_2 then
      L11_2 = L7_2
      L10_2 = L7_2.delete_defender
      L12_2 = A1_2
      L13_2 = A2_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

L1_1.delete_user_from_defense = L2_1
return L1_1
