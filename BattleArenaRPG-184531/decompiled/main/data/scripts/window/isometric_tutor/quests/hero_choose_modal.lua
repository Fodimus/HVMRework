local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.campaign.hero_choose_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "tutor_quest_hero_choose"

function L3_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.hire_disabled = true
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L2_1.on_show = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.get_saved_squad
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_2[1]
    if L2_2 then
      return L1_2
  end
  else
    L2_2 = A0_2.data
    if L2_2 then
      L2_2 = A0_2.data
      L2_2 = L2_2.squad
      if L2_2 then
        L2_2 = {}
        L1_2 = L2_2
        L2_2 = ipairs
        L3_2 = A0_2.data
        L3_2 = L3_2.squad
        L2_2, L3_2, L4_2 = L2_2(L3_2)
        for L5_2, L6_2 in L2_2, L3_2, L4_2 do
          L7_2 = L6_2.id
          L1_2[L5_2] = L7_2
        end
        return L1_2
      end
    end
  end
  L2_2 = {}
  return L2_2
end

L2_1.get_saved_squad = L3_1
return L2_1
