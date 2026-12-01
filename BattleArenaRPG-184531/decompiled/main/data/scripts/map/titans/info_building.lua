local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.shared_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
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
end

L3_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_red_dot
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L3_1.update_visual = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_titan_for_open
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = pairs
  L3_2 = L1_2.model
  L3_2 = L3_2.titans
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_2.available
    L8_2 = L7_2
    L7_2 = L7_2.is_smth_new_for_titan
    L9_2 = L6_2.id
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = L1_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_any_applicable_for_titans
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L3_1.check_red_dot = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.x = 70
  L1_2.y = 140
  L1_2.width = 240
  L1_2.height = 170
  return L1_2
end

L3_1.get_delay_rect = L4_1
return L3_1
