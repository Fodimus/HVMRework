local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L2_1 = require
L3_1 = "ui.widgets.widget"
L2_1, L3_1, L4_1, L5_1 = L2_1(L3_1)
L1_1 = L1_1(L2_1, L3_1, L4_1, L5_1)
L2_1 = 0.6
L3_1 = 0.45
L4_1 = 0.8

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = "blue_panel_frame"
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedSpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.isometric_tutorial
  L7_2 = L2_2
  L8_2 = "_up"
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L4_2.Image = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._bg_up = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedSpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.isometric_tutorial
  L7_2 = L2_2
  L8_2 = "_center"
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L4_2.Image = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._bg_center = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedSpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.isometric_tutorial
  L7_2 = L2_2
  L8_2 = "_dwn_l"
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L4_2.Image = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._bg_dwn_l = L3_2
  L3_2 = L0_1.new
  L4_2 = {}
  L5_2 = Sandbox
  L5_2 = L5_2.ColorizedSpriteBox
  L5_2 = L5_2()
  L6_2 = images
  L6_2 = L6_2.isometric_tutorial
  L7_2 = L2_2
  L8_2 = "_dwn_r"
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L4_2.Image = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2._bg_dwn_r = L3_2
  L3_2 = {}
  L4_2 = A1_2.text
  L3_2.text = L4_2
  L4_2 = fonts
  L4_2 = L4_2.main_10_ol
  L3_2.font = L4_2
  L4_2 = A1_2.scale
  if not L4_2 then
    L4_2 = 1
  end
  A0_2._scale = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.create_label
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._up_lbl = L4_2
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  A0_2._label = L4_2
  L4_2 = A0_2._label
  L5_2 = L2_1
  L4_2.Scale = L5_2
  L4_2 = A0_2._label
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = A0_2._up_lbl
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = A1_2.text2
  L4_2.text = L5_2
  L5_2 = fonts
  L5_2 = L5_2.ng_main_17_ol
  L4_2.font = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.create_label
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2._lbl = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerBlend
  L5_2 = L5_2()
  A0_2._label_2 = L5_2
  L5_2 = A0_2._label_2
  L6_2 = L2_1
  L5_2.Scale = L6_2
  L5_2 = A0_2._label_2
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = A0_2._lbl
  L5_2(L6_2, L7_2)
  L5_2 = L0_1.new
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.SpriteBox
  L7_2 = L7_2()
  L8_2 = A1_2.image
  L6_2.Image = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  A0_2._sprite = L5_2
  L6_2 = A1_2.image_ratio
  if not L6_2 then
    L6_2 = L4_1
  end
  A0_2._sprite_ratio = L6_2
  L6_2 = L1_1.baseclass
  L6_2 = L6_2._init
  L7_2 = A0_2
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  A0_2._bg = L6_2
  L6_2 = A0_2._bg
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._bg_up
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._bg
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._bg_center
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._bg
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._bg_dwn_l
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._bg
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._bg_dwn_r
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._bg
  L7_2 = L3_1
  L6_2.Scale = L7_2
  L6_2 = A0_2._root
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._bg
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._bg
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._root
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._label
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._root
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = A0_2._label_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._root
  L7_2 = L6_2
  L6_2 = L6_2.GetColorModificator
  L6_2 = L6_2(L7_2)
  A0_2.cm = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerAlpha
  L7_2 = A0_2.cm
  L6_2 = L6_2(L7_2)
  A0_2.alpha_ctr = L6_2
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Processor
  L8_2 = L8_2()
  L9_2 = A0_2.alpha_ctr
  L7_2.Controller = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  A0_2.alpha_pr = L6_2
end

