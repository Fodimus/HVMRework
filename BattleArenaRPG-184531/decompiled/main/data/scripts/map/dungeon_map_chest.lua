local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L1_2 = L1_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_chest_clicked
  L1_2(L2_2)
end

L2_1.on_click = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.update_notification = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.add_label = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L2_1.load_visual = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = "Idle"
  L1_2[1] = L2_2
  return L1_2
end

L2_1.get_start_animations = L3_1
return L2_1
