local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.scroll_map"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.background"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "map.fog_of_war"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "map.clouds_array"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "map.hex"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.profiler"
L7_1 = L7_1(L8_1)
L8_1 = "#00eadc"
L9_1 = 0.25
L10_1 = 0.5
L11_1 = 1
L12_1 = 40
L13_1 = {}
L14_1 = 386
L15_1 = 137
L13_1[1] = L14_1
L13_1[2] = L15_1
L14_1 = L0_1.class
L15_1 = L2_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.create
  L4_2 = L4_2(L5_2)
  L3_2.Fullscreen = false
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._background = L2_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.create
  L4_2 = L4_2(L5_2)
  L3_2.Fullscreen = false
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._env_objects = L2_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._delegate = A1_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2.grid_c = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2.mask_c = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2.objects_c = L2_2
  L2_2 = battle
  L2_2 = L2_2.spaceport_map
  L2_2 = L2_2()
  A0_2.native_map = L2_2
  L2_2 = {}
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L2_2.left = L3_2
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerBlend
  L3_2 = L3_2()
  L2_2.right = L3_2
  A0_2._inactive_clouds_cont = L2_2
  L2_2 = {}
  L3_2 = L5_1
  L4_2 = A0_2._inactive_clouds_cont
  L4_2 = L4_2.left
  L5_2 = 1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.left = L3_2
  L3_2 = L5_1
  L4_2 = A0_2._inactive_clouds_cont
  L4_2 = L4_2.right
  L5_2 = 1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.right = L3_2
  A0_2._inactive_clouds = L2_2
  L2_2 = A0_2._inactive_clouds
  L2_2 = L2_2.left
  L3_2 = L2_2
  L2_2 = L2_2.make_rich
  L2_2(L3_2)
  L2_2 = A0_2._inactive_clouds
  L2_2 = L2_2.right
  L3_2 = L2_2
  L2_2 = L2_2.make_rich
  L2_2(L3_2)
  L2_2 = {}
  A0_2.zones_view = L2_2
  L2_2 = Sandbox
  L2_2 = L2_2.ThreadsMgr
  L2_2 = L2_2()
  A0_2.thread = L2_2
  L2_2 = L12_1
  L3_2 = math
  L3_2 = L3_2.sqrt
  L4_2 = 3
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 * L3_2
  L2_2 = 97 / L2_2
  A0_2.hscale = L2_2
  L2_2 = L6_1
  L3_2 = L12_1
  L2_2 = L2_2(L3_2)
  A0_2.hex = L2_2
  L2_2 = {}
  L3_2 = A0_2._delegate
  L3_2 = L3_2.x_offset
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.grid_offset = L2_2
  L2_2 = A0_2.native_map
  L3_2 = L2_2
  L2_2 = L2_2.init
  L4_2 = A0_2._delegate
  L4_2 = L4_2.x_size
  L5_2 = A0_2._delegate
  L5_2 = L5_2.y_size
  L6_2 = L12_1
  L7_2 = A0_2._delegate
  L7_2 = L7_2.opponents
  L7_2 = #L7_2
  L7_2 = L7_2 + 1
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.grid_c
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  A0_2._env_container = L2_2
  L2_2 = A0_2._env_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._env_objects
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._env_objects
  L2_2.Order = -1000
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._env_container
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._inactive_clouds_cont
  L4_2 = L4_2.left
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._inactive_clouds_cont
  L4_2 = L4_2.right
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.objects_c
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._background
  L2_2.Order = -5000
  L2_2 = A0_2.grid_c
  L2_2.Order = -4800
  L2_2 = A0_2._env_container
  L2_2.Order = -4500
  L2_2 = A0_2._inactive_clouds_cont
  L2_2 = L2_2.left
  L2_2.Order = -3000
  L2_2 = A0_2._inactive_clouds_cont
  L2_2 = L2_2.right
  L2_2.Order = -3000
  L2_2 = A0_2.objects_c
  L2_2.Order = -2000
  L2_2 = L10_1
  A0_2.selection_hide_time = L2_2
end

