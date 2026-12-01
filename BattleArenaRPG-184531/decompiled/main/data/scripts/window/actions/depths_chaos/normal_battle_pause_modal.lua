local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.battle_pause_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "depths_chaos_battle_pause"

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.pause_fill_heroes
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.units_layouts
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.findWidget
    L8_2 = "arrow"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.heroes
    L7_2 = L7_2[L4_2]
    if L6_2 and L7_2 then
      L8_2 = images
      L8_2 = L8_2.icons
      L8_2 = L8_2.depths_chaos_season_hero
      L6_2.image = L8_2
      L8_2 = L7_2.is_season
      L6_2.visible = L8_2
    end
  end
end

L2_1.pause_fill_heroes = L3_1
return L2_1
