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
L4_1.name = "islands_map"
L4_1.images_prefix = "images/scenes/islands/map/"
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
  L1_2 = L1_2.islands
  return L1_2
end

L4_1.get_islands_model = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L2_1.islands_enviroment_map
  L3_2 = L3_2.by_id
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L2_1.islands_map
  L3_2 = L3_2.by_id
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.sort_buildings
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.attach_slots
  L1_2(L2_2)
end

L4_1.do_load_buildings = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = require
  L2_2 = "map.fog_of_war"
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = A0_2.clouds_intensivity
  L2_2.clouds_intensivity = L3_2
  L2_2.fade_scale = 4
  L1_2 = L1_2(L2_2)
  A0_2._fow = L1_2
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
  L2_2 = ipairs
  L3_2 = A0_2._buildings_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._fade_cont
    if L7_2 then
      L8_2 = A0_2._fow
      L8_2 = L8_2._mask_scene
      L9_2 = L8_2
      L8_2 = L8_2.AddObject
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.resize
  L4_2 = {}
  L5_2 = A0_2._background
  L5_2 = L5_2.Width
  L6_2 = A0_2._background
  L6_2 = L6_2.Height
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._fow
  L4_2 = L4_2._screen
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._top_container = L2_2
  L2_2 = ipairs
  L3_2 = A0_2._buildings_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.place_on_top
    if L7_2 then
      L7_2 = A0_2._top_container
      L8_2 = L7_2
      L7_2 = L7_2.AddObject
      L9_2 = L6_2._container
      L7_2(L8_2, L9_2)
    end
    L7_2 = L6_2._top_container
    if L7_2 then
      L7_2 = A0_2._top_container
      L8_2 = L7_2
      L7_2 = L7_2.AddObject
      L9_2 = L6_2._top_container
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._highligt_container = L2_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._highligt_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._fow
  L3_2 = A0_2._highligt_container
  L2_2._highligt_container = L3_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._top_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._top_container
  L2_2.Order = 100500
  L3_2 = A0_2
  L2_2 = A0_2.show_first_mine
  L2_2(L3_2)
end

L4_1.present = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = pairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.create_building
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2._buildings
    L8_2[L5_2] = L7_2
    L9_2 = L7_2
    L8_2 = L7_2.load_visual
    L8_2(L9_2)
    L8_2 = L7_2.is_slot_building
    if not L8_2 then
      L8_2 = A0_2._buildings_container
      L9_2 = L8_2
      L8_2 = L8_2.AddObject
      L10_2 = L7_2._container
      L8_2(L9_2, L10_2)
    end
    L9_2 = L7_2
    L8_2 = L7_2.update_crop_rect
    L8_2(L9_2)
  end
end

L4_1.load_buildings = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.update_active_actions = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.is_slot_building
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.attach_to_slot
      L6_2(L7_2)
    end
  end
end

L4_1.attach_slots = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.get_view_offset
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = pairs
  L3_2 = A0_2._buildings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.is_slot_building
    if L7_2 then
      L7_2 = A0_2._handler
      if L6_2 ~= L7_2 then
        L7_2 = A0_2._hover
        if L6_2 ~= L7_2 then
          L8_2 = L6_2
          L7_2 = L6_2.update
          L9_2 = A1_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
end

L4_1.update = L5_1

function L5_1(A0_2, A1_2)
  local L2_2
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

L4_1.block_building_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._fow
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
end

L4_1.discard = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_visual
    L6_2(L7_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.show_first_mine
  L1_2(L2_2)
end

L4_1.update_map = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_map
  L2_2(L3_2)
end

L4_1.process_events = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_notification
    L6_2(L7_2)
  end
end

L4_1.update_notification = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_islands_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_placed_mines
  L2_2 = L2_2(L3_2)
  if L2_2 == 0 then
    L3_2 = L1_2
    L2_2 = L1_2.get_level
    L2_2 = L2_2(L3_2)
    if L2_2 == 1 then
      L3_2 = A0_2
      L2_2 = A0_2.find_building
      L4_2 = 1
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L4_2 = L2_2
        L3_2 = L2_2.set_selected
        L5_2 = true
        L3_2(L4_2, L5_2)
      end
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.find_building
    L4_2 = 1
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.set_selected
      L5_2 = false
      L3_2(L4_2, L5_2)
    end
  end
end

L4_1.show_first_mine = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.force_lock = true
  L4_2 = L2_2
  L3_2 = L2_2.update_visual_state
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.animate_open
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.Start
  L4_2(L5_2)
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = L2_2._fade_cont
  L4_2.Color = "#ffffff"
  L4_2 = A0_2._fow
  L5_2 = L4_2
  L4_2 = L4_2.highligt_zone
  L6_2 = L2_2._fade_cont
  L7_2 = 0.85
  L4_2(L5_2, L6_2, L7_2)
  L2_2.force_lock = false
  L5_2 = L2_2
  L4_2 = L2_2.update_visual
  L4_2(L5_2)
  L4_2 = L2_2._fade_cont
  L4_2.Color = "#000000"
end

L4_1.animate_island_unlock = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_drop_pos
  return L3_2(L4_2)
end

L4_1.get_mine_drop_pos = L5_1
return L4_1
