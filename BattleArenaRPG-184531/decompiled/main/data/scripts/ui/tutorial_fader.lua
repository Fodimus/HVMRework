local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.alpha_fade"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "tutorial.tutorial_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.animation"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = {}
L9_1 = "nw"
L10_1 = "n"
L11_1 = "ne"
L12_1 = "w"
L13_1 = "e"
L14_1 = "sw"
L15_1 = "s"
L16_1 = "se"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L8_1[5] = L13_1
L8_1[6] = L14_1
L8_1[7] = L15_1
L8_1[8] = L16_1
L9_1 = 0.3

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = "ui/tutorial/fader.layout"
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = L2_2
  L6_2 = ""
  L7_2 = nil
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.ui = L3_2
  L3_2 = A0_2.ui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = L5_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/tutorial/baloon_descr.layout"
  L7_2 = ""
  L8_2 = A0_2.ui
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.popup = L3_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayerManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.attachToLayerNode
  L5_2 = "TutorialPopups"
  L6_2 = A0_2.popup
  L6_2 = L6_2.widget
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.setProperty
  L5_2 = "TextColour"
  L6_2 = "#FFFFFF"
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.ui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "fade"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  A0_2.fader = L4_2
  L4_2 = A0_2.fader
  L4_2.alpha = 0.4
  L4_2 = A0_2.fader
  L4_2.speed = 2
  L4_2 = MyGUI
  L4_2 = L4_2.Colour
  L5_2 = "#000000"
  L4_2 = L4_2(L5_2)
  L3_2.colour = L4_2
  L3_2.alpha = 0
  L3_2.visible = false
  L4_2 = nx
  L4_2 = L4_2.FaderObject
  L4_2 = L4_2()
  A0_2.fade_object = L4_2
  L4_2 = A0_2.fade_object
  L3_2.object = L4_2
  L4_2 = A0_2.fade_object
  L5_2 = images
  L5_2 = L5_2.fader_mask
  L4_2.image = L5_2
  L4_2 = A0_2.fade_object
  L5_2 = L9_1
  L4_2.speed = L5_2
  L4_2 = A0_2.fade_object
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L4_2.rect = L5_2
  L4_2 = {}
  A0_2.dirs = L4_2
  L4_2 = ipairs
  L5_2 = L8_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.dirs
    L10_2 = A0_2.ui
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L9_2[L8_2] = L10_2
  end
  L4_2 = A0_2.ui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hole"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.hole = L4_2
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2()
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L5_2[6] = L11_2
  L5_2[7] = L12_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.ui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "pointer"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.object = L4_2
  L5_2 = L2_1
  L6_2 = A0_2.ui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pointer"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.pointer_fader = L5_2
  L5_2 = A0_2.pointer_fader
  L5_2.speed = 3
  L5_2 = L6_1.load_skeleton_animation
  L6_2 = {}
  L6_2.skelet = "/images/animations/pointer.nxa"
  L6_2.scale = 0.5
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.AddObject
  L8_2 = L5_2.container
  L6_2(L7_2, L8_2)
  L6_2 = L5_2.transform
  L7_2 = {}
  L8_2 = 320
  L9_2 = 320
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.Origin = L7_2
  A0_2.pointer = L5_2
  if A1_2 then
    L6_2 = A1_2.thread
    if L6_2 then
      goto lbl_161
    end
  end
  L6_2 = application
  L6_2 = L6_2.thread
  ::lbl_161::
  A0_2.thread = L6_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2.controller
  L6_2(L7_2, L8_2)
end

L7_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.width
  L3_2 = application
  L3_2 = L3_2.size
  L3_2 = L3_2.height
  L4_2 = A0_2.dirs
  L4_2 = L4_2.nw
  L5_2 = {}
  L6_2 = A1_2.left
  L7_2 = A1_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.nw
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.w
  L5_2 = {}
  L6_2 = 0
  L7_2 = A1_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.w
  L5_2 = {}
  L6_2 = A1_2.left
  L7_2 = A1_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.sw
  L5_2 = {}
  L6_2 = 0
  L7_2 = A1_2.bottom
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.sw
  L5_2 = {}
  L6_2 = A1_2.left
  L7_2 = A1_2.bottom
  L7_2 = L3_2 - L7_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.n
  L5_2 = {}
  L6_2 = A1_2.left
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.n
  L5_2 = {}
  L6_2 = A1_2.width
  L7_2 = A1_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.s
  L5_2 = {}
  L6_2 = A1_2.left
  L7_2 = A1_2.bottom
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.s
  L5_2 = {}
  L6_2 = A1_2.width
  L7_2 = A1_2.bottom
  L7_2 = L3_2 - L7_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.ne
  L5_2 = {}
  L6_2 = A1_2.right
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.ne
  L5_2 = {}
  L6_2 = A1_2.right
  L6_2 = L2_2 - L6_2
  L7_2 = A1_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.e
  L5_2 = {}
  L6_2 = A1_2.right
  L7_2 = A1_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.e
  L5_2 = {}
  L6_2 = A1_2.right
  L6_2 = L2_2 - L6_2
  L7_2 = A1_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.se
  L5_2 = {}
  L6_2 = A1_2.right
  L7_2 = A1_2.bottom
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.dirs
  L4_2 = L4_2.se
  L5_2 = {}
  L6_2 = A1_2.right
  L6_2 = L2_2 - L6_2
  L7_2 = A1_2.height
  L7_2 = L3_2 - L7_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L4_2 = A0_2.hole
  L5_2 = {}
  L6_2 = A1_2.left
  L7_2 = A1_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2 = A0_2.hole
  L5_2 = {}
  L6_2 = A1_2.width
  L7_2 = A1_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
