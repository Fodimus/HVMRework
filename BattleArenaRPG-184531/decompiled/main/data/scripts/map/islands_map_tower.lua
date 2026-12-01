local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "map.slot_building"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L1_2 = L1_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.on_tower_clicked
  L1_2(L2_2)
end

L2_1.on_click = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

L2_1.get_order = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.get_parent
  L1_2 = L1_2(L2_2)
  L2_2 = Sandbox
  L2_2 = L2_2.SpineSlotViewCopy
  if L2_2 then
    L2_2 = L1_2._fade_mask
    L3_2 = L2_2
    L2_2 = L2_2.AddObject
    L4_2 = Sandbox
    L4_2 = L4_2.SpineSlotViewCopy
    L5_2 = L1_2._skeleton
    L5_2 = L5_2.object
    L6_2 = L5_2
    L5_2 = L5_2.GetSlot
    L7_2 = A0_2._def
    L7_2 = L7_2.slot
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  else
    L2_2 = assert
    L3_2 = A0_2._skeleton
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.create_new_object
    L2_2 = L2_2(L3_2)
    A0_2._fade_mask = L2_2
    L2_2 = L1_2._fade_mask
    L3_2 = L2_2
    L2_2 = L2_2.SetAttachement
    L4_2 = A0_2._def
    L4_2 = L4_2.slot
    L5_2 = A0_2._fade_mask
    L2_2(L3_2, L4_2, L5_2)
  end
end

L2_1.create_fade_container = L3_1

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
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.attach_to_slot
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_fade_container
  L1_2(L2_2)
end

L2_1.attach_to_slot = L3_1

function L3_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  L1_2 = L1_2.is_revenge
  if not L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.get_islands_model
    L1_2 = L1_2(L2_2)
    L3_2 = L1_2
    L2_2 = L1_2.get_level
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.set_sublabels
    L5_2 = {}
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["building.island_tower.suffix_format"]
    L7_2.level = L2_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L3_2(L4_2, L5_2)
  end
end

L2_1.update_visual = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.update_notification = L3_1
return L2_1
