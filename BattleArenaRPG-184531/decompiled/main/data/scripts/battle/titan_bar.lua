local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.hp_bar"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L2_1.titan_rank_to_color
  L4_2 = A1_2.rank
  L3_2 = L3_2(L4_2)
  L4_2 = ""
  L5_2 = TRSTR
  L5_2 = L5_2["battle.unit_lvl_rank_format"]
  L6_2 = ""
  if A2_2 then
    L7_2 = ipairs
    L8_2 = A2_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L6_2
      L13_2 = L11_2
      L14_2 = TRSTR
      L14_2 = L14_2.relic_dot
      L6_2 = L12_2 .. L13_2 .. L14_2
    end
    L7_2 = L6_2
    L8_2 = " "
    L9_2 = "#ffffff"
    L10_2 = L5_2
    L6_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  else
    L6_2 = L5_2
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = L6_2
  L10_2 = A1_2.level
  L8_2.level = L10_2
  L8_2.plus_rank = L4_2
  L8_2.color_rank = L3_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  return L7_2
end

L3_1.set_lable_text = L4_1
return L3_1