end

L7_1.setup_hole_widgets = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fade_mask"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L7_1.hide_hole_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.width
  L3_2 = A1_2 - 1
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.height
  L4_2 = A1_2 - 1
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.left
  if L4_2 then
    L4_2 = A0_2.left
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = A0_2.x
  ::lbl_14::
  L5_2 = A0_2.top
  if L5_2 then
    L5_2 = A0_2.top
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = A0_2.y
  ::lbl_21::
  L6_2 = A0_2.right
  if L6_2 then
    L6_2 = A0_2.right
    if L6_2 then
      goto lbl_30
    end
  end
  L6_2 = A0_2.x
  L7_2 = A0_2.width
  L6_2 = L6_2 + L7_2
  ::lbl_30::
  L7_2 = A0_2.bottom
  if L7_2 then
    L7_2 = A0_2.bottom
    if L7_2 then
      goto lbl_39
    end
  end
  L7_2 = A0_2.y
  L8_2 = A0_2.height
  L7_2 = L7_2 + L8_2
  ::lbl_39::
  L8_2 = MyGUI
  L8_2 = L8_2.IntRect
  L9_2 = L4_2 - L2_2
  L10_2 = L5_2 - L3_2
  L11_2 = L6_2 + L2_2
  L12_2 = L7_2 + L3_2
  return L8_2(L9_2, L10_2, L11_2, L12_2)
end

L7_1.extend_rect = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = nil
  L5_2 = pcall
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A1_2.absoluteRect
    return L0_3
  end
  
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L4_2 = A1_2
    if not A2_2 then
      L6_2 = MyGUI
      L6_2 = L6_2.IntRect
      L7_2 = A1_2.left
      L8_2 = A1_2.top
      L9_2 = A1_2.right
      L10_2 = A1_2.bottom
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      A0_2._orig_hole_rect = L6_2
    end
    L6_2 = L7_1.extend_rect
    L7_2 = A0_2._orig_hole_rect
    if not L7_2 then
      L7_2 = A1_2
    end
    L8_2 = 1.15
    L6_2 = L6_2(L7_2, L8_2)
    A0_2._popup_hole_rect = L6_2
  else
    L4_2 = A1_2.absoluteRect
    A0_2._orig_hole_rect = L4_2
    L6_2 = L7_1.extend_rect
    L7_2 = L4_2
    L8_2 = 1.15
    L6_2 = L6_2(L7_2, L8_2)
    A0_2._popup_hole_rect = L6_2
  end
  L6_2 = L4_2.width
  L7_2 = L4_2.height
  if L6_2 < L7_2 then
    L8_2 = MyGUI
    L8_2 = L8_2.IntRect
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L4_2.left
    L11_2 = L7_2 - L6_2
    L11_2 = L11_2 / 2
    L10_2 = L10_2 - L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L4_2.top
    L10_2 = L10_2(L11_2)
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L4_2.right
    L13_2 = L7_2 - L6_2
    L13_2 = L13_2 / 2
    L12_2 = L12_2 + L13_2
    L11_2 = L11_2(L12_2)
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = L4_2.bottom
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L4_2 = L8_2
  else
    L8_2 = MyGUI
    L8_2 = L8_2.IntRect
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L4_2.left
    L9_2 = L9_2(L10_2)
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L4_2.top
    L12_2 = L6_2 - L7_2
    L12_2 = L12_2 / 2
    L11_2 = L11_2 - L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L4_2.right
    L11_2 = L11_2(L12_2)
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = L4_2.bottom
    L14_2 = L6_2 - L7_2
    L14_2 = L14_2 / 2
    L13_2 = L13_2 + L14_2
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L4_2 = L8_2
  end
  L8_2 = 12
  L9_2 = 62
  L10_2 = L4_2.height
  L10_2 = L10_2 / L9_2
  L11_2 = L4_2.width
  L11_2 = L11_2 / L9_2
  L12_2 = math
  L12_2 = L12_2.floor
  L13_2 = L8_2 * L10_2
  L13_2 = L13_2 + 0.5
  L12_2 = L12_2(L13_2)
  L13_2 = math
  L13_2 = L13_2.floor
  L14_2 = L8_2 * L11_2
  L14_2 = L14_2 + 0.5
  L13_2 = L13_2(L14_2)
  L14_2 = {}
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L4_2.left
  L17_2 = L13_2 * 0.5
  L16_2 = L16_2 - L17_2
  L16_2 = L16_2 + 0.5
  L15_2 = L15_2(L16_2)
  L14_2.left = L15_2
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L4_2.right
  L17_2 = L13_2 * 0.5
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + 0.5
  L15_2 = L15_2(L16_2)
  L14_2.right = L15_2
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L4_2.top
  L17_2 = L12_2 * 0.5
  L16_2 = L16_2 - L17_2
  L16_2 = L16_2 + 0.5
  L15_2 = L15_2(L16_2)
  L14_2.top = L15_2
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L4_2.bottom
  L17_2 = L12_2 * 0.5
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + 0.5
  L15_2 = L15_2(L16_2)
  L14_2.bottom = L15_2
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L4_2.height
  L16_2 = L16_2 + L12_2
  L16_2 = L16_2 + 0.5
  L15_2 = L15_2(L16_2)
  L14_2.height = L15_2
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L4_2.width
  L16_2 = L16_2 + L13_2
  L16_2 = L16_2 + 0.5
  L15_2 = L15_2(L16_2)
  L14_2.width = L15_2
  if not A2_2 then
    L16_2 = A0_2
    L15_2 = A0_2.setup_hole_widgets
    L17_2 = A0_2._orig_hole_rect
    L15_2(L16_2, L17_2)
  end
  L16_2 = A0_2
  L15_2 = A0_2.show_hole
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
  L16_2 = A0_2
  L15_2 = A0_2.show_pointer
  L17_2 = A3_2 or L17_2
  if not A3_2 then
    L17_2 = L14_2
  end
  L15_2(L16_2, L17_2)
  A0_2._hole_rect = L14_2
