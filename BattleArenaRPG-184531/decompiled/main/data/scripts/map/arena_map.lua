local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.objects_map"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.fly_arena_building"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.images_prefix = "images/scenes/arena/"
L4_1.background_name = "background"
L5_1 = {}
L6_1 = {}
L6_1.x = 395
L6_1.y = 240
L6_1.scale = 0.25
L6_1.order = 1
L6_1.alpha = 0.6
L7_1 = {}
L7_1.x = 550
L7_1.y = 365
L7_1.scale = 0.5
L7_1.order = 2
L7_1.alpha = 0.8
L8_1 = {}
L8_1.x = 840
L8_1.y = 460
L8_1.scale = 1
L8_1.order = 3
L8_1.alpha = 1
L9_1 = {}
L9_1.x = 1130
L9_1.y = 365
L9_1.scale = 0.5
L9_1.order = 2
L9_1.alpha = 0.8
L10_1 = {}
L10_1.x = 1285
L10_1.y = 240
L10_1.scale = 0.25
L10_1.order = 1
L10_1.alpha = 0.6
L5_1[1] = L6_1
L5_1[2] = L7_1
L5_1[3] = L8_1
L5_1[4] = L9_1
L5_1[5] = L10_1
L6_1 = {}
L7_1 = {}
L8_1 = 263
L9_1 = 67
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[0] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 70
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[1] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 50
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[2] = L7_1
L7_1 = {}
L8_1 = 300
L9_1 = 100
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[3] = L7_1
L7_1 = {}
L8_1 = 330
L9_1 = 25
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[4] = L7_1
L7_1 = {}
L8_1 = 330
L9_1 = 50
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[5] = L7_1
L7_1 = {}
L8_1 = 330
L9_1 = 50
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[6] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 50
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[7] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 50
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[8] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 50
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[9] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 40
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[10] = L7_1
L7_1 = {}
L8_1 = 310
L9_1 = 40
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[11] = L7_1
L7_1 = {}
L8_1 = 360
L9_1 = 40
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[12] = L7_1
L7_1 = {}
L8_1 = 300
L9_1 = 20
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[13] = L7_1
L7_1 = {}
L8_1 = 300
L9_1 = 20
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[14] = L7_1
L7_1 = {}
L8_1 = 300
L9_1 = 20
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[15] = L7_1
L7_1 = {}
L8_1 = 300
L9_1 = 20
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1[16] = L7_1

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L4_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_touch
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.on_mouse_down = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._league = A1_2
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._background
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._buildings_container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_resize
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_buildings
  L2_2(L3_2)
end

L4_1.present = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.discard = L7_1

function L7_1(A0_2, ...)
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

L4_1.on_resize = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._league
  L2_2 = 1
  L3_2 = L1_2 - 2
  L4_2 = L1_2 + 2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_1.pvp_arena_leagues
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if L7_2 then
      L8_2 = L3_1
      L9_2 = L7_2
      L10_2 = A0_2
      L11_2 = L5_1[L2_2]
      L12_2 = L1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      L9_2 = A0_2._buildings
      L9_2[L6_2] = L8_2
      L10_2 = L8_2
      L9_2 = L8_2.load_visual
      L9_2(L10_2)
      L9_2 = A0_2._buildings_container
      L10_2 = L9_2
      L9_2 = L9_2.AddObject
      L11_2 = L8_2._container
      L9_2(L10_2, L11_2)
    end
    L2_2 = L2_2 + 1
  end
  L4_2 = A0_2
  L3_2 = A0_2.sort_buildings
  L3_2(L4_2)
end

L4_1.load_buildings = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._buildings
  L2_2 = A0_2._league
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2
  L1_2 = L1_2.update_visual
  L1_2(L2_2)
end

L4_1.update_gui = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._buildings
  L3_2 = A0_2._league
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.animate_rating
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.animate_rating = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._buildings
  L2_2 = A0_2._league
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2._league
  L2_2 = L6_1[L2_2]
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

L4_1.get_info_position = L7_1

function L7_1(A0_2, A1_2)
end

L4_1.on_mouse_move = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_hover
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.on_mouse_move_inactive = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.on_mouse_up = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_league_click
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.on_click = L7_1

function L7_1(A0_2, A1_2)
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

L4_1.update = L7_1
return L4_1
