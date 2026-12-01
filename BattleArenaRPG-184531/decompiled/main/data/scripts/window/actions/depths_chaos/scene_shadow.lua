local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.alpha_fade"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "isometric_battle.pointer"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()
L4_1 = {}
L5_1 = "nw"
L6_1 = "n"
L7_1 = "ne"
L8_1 = "w"
L9_1 = "e"
L10_1 = "sw"
L11_1 = "s"
L12_1 = "se"
L4_1[1] = L5_1
L4_1[2] = L6_1
L4_1[3] = L7_1
L4_1[4] = L8_1
L4_1[5] = L9_1
L4_1[6] = L10_1
L4_1[7] = L11_1
L4_1[8] = L12_1
L5_1 = 0
L6_1 = 0.9

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = "ui/actions/depths_chaos/scene_shadow.layout"
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = L1_2
  L5_2 = ""
  L6_2 = nil
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2.ui = L2_2
  L2_2 = A0_2.ui
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.size = L3_2
  L2_2 = A0_2.ui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "fade"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  A0_2.fader = L3_2
  L3_2 = A0_2.fader
  L3_2.alpha = 0.7
  L3_2 = A0_2.fader
  L3_2.speed = 2
  L3_2 = MyGUI
  L3_2 = L3_2.Colour
  L4_2 = "#000000"
  L3_2 = L3_2(L4_2)
  L2_2.colour = L3_2
  L2_2.alpha = 0
  L2_2.visible = false
  L3_2 = nx
  L3_2 = L3_2.FaderObject
  L3_2 = L3_2()
  A0_2.fade_object = L3_2
  L3_2 = A0_2.fade_object
  L2_2.object = L3_2
  L3_2 = images
  L3_2 = L3_2.fader_mask
  L5_2 = L3_2
  L4_2 = L3_2.Clone
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.fade_object
  L5_2.image = L4_2
  L5_2 = A0_2.fade_object
  L6_2 = L5_1
  L5_2.speed = L6_2
  L5_2 = A0_2.fade_object
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.width
  L10_2 = application
  L10_2 = L10_2.size
  L10_2 = L10_2.height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L5_2.rect = L6_2
  L5_2 = {}
  A0_2.dirs = L5_2
  L5_2 = ipairs
  L6_2 = L4_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.ui
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.inheritsPick = true
    L11_2 = A0_2.dirs
    L11_2[L9_2] = L10_2
  end
  L5_2 = A0_2.ui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hole"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.hole = L5_2
end

L3_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "fade_mask"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L3_1.hide_hole_widget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.align_hole
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.show = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_hole_widgets
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.show_hole
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._hole_rect = A1_2
end

L3_1.align_hole = L7_1

function L7_1(A0_2, A1_2)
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

L3_1.setup_hole_widgets = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    A1_2 = A0_2._hole_rect
  end
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
  L2_2 = A0_2.fader
  L2_2 = L2_2.widget
  L2_2.inheritsPick = true
  L2_2 = A0_2.fade_object
  L3_2 = {}
  L4_2 = A1_2.left
  L5_2 = A1_2.top
  L6_2 = A1_2.width
  L7_2 = A1_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L2_2.rect = L3_2
  L2_2 = A0_2.fade_object
  L3_2 = {}
  L4_2 = A1_2.left
  L5_2 = A1_2.top
  L6_2 = A1_2.width
  L7_2 = A1_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L2_2.target_rect = L3_2
end

L3_1.show_hole = L7_1

function L7_1(A0_2)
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
end

L3_1.hide = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.hide
  L1_2(L2_2)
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

L3_1.close = L7_1
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2)
  A0_2.scene = A1_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L3_1
  L1_2 = L1_2()
  A0_2.fader = L1_2
end

L7_1.init_fader_class = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.init_fader_class
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_hole_position
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.show
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.scene
  L2_2 = L2_2.battle
  if L2_2 then
    L2_2 = L2_1
    L3_2 = A0_2.scene
    L4_2 = 0.3
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._pointer = L2_2
    L2_2 = Sandbox
    L2_2 = L2_2.ContainerBlend
    L2_2 = L2_2()
    L3_2 = A0_2.fader
    L3_2 = L3_2.ui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "pointer"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.object = L2_2
    L4_2 = L2_2
    L3_2 = L2_2.AddObject
    L5_2 = A0_2._pointer
    L5_2 = L5_2.root
    L3_2(L4_2, L5_2)
    A0_2.overlap_scene = L2_2
  end
end

L7_1.show = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.overlap_scene
  return L1_2
end

L7_1.get_overlap_scene = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = application
  L1_2 = L1_2.size
  L1_2 = L1_2.width
  L2_2 = application
  L2_2 = L2_2.size
  L2_2 = L2_2.height
  L3_2 = L6_1
  L3_2 = L1_2 * L3_2
  L4_2 = L6_1
  L4_2 = L2_2 * L4_2
  L5_2 = L1_2 - L3_2
  L5_2 = L5_2 * 0.5
  L6_2 = L2_2 - L4_2
  L6_2 = L6_2 * 0.5
  L7_2 = {}
  L7_2.width = L3_2
  L7_2.height = L4_2
  L7_2.left = L5_2
  L7_2.top = L6_2
  L8_2 = L5_2 + L3_2
  L7_2.right = L8_2
  L8_2 = L6_2 + L4_2
  L7_2.bottom = L8_2
  return L7_2
end

L7_1.get_hole_position = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._pointer
  if L2_2 then
    L2_2 = A0_2._pointer
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L7_1.update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.fader
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_hole_position
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2.fader
      L3_2 = L2_2
      L2_2 = L2_2.align_hole
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    end
  end
end

L7_1.on_screen_resize = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  if L1_2 then
    L1_2 = A0_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L7_1.on_close = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._pointer
  if L1_2 then
    L1_2 = A0_2._pointer
    L2_2 = L1_2
    L1_2 = L1_2.show_anim
    L3_2 = 1.5
    L1_2(L2_2, L3_2)
  end
end

L7_1.anim_pointer = L8_1
return L7_1