L1_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L1_1.baseclass
  L2_2 = L2_2.set_size
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._sprite_ratio
  L3_2 = math
  L3_2 = L3_2.ceil
  L4_2 = A0_2._width
  L4_2 = L4_2 / 2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._bg_up
  L5_2 = {}
  L6_2 = -L3_2
  L7_2 = A0_2._height
  L7_2 = -L7_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L4_2 = A0_2._bg_up
  L5_2 = {}
  L6_2 = A0_2._width
  L7_2 = 10
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Size = L5_2
  L4_2 = A0_2._bg_center
  L5_2 = {}
  L6_2 = -L3_2
  L7_2 = A0_2._height
  L7_2 = -L7_2
  L7_2 = L7_2 + 10
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L4_2 = A0_2._bg_center
  L5_2 = {}
  L6_2 = A0_2._width
  L7_2 = A0_2._height
  L7_2 = L7_2 - 10
  L7_2 = L7_2 - 20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Size = L5_2
  L4_2 = A0_2._bg_dwn_l
  L5_2 = {}
  L6_2 = -L3_2
  L7_2 = -20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L4_2 = A0_2._bg_dwn_r
  L5_2 = {}
  L6_2 = 0
  L7_2 = -20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Pos = L5_2
  L4_2 = A0_2._bg_dwn_l
  L5_2 = {}
  L6_2 = L3_2
  L7_2 = 20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Size = L5_2
  L4_2 = A0_2._bg_dwn_r
  L5_2 = {}
  L6_2 = A0_2._width
  L6_2 = L6_2 - L3_2
  L7_2 = 20
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Size = L5_2
  L4_2 = A0_2._sprite
  L4_2 = L4_2.Image
  L4_2 = L4_2.Width
  L5_2 = A0_2._sprite
  L5_2 = L5_2.Image
  L5_2 = L5_2.Height
  L4_2 = L4_2 / L5_2
  L5_2 = A0_2._sprite
  L6_2 = {}
  L7_2 = -L3_2
  L7_2 = L7_2 * L2_2
  L8_2 = A0_2._height
  L8_2 = -L8_2
  L8_2 = L8_2 / 2
  L9_2 = L3_2 * L2_2
  L9_2 = L9_2 / L4_2
  L8_2 = L8_2 - L9_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Pos = L6_2
  L5_2 = A0_2._sprite
  L6_2 = {}
  L7_2 = A0_2._width
  L7_2 = L7_2 * L2_2
  L8_2 = A0_2._width
  L8_2 = L8_2 * L2_2
  L8_2 = L8_2 / L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Size = L6_2
  L5_2 = A0_2._label
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = 0
  L8_2 = A0_2._height
  L8_2 = -L8_2
  L9_2 = L3_1
  L8_2 = L8_2 * L9_2
  L8_2 = L8_2 + 2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
  L6_2 = A0_2._label_2
  L7_2 = L6_2
  L6_2 = L6_2.GetTransformModificator
  L6_2 = L6_2(L7_2)
  L5_2 = L6_2
  L6_2 = {}
  L7_2 = 0
  L8_2 = L3_1
  L8_2 = -32 * L8_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Translate = L6_2
end

L1_1.set_size = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._lbl
  L2_2.Text = A1_2
  L2_2 = A0_2._lbl
  L2_2 = L2_2.Size
  L2_2 = L2_2.w
  L2_2 = L2_2 + 20
  L3_2 = A0_2._width
  if L2_2 > L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_size
    L5_2 = {}
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    L7_2 = A0_2._height
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2(L4_2, L5_2)
  end
end

L1_1.set_text = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = Sandbox
  L4_2 = L4_2.TextBox
  L4_2 = L4_2()
  L5_2 = A1_2.font
  if not L5_2 then
    L5_2 = fonts
    L5_2 = L5_2.ng_main_17_ol
  end
  L3_2.Font = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.FontAlign
  L5_2 = L5_2.ALIGN_CENTER
  L3_2.Align = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = Sandbox
  L3_2 = L3_2.TextDrawAttributes
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.SetPassColor
  L6_2 = "Outline"
  L7_2 = Sandbox
  L7_2 = L7_2.Color
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0.75
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L3_2
  L4_2 = L3_2.SetPassColor
  L6_2 = "Shadow"
  L7_2 = Sandbox
  L7_2 = L7_2.Color
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = 0.75
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L2_2.DrawAttributes = L3_2
  L4_2 = A1_2.text
  L2_2.Text = L4_2
  return L2_2
end

L1_1.create_label = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = 0.5
  L3_2 = 0
  L4_2 = A1_2
  while true do
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2 = L5_2()
    L3_2 = L3_2 + L5_2
    if L2_2 <= L3_2 then
      L3_2 = L2_2
    end
    L6_2 = math
    L6_2 = L6_2.floor
    L7_2 = L4_2 * L3_2
    L7_2 = L7_2 / L2_2
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.set_text
    L9_2 = L6_2
    L10_2 = "/"
    L11_2 = A1_2
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2(L8_2, L9_2)
    if L2_2 <= L3_2 then
      break
    end
  end
end

L1_1.change_progress = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.cm
  L1_2.Alpha = 0
end

L1_1.do_hide = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.alpha_ctr
  L3_2 = A0_2.cm
  L3_2 = L3_2.Alpha
  L2_2.Begin = L3_2
  L2_2 = A0_2.alpha_ctr
  L3_2 = A1_2.alpha
  L2_2.End = L3_2
  L2_2 = A0_2.alpha_pr
  L3_2 = A1_2.time
  L2_2.Time = L3_2
  L2_2 = A0_2.alpha_pr
  L3_2 = L2_2
  L2_2 = L2_2.Stop
  L2_2(L3_2)
  L2_2 = A0_2.alpha_pr
  L3_2 = L2_2
  L2_2 = L2_2.Start
  L2_2(L3_2)
  L2_2 = A1_2.thread
  if not L2_2 then
    L2_2 = A0_2.thread
  end
  L4_2 = L2_2
  L3_2 = L2_2.AddThread
  L5_2 = A0_2.alpha_pr
  L3_2(L4_2, L5_2)
end

L1_1.make_visible = L5_1
return L1_1