L14_1._init = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = application
  L1_2 = L1_2.background_file
  L2_2 = A0_2.images_prefix
  L3_2 = A0_2.background_name
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = A0_2._background
  L6_2 = L1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2._background
  L2_2.Filtered = true
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2, L5_2, L6_2 = ...
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L4_1
  L3_2 = {}
  L3_2.clouds_intensivity = 0.2
  L2_2 = L2_2(L3_2)
  A0_2._fow = L2_2
  L2_2 = A0_2._fow
  L2_2 = L2_2._screen
  L2_2.Order = -4000
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2._fow
  L4_2 = L4_2._screen
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.images_prefix
  L3_2 = A0_2.objects_name
  L4_2 = ".nxi"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.load
  L5_2 = A0_2._env_objects
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._env_objects
  L3_2.Filtered = true
  L3_2 = A0_2.objects_c
  L3_2.Order = 80000
  L3_2 = A0_2.objects_c
  L4_2 = L3_2
  L3_2 = L3_2.SetTransformModificator
  L5_2 = A0_2.grid_c
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2._scroll_pos
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_pos
    L5_2 = A0_2._scroll_pos
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._fow
  L4_2 = A0_2.objects_c
  L3_2._highligt_container = L4_2
  L3_2 = A0_2.background_size
  if L3_2 then
    L3_2 = A0_2._fow
    L4_2 = L3_2
    L3_2 = L3_2.resize
    L5_2 = A0_2.background_size
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._fow
  L3_2 = L3_2._mask_scene
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.mask_c
  L3_2(L4_2, L5_2)
end

L14_1.present = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = L13_1[1]
  L3_2 = A0_2.grid_offset
  L3_2 = L3_2[1]
  L4_2 = A0_2.hex
  L4_2 = L4_2.width
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.hscale
  L3_2 = L3_2 * L4_2
  L2_2 = L2_2 + L3_2
  L3_2 = L13_1[2]
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = {}
  L3_2 = L1_2[1]
  L4_2 = L1_2[2]
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.background_origin = L2_2
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.get_background_width
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_background_height
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L2_2[8] = L10_2
  A0_2.background_size = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.build_grid
  L2_2(L3_2)
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.resize
  L4_2 = A0_2.background_size
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._delegate
  L2_2 = L2_2.x_size
  L2_2 = L2_2 + 1
  L3_2 = A0_2.hex
  L3_2 = L3_2.width
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.hscale
  L2_2 = L2_2 * L3_2
  L3_2 = L1_2[2]
  L4_2 = 200
  L5_2 = A0_2._inactive_clouds_cont
  L5_2 = L5_2.right
  L6_2 = {}
  L7_2 = L1_2[1]
  L7_2 = L7_2 + L2_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L5_2 = A0_2._inactive_clouds
  L5_2 = L5_2.right
  L6_2 = L5_2
  L5_2 = L5_2.build
  L7_2 = {}
  L8_2 = A0_2.background_size
  L8_2 = L8_2[1]
  L9_2 = L1_2[1]
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 - L2_2
  L8_2 = L8_2 - L4_2
  L9_2 = A0_2.background_size
  L9_2 = L9_2[2]
  L10_2 = L3_2 * 2
  L9_2 = L9_2 - L10_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.grid_offset
  L5_2 = L5_2[1]
  if 0 < L5_2 then
    L5_2 = A0_2._inactive_clouds_cont
    L5_2 = L5_2.left
    L6_2 = {}
    L7_2 = 0
    L8_2 = L3_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2.Translate = L6_2
    L5_2 = A0_2._inactive_clouds
    L5_2 = L5_2.left
    L6_2 = L5_2
    L5_2 = L5_2.build
    L7_2 = {}
    L8_2 = L1_2[1]
    L8_2 = L8_2 - L4_2
    L9_2 = A0_2.background_size
    L9_2 = L9_2[2]
    L10_2 = L3_2 * 2
    L9_2 = L9_2 - L10_2
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2._fow
  L6_2 = L5_2
  L5_2 = L5_2.invalidate
  L5_2(L6_2)
  L5_2 = A0_2._scroll_pos
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.set_pos
    L8_2 = A0_2
    L7_2 = A0_2.get_default_scroll_pos
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end

L14_1.load = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pos
  L1_2 = L1_2(L2_2)
  A0_2._scroll_pos = L1_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._fow
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2._env_objects
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
end

L14_1.discard = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._delegate = A1_2
  L4_2 = A0_2
  L3_2 = A0_2.update_colours
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L14_1.update_delegate = L15_1

function L15_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._container
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.zones_view
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.zones_view
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.skeleton
      if L6_2 then
        L6_2 = L5_2.skeleton
        L7_2 = L6_2
        L6_2 = L6_2.release
        L6_2(L7_2)
      end
    end
  end
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.Clear
  L1_2(L2_2)
  L1_2 = A0_2.grid_c
  if L1_2 then
    L1_2 = A0_2.grid_c
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
  L1_2 = A0_2.mask_c
  if L1_2 then
    L1_2 = A0_2.mask_c
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
  L1_2 = A0_2.objects_c
  if L1_2 then
    L1_2 = A0_2.objects_c
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
  end
