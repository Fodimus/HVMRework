local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = {}

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2[A1_2]
  return L2_2
end

L1_1.get = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = L0_1.eq_arena_map
  L2_2 = L2_2.by_id_sorted
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get
    L8_2 = L5_2.id
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.has_reward
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_available
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.is_taken
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          return L5_2
      end
      else
        L8_2 = L6_2
        L7_2 = L6_2.is_available
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L7_2 = false
          return L7_2
        end
      end
    end
  end
  L1_2 = false
  return L1_2
end

L1_1.has_available = L2_1
return L1_1
