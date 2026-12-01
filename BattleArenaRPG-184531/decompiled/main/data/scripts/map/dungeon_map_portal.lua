local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.shared_building"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L1_2 = L1_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_portal_clicked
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
  L1_2 = A0_2._def
  L1_2 = L1_2.scale
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = {}
  L2_2.x = 0
  L2_2.y = 0
  return L1_2, L2_2
end

L2_1.get_delayed_container_params = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.x = -120
  L1_2.y = -370
  L1_2.width = 300
  L1_2.height = 400
  return L1_2
end

L2_1.get_delay_rect = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._def
  L1_2 = L1_2.mirror
  if L1_2 then
    L1_2 = A0_2._container
    L2_2 = L1_2
    L1_2 = L1_2.GetTransformModificator
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._container
    L3_2 = L2_2
    L2_2 = L2_2.GetTransformModificator
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.ScaleX
    L2_2 = -L2_2
    L1_2.ScaleX = L2_2
  end
end

L2_1.load_visual = L3_1
return L2_1
