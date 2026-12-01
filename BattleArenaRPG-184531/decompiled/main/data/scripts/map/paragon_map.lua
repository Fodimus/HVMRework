local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.map_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "paragon_map"
L4_1.images_prefix = "images/scenes/paragon/map/"
L4_1.background_name = "background"
L4_1.clouds_intensivity = 1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.paragon
  return L1_2
end

L4_1.get_model = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.max_width
  L2_2 = A0_2.bounds
  L2_2 = L2_2 * 2
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2.scale
  L1_2 = L1_2 * L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_pos
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L1_2 - L5_2
  L5_2 = L5_2 / 2
  L4_2.x = L5_2
  L4_2.y = 0
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_load_buildings
  L2_2(L3_2)
end

L4_1.present = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L2_1.paragon_map
  L3_2 = L3_2.by_id_sorted
  L1_2(L2_2, L3_2)
  L1_2 = ipairs
  L2_2 = A0_2._buildings
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._def
    L6_2 = L6_2.opponent_id
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.attach_opponent
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.update_visual
      L6_2(L7_2)
    end
  end
end

L4_1.do_load_buildings = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.update_active_actions = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.discard = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._def
    L6_2 = L6_2.opponent_id
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.update_opponent
      L6_2(L7_2)
    end
    L7_2 = L5_2
    L6_2 = L5_2.update_visual
    L6_2(L7_2)
  end
end

L4_1.update_map = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.process_events = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.update_notification = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.set_disabled = L5_1
return L4_1
