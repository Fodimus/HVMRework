local L0_192502, L2_192504 = require, "utils.common"
L0_192502 = L0_192502(L2_192504)
L2_192504 = L0_192502.class
local L3_192505 = require("ui.widgets.widget")
L2_192504 = L2_192504(L3_192505, require("ui.widgets.widget"))

function L3_192505(A0_192506, A1_192507)
  A0_192506._bg = L0_192502.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.isometric_tutorial.red_circe
  })
  A0_192506._blades = L0_192502.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.isometric_tutorial.blades
  })
  local L2_192508 = Sandbox.TextDrawAttributes()
  L2_192508:SetPassColor("Outline", Sandbox.Color(0, 0, 0, 0.75))
  local L6_192512 = L2_192508.SetPassColor, L2_192508, "Shadow", Sandbox.Color, 0
  local L7_192513 = L2_192508, "Shadow", Sandbox.Color, 0, 0
  local L8_192514 = "Shadow", Sandbox.Color, 0, 0, 0
  local L9_192515 = Sandbox.Color, 0, 0, 0, 0.75
  local L9_192515, L10_192516 = L9_192515(0, 0, 0, 0.75)
  L6_192512(L7_192513, L8_192514, L9_192515, L10_192516, L9_192515(0, 0, 0, 0.75))
  L6_192512 = L1_192503.baseclass
  L6_192512 = L6_192512._init
  L7_192513 = A0_192506
  L8_192514 = A1_192507
  L6_192512(L7_192513, L8_192514)
  L6_192512 = A0_192506._root
  L7_192513 = L6_192512
  L6_192512 = L6_192512.AddObject
  L8_192514 = A0_192506._bg
  L6_192512(L7_192513, L8_192514)
  L6_192512 = A0_192506._root
  L7_192513 = L6_192512
  L6_192512 = L6_192512.AddObject
  L8_192514 = A0_192506._blades
  L6_192512(L7_192513, L8_192514)
end

L2_192504._init = L3_192505

function L3_192505(A0_192517, A1_192518)
  local L5_192522, L6_192523, L7_192524 = L1_192503.baseclass.set_size, nil, nil
  L6_192523 = A0_192517
  L7_192524 = A1_192518
  L5_192522(L6_192523, L7_192524)
  L5_192522 = math
  L5_192522 = L5_192522.ceil
  L6_192523 = A0_192517._width
  L6_192523 = L6_192523 * 0.5
  L5_192522 = L5_192522(L6_192523)
  L6_192523 = math
  L6_192523 = L6_192523.ceil
  L7_192524 = A0_192517._height
  L7_192524 = L7_192524 * 0.5
  L6_192523 = L6_192523(L7_192524)
  L7_192524 = A0_192517._bg
  L7_192524.Pos = {
    -L5_192522,
    -L6_192523
  }
  L7_192524 = A0_192517._bg
  L7_192524.Size = {
    A0_192517._width,
    A0_192517._height
  }
  L7_192524 = A0_192517._blades
  L7_192524.Pos = {
    -L5_192522 * 0.7,
    -L6_192523 * 0.7
  }
  L7_192524 = A0_192517._blades
  L7_192524.Size = {
    A0_192517._width * 0.7,
    A0_192517._height * 0.7
  }
end

L2_192504.set_size = L3_192505
return L2_192504
