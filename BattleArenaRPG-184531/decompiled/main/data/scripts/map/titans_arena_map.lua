local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.objects_map"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.pvp_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.titans_arena.scene_unit"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.images_prefix = "images/scenes/titans_arena/"
L6_1.background_name = "background"

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  A0_2.units = L1_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_touch
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.on_mouse_down = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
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
  L1_2 = A0_2.create_command
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_bg_anim
  L1_2(L2_2)
end

L6_1.present = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
  L1_2 = A0_2._background
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.discard = L7_1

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

L6_1.on_resize = L7_1

function L7_1(A0_2, A1_2)
end

L6_1.on_mouse_move = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_hover
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.on_mouse_move_inactive = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.on_mouse_up = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  L2_2 = ipairs
  L3_2 = A0_2.units
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L6_1.update = L7_1
L7_1 = {}
L8_1 = {}
L9_1 = {}
L10_1 = 1000
L11_1 = 80
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1[1] = L9_1
L9_1 = {}
L10_1 = {}
L11_1 = 850
L12_1 = 80
L10_1[1] = L11_1
L10_1[2] = L12_1
L11_1 = {}
L12_1 = 1150
L13_1 = 80
L11_1[1] = L12_1
L11_1[2] = L13_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L10_1 = {}
L11_1 = {}
L12_1 = 1000
L13_1 = 80
L11_1[1] = L12_1
L11_1[2] = L13_1
L12_1 = {}
L13_1 = 850
L14_1 = 190
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = 1150
L15_1 = 190
L13_1[1] = L14_1
L13_1[2] = L15_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1
L11_1 = {}
L12_1 = {}
L13_1 = 700
L14_1 = 80
L12_1[1] = L13_1
L12_1[2] = L14_1
L13_1 = {}
L14_1 = 1300
L15_1 = 80
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = {}
L15_1 = 850
L16_1 = 190
L14_1[1] = L15_1
L14_1[2] = L16_1
L15_1 = {}
L16_1 = 1150
L17_1 = 190
L15_1[1] = L16_1
L15_1[2] = L17_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1
L11_1[4] = L15_1
L12_1 = {}
L13_1 = {}
L14_1 = 1000
L15_1 = 80
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = {}
L15_1 = 700
L16_1 = 80
L14_1[1] = L15_1
L14_1[2] = L16_1
L15_1 = {}
L16_1 = 1300
L17_1 = 80
L15_1[1] = L16_1
L15_1[2] = L17_1
L16_1 = {}
L17_1 = 850
L18_1 = 190
L16_1[1] = L17_1
L16_1[2] = L18_1
L17_1 = {}
L18_1 = 1150
L19_1 = 190
L17_1[1] = L18_1
L17_1[2] = L19_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L12_1[3] = L15_1
L12_1[4] = L16_1
L12_1[5] = L17_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
L7_1[4] = L11_1
L7_1[5] = L12_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.team_positions
  if not L2_2 then
    L2_2 = 5
  end
  L2_2 = L7_1[L2_2]
  if not L2_2 then
    L2_2 = L7_1[5]
  end
  L3_2 = L2_2[A1_2]
  return L3_2
end

L6_1.get_start_unit_pos = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.team_positions
  if L1_2 then
    L1_2 = A0_2.team_positions
    if not (L1_2 < 1) then
      goto lbl_9
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.create_command
  L1_2(L2_2)
  ::lbl_9::
end

L6_1.reload_command = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.dump_units
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_1.sort_hero_list
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = #L3_2
  A0_2.team_positions = L4_2
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A0_2
    L9_2 = A0_2.add_unit
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
end

L6_1.create_command = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.units
  L2_2 = #L2_2
  L2_2 = L2_2 + 1
  L3_2 = L4_1
  L4_2 = A1_2
  L5_2 = A0_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.units
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.put_to_scene
  L6_2 = A0_2._buildings_container
  L4_2(L5_2, L6_2)
end

L6_1.add_unit = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = 1.8
  return L1_2
end

L6_1.get_unit_scale = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A1_2 then
    L2_2 = "Cheer"
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = "Damaged"
  ::lbl_7::
  L3_2 = ipairs
  L4_2 = A0_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.start_animation
    L10_2 = L2_2
    L11_2 = false
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L7_2
    L8_2 = L7_2.add_animation
    L10_2 = "Idle"
    L11_2 = true
    L8_2(L9_2, L10_2, L11_2)
  end
end

L6_1.show_result_anim = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.check_up
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = A1_2.x
  L4_2 = A1_2.y
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = false
  L4_2 = ipairs
  L5_2 = A0_2.units
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.skeleton
    L10_2 = L9_2
    L9_2 = L9_2.calc_bounding_box
    L9_2 = L9_2(L10_2)
    L10_2 = L8_2.skeleton
    L10_2 = L10_2.object
    L11_2 = L10_2
    L10_2 = L10_2.GlobalToLocal
    L12_2 = A1_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_2.w
    L11_2 = L11_2 - 100
    L9_2.w = L11_2
    L12_2 = L9_2
    L11_2 = L9_2.PointInside
    L13_2 = L10_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L3_2 = true
      break
    end
  end
  if L3_2 then
    L4_2 = A0_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.do_fight
    L4_2(L5_2)
  end
end

L6_1.check_up = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.load_skeleton_animation
  L2_2 = {}
  L2_2.skelet = "/images/scenes/titans_arena/sun_light.nxa"
  L2_2.shared = true
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._buildings_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L1_2.container
  L2_2(L3_2, L4_2)
  L2_2 = L1_2.controller
  L3_2 = L2_2
  L2_2 = L2_2.StartAnimation
  L4_2 = "Idle"
  L5_2 = 0
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = L1_2.controller
  L2_2(L3_2, L4_2)
end

L6_1.load_bg_anim = L8_1
return L6_1
