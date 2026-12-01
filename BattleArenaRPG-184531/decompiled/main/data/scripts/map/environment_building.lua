local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.building_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._def
  if L1_2 then
    L1_2 = A0_2._def
    L1_2 = L1_2.place_on_top
  end
  A0_2.place_on_top = L1_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.add_label = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._skeleton
  if L2_2 then
    if L1_2 then
      L2_2 = A0_2._skeleton
      L3_2 = L2_2
      L2_2 = L2_2.has_animation
      L4_2 = "Idle"
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = A0_2._skeleton
        L2_2 = L2_2.controller
        L3_2 = L2_2
        L2_2 = L2_2.AddAnimation
        L4_2 = "Idle"
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      end
    else
      L2_2 = A0_2._skeleton
      L3_2 = L2_2
      L2_2 = L2_2.has_animation
      L4_2 = "Disabled"
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2 = A0_2._skeleton
        L2_2 = L2_2.controller
        L3_2 = L2_2
        L2_2 = L2_2.AddAnimation
        L4_2 = "Disabled"
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
      end
    end
  end
end

L3_1.update_visual = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L3_1.check_touch = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.update_notification = L4_1
return L3_1
