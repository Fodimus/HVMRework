local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.objects_map"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.dungeon.unit"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.dungeon.pet_unit"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.animation"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "dungeon_map"
L9_1.images_prefix = "images/scenes/dungeon/map/"
L9_1.bounds = 150
L10_1 = 2
L11_1 = 300
L12_1 = 450
L13_1 = 90
L14_1 = 1.3
L15_1 = {}
L15_1.id = 1
L15_1.name = "portal"
L15_1.animation = "portal"
L15_1.class = "model.map.city_game_building"
L15_1.visual = "map.dungeon_map_portal"
L16_1 = {}
L16_1.id = 2
L16_1.name = "chest"
L16_1.animation = "chest"
L16_1.class = "model.map.city_game_building"
L16_1.visual = "map.dungeon_map_chest"
L16_1.dynamic = true
L17_1 = {}
L18_1 = {}
L19_1 = 300
L20_1 = 100
L18_1[1] = L19_1
L18_1[2] = L20_1
L19_1 = {}
L20_1 = 200
L21_1 = 80
L19_1[1] = L20_1
L19_1[2] = L21_1
L20_1 = {}
L21_1 = 150
L22_1 = 120
L20_1[1] = L21_1
L20_1[2] = L22_1
L21_1 = {}
L22_1 = 50
L23_1 = 60
L21_1[1] = L22_1
L21_1[2] = L23_1
L22_1 = {}
L23_1 = 0
L24_1 = 140
L22_1[1] = L23_1
L22_1[2] = L24_1
L17_1[1] = L18_1
L17_1[2] = L19_1
L17_1[3] = L20_1
L17_1[4] = L21_1
L17_1[5] = L22_1
L18_1 = {}
L19_1 = 300
L20_1 = -100
L18_1[1] = L19_1
L18_1[2] = L20_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.scale = 1
  L1_2 = {}
  A0_2.units = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.Container
  L1_2 = L1_2()
  A0_2._units_container = L1_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  A0_2._level_container = L1_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = L1_2
  L2_2 = L1_2.has_rewards
  L2_2 = L2_2(L3_2)
  A0_2.is_rewarded = L2_2
  A0_2.have_pet = nil
end