end

L7_1.align_hole = L10_1

function L10_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if not A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.align_hole
    L4_2 = MyGUI
    L4_2 = L4_2.IntRect
    L5_2 = 0
    L6_2 = 0
    L7_2 = 0
    L8_2 = 0
    L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  else
    L2_2 = L4_1.get_view
    L3_2 = A1_2
    L4_2, L5_2, L6_2, L7_2, L8_2 = ...
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    A0_2._focus = L2_2
    L2_2 = A0_2._focus
    L2_2 = L2_2.absoluteRect
    L4_2 = A0_2
    L3_2 = A0_2.align_hole
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L7_1.show = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._orig_hole_rect
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.align_hole
  L4_2 = L7_1.extend_rect
  L5_2 = A0_2._orig_hole_rect
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L7_1.scale_hole = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  if not A1_2 then
    A1_2 = A0_2._hole_rect
  end
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
  L2_2 = 50
  L3_2 = A0_2.fade_object
  L4_2 = {}
  L5_2 = A1_2.left
  L5_2 = L5_2 - L2_2
  L6_2 = A1_2.top
  L6_2 = L6_2 - L2_2
  L7_2 = A1_2.width
  L8_2 = L2_2 * 2
  L7_2 = L7_2 + L8_2
  L8_2 = A1_2.height
  L9_2 = L2_2 * 2
  L8_2 = L8_2 + L9_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L3_2.rect = L4_2
  L3_2 = A0_2.fade_object
  L4_2 = {}
  L5_2 = A1_2.left
  L6_2 = A1_2.top
  L7_2 = A1_2.width
  L8_2 = A1_2.height
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L3_2.target_rect = L4_2
end

L7_1.show_hole = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L7_1.hide_hole = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pointer
  L4_2 = A1_2.absoluteRect
  L2_2(L3_2, L4_2)
end

