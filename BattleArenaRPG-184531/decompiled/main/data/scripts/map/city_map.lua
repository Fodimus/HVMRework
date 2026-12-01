local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.map_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L4_1.name = "city_map"
L4_1.images_prefix = "images/scenes/main/map/"
L4_1.background_name = "bg5"

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.start_x = 0
  A0_2.start_y = 0
  A0_2.time = 0
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  A0_2._locked_to = nil
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L1_1.building_types
  L3_2 = L3_2.by_id
  L1_2(L2_2, L3_2)
end

L4_1.present = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L1_1.building_types
  L1_2 = L1_2.by_name
  L1_2 = L1_2.citadel
  L2_2 = L1_2.position
  L2_2 = L2_2.x
  L3_2 = L1_2.origin
  L3_2 = L3_2.x
  L2_2 = L2_2 + L3_2
  L3_2 = {}
  L4_2 = A0_2.bounds
  L4_2 = L2_2 - L4_2
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L3_2.x = L4_2
  L3_2.y = 0
  return L3_2
end

L4_1.get_default_scroll_pos = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.init_scroll
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._container
  L1_2.Fade = 0.7
end

L4_1.init_scroll = L5_1
L5_1 = 0.5

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  L3_2 = L5_1
  if L2_2 > L3_2 then
    L3_2 = L2_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = ipairs
    L5_2 = A0_2._buildings_list
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L8_2
      L9_2 = L8_2.check_update_state
      L9_2(L10_2)
    end
    L4_2 = L5_1
    L2_2 = L2_2 - L4_2
  end
  A0_2.time = L2_2
end

L4_1.update = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2._buildings_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update_visual
    L7_2(L8_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_active_actions
  L2_2(L3_2)
end

L4_1.process_events = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._lock_for_building_click
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  if A1_2 then
    L2_2 = A0_2._locked_to
    if L2_2 then
      L2_2 = A0_2._locked_to
      if A1_2 ~= L2_2 then
        L2_2 = true
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L4_1.block_building_click = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.move_to_building
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._locked_to = L2_2
  else
    A0_2._locked_to = nil
  end
  L2_2 = A0_2._locked_to
  return L2_2
end

L4_1.scroll_and_lock = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._locked_to
  return L1_2
end

L4_1.is_scroll_locked = L6_1
return L4_1
