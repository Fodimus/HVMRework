local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.map_base"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L3_1.name = "titans_home_map"
L3_1.images_prefix = "images/scenes/titans/map/"
L3_1.background_name = "background"
L3_1.clouds_intensivity = 1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._anim_bg_container = L1_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._anim_bg_container
  L1_2(L2_2, L3_2)
  A0_2.time = 1
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.baseclass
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

L3_1.present = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L1_1.titans_home_map
  L3_2 = L3_2.by_id_sorted
  L1_2(L2_2, L3_2)
end

L3_1.do_load_buildings = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.update_active_actions = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_visual
    L6_2(L7_2)
  end
end

L3_1.update_map = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.update_notification = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.set_disabled = L4_1

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L3_1.block_building_click = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_map
  L2_2(L3_2)
end

L3_1.process_events = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + 1
    A0_2.time = L2_2
    L2_2 = ipairs
    L3_2 = A0_2._buildings_list
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L6_2._need_update
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.check_update_state
        L7_2(L8_2)
      end
    end
  end
end

L3_1.update = L4_1
return L3_1
