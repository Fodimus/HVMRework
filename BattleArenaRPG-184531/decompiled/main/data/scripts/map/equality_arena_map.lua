local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.objects_map"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.building_base"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.images_prefix = "images/scenes/eq_arena/"
L3_1.background_name = "background"
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = 300
L7_1 = 20
L5_1[1] = L6_1
L5_1[2] = L7_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L2_2.full_touch = true
  L2_2.animation = "arena"
  L3_2 = {}
  L3_2.x = 680
  L3_2.y = 130
  L2_2.position = L3_2
  L3_2 = {}
  L3_2.x = 160
  L3_2.y = 320
  L2_2.origin = L3_2
  L2_2.order = 3
  L2_2.dynamic = true
  A0_2._island_def = L2_2
  A0_2._scale = 0.63
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A0_2._island_def
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  A0_2.alpha = 1
end

L4_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._skeleton
  if L1_2 then
    L1_2 = A0_2._skeleton
    L1_2 = L1_2.container
    L2_2 = L1_2
    L1_2 = L1_2.GetTransformModificator
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._scale
    L1_2.Scale = L2_2
  end
  L1_2 = A0_2._skeleton
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "Loop"
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_object_alpha
  L3_2 = A0_2.alpha
  L1_2(L2_2, L3_2)
end

L4_1.load_visual = L6_1

function L6_1(A0_2)
  local L1_2
end

L4_1.add_label = L6_1

function L6_1(A0_2, ...)
  local L1_2
end

L4_1.set_notification = L6_1

function L6_1(A0_2, ...)
  local L1_2
end

L4_1._create_sublabel = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L4_1.is_unlocked = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.on_click
  L1_2(L2_2)
end

L4_1.on_click = L6_1

function L6_1(A0_2, A1_2)
end

L4_1.animate_rating = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.update_visual = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._skeleton
  L1_2 = L1_2.container
  L2_2 = L1_2
  L1_2 = L1_2.LocalToGlobal
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  return L1_2(L2_2, L3_2)
end

L4_1.get_global_pos = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L3_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_touch
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_mouse_down = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._background
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2._buildings_container
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_resize
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L1_2(L2_2)
end

L3_1.present = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L3_1.discard = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._background
  L1_2 = L1_2.Height
  L2_2 = A0_2._background
  L2_2 = L2_2.Width
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L3_2 = L3_2 / L2_2
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / L1_2
  A0_2.scale = L4_2
  L4_2 = A0_2.scale
  if L3_2 > L4_2 then
    A0_2.scale = L3_2
  end
  L4_2 = A0_2.root_container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.scale
  L4_2.Scale = L5_2
  L4_2 = A0_2.root_container
  L5_2 = L4_2
  L4_2 = L4_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L7_2 = A0_2.scale
  L7_2 = L2_2 * L7_2
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 / 2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L8_2 = A0_2.scale
  L8_2 = L1_2 * L8_2
  L7_2 = L7_2 - L8_2
  L7_2 = L7_2 / 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Translate = L5_2
end

L3_1.on_resize = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2._buildings
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.load_visual
  L2_2(L3_2)
  L2_2 = A0_2._buildings_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2._container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.sort_buildings
  L2_2(L3_2)
end

L3_1.load_buildings = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._buildings
  L1_2 = L1_2[1]
  L2_2 = L1_2
  L1_2 = L1_2.update_visual
  L1_2(L2_2)
end

L3_1.update_gui = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._buildings
  L2_2 = L2_2[1]
  L3_2 = L2_2
  L2_2 = L2_2.animate_rating
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.animate_rating = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._buildings
  L1_2 = L1_2[1]
  L2_2 = L5_1
  if not L1_2 or not L2_2 then
    return
  end
  L3_2 = L1_2._container
  L4_2 = L3_2
  L3_2 = L3_2.LocalToGlobal
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.x
  L6_2 = L3_2.y
  return L4_2(L5_2, L6_2)
end

L3_1.get_info_position = L6_1

function L6_1(A0_2, A1_2)
end

L3_1.on_mouse_move = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_hover
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_mouse_move_inactive = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_mouse_up = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.on_league_click
    L1_2(L2_2)
  end
end

L3_1.on_click = L6_1

function L6_1(A0_2, A1_2)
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
end

L3_1.update = L6_1
return L3_1
