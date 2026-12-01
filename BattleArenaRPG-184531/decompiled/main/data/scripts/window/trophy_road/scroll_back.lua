local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.background"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.trophy_road.clouds_layer"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "window.trophy_road.scroll_layer"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = application
  L2_2 = L2_2.background_file
  L3_2 = "images/scenes/arena/background"
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = L1_1
  L6_2 = L5_2
  L5_2 = L5_2.create
  L5_2 = L5_2(L6_2)
  L4_2.Fullscreen = false
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1
  L5_2 = L4_2
  L4_2 = L4_2.load
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L5_2 = {}
  L6_2 = 0
  L7_2 = L3_2.Height
  L8_2 = A1_2.view_height
  L7_2 = L7_2 - L8_2
  L7_2 = -L7_2
  L7_2 = L7_2 / 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Translate = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.AddObject
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._container
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = L3_2.Width
  return L5_2
end

L3_1.init_size = L4_1
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A0_2.window = A1_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_back_container"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._scroll_widget = L2_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "scroll_list"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._parent_scroll = L2_2
  L2_2 = A0_2._scroll_widget
  L2_2 = L2_2.width
  L3_2 = A0_2._scroll_widget
  L3_2 = L3_2.height
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.CreateRenderTarget
  L6_2 = L2_2
  L7_2 = L3_2
  L8_2 = 1
  L9_2 = true
  L10_2 = false
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.Texture
  L5_2.Filtered = true
  L5_2 = Sandbox
  L5_2 = L5_2.RTScene
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  A0_2._rt_scene = L5_2
  A0_2._rt = L4_2
  L5_2 = Sandbox
  L5_2 = L5_2.Image
  L6_2 = L4_2.Texture
  L7_2 = 0
  L8_2 = 0
  L9_2 = L2_2
  L10_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._image = L5_2
  L5_2 = A0_2._scroll_widget
  L6_2 = L5_2
  L5_2 = L5_2.setImage
  L7_2 = A0_2._image
  L5_2(L6_2, L7_2)
  L5_2 = application
  L5_2 = L5_2.app
  L6_2 = L5_2
  L5_2 = L5_2.AddScene
  L7_2 = A0_2._rt_scene
  L5_2(L6_2, L7_2)
  L5_2 = L3_1
  L6_2 = {}
  L6_2.view_width = L2_2
  L6_2.view_height = L3_2
  L5_2 = L5_2(L6_2)
  A0_2._back = L5_2
  L5_2 = A0_2._back
  L6_2 = L5_2
  L5_2 = L5_2.present
  L7_2 = A0_2._rt_scene
  L5_2(L6_2, L7_2)
  L5_2 = {}
  L6_2 = {}
  L6_2.cloud_scale = 1
  L6_2.scroll_scale = 20
  L7_2 = {}
  L7_2.cloud_scale = 0.5
  L7_2.scroll_scale = 40
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  A0_2._clouds = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L7_2 = A0_2._rt_scene
  L8_2 = L7_2
  L7_2 = L7_2.AddObject
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L2_1
    L13_2 = L0_1.merge
    L14_2 = L11_2
    L15_2 = {}
    L15_2.view_width = L2_2
    L15_2.view_height = L3_2
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = L12_2
    L13_2 = L12_2.present
    L15_2 = L6_2
    L13_2(L14_2, L15_2)
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = A0_2._clouds
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._parent_scroll
  L1_2 = L1_2.canvasSize
  L1_2 = L1_2.width
  L2_2 = A0_2._parent_scroll
  L2_2 = L2_2.viewSize
  L2_2 = L2_2.width
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2._parent_scroll
  L2_2 = L2_2.scroll
  L3_2 = L2_2 / L1_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  if 1 < L3_2 then
    L3_2 = 1
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_scroll
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end

L4_1.update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.RemoveScene
  L3_2 = A0_2._rt_scene
  L1_2(L2_2, L3_2)
end

L4_1.discard = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._back
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2._clouds
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L4_1.update_scroll = L5_1
return L4_1
