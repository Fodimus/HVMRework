local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "window.fight_stat.fight_stat_modal"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.fight_stat.new_fight_stat_modal"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = true
  L2_2 = pairs
  L3_2 = A0_2.heroes
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.heal_done
    if not L7_2 then
      L1_2 = false
      break
    end
  end
  if L1_2 then
    L2_2 = L1_1
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = L0_1
  ::lbl_22::
  L3_2 = L2_2
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L2_1.show_stat_wnd = L3_1
return L2_1
