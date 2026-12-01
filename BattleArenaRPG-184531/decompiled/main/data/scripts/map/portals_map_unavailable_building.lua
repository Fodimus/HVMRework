local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.portals_map_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L3_1
L9_1 = L9_1(L10_1)

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.is_available = false
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  A0_2._labels_container = L3_2
  L3_2 = A0_2._labels_container
  L3_2.Order = 1000
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._labels_container
  L3_2(L4_2, L5_2)
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  return L1_2()
end

L9_1.create_mask = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.add_label
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.add_label = L10_1

function L10_1(A0_2)
  local L1_2
  A0_2.is_available = false
  A0_2._is_unlocked = false
  L1_2 = {}
  L1_2.type = "unavailable"
  L1_2.val = nil
  A0_2.cause = L1_2
end

L9_1.update_availability = L10_1

function L10_1(A0_2)
  local L1_2
end

L9_1.on_down = L10_1
return L9_1
