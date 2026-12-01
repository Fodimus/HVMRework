local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L2_1 = require
L3_1 = "map.game_building"
L2_1, L3_1 = L2_1(L3_1)
L1_1 = L1_1(L2_1, L3_1)
L1_1.is_slot_building = true

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L1_1.load_visual = L2_1

function L2_1(A0_2)
  local L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._container = L1_2
end

L1_1.create_root_container = L2_1

function L2_1(A0_2)
  local L1_2
end

L1_1.update_position = L2_1

function L2_1(A0_2)
  local L1_2
end

L1_1.update_crop_rect = L2_1

function L2_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.baseclass
  L1_2 = L1_2.check_touch
  L2_2 = A0_2
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L1_1.check_touch = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = assert
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.find_building
  L4_2 = A0_2._def
  L4_2 = L4_2.parent
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L1_1.get_parent = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_parent
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.attach_slot
  L4_2 = A0_2._def
  L4_2 = L4_2.slot
  L5_2 = A0_2
  L2_2(L3_2, L4_2, L5_2)
end

L1_1.attach_to_slot = L2_1

function L2_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L1_1.fix_selection_scale = L2_1
return L1_1
