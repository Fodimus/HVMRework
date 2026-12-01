local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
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
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "map.scroll_map"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "map.objects_map"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "map.scroll_bar_h"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "map.titans.roads"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "map.titans.decor"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L5_1
L10_1 = L10_1(L11_1)
L10_1.name = "titans_pve_map"
L10_1.images_prefix = "images/scenes/titans_pve/map/"
L10_1.background_name = "titans_home_map_bg"
L10_1.clouds_intensivity = 1
L11_1 = 1
L12_1 = 3000
L13_1 = 0.75
L14_1 = {}
L14_1.x = 0
L14_1.y = 200
L15_1 = pairs
L16_1 = L6_1
L15_1, L16_1, L17_1 = L15_1(L16_1)
for L18_1, L19_1 in L15_1, L16_1, L17_1 do
  L10_1[L18_1] = L19_1
end
L15_1 = L3_1.move_to_building
L10_1.move_to_building = L15_1
L15_1 = L3_1.scroll_to_building
L10_1.scroll_to_building = L15_1
L15_1 = L3_1.move_to_building_with_fade
L10_1.move_to_building_with_fade = L15_1
L15_1 = L3_1.building_rect_to_screen_rect
L10_1.building_rect_to_screen_rect = L15_1
L15_1 = L3_1.get_building_rect
L10_1.get_building_rect = L15_1
L15_1 = L3_1.on_mouse_lost_focus
L10_1.on_mouse_lost_focus = L15_1
L15_1 = L3_1.on_screen_resize
L10_1.on_screen_resize = L15_1
L15_1 = L3_1.create_mask_sprite
L10_1.create_mask_sprite = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.season_id = A1_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L6_1._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = {}
  A0_2._active_actions = L2_2
  L2_2 = application
  L2_2 = L2_2.desktop_ui
  if L2_2 then
    L2_2 = L7_1
    L3_2 = A0_2._container
    L2_2 = L2_2(L3_2)
    A0_2._scroll_bar_h = L2_2
  end
  L2_2 = L8_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2._roads = L2_2
  L2_2 = L9_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2._decor = L2_2
end

L10_1._init = L15_1

function L15_1()
  local L0_2, L1_2
  L0_2 = "gamedata/art/backgrounds/titans_pve_map"
  return L0_2
end

L10_1.get_background_name = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L10_1.get_background_name
  L1_2 = L1_2()
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L2_2.file = L3_2
  L2_2.Width = 2901
  L2_2.Height = 1981
  A0_2._background_img = L2_2
end

