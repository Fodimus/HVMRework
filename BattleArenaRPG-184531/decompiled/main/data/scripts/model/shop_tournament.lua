local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.shop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.category = "tournament"

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = false
  L3_2 = L2_1.tournament_seasons
  L3_2 = L3_2.by_id_sorted
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.from
    if A1_2 > L9_2 then
      L9_2 = L8_2.to
      if A1_2 < L9_2 then
        L9_2 = true
        return L9_2
      end
    end
  end
  return L2_2
end

L3_1.is_summoned = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.get_tournament_season
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_1.tournament_seasons
    L3_2 = L3_2.by_id
    L3_2 = L3_2[L2_2]
    L3_2 = L3_2.to
    L3_2 = L3_2 - A1_2
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = 0
  ::lbl_15::
  return L3_2
end

L3_1.lost_time = L4_1
return L3_1
