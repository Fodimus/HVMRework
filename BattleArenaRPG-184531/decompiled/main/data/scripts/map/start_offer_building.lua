local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.special_action_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ""
  L3_2 = A0_2._next_update
  if L3_2 then
    L3_2 = L2_1.instance
    L5_2 = L3_2
    L4_2 = L3_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2._next_update
    L5_2 = L5_2 - L4_2
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = L5_1.timediff_tostring
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L2_2 = L6_2
  end
  return L2_2
end

L6_1.get_name = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L6_1.fix_selection_scale = L7_1

function L7_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L6_1.check_updated = L7_1
return L6_1