L10_1.init_background = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.load_background
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_default_background
  L2_2(L3_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._background
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._roads
  L3_2 = L2_2
  L2_2 = L2_2.put_to_scene
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._decor
  L3_2 = L2_2
  L2_2 = L2_2.put_to_scene
  L4_2 = A0_2._container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.move_elements_container
  L4_2 = A0_2._roads
  L4_2 = L4_2._container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.move_elements_container
  L4_2 = A0_2._decor
  L4_2 = L4_2._container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scroll_bar
  if L2_2 then
    L2_2 = A0_2._scroll_bar
    L3_2 = L2_2
    L2_2 = L2_2.put_to_scene
    L4_2 = A0_2.root_container
    L2_2(L3_2, L4_2)
    L2_2 = A0_2._scroll_bar_h
    L3_2 = L2_2
    L2_2 = L2_2.put_to_scene
    L4_2 = A0_2.root_container
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.init_scroll
  L4_2 = A0_2._background_img
  L4_2 = L4_2.Width
  L5_2 = A0_2._background_img
  L5_2 = L5_2.Height
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._roads
  L3_2 = L2_2
  L2_2 = L2_2.load
  L2_2(L3_2)
  L2_2 = A0_2._decor
  L3_2 = L2_2
  L2_2 = L2_2.load
  L2_2(L3_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._buildings_container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_load_buildings
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_map
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_last_point
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L10_1.present = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 / 2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 / 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._background = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = battle
  L4_2 = L4_2.Background
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.Background
  end
  L4_2 = L4_2()
  L3_2.Fullscreen = false
  L3_2.Filtered = true
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Load
  L5_2 = A0_2._background_img
  L5_2 = L5_2.file
  L6_2 = application
  L6_2 = L6_2.resources
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2
  L3_2 = L1_2.AddObject
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._background
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_background_scale
  L3_2(L4_2)
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2._background
  L3_2(L4_2, L5_2)
end

L10_1.load_background = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1
  L1_2 = 0.5 * L1_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L3_2 = A0_2._background_img
  L3_2 = L3_2.Height
  L3_2 = L1_2 * L3_2
  L2_2 = L2_2 / L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2._background_img
  L4_2 = L4_2.Width
  L4_2 = L1_2 * L4_2
  L3_2 = L3_2 / L4_2
  if 1 < L2_2 or 1 < L3_2 then
    L4_2 = math
    L4_2 = L4_2.max
    L5_2 = L2_2
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2 * 0.5
    L5_2 = L13_1
    L1_2 = L4_2 * L5_2
  end
  A0_2.bg_scale = L1_2
end

L10_1.setup_background_scale = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.move_elements_container
  L3_2 = A0_2._buildings_container
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = L2_1.titans_pve_map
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
      L8_2 = A0_2.season_id
      L6_2(L7_2, L8_2)
      L7_2 = L5_2
      L6_2 = L5_2.update_visual
      L6_2(L7_2)
    end
  end
end

L10_1.do_load_buildings = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._container
  if L1_2 then
    L1_2 = A0_2._container
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L10_1.discard = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._handler
  if L2_2 then
    L2_2 = A0_2._handler
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2._hover
    if L2_2 then
      L2_2 = A0_2._hover
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L2_2 = L5_1.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scroll_bar_h
  if L2_2 then
    L2_2 = Sandbox
    L2_2 = L2_2.ContainerScroll
    L2_2 = L2_2[2]
    L2_2 = L2_2.Active
    if L2_2 then
      L2_2 = A0_2._container
      L2_2 = L2_2.Active
      if L2_2 then
        L2_2 = A0_2._scroll_bar_h
        L3_2 = L2_2
        L2_2 = L2_2.update
        L2_2(L3_2)
      end
    end
  end
end

L10_1.update = L15_1

function L15_1(A0_2)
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
  L1_2 = A0_2._roads
  L2_2 = L1_2
  L1_2 = L1_2.on_map_update
  L1_2(L2_2)
end

L10_1.update_map = L15_1

function L15_1(A0_2)
  local L1_2
end

L10_1.update_notification = L15_1

function L15_1(A0_2)
  local L1_2
end

L10_1.set_disabled = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L10_1.block_building_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.delegate
  L2_2 = L2_2.complexity
  L3_2 = L1_1.instance
  L3_2 = L3_2.titans_pve
  L5_2 = L3_2
  L4_2 = L3_2.get_pve_map
  L4_2 = L4_2(L5_2)
  if A1_2 then
    L5_2 = A1_2.opponent_id
    if L5_2 then
      goto lbl_15
    end
  end
  L6_2 = L4_2
  L5_2 = L4_2.find_ready_point
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  ::lbl_15::
  L6_2 = nil
  if not L5_2 then
    L8_2 = A0_2
    L7_2 = A0_2.find_building_by_opponent_id
    L9_2 = 1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  else
    L8_2 = A0_2
    L7_2 = A0_2.find_building_by_opponent_id
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  end
  if L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.move_to_next_building
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L10_1.show_last_point = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_center
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.x
  L5_2 = A0_2.bounds
  L4_2 = L4_2 - L5_2
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L3_2.x = L4_2
  L4_2 = L3_2.y
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 - L5_2
  L3_2.y = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_pos
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L10_1.move_to_next_building = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2._buildings
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._def
    if L7_2 then
      L7_2 = L6_2._def
      L7_2 = L7_2.opponent_id
      if L7_2 then
        L7_2 = L6_2._def
        L7_2 = L7_2.opponent_id
        if L7_2 == A1_2 then
          L7_2 = L6_2._def
          L7_2 = L7_2.id
          return L7_2
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L10_1.find_building_by_opponent_id = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.bounds = 0
  A0_2.max_height = A2_2
  A0_2.max_width = A1_2
  L3_2 = A0_2.bg_scale
  A0_2.scale = L3_2
  L3_2 = A0_2._container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.scale
  L3_2.Scale = L4_2
  L3_2 = A0_2._container
  L4_2 = {}
  L5_2 = A0_2.bounds
  L5_2 = L5_2 * 2
  L5_2 = A1_2 - L5_2
  L6_2 = A0_2.scale
  L5_2 = L5_2 * L6_2
  L6_2 = A0_2.scale
  L6_2 = A2_2 * L6_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.ContentSize = L4_2
  L3_2 = A0_2._container
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.ViewSize = L4_2
  L3_2 = A0_2._container
  L3_2.VEnabled = true
  L3_2 = A0_2._container
  L4_2 = {}
  L5_2 = A0_2.bounds
  L5_2 = -L5_2
  L6_2 = A0_2.scale
  L5_2 = L5_2 * L6_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Translate = L4_2
  L3_2 = A0_2._container
  L4_2 = {}
  L5_2 = A0_2.bounds
  L6_2 = A0_2.scale
  L5_2 = L5_2 * L6_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.Bounds = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.set_pos
  L6_2 = A0_2
  L5_2 = A0_2.get_default_scroll_pos
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  A0_2.speed = nil
  L3_2 = A0_2._scroll_bar
  if L3_2 then
    L3_2 = A0_2._scroll_bar
    L4_2 = L3_2
    L3_2 = L3_2.init
    L3_2(L4_2)
    L3_2 = A0_2._scroll_bar_h
    L4_2 = L3_2
    L3_2 = L3_2.init
    L3_2(L4_2)
  end
end

L10_1.init_scroll = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_background_scale
  L1_2(L2_2)
  L1_2 = A0_2.bg_scale
  A0_2.scale = L1_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.scale
  L1_2.Scale = L2_2
  L1_2 = A0_2._container
  L1_2 = L1_2.ViewPos
  L2_2 = A0_2._container
  L3_2 = {}
  L4_2 = A0_2.max_width
  L5_2 = A0_2.bounds
  L5_2 = L5_2 * 2
  L4_2 = L4_2 - L5_2
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = A0_2.max_height
  L6_2 = A0_2.scale
  L5_2 = L5_2 * L6_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.ContentSize = L3_2
  L2_2 = A0_2._container
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.ViewSize = L3_2
  L2_2 = A0_2._container
  L2_2.ViewPos = L1_2
  L2_2 = A0_2._container
  L3_2 = {}
  L4_2 = A0_2.bounds
  L4_2 = -L4_2
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Translate = L3_2
  L2_2 = A0_2._container
  L3_2 = {}
  L4_2 = A0_2.bounds
  L5_2 = A0_2.scale
  L4_2 = L4_2 * L5_2
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.Bounds = L3_2
  L2_2 = A0_2._scroll_bar
  if L2_2 then
    L2_2 = A0_2._scroll_bar
    L3_2 = L2_2
    L2_2 = L2_2.on_screen_resize
    L2_2(L3_2)
    L2_2 = A0_2._scroll_bar_h
    L3_2 = L2_2
    L2_2 = L2_2.on_screen_resize
    L2_2(L3_2)
  end
end

L10_1.on_screen_resize = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.set_pos
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scroll_bar_h
  if L2_2 then
    L2_2 = A0_2._scroll_bar_h
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
end

L10_1.set_pos = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.on_mouse_move
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scroll_bar_h
  if L2_2 then
    L2_2 = A0_2._scroll_bar_h
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
end

L10_1.on_mouse_move = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.on_mouse_wheel
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._scroll_bar_h
  if L2_2 then
    L2_2 = A0_2._scroll_bar_h
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
end

L10_1.on_mouse_wheel = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.reset_selected
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    A0_2._selected = L2_2
    L4_2 = L2_2
    L3_2 = L2_2.set_selected
    L5_2 = true
    L3_2(L4_2, L5_2)
  end
end

L10_1.set_selected = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._selected
  if L1_2 then
    L1_2 = A0_2._selected
    L2_2 = L1_2
    L1_2 = L1_2.set_selected
    L3_2 = false
    L1_2(L2_2, L3_2)
    A0_2._selected = nil
  end
end

L10_1.reset_selected = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L2_2 = A0_2.find_building
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_center
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_selected
  L6_2 = L2_2._def
  L6_2 = L6_2.id
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.path_center_for_popup
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.scroll_to_zone
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.move_to_zone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  if not A1_2 then
    L2_2 = {}
    L2_2.x = 0
    L2_2.y = 0
    A1_2 = L2_2
  end
  L2_2 = A1_2.x
  L3_2 = A0_2.bounds
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 * 0.5
  L2_2 = L2_2 - L3_2
  A1_2.x = L2_2
  L2_2 = A1_2.y
  L3_2 = A0_2.bounds
  L2_2 = L2_2 - L3_2
  L3_2 = A0_2.scale
  L2_2 = L2_2 * L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L3_2 = L3_2 * 0.5
  L2_2 = L2_2 - L3_2
  A1_2.y = L2_2
end

L10_1.path_center_for_popup = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L3_2 = A0_2._scroll_thread
  if L3_2 then
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.RemoveThread
    L5_2 = A0_2._scroll_thread
    L3_2(L4_2, L5_2)
    A0_2._scroll_thread = nil
  end
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = A0_3 * A2_3
    L4_3 = A1_3 * A2_3
    L4_3 = L4_3 * A2_3
    L4_3 = L4_3 * 0.5
    L3_3 = L3_3 + L4_3
    return L3_3
  end
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3
    L3_3 = A1_3 * A2_3
    L3_3 = A0_3 + L3_3
    return L3_3
  end
  
  L6_2 = A0_2
  L5_2 = A0_2.get_pos
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.x
  L7_2 = A1_2.x
  L8_2 = L5_2.y
  L9_2 = A1_2.y
  L10_2 = 1
  L11_2 = 1
  if L6_2 > L7_2 then
    L10_2 = -1
  end
  if L8_2 > L9_2 then
    L11_2 = -1
  end
  L12_2 = L7_2 - L6_2
  L12_2 = L12_2 * L10_2
  L13_2 = L9_2 - L8_2
  L13_2 = L13_2 * L11_2
  L14_2 = L12_2 * 0.5
  L15_2 = L13_2 * 0.5
  L16_2 = L11_1
  L16_2 = L16_2 / 2
  L17_2 = 2 * L14_2
  L18_2 = L16_2 * L16_2
  L17_2 = L17_2 / L18_2
  L18_2 = 2 * L15_2
  L19_2 = L16_2 * L16_2
  L18_2 = L18_2 / L19_2
  L19_2 = math
  L19_2 = L19_2.max
  L20_2 = L17_2 * L16_2
  L21_2 = L18_2 * L16_2
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L12_1
  if L19_2 > L20_2 then
    L20_2 = L12_1
    L20_2 = L19_2 / L20_2
    L19_2 = L12_1
    L16_2 = L16_2 * L20_2
    L21_2 = 2 * L14_2
    L22_2 = L16_2 * L16_2
    L17_2 = L21_2 / L22_2
    L21_2 = 2 * L15_2
    L22_2 = L16_2 * L16_2
    L18_2 = L21_2 / L22_2
  end
  L20_2 = L6_2
  L21_2 = L8_2
  L22_2 = 0
  L23_2 = 0
  L24_2 = 0
  L25_2 = Sandbox
  L25_2 = L25_2.LuaThread
  
  function L26_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    while true do
      L0_3 = L12_2
      if not (0 < L0_3) then
        L0_3 = L13_2
        if not (0 < L0_3) then
          break
        end
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3 = L0_3()
      L1_3 = L22_2
      L1_3 = L1_3 + L0_3
      L22_2 = L1_3
      L1_3 = L3_2
      L2_3 = L23_2
      L3_3 = L17_2
      L4_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      L2_3 = L3_2
      L3_3 = L24_2
      L4_3 = L18_2
      L5_3 = L0_3
      L2_3 = L2_3(L3_3, L4_3, L5_3)
      L3_3 = L4_2
      L4_3 = L23_2
      L5_3 = L17_2
      L6_3 = L0_3
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L23_2 = L3_3
      L3_3 = L4_2
      L4_3 = L24_2
      L5_3 = L18_2
      L6_3 = L0_3
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      L24_2 = L3_3
      L3_3 = L20_2
      L4_3 = L10_2
      L4_3 = L1_3 * L4_3
      L3_3 = L3_3 + L4_3
      L20_2 = L3_3
      L3_3 = L21_2
      L4_3 = L11_2
      L4_3 = L2_3 * L4_3
      L3_3 = L3_3 + L4_3
      L21_2 = L3_3
      L3_3 = L7_2
      L4_3 = L20_2
      L3_3 = L3_3 - L4_3
      L4_3 = L10_2
      L3_3 = L3_3 * L4_3
      L12_2 = L3_3
      L3_3 = L9_2
      L4_3 = L21_2
      L3_3 = L3_3 - L4_3
      L4_3 = L11_2
      L3_3 = L3_3 * L4_3
      L13_2 = L3_3
      L3_3 = L12_2
      if L3_3 < 0 then
        L3_3 = L7_2
        L20_2 = L3_3
        L3_3 = 0
        L17_2 = L3_3
      end
      L3_3 = L13_2
      if L3_3 < 0 then
        L3_3 = L9_2
        L21_2 = L3_3
        L3_3 = 0
        L18_2 = L3_3
      end
      L3_3 = {}
      L4_3 = L20_2
      L3_3.x = L4_3
      L4_3 = L21_2
      L3_3.y = L4_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.set_pos
      L6_3 = L3_3
      L4_3(L5_3, L6_3)
      L4_3 = L12_2
      L5_3 = L14_2
      if L4_3 <= L5_3 then
        L4_3 = L17_2
        if 0 < L4_3 then
          L4_3 = L17_2
          L4_3 = -L4_3
          L17_2 = L4_3
        end
      end
    end
    A0_2._scroll_thread = nil
  end
  
  L25_2 = L25_2(L26_2)
  A0_2._scroll_thread = L25_2
  L25_2 = A0_2.thread
  L26_2 = L25_2
  L25_2 = L25_2.AddThread
  L27_2 = A0_2._scroll_thread
  L25_2(L26_2, L27_2)
end

L10_1.scroll_to_zone = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = battle
  L1_2 = L1_2.Background
  if not L1_2 then
    return
  end
  L1_2 = images
  L1_2 = L1_2.load_titans_map
  L2_2 = A0_2._background_img
  L2_2 = L2_2.Height
  L3_2 = A0_2._background_img
  L3_2 = L3_2.Width
  L5_2 = L1_2
  L4_2 = L1_2.SetSize
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L5_2.Image = L1_2
  L7_2 = {}
  L8_2 = 0
  L9_2 = 0
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.Pos = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  A0_2._default_bg = L4_2
  L4_2 = A0_2._container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._default_bg
  L4_2(L5_2, L6_2)
end

L10_1.create_default_background = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L14_1.y
  L2_2.TranslateY = L3_2
end

L10_1.move_elements_container = L15_1
return L10_1
