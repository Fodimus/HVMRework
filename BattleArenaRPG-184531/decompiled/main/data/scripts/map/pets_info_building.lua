local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.game_building"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L4_1.check_updated
    L2_2 = L2_2()
    L4_2 = A0_2
    L3_2 = A0_2.set_notification
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide_sublabels
    L2_2(L3_2)
  end
end

L4_1.update_visual = L5_1

function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = L1_1.instance
  L1_2 = pairs
  L2_2 = L3_1._pets_with_stone
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2[1]
    L7_2 = L0_2.available
    L8_2 = L7_2
    L7_2 = L7_2.is_smth_new_for_pet
    L9_2 = L6_2.id
    L10_2 = true
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L8_2 = true
      return L8_2
    end
    L8_2 = L0_2.model
    L8_2 = L8_2.pets
    L9_2 = L6_2.id
    L8_2 = L8_2[L9_2]
    L10_2 = L8_2
    L9_2 = L8_2.is_unlocked
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = L0_2.available
      L10_2 = L9_2
      L9_2 = L9_2.has_skill_upgrade_for_pet
      L11_2 = L0_2.model
      L11_2 = L11_2.pets
      L12_2 = L6_2.id
      L11_2 = L11_2[L12_2]
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L10_2 = true
        return L10_2
      end
    end
  end
  L1_2 = false
  return L1_2
end

L4_1.check_updated = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  L1_2 = L1_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_pets_building_clicked
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end

L4_1.on_click = L5_1
return L4_1
