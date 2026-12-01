local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "model.pet"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L0_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.dump
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.hp_percent
  L1_2.hp_percent = L2_2
  L2_2 = A0_2.mp_percent
  L1_2.mp_percent = L2_2
  L2_2 = A0_2.is_dead
  if L2_2 then
    L2_2 = A0_2.is_dead
    L2_2 = L2_2 == 1
  end
  L1_2.is_dead = L2_2
  return L1_2
end

L3_1.dump = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.parent
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.unit_type
    L7_2 = L2_1.unit_type
    L7_2 = L7_2.hero
    if L6_2 == L7_2 then
      L6_2 = L5_2.level
      if 0 < L6_2 then
        L6_2 = L5_2.pet_id
        L7_2 = A0_2.def
        L7_2 = L7_2.id
        if L6_2 == L7_2 then
          L6_2 = tonumber
          L7_2 = L5_2.id
          return L6_2(L7_2)
        end
      end
    end
  end
end

L3_1.get_owner = L4_1
return L3_1
