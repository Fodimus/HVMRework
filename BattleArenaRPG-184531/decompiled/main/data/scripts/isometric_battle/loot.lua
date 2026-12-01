local L0_99652, L4_99656, L6_99658, L7_99659 = require, "utils.common", nil, nil
L0_99652 = L0_99652(L4_99656)
L4_99656 = require
L6_99658 = "ui.item_cell"
L4_99656 = L4_99656(L6_99658)
L6_99658 = require
L7_99659 = "battle.popups"
L6_99658 = L6_99658(L7_99659)
L7_99659 = Sandbox
L7_99659 = L7_99659.Vector2f
local L5_99657 = require("utils.animation"), L0_99652.class()
L0_99652.class()._init = function(A0_99666, A1_99667, A2_99668)
  A0_99666.terminated = false
  A0_99666.timeout = 5
  A0_99666.root = Sandbox.Container()
  local L3_99669, L4_99670 = A0_99666.root:GetTransformModificator(), A0_99666.root
  A0_99666.pos_transform = L3_99669
  L3_99669 = A0_99666.pos_transform
  L3_99669.Translate = A1_99667
  L3_99669 = A2_99668 or 1
  A0_99666.ui_scale = L3_99669
end
local L8_99660 = L0_99652.class(), {}, {
  red = Sandbox.Color.FromString("ff1010"),
  red_light = Sandbox.Color.FromString("ff8080"),
  blue = Sandbox.Color.FromString("0000ff"),
  green = Sandbox.Color.FromString("00ff00"),
  yellow = Sandbox.Color.FromString("ffff10"),
  yellow_light = Sandbox.Color.FromString("ffffC6"),
  orange = Sandbox.Color.FromString("777700"),
  gold = Sandbox.Color.FromString("ffff00"),
  white = Sandbox.Color.FromString("ffffff")
}, L7_99659, 0
local L9_99661 = {}, {
  red = Sandbox.Color.FromString("ff1010"),
  red_light = Sandbox.Color.FromString("ff8080"),
  blue = Sandbox.Color.FromString("0000ff"),
  green = Sandbox.Color.FromString("00ff00"),
  yellow = Sandbox.Color.FromString("ffff10"),
  yellow_light = Sandbox.Color.FromString("ffffC6"),
  orange = Sandbox.Color.FromString("777700"),
  gold = Sandbox.Color.FromString("ffff00"),
  white = Sandbox.Color.FromString("ffffff")
}, L7_99659(0, 0), L7_99659, 0
local L10_99662 = {
  red = Sandbox.Color.FromString("ff1010"),
  red_light = Sandbox.Color.FromString("ff8080"),
  blue = Sandbox.Color.FromString("0000ff"),
  green = Sandbox.Color.FromString("00ff00"),
  yellow = Sandbox.Color.FromString("ffff10"),
  yellow_light = Sandbox.Color.FromString("ffffC6"),
  orange = Sandbox.Color.FromString("777700"),
  gold = Sandbox.Color.FromString("ffff00"),
  white = Sandbox.Color.FromString("ffffff")
}, L7_99659(0, 0), L7_99659(0, -45), L7_99659, 0
local L11_99663 = L7_99659(0, 0), L7_99659(0, -45), L7_99659(0, -75), L7_99659, 0
local L12_99664 = L7_99659(0, -45), L7_99659(0, -75), L7_99659, 0, -90
local L13_99665 = L7_99659(0, -75), L7_99659(0, -90)

function L8_99660.drop(A0_99671, A1_99672, A2_99673, A3_99674, A4_99675)
  local L5_99676
  A0_99671.timeout = nil
  local L5_99676, L6_99677, L21_99692, L22_99693 = A0_99671.dropped, nil, nil, nil
  if L5_99676 then
    return
  end
  L5_99676 = A3_99674 or {}
  L6_99677 = L2_99654.get_text_config
  L21_99692 = nil
  L22_99693 = L5_99676.color
  if L22_99693 then
    L22_99693 = L5_99676.color
    L22_99693 = L7_99659[L22_99693]
    if L22_99693 then
      goto lbl_19
    end
  end
  L22_99693 = L7_99659.white
  ::lbl_19::
  L6_99677 = L6_99677(L21_99692, L22_99693)
  L21_99692 = fonts
  L21_99692 = L21_99692.main_10_ol
  L22_99693 = L0_99652.new
  local L10_99681 = {
    Sandbox.TextBox(),
    Font = L21_99692
  }
  L10_99681.Align = Sandbox.FontAlign.ALIGN_RIGHT
  L10_99681.DrawAttributes = L6_99677
  L10_99681.Text = L5_99676.text
  L22_99693 = L22_99693(L10_99681)
  L10_99681 = L22_99693.Width
  local L11_99682 = L22_99693.Size.h, Sandbox.Container()
  local L14_99685 = Sandbox.Container(), Sandbox.Container():AddObject(L22_99693)
  local L13_99684 = L14_99685:GetTransformModificator()
  L13_99684.Scale = A0_99671.ui_scale
  L13_99684.Translate = L3_99655(-L5_99676.image.Width / 2 + 20, -10)
  local L15_99686 = L5_99676.image, L0_99652.new({
    Sandbox.ColorizedSprite(),
    Image = L5_99676.image
  }), Sandbox.Container()
  Sandbox.Container():GetTransformModificator().TranslateX = L15_99686.Width / 2
  local L16_99687 = L0_99652.new({
    Sandbox.ColorizedSprite(),
    Image = L5_99676.image
  }), Sandbox.Container(), Sandbox.Container()
  local L17_99688, L18_99689 = Sandbox.Container(), Sandbox.Container(), Sandbox.Container():GetTransformModificator()
  local L19_99690, L20_99691 = Sandbox.Container():GetTransformModificator(), Sandbox.ControllerAlpha
  L20_99691 = L20_99691(L18_99689:GetColorModificator())
  local L23_99694 = 1
  local L26_99697 = 0.6
  local L28_99699 = 0
  A0_99671.root.Scale = 1
  A0_99671.dropped = true
end

return L8_99660