L9_1._init = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = application
  L3_2 = L3_2.background_file
  L4_2 = "gamedata/art/backgrounds/bg_dungeon"
  L3_2 = L3_2(L4_2)
  L2_2.file = L3_2
  A0_2._background_img = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_background
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.on_resize
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_load_buildings
  L2_2(L3_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.background_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._buildings_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._units_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._level_container
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.create_command
  L2_2(L3_2)
end

L9_1.present = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1.create_delayed_container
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
  A0_2.background_container = L1_2
  L1_2 = 1
  L2_2 = 2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = Sandbox
    L5_2 = L5_2.Container
    L5_2 = L5_2()
    L6_2 = L0_1.new
    L7_2 = {}
    L8_2 = battle
    L8_2 = L8_2.Background
    if not L8_2 then
      L8_2 = Sandbox
      L8_2 = L8_2.Background
    end
    L8_2 = L8_2()
    L7_2.Fullscreen = false
    L7_2.Filtered = true
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.Load
    L9_2 = A0_2._background_img
    L9_2 = L9_2.file
    L10_2 = application
    L10_2 = L10_2.resources
    L7_2(L8_2, L9_2, L10_2)
    L8_2 = L5_2
    L7_2 = L5_2.AddObject
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2._background_img
    L7_2 = L7_2.Width
    if not L7_2 then
      L7_2 = A0_2._background_img
      L8_2 = L6_2.Width
      L7_2.Width = L8_2
      L7_2 = A0_2._background_img
      L8_2 = L6_2.Height
      L7_2.Height = L8_2
    end
    L7_2 = A0_2._background_img
    L7_2 = L7_2.Width
    L9_2 = L5_2
    L8_2 = L5_2.GetTransformModificator
    L8_2 = L8_2(L9_2)
    L9_2 = L4_2 - 1
    L9_2 = L7_2 * L9_2
    L8_2.TranslateX = L9_2
    L9_2 = A0_2
    L8_2 = A0_2.load_bg_anim
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
    L8_2 = A0_2.background_container
    L9_2 = L8_2
    L8_2 = L8_2.AddObject
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_background_scale
  L1_2(L2_2)
end

L9_1.load_background = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L5_1.play_skeleton_animation
  L3_2 = {}
  L4_2 = "/"
  L5_2 = A0_2.images_prefix
  L6_2 = "bg_anim"
  L7_2 = ".nxa"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2.skelet = L4_2
  L3_2.scale = 1
  L3_2.container = A1_2
  L4_2 = A0_2.thread
  L3_2.thread = L4_2
  L3_2.shared = true
  L4_2 = {}
  L5_2 = "Loop"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L2_2(L3_2)
end

L9_1.load_bg_anim = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_portal_position
  L1_2 = L1_2(L2_2)
  L15_1.position = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_chest_position
  L1_2 = L1_2(L2_2)
  L16_1.position = L1_2
  L1_2 = A0_2.is_rewarded
  if L1_2 then
    L15_1.mirror = true
    L2_2 = A0_2
    L1_2 = A0_2.load_buildings
    L3_2 = {}
    L4_2 = L15_1
    L5_2 = L16_1
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L1_2(L2_2, L3_2)
  else
    L15_1.mirror = false
    L2_2 = A0_2
    L1_2 = A0_2.load_buildings
    L3_2 = {}
    L4_2 = L15_1
    L3_2[1] = L4_2
    L1_2(L2_2, L3_2)
  end
end

L9_1.do_load_buildings = L19_1

function L19_1(A0_2)
  local L1_2, L2_2
  L1_2 = 1660
  L2_2 = {}
  L2_2.x = L1_2
  L2_2.y = 500
  return L2_2
end

L9_1.get_portal_position = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = A0_2.is_rewarded
  if L1_2 then
    L1_2 = L11_1
    L1_2 = L1_2 - 70
    return L1_2
  else
    L1_2 = L11_1
    return L1_2
  end
end

L9_1.get_portal_size = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_portal_position
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.x
  L3_2 = L12_1
  L2_2 = L2_2 - L3_2
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2.bg_scale
  L3_2 = L3_2 / L4_2
  L2_2 = L2_2 + L3_2
  L3_2 = {}
  L3_2.x = L2_2
  L3_2.y = 480
  return L3_2
end

L9_1.get_chest_position = L19_1

function L19_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._background_img
  L1_2 = L1_2.Height
  L2_2 = A0_2.bg_scale
  L1_2 = L1_2 * L2_2
  L2_2 = A0_2._background_img
  L2_2 = L2_2.Width
  L3_2 = A0_2.bg_scale
  L2_2 = L2_2 * L3_2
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
end

L9_1.on_resize = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._background_img
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = application
    L2_2 = L2_2.size
    L2_2 = L2_2.height
    L2_2 = L2_2 / L1_2
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L4_2 = A0_2._background_img
    L4_2 = L4_2.Width
    L3_2 = L3_2 / L4_2
    if L2_2 < L3_2 then
      L2_2 = L3_2
    end
    A0_2.bg_scale = L2_2
    L4_2 = A0_2.background_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L4_2.Scale = L2_2
    L4_2 = A0_2._buildings_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L4_2.Scale = L2_2
    L4_2 = A0_2._units_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L4_2.Scale = L2_2
    L4_2 = A0_2._background_img
    L4_2 = L4_2.Width
    L5_2 = A0_2.bg_scale
    L4_2 = L4_2 * L5_2
    L5_2 = A0_2.background_container
    L6_2 = L5_2
    L5_2 = L5_2.GetTransformModificator
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.TranslateX
    L5_2 = L5_2 + L4_2
    L6_2 = application
    L6_2 = L6_2.size
    L6_2 = L6_2.width
    if L5_2 < L6_2 then
      L5_2 = A0_2.backgroundnd_container
      L6_2 = L5_2
      L5_2 = L5_2.GetTransformModificator
      L5_2 = L5_2(L6_2)
      L6_2 = application
      L6_2 = L6_2.size
      L6_2 = L6_2.width
      L6_2 = L6_2 - L4_2
      L5_2.TranslateX = L6_2
    end
  end
end

L9_1.setup_background_scale = L19_1

function L19_1(A0_2, A1_2)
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

L9_1.update = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L9_1.discard = L19_1

function L19_1(A0_2, A1_2)
end

L9_1.on_mouse_move = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_hover
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_mouse_move_inactive = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_mouse_up = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_touch
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_mouse_down = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._background_img
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = A0_2.bg_scale
    L4_2 = A0_2
    L3_2 = A0_2.get_portal_position
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.x
    L6_2 = A0_2
    L5_2 = A0_2.get_portal_size
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2 + L5_2
    L4_2 = L4_2 * L2_2
    L5_2 = application
    L5_2 = L5_2.size
    L5_2 = L5_2.width
    if L4_2 > L5_2 then
      L5_2 = application
      L5_2 = L5_2.size
      L5_2 = L5_2.width
      L5_2 = L5_2 - L4_2
      L6_2 = A0_2.background_container
      L7_2 = L6_2
      L6_2 = L6_2.GetTransformModificator
      L6_2 = L6_2(L7_2)
      L6_2.TranslateX = L5_2
      L6_2 = A0_2._buildings_container
      L7_2 = L6_2
      L6_2 = L6_2.GetTransformModificator
      L6_2 = L6_2(L7_2)
      L6_2.TranslateX = L5_2
    end
  end
end

L9_1.show_portal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = pairs
  L2_2 = A0_2._buildings
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2._def
    if L6_2 then
      L6_2 = L5_2._def
      L6_2 = L6_2.name
      if L6_2 == "portal" then
        return L5_2
      end
    end
  end
end

L9_1.find_portal_obj = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2._background_img
  L2_2 = L2_2.Height
  if L2_2 ~= 0 then
    L3_2 = A0_2.bg_scale
    L5_2 = A0_2
    L4_2 = A0_2.get_portal_position
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2.x
    L7_2 = A0_2
    L6_2 = A0_2.get_portal_size
    L6_2 = L6_2(L7_2)
    L5_2 = L5_2 - L6_2
    L5_2 = L5_2 * L3_2
    if 0 < L5_2 then
      L6_2 = A0_2.background_container
      L7_2 = L6_2
      L6_2 = L6_2.GetTransformModificator
      L6_2 = L6_2(L7_2)
      L7_2 = -L5_2
      L6_2.TranslateX = L7_2
      L6_2 = A0_2._buildings_container
      L7_2 = L6_2
      L6_2 = L6_2.GetTransformModificator
      L6_2 = L6_2(L7_2)
      L7_2 = -L5_2
      L6_2.TranslateX = L7_2
    end
    if A1_2 then
      L7_2 = A0_2
      L6_2 = A0_2.find_portal_obj
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L7_2 = L6_2._skeleton
        if L7_2 then
          L7_2 = L6_2._skeleton
          L7_2 = L7_2.controller
          L8_2 = L7_2
          L7_2 = L7_2.StartAnimation
          L9_2 = "Out"
          L10_2 = 1
          L7_2(L8_2, L9_2, L10_2)
          L7_2 = L6_2._skeleton
          L7_2 = L7_2.controller
          L8_2 = L7_2
          L7_2 = L7_2.AddAnimation
          L9_2 = "Loop"
          L10_2 = 0
          L7_2(L8_2, L9_2, L10_2)
        end
      end
      L7_2 = ipairs
      L8_2 = A0_2.units
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L13_2 = L11_2
        L12_2 = L11_2.hide_unit
        L12_2(L13_2)
      end
      L7_2 = ipairs
      L8_2 = A0_2.units
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L13_2 = L11_2
        L12_2 = L11_2.go_from_portal
        L14_2 = L14_1
        L12_2(L13_2, L14_2)
      end
    end
    L6_2 = L0_1.pause
    L7_2 = L14_1
    L6_2(L7_2)
    L6_2 = ipairs
    L7_2 = A0_2.units
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L12_2 = L10_2
      L11_2 = L10_2.do_action
      L13_2 = "Cheer"
      L14_2 = true
      L11_2(L12_2, L13_2, L14_2)
    end
  end
end

L9_1.anim_to_chest = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._background_img
  L1_2 = L1_2.Height
  if L1_2 ~= 0 then
    L2_2 = ipairs
    L3_2 = A0_2.units
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = L6_2
      L7_2 = L6_2.go_in_portal
      L9_2 = L14_1
      L7_2(L8_2, L9_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.find_portal_obj
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L2_2._skeleton
      if L3_2 then
        L3_2 = L2_2._skeleton
        L3_2 = L3_2.controller
        L4_2 = L3_2
        L3_2 = L3_2.StartAnimation
        L5_2 = "In"
        L6_2 = 1
        L3_2(L4_2, L5_2, L6_2)
        L3_2 = L2_2._skeleton
        L3_2 = L3_2.controller
        L4_2 = L3_2
        L3_2 = L3_2.AddAnimation
        L5_2 = "Loop"
        L6_2 = 0
        L3_2(L4_2, L5_2, L6_2)
      end
    end
    L3_2 = L0_1.pause
    L4_2 = L14_1
    L3_2(L4_2)
  end
end

L9_1.run_in_portal = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.units
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L1_2 = A0_2._units_container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = {}
  A0_2.units = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.create_command
  L1_2(L2_2)
end

L9_1.update_command = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2.have_pet = nil
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_saved_squad
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = #L3_2
  L5_2 = 1
  L6_2 = -1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L1_2.model
    L9_2 = L9_2.dungeon_heroes
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2
    L9_2 = L9_2.dump
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2.is_dead
    if not L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.add_unit
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L9_1.create_command = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.create_unit_object
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.units
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.put_to_scene
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end

L9_1.add_unit = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.units
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.unit_type
    L4_2 = L8_1.unit_type
    L4_2 = L4_2.pet
    if L3_2 == L4_2 then
      L3_2 = L3_1
      L4_2 = A1_2
      L5_2 = A0_2
      return L3_2(L4_2, L5_2)
    end
  end
  L3_2 = L2_1
  L4_2 = A1_2
  L5_2 = A0_2
  return L3_2(L4_2, L5_2)
end

L9_1.create_unit_object = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.is_rewarded
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_command_size
    L1_2 = L1_2(L2_2)
    L3_2 = A0_2
    L2_2 = A0_2.get_portal_size
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2 + L1_2
    L5_2 = A0_2
    L4_2 = A0_2.get_chest_position
    L4_2 = L4_2(L5_2)
    L5_2 = L17_1[1]
    L6_2 = L4_2.x
    L7_2 = L12_1
    L7_2 = L7_2 / 2
    L6_2 = L6_2 - L7_2
    L7_2 = L5_2[1]
    L6_2 = L6_2 - L7_2
    L7_2 = L13_1
    L7_2 = L7_2 / 2
    L6_2 = L6_2 - L7_2
    L8_2 = A0_2
    L7_2 = A0_2.get_portal_position
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.x
    L8_2 = L8_2 - L2_2
    if 0 < L8_2 then
      L6_2 = L6_2 - L8_2
    end
    L9_2 = math
    L9_2 = L9_2.min
    L10_2 = L3_2
    L11_2 = L6_2
    return L9_2(L10_2, L11_2)
  else
    L1_2 = A0_2.bg_scale
    L3_2 = A0_2
    L2_2 = A0_2.get_command_size
    L2_2 = L2_2(L3_2)
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.width
    L3_2 = L3_2 / 2
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = L3_2 / L1_2
    L5_2 = L5_2 - L2_2
    L4_2 = L4_2(L5_2)
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = L4_2
    L7_2 = 0
    return L5_2(L6_2, L7_2)
  end
end

L9_1.get_unit_offset = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = L17_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = math
    L7_2 = L7_2.max
    L8_2 = L1_2
    L9_2 = L6_2[1]
    L7_2 = L7_2(L8_2, L9_2)
    L1_2 = L7_2
  end
  L2_2 = L13_1
  L2_2 = L1_2 + L2_2
  return L2_2
end

L9_1.get_command_size = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L3_2 = A0_2
  L2_2 = A0_2.get_unit_offset
  L2_2 = L2_2(L3_2)
  L3_2 = L18_1
  L4_2 = L3_2[1]
  L4_2 = L4_2 + L2_2
  L1_2[1] = L4_2
  L4_2 = L3_2[2]
  L1_2[2] = L4_2
  A0_2.have_pet = true
  return L1_2
end

L9_1.get_start_pet_pos = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = {}
  L2_2 = A0_2.units
  L2_2 = #L2_2
  L3_2 = A0_2.have_pet
  if L3_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_11
    end
  end
  L3_2 = 1
  ::lbl_11::
  L2_2 = L2_2 + L3_2
  L3_2 = L17_1[L2_2]
  L5_2 = A0_2
  L4_2 = A0_2.get_unit_offset
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2[1]
  L5_2 = L5_2 + L4_2
  L1_2[1] = L5_2
  L5_2 = L3_2[2]
  L1_2[2] = L5_2
  return L1_2
end

L9_1.get_start_unit_pos = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = L10_1
  return L1_2
end

L9_1.get_unit_scale = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = A0_2._buildings
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_position
    L6_2(L7_2)
  end
end

L9_1.on_screen_resize = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._buildings_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.TranslateX
  L3_2 = A0_2.scale
  L4_2 = A0_2.bg_scale
  L3_2 = L3_2 * L4_2
  L4_2 = A1_2.x
  L4_2 = L4_2 * L3_2
  L4_2 = L4_2 + L2_2
  A1_2.x = L4_2
  L4_2 = A1_2.y
  L4_2 = L4_2 * L3_2
  A1_2.y = L4_2
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A1_2.x
  L4_2 = L4_2(L5_2)
  A1_2.x = L4_2
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A1_2.y
  L4_2 = L4_2(L5_2)
  A1_2.y = L4_2
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A1_2.width
  L5_2 = L5_2 * L3_2
  L4_2 = L4_2(L5_2)
  A1_2.width = L4_2
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = A1_2.height
  L5_2 = L5_2 * L3_2
  L4_2 = L4_2(L5_2)
  A1_2.height = L4_2
  return A1_2
end

L9_1.building_rect_to_screen_rect = L19_1
return L9_1