L7_1.show_pointer_on_widget = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    A1_2 = A0_2._orig_hole_rect
  end
  L2_2 = {}
  L3_2 = A1_2.left
  L4_2 = A1_2.width
  L4_2 = L4_2 * 0.5
  L3_2 = L3_2 + L4_2
  L4_2 = A1_2.top
  L5_2 = A1_2.height
  L5_2 = L5_2 * 0.5
  L4_2 = L4_2 + L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.pointer_pos = L2_2
  L2_2 = A0_2.pointer
  L2_2 = L2_2.transform
  L3_2 = A0_2.pointer_pos
  L2_2.Translate = L3_2
  L2_2 = nil
  L3_2 = A0_2.pointer_pos
  L3_2 = L3_2[2]
  if 160 < L3_2 then
    L2_2 = "Top"
  else
    L2_2 = "Back"
  end
  L3_2 = A0_2.pointer_pos
  L3_2 = L3_2[1]
  if 240 < L3_2 then
    L3_2 = L2_2
    L4_2 = "_Left"
    L2_2 = L3_2 .. L4_2
  else
    L3_2 = L2_2
    L4_2 = "_Right"
    L2_2 = L3_2 .. L4_2
  end
  L3_2 = A0_2.pointer
  L3_2 = L3_2.data
  L4_2 = L3_2
  L3_2 = L3_2.SetMix
  L5_2 = L2_2
  L6_2 = "Loop"
  L7_2 = 0
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2.pointer
  L3_2 = L3_2.data
  L4_2 = L3_2
  L3_2 = L3_2.SetMix
  L5_2 = "Loop"
  L6_2 = L2_2
  L7_2 = 0
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2.pointer
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = L2_2
  L6_2 = 1
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.pointer
  L3_2 = L3_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.AddAnimation
  L5_2 = "Loop"
  L6_2 = 0
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.pointer_fader
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L7_1.show_pointer = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.pointer_fader
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L7_1.hide_pointer = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.pointer_fader
  L1_2 = L1_2.widget
  L1_2.visible = false
end

L7_1.force_hide_pointer = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.align_hole
  L4_2 = MyGUI
  L4_2 = L4_2.IntRect
  L5_2 = A1_2.x
  if not L5_2 then
    L5_2 = A1_2[1]
  end
  L6_2 = A1_2.y
  if not L6_2 then
    L6_2 = A1_2[2]
  end
  L7_2 = A1_2.x
  if not L7_2 then
    L7_2 = A1_2[1]
  end
  L8_2 = A1_2.width
  if not L8_2 then
    L8_2 = A1_2[3]
  end
  L7_2 = L7_2 + L8_2
  L8_2 = A1_2.y
  if not L8_2 then
    L8_2 = A1_2[2]
  end
  L9_2 = A1_2.height
  if not L9_2 then
    L9_2 = A1_2[4]
  end
  L8_2 = L8_2 + L9_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end

L7_1.show_rect = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.show_and_wait
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["tutorial.hint"]
  L3_2.caption = L4_2
  L3_2.text = A1_2
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.NEXT
  L4_2.text = L5_2
  L3_2.ok = L4_2
  L2_2(L3_2)
end

L7_1.show_message = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.top
  L2_2 = A0_2.height
  L2_2 = L2_2 / 2
  L1_2 = L1_2 + L2_2
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L2_2 = L2_2 / 2
  if L1_2 < L2_2 then
    L2_2 = "bottom"
    return L2_2
  else
    L2_2 = "top"
    return L2_2
  end
end

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2
  if not A5_2 or not A3_2 then
    A3_2 = A0_2._popup_hole_rect
  end
  if not A2_2 then
    L6_2 = L10_1
    L7_2 = A3_2
    L6_2 = L6_2(L7_2)
    A2_2 = L6_2
  end
  L6_2 = A0_2.popup
  L7_2 = L6_2
  L6_2 = L6_2.align
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2.center = false
  L7_2 = A0_2.popup
  L8_2 = L7_2
  L7_2 = L7_2.show
  L9_2 = L6_2
  L10_2 = A1_2
  L7_2(L8_2, L9_2, L10_2)
end

L7_1.show_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L7_1.hide_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  while true do
    L1_2 = A0_2.fade_object
    L1_2 = L1_2.complete
    if L1_2 then
      L1_2 = A0_2.fader
      L2_2 = L1_2
      L1_2 = L1_2.completed
      L1_2 = L1_2(L2_2)
      if L1_2 then
        break
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L7_1.wait_hole = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  L2_2 = L1_2
  L1_2 = L1_2.wait_animation
  L1_2(L2_2)
end

L7_1.wait_popup = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_hole_widgets
  L3_2 = MyGUI
  L3_2 = L3_2.IntRect
  L4_2 = 0
  L5_2 = 0
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.height
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.hide_pointer
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.hide_popup
  L1_2(L2_2)
end

L7_1.hide = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.hide
  L1_2(L2_2)
  L1_2 = A0_2.pointer
  L1_2 = L1_2.controller
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.RemoveThread
    L3_2 = A0_2.pointer
    L3_2 = L3_2.controller
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.pointer
    L1_2.controller = nil
  end
  L1_2 = A0_2.ui
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.ui
    L1_2(L2_2, L3_2)
    A0_2.ui = nil
  end
end

L7_1.close = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.popup
  L3_2 = L2_2
  L2_2 = L2_2.realign
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L7_1.realign_popup = L11_1
return L7_1
