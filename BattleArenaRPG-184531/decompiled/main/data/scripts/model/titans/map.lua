local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.random"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.common"
L2_1 = L2_1(L3_1)
L3_1 = {}

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L3_1.get = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A0_2
  L3_2 = A0_2.clear
  L3_2(L4_2)
  L3_2 = A0_2.state
  L3_2.seed = A1_2
end

L3_1.on_event_start = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1
  L2_2 = A0_2.state
  L2_2 = L2_2.seed
  return L1_2(L2_2)
end

L3_1.get_rand = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L0_1.titans_map
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.can_be_attacket
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2.id
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = #L2_2
  if 0 < L3_2 then
    if L3_2 <= 2 then
      L4_2 = L2_2[1]
      return L4_2
    else
      L4_2 = L2_2[L3_2]
      return L4_2
    end
  else
    L4_2 = 1
    return L4_2
  end
end

L3_1.find_ready_point = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A2_2
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.is_available
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    return L3_2
  end
  L5_2 = nil
  while 1 < L3_2 do
    if L5_2 == L3_2 then
      return L3_2
    end
    L5_2 = L3_2
    L4_2[L3_2] = true
    L6_2 = L0_1.titans_map
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L3_2]
    L7_2 = L2_1.copy_list
    L8_2 = L6_2.protected_by
    L7_2 = L7_2(L8_2)
    L8_2 = table
    L8_2 = L8_2.sort
    L9_2 = L7_2
    
    function L10_2(A0_3, A1_3)
      local L2_3
      L2_3 = A1_3 < A0_3
      return L2_3
    end
    
    L8_2(L9_2, L10_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L14_2 = A0_2
      L13_2 = A0_2.get
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L15_2 = L13_2
      L14_2 = L13_2.is_available
      L16_2 = A1_2
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        return L12_2
      else
        L14_2 = L4_2[L12_2]
        if not L14_2 then
          L3_2 = L12_2
        end
      end
    end
  end
  L6_2 = 1
  return L6_2
end

L3_1.find_prev_point = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L0_1.titans_map
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.is_completed
    L11_2 = A1_2
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = L7_2.id
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L3_1.get_all_ready_point = L4_1
return L3_1