end

L14_1.destroy = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L7_1
  L2_2 = "init"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.grid_c
  L3_2 = A0_2.background_origin
  L2_2.Translate = L3_2
  L2_2 = A0_2.grid_c
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.hscale
  L2_2.ScaleX = L3_2
  L2_2 = A0_2.mask_c
  L3_2 = A0_2.background_origin
  L2_2.Translate = L3_2
  L2_2 = A0_2.mask_c
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.hscale
  L2_2.ScaleX = L3_2
  L2_2 = {}
  A0_2.opponents_state_spr = L2_2
  L2_2 = 0
  L3_2 = A0_2._delegate
  L3_2 = L3_2.opponents
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = {}
    L7_2 = Sandbox
    L7_2 = L7_2.ContainerShader
    L7_2 = L7_2()
    L6_2.grid = L7_2
    L7_2 = Sandbox
    L7_2 = L7_2.Container
    L7_2 = L7_2()
    L6_2.mask = L7_2
    L7_2 = {}
    L6_2.sides = L7_2
    L7_2 = {}
    L6_2.points = L7_2
    L6_2.id = L5_2
    L7_2 = Sandbox
    L7_2 = L7_2.ContainerShader
    L7_2 = L7_2()
    L6_2.outline_grid = L7_2
    L7_2 = L6_2.outline_grid
    L8_2 = shaders
    L8_2 = L8_2.spaceport_cell
    L9_2 = L8_2
    L8_2 = L8_2.Clone
    L8_2 = L8_2(L9_2)
    L7_2.Shader = L8_2
    L7_2 = L6_2.outline_grid
    L7_2 = L7_2.Shader
    L8_2 = L7_2
    L7_2 = L7_2.GetFloatUniform
    L9_2 = "selection"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.highligt_uniform = L7_2
    L7_2 = L6_2.outline_grid
    L7_2 = L7_2.Shader
    L8_2 = L7_2
    L7_2 = L7_2.GetFloatUniform
    L9_2 = "tx0"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.scenes
    L8_2 = L8_2.spaceport
    L8_2 = L8_2.square
    L8_2 = L8_2.TextureX
    L8_2 = L8_2 + 2
    L9_2 = images
    L9_2 = L9_2.scenes
    L9_2 = L9_2.spaceport
    L9_2 = L9_2.square
    L9_2 = L9_2.Texture
    L9_2 = L9_2.ScaledWidth
    L8_2 = L8_2 / L9_2
    L7_2.Value = L8_2
    L7_2 = L6_2.outline_grid
    L7_2 = L7_2.Shader
    L8_2 = L7_2
    L7_2 = L7_2.GetFloatUniform
    L9_2 = "tx1"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.scenes
    L8_2 = L8_2.spaceport
    L8_2 = L8_2.square
    L8_2 = L8_2.TextureX
    L9_2 = images
    L9_2 = L9_2.scenes
    L9_2 = L9_2.spaceport
    L9_2 = L9_2.square
    L9_2 = L9_2.TextureW
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - 2
    L9_2 = images
    L9_2 = L9_2.scenes
    L9_2 = L9_2.spaceport
    L9_2 = L9_2.square
    L9_2 = L9_2.Texture
    L9_2 = L9_2.ScaledWidth
    L8_2 = L8_2 / L9_2
    L7_2.Value = L8_2
    L7_2 = L6_2.highligt_uniform
    L7_2.Value = 0
    L7_2 = L6_2.outline_grid
    L8_2 = L8_1
    L7_2.Color = L8_2
    L7_2 = A0_2.zones_view
    L7_2[L5_2] = L6_2
  end
  L2_2 = {}
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L2_2.grid = L3_2
  L3_2 = {}
  L2_2.sides = L3_2
  L3_2 = A0_2.zones_view
  L3_2[-1] = L2_2
  L3_2 = A0_2.grid_c
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.zones_view
  L5_2 = L5_2[-1]
  L5_2 = L5_2.grid
  L3_2(L4_2, L5_2)
  L3_2 = 0
  L4_2 = A0_2._delegate
  L4_2 = L4_2.opponents
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.grid_c
    L8_2 = L7_2
    L7_2 = L7_2.AddObject
    L9_2 = A0_2.zones_view
    L9_2 = L9_2[L6_2]
    L9_2 = L9_2.grid
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.grid_c
    L8_2 = L7_2
    L7_2 = L7_2.AddObject
    L9_2 = A0_2.zones_view
    L9_2 = L9_2[L6_2]
    L9_2 = L9_2.outline_grid
    L7_2(L8_2, L9_2)
  end
  L3_2 = A0_2._delegate
  L3_2 = L3_2.height
  L4_2 = A0_2._delegate
  L4_2 = L4_2.width
  L5_2 = 1
  L6_2 = L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = 1
    L10_2 = L4_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = A0_2._delegate
      L13_2 = L13_2.grid
      L14_2 = L13_2
      L13_2 = L13_2.get
      L15_2 = L12_2
      L16_2 = L8_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = A0_2.zones_view
      L14_2 = L14_2[L13_2]
      if not L14_2 then
        L14_2 = error
        L15_2 = "unknown zone "
        L16_2 = tostring
        L17_2 = L13_2
        L16_2 = L16_2(L17_2)
        L17_2 = " for cell: "
        L18_2 = tostring
        L19_2 = L12_2
        L18_2 = L18_2(L19_2)
        L19_2 = ","
        L20_2 = tostring
        L21_2 = L8_2
        L20_2 = L20_2(L21_2)
        L15_2 = L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
        L14_2 = L14_2(L15_2)
      end
      L16_2 = A0_2
      L15_2 = A0_2.add_hex
      L17_2 = L14_2
      L18_2 = {}
      L19_2 = L12_2
      L20_2 = L8_2
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.build_zone
  L7_2 = A0_2.zones_view
  L7_2 = L7_2[0]
  L5_2(L6_2, L7_2)
  L5_2 = assert
  L6_2 = A0_2.zones_view
  L6_2 = L6_2[0]
  L7_2 = "unknown zone "
  L8_2 = 0
  L7_2 = L7_2 .. L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = L5_2.object_ctr
  L8_2 = L8_2.Translate
  L7_2.Translate = L8_2
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.hscale
  L8_2 = 1 / L8_2
  L7_2.ScaleX = L8_2
  L6_2.Order = 100
  L7_2 = A0_2.objects_c
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L5_2.state_cont = L6_2
  L8_2 = L1_2
  L7_2 = L1_2.stop
  L7_2(L8_2)
  L7_2 = A0_2.native_map
  L8_2 = L7_2
  L7_2 = L7_2.set_conquered
  L9_2 = 0
  L10_2 = 0
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = 1
  L8_2 = A0_2._delegate
  L8_2 = L8_2.opponents
  L8_2 = #L8_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A0_2.zones_view
    L11_2 = L11_2[L10_2]
    L12_2 = next
    L13_2 = L11_2.points
    L12_2 = L12_2(L13_2)
    if L12_2 then
      L13_2 = A0_2
      L12_2 = A0_2.build_zone
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L12_2 = log
      L12_2 = L12_2.error
      L13_2 = "not found any point for opp"
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = A0_2.zones_view
  L7_2 = L7_2[0]
  L7_2 = L7_2.grid
  L7_2.Order = 2000
  L7_2 = A0_2.native_map
  L8_2 = L7_2
  L7_2 = L7_2.clear_zone
  L9_2 = 0
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.native_map
  L8_2 = L7_2
  L7_2 = L7_2.build_contours
  L7_2(L8_2)
  L7_2 = L7_1
  L8_2 = "update_colours"
  L7_2 = L7_2(L8_2)
  L8_2 = 0
  L9_2 = A0_2._delegate
  L9_2 = L9_2.opponents
  L9_2 = #L9_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = A0_2.zones_view
    L12_2 = L12_2[L11_2]
    L13_2 = A0_2.mask_c
    L14_2 = L13_2
    L13_2 = L13_2.AddObject
    L15_2 = L12_2.mask
    L13_2(L14_2, L15_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_colours
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.stop
  L8_2(L9_2)
end

L14_1.build_grid = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 1
  L3_2 = A0_2._delegate
  L3_2 = L3_2.opponents
  L3_2 = #L3_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.zones_view
    L6_2 = L6_2[L5_2]
    L6_2.conquered = false
    L6_2.need_show = false
    L7_2 = L6_2.object_ctr
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.update_zone
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = A0_2.native_map
  L3_2 = L2_2
  L2_2 = L2_2.build_contours
  L2_2(L3_2)
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.invalidate
  L2_2(L3_2)
end

L14_1.update_colours = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.points
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A2_2[1]
  L7_2 = L7_2 - 1
  L8_2 = A2_2[2]
  L8_2 = L8_2 - 1
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
  A1_2.points = L3_2
end

L14_1.add_hex = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = 0
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = A1_2.points
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.hex
    L9_2 = L8_2
    L8_2 = L8_2.hex_to_ortho
    L10_2 = L7_2[1]
    L10_2 = L10_2 + 1
    L11_2 = L7_2[2]
    L11_2 = L11_2 + 1
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L2_2 = L2_2 + L8_2
  end
  L3_2 = A1_2.points
  L3_2 = #L3_2
  L3_2 = 1 / L3_2
  L2_2 = L2_2 * L3_2
  L3_2 = A1_2.points
  L3_2 = L3_2[1]
  if not L3_2 then
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2 = L4_2
  end
  L4_2 = A0_2.hex
  L5_2 = L4_2
  L4_2 = L4_2.hex_to_ortho
  L6_2 = L3_2[1]
  L6_2 = L6_2 + 1
  L7_2 = L3_2[2]
  L7_2 = L7_2 + 1
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = Sandbox
  L5_2 = L5_2.Vector2f
  L6_2 = L4_2[1]
  L7_2 = L4_2[2]
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 - L2_2
  L6_2 = L5_2
  L5_2 = L5_2.length
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = A1_2.points
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = A0_2.hex
    L12_2 = L11_2
    L11_2 = L11_2.hex_to_ortho
    L13_2 = L10_2[1]
    L13_2 = L13_2 + 1
    L14_2 = L10_2[2]
    L14_2 = L14_2 + 1
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = Sandbox
    L12_2 = L12_2.Vector2f
    L13_2 = L11_2[1]
    L14_2 = L11_2[2]
    L12_2 = L12_2(L13_2, L14_2)
    L12_2 = L12_2 - L2_2
    L13_2 = L12_2
    L12_2 = L12_2.length
    L12_2 = L12_2(L13_2)
    if L5_2 > L12_2 then
      L5_2 = L12_2
      L3_2 = L10_2
      L4_2 = L11_2
    end
  end
  L6_2 = L2_2.y
  L7_2 = L12_1
  L7_2 = L7_2 / 3
  L6_2 = L6_2 + L7_2
  L2_2.y = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  A1_2.object_ctr = L6_2
  L6_2 = A1_2.object_ctr
  L6_2.Translate = L2_2
  L6_2 = A1_2.object_ctr
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.hscale
  L7_2 = 1 / L7_2
  L6_2.ScaleX = L7_2
  L6_2 = A1_2.object_ctr
  L7_2 = L2_2.y
  L7_2 = 5000 + L7_2
  L6_2.Order = L7_2
  L6_2 = A0_2.objects_c
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A1_2.object_ctr
  L6_2(L7_2, L8_2)
  L6_2 = {}
  L7_2 = L3_2[1]
  L7_2 = L7_2 + 1
  L8_2 = L3_2[2]
  L8_2 = L8_2 + 1
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  A1_2.center = L6_2
  A1_2.vcenter = L4_2
end

L14_1.build_img = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.native_map
  L3_2 = L2_2
  L2_2 = L2_2.mark_points
  L4_2 = A1_2.points
  L5_2 = A1_2.id
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.mark_zone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.native_map
  L3_2 = L2_2
  L2_2 = L2_2.get_contour
  L4_2 = A1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.Color = "#ffffff"
  L3_2 = images
  L3_2 = L3_2.scenes
  L3_2 = L3_2.spaceport
  L3_2 = L3_2.ring
  L2_2.Image = L3_2
  L3_2 = A0_2.native_map
  L4_2 = L3_2
  L3_2 = L3_2.get_outline_contour
  L5_2 = A1_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.Color = "#ffffff"
  L4_2 = images
  L4_2 = L4_2.scenes
  L4_2 = L4_2.spaceport
  L4_2 = L4_2.square
  L3_2.Image = L4_2
  L4_2 = A1_2.grid
  L5_2 = L4_2
  L4_2 = L4_2.Clear
  L4_2(L5_2)
  L4_2 = A1_2.grid
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2._delegate
  L4_2 = L4_2.opponents
  L4_2 = #L4_2
  L5_2 = A1_2.id
  L4_2 = L4_2 - L5_2
  A1_2.order = L4_2
  L4_2 = A1_2.grid
  L5_2 = A1_2.order
  L4_2.Order = L5_2
  L4_2 = A1_2.outline_grid
  L5_2 = L4_2
  L4_2 = L4_2.Clear
  L4_2(L5_2)
  L4_2 = A1_2.outline_grid
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.outline_grid
  L4_2.Alpha = 0
end

L14_1.build_contour = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.mark_zone
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.build_img
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.build_contour
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.build_mask
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L14_1.build_zone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.native_map
  L3_2 = L2_2
  L2_2 = L2_2.get_mask
  L4_2 = A1_2.id
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "not found mask for zone "
    L5_2 = A1_2.id
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
    return
  end
  A1_2.mask_obj = L2_2
  L3_2 = A1_2.mask
  L3_2.Color = "#000000"
  L3_2 = A1_2.mask
  L4_2 = L3_2
  L3_2 = L3_2.Clear
  L3_2(L4_2)
  L3_2 = A1_2.mask
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L14_1.build_mask = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.zones_view
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.mask_obj
  if L3_2 then
    L3_2 = A0_2._fow
    L4_2 = L3_2
    L3_2 = L3_2.highligt_zone
    L5_2 = L2_2.mask_obj
    L6_2 = 0.85
    L3_2(L4_2, L5_2, L6_2)
  end
end

L14_1.highligt_zone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Sandbox
  L2_2 = L2_2.Container
  L2_2 = L2_2()
  L3_2 = 0
  L4_2 = A0_2._delegate
  L4_2 = L4_2.opponents
  L4_2 = #L4_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.zones_view
    L7_2 = L7_2[L6_2]
    L8_2 = A1_2
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = L7_2.mask_obj
      if L8_2 then
        L9_2 = L2_2
        L8_2 = L2_2.AddObject
        L10_2 = Sandbox
        L10_2 = L10_2.SceneObjectProxy
        L11_2 = L7_2.mask_obj
        L10_2, L11_2 = L10_2(L11_2)
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
  L3_2 = A0_2._fow
  L4_2 = L3_2
  L3_2 = L3_2.highligt_zone
  L5_2 = L2_2
  L6_2 = 0.85
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.highligt_zones_with_filter = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = false
  return L3_2
end

L14_1.check_zone_touch = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.grid_c
  L3_2 = L2_2
  L2_2 = L2_2.GlobalToLocal
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.hex
  L4_2 = L3_2
  L3_2 = L3_2.ortho_to_hex
  L5_2 = L2_2.x
  L6_2 = L2_2.y
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.start_mouse_pos = A1_2
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = A0_2.zones_view
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.check_zone_touch
    L12_2 = L9_2
    L13_2 = A1_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L4_2 = L9_2.id
      break
    end
  end
  if not L4_2 then
    L5_2 = A0_2._delegate
    L5_2 = L5_2.grid
    L6_2 = L5_2
    L5_2 = L5_2.get
    L7_2 = L3_2[1]
    L8_2 = L3_2[2]
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L4_2 = L5_2
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.select_zone
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L14_1.check_touch = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.chosen_opponent = A1_2
  L2_2 = A0_2.chosen_opponent
  if L2_2 then
    L2_2 = A0_2.zones_view
    L3_2 = A0_2.chosen_opponent
    L2_2 = L2_2[L3_2]
    if L2_2 then
      L2_2 = A0_2.zones_view
      L3_2 = A0_2.chosen_opponent
      L2_2 = L2_2[L3_2]
      L2_2 = L2_2.conquered
      if L2_2 then
        L2_2 = A0_2.zones_view
        L2_2 = L2_2[0]
        A0_2.selected_zone = L2_2
        A0_2.chosen_opponent = 0
      else
        L2_2 = A0_2.zones_view
        L3_2 = A0_2.chosen_opponent
        L2_2 = L2_2[L3_2]
        A0_2.selected_zone = L2_2
      end
      L2_2 = A0_2.selected_zone
      L2_2 = L2_2.outline_grid
      L2_2.Alpha = 0
      L2_2 = A0_2.selected_zone
      L2_2 = L2_2.outline_grid
      L2_2.Order = 5000
    end
  end
end

L14_1.select_zone = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    A0_2.keep_selection = true
  else
    A0_2.keep_selection = nil
    L3_2 = A0_2
    L2_2 = A0_2.reset_choosen
    L4_2 = true
    L2_2(L3_2, L4_2)
  end
end

L14_1.set_keep_selection = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.keep_selection
  if L2_2 then
    return
  end
  A0_2.chosen_opponent = nil
  L2_2 = A0_2.selected_zone
  if L2_2 then
    L2_2 = A0_2.selected_zone
    L2_2 = L2_2.highligt_uniform
    if L2_2 then
      if A1_2 then
        L2_2 = L11_1
        A0_2.selection_hide_time = L2_2
      else
        L2_2 = A0_2.selected_zone
        L2_2 = L2_2.highligt_uniform
        L2_2.Value = 0
        L2_2 = L10_1
        A0_2.selection_hide_time = L2_2
      end
    end
  end
  A0_2.selected_zone = nil
end

L14_1.reset_choosen = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.chosen_opponent
  if L2_2 then
    L2_2 = math
    L2_2 = L2_2.abs
    L3_2 = A1_2.x
    L4_2 = A0_2.start_mouse_pos
    L4_2 = L4_2.x
    L3_2 = L3_2 - L4_2
    L2_2 = L2_2(L3_2)
    if L2_2 < 15 then
      L2_2 = math
      L2_2 = L2_2.abs
      L3_2 = A1_2.y
      L4_2 = A0_2.start_mouse_pos
      L4_2 = L4_2.y
      L3_2 = L3_2 - L4_2
      L2_2 = L2_2(L3_2)
      if L2_2 < 15 then
        L2_2 = true
        return L2_2
    end
  end
  else
    L3_2 = A0_2
    L2_2 = A0_2.reset_choosen
    L2_2(L3_2)
  end
end

L14_1.check_move = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.chosen_opponent
  if L2_2 then
    L2_2 = A0_2.selected_zone
    if L2_2 then
    end
    L2_2 = A0_2._delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_select_opponent
    L4_2 = A0_2.chosen_opponent
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.reset_choosen
  L2_2(L3_2)
end

L14_1.check_up = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._fow
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L6_2 = A0_2
  L5_2 = A0_2.get_view_offset
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L2_2 = A0_2._inactive_clouds
  L2_2 = L2_2.left
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._inactive_clouds
  L2_2 = L2_2.right
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = false
  L3_2 = pairs
  L4_2 = A0_2.zones_view
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.conquered
    if L8_2 then
      L8_2 = L7_2.grid
      L9_2 = L8_2
      L8_2 = L8_2.GetColorModificator
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2.Alpha
      if 0 < L8_2 then
        L8_2 = L7_2.grid
        L9_2 = L8_2
        L8_2 = L8_2.GetColorModificator
        L8_2 = L8_2(L9_2)
        L9_2 = L7_2.grid
        L10_2 = L9_2
        L9_2 = L9_2.GetColorModificator
        L9_2 = L9_2(L10_2)
        L9_2 = L9_2.Alpha
        L9_2 = L9_2 - A1_2
        L8_2.Alpha = L9_2
        L8_2 = L7_2.grid
        L9_2 = L8_2
        L8_2 = L8_2.GetColorModificator
        L8_2 = L8_2(L9_2)
        L8_2 = L8_2.Alpha
        if L8_2 < 0 then
          L8_2 = L7_2.grid
          L9_2 = L8_2
          L8_2 = L8_2.GetColorModificator
          L8_2 = L8_2(L9_2)
          L8_2.Alpha = 0
        end
      end
    end
    L8_2 = A0_2.selected_zone
    if L8_2 then
      L8_2 = A0_2.selected_zone
      if L8_2 == L7_2 then
        goto lbl_77
      end
    end
    L8_2 = A0_2.static_selected_zone
    if L8_2 then
      L8_2 = A0_2.static_selected_zone
      if L8_2 == L7_2 then
        goto lbl_77
      end
    end
    L8_2 = L7_2.outline_grid
    if L8_2 then
      L8_2 = L7_2.outline_grid
      L8_2 = L8_2.Alpha
      L9_2 = A0_2.selection_hide_time
      L9_2 = A1_2 / L9_2
      L8_2 = L8_2 - L9_2
      if L8_2 < 0 then
        L9_2 = L7_2.outline_grid
        L9_2.Alpha = 0
      else
        L9_2 = L7_2.outline_grid
        L9_2.Alpha = L8_2
      end
    end
    ::lbl_77::
  end
  L3_2 = A0_2.selected_zone
  if L3_2 then
    L3_2 = A0_2.selected_zone
    L3_2 = L3_2.outline_grid
    L3_2 = L3_2.Alpha
    L4_2 = L9_1
    L4_2 = A1_2 / L4_2
    L3_2 = L3_2 + L4_2
    if 1 <= L3_2 then
      L3_2 = 1
    end
    L4_2 = A0_2.selected_zone
    L4_2 = L4_2.outline_grid
    L4_2.Alpha = L3_2
    L4_2 = A0_2.selected_zone
    L4_2 = L4_2.highligt_uniform
    if L4_2 then
      L4_2 = A0_2.selected_zone
      L4_2 = L4_2.highligt_uniform
      L4_2.Value = L3_2
    end
  end
  L3_2 = A0_2.static_selected_zone
  if L3_2 then
    L3_2 = A0_2.static_selected_zone
    L3_2 = L3_2.outline_grid
    L3_2 = L3_2.Alpha
    L4_2 = L9_1
    L4_2 = A1_2 / L4_2
    L3_2 = L3_2 + L4_2
    if 1 <= L3_2 then
      L3_2 = 1
    end
    L4_2 = A0_2.static_selected_zone
    L4_2 = L4_2.outline_grid
    L4_2.Alpha = L3_2
    L4_2 = A0_2.static_selected_zone
    L4_2 = L4_2.highligt_uniform
    if L4_2 then
      L4_2 = A0_2.static_selected_zone
      L4_2 = L4_2.highligt_uniform
      L4_2.Value = L3_2
    end
  end
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.Update
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L14_1.baseclass
  L3_2 = L3_2.update
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L14_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = A0_2.zones_view
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.need_show
    if L6_2 then
      L5_2.need_show = false
      L6_2 = 1
      L7_2 = A0_2.thread
      L8_2 = L7_2
      L7_2 = L7_2.AddThread
      
      function L9_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2._fow
        L1_3 = L0_3
        L0_3 = L0_3.highligt_zone
        L2_3 = Sandbox
        L2_3 = L2_3.SceneObjectProxy
        L3_3 = L5_2.mask_obj
        L2_3 = L2_3(L3_3)
        L3_3 = 0.75
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L7_2(L8_2, L9_2)
      L7_2 = false
      while not L7_2 do
        L7_2 = true
        L8_2 = coroutine
        L8_2 = L8_2.yield
        L8_2 = L8_2()
        L9_2 = L5_2.grid
        L10_2 = L5_2.grid
        L10_2 = L10_2.Alpha
        L11_2 = L8_2 * L6_2
        L10_2 = L10_2 + L11_2
        L9_2.Alpha = L10_2
        L9_2 = L5_2.grid
        L9_2 = L9_2.Alpha
        if 1 < L9_2 then
          L9_2 = L5_2.grid
          L9_2.Alpha = 1
        else
          L7_2 = false
        end
        L9_2 = L5_2.mask
        L10_2 = L5_2.mask
        L10_2 = L10_2.Alpha
        L11_2 = L8_2 * L6_2
        L10_2 = L10_2 + L11_2
        L9_2.Alpha = L10_2
        L9_2 = L5_2.mask
        L9_2 = L9_2.Alpha
        if 1 < L9_2 then
          L9_2 = L5_2.mask
          L9_2.Alpha = 1
        else
          L7_2 = false
        end
        L9_2 = L5_2.object_ctr
        L10_2 = L5_2.object_ctr
        L10_2 = L10_2.Alpha
        L11_2 = L8_2 * L6_2
        L10_2 = L10_2 + L11_2
        L9_2.Alpha = L10_2
        L9_2 = L5_2.object_ctr
        L9_2 = L9_2.Alpha
        if 1 < L9_2 then
          L9_2 = L5_2.object_ctr
          L9_2.Alpha = 1
        else
          L7_2 = false
        end
      end
      L8_2 = true
      return L8_2
    end
  end
  L1_2 = false
  return L1_2
end

L14_1.show_opp_zone = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._delegate
  if L1_2 then
    L1_2 = A0_2._delegate
    L2_2 = L1_2
    L1_2 = L1_2.allow_manual_scroll
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.is_scroll_locked
  L2_2 = A0_2
  return L1_2(L2_2)
end

L14_1.is_scroll_locked = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.zones_view
  L2_2 = L2_2[A1_2]
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2.points
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2[1]
    L9_2 = L9_2 + 1
    L10_2 = A0_2.grid_offset
    L10_2 = L10_2[1]
    L9_2 = L9_2 + L10_2
    L10_2 = L8_2[2]
    L10_2 = L10_2 + 1
    L11_2 = A0_2.grid_offset
    L11_2 = L11_2[2]
    L10_2 = L10_2 + L11_2
    L11_2 = L1_1.spaceport_map_hexes
    L11_2 = L11_2.by_y
    L11_2 = L11_2[L10_2]
    L11_2 = L11_2.row
    L11_2 = L11_2[L9_2]
    if L11_2 then
      L12_2 = L3_2[L11_2]
      if not L12_2 then
        L12_2 = 0
      end
      L12_2 = L12_2 + 1
      L3_2[L11_2] = L12_2
    end
  end
  L4_2 = nil
  L5_2 = 0
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 > L5_2 then
      L4_2 = L9_2
      L5_2 = L10_2
    end
  end
  if not L4_2 then
    L4_2 = 1
  end
  return L4_2
end

L14_1.get_background_region = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_background_region
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.spaceport_backgrounds
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L3_2 = L3_2.backgrounds
  L4_2 = A1_2 * 239
  L5_2 = #L3_2
  L4_2 = L4_2 % L5_2
  L4_2 = L4_2 + 1
  L4_2 = L3_2[L4_2]
  return L4_2
end

L14_1.get_background = L15_1
return L14_1
