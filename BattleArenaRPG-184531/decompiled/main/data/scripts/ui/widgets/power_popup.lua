local L0_192582, L2_192584 = require, "utils.common"
L0_192582 = L0_192582(L2_192584)
L2_192584 = L0_192582.class
local L3_192585 = require("ui.widgets.widget")
L2_192584 = L2_192584(L3_192585, require("ui.widgets.widget"))

function L3_192585(A0_192586, A1_192587)
  local L2_192588
  L2_192588 = A1_192587.is_player
  if L2_192588 then
    L2_192588 = "blue_panel"
    if L2_192588 then
      goto lbl_8
    end
  end
  L2_192588 = "red_panel"
  ::lbl_8::
  A0_192586._bg_up = L0_192582.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.isometric_tutorial[L2_192588 .. "_up"]
  })
  A0_192586._bg_dwn_l = L0_192582.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.isometric_tutorial[L2_192588 .. "_dwn_l"]
  })
  local L8_192594 = L0_192582.new, {
    Sandbox.ColorizedSpriteBox(),
    Image = images.isometric_tutorial[L2_192588 .. "_dwn_r"]
  }, Sandbox.ColorizedSpriteBox(), images.isometric_tutorial, L2_192588 .. "_dwn_r"
  L8_192594 = L8_192594({
    Sandbox.ColorizedSpriteBox(),
    Image = images.isometric_tutorial[L2_192588 .. "_dwn_r"]
  })
  A0_192586._bg_dwn_r = L8_192594
  L8_192594 = L1_192583.baseclass
  L8_192594 = L8_192594._init
  L8_192594(A0_192586, A1_192587)
  L8_192594 = A0_192586._root
  L8_192594 = L8_192594.AddObject
  L8_192594(L8_192594, A0_192586._bg_up)
  L8_192594 = A0_192586._root
  L8_192594 = L8_192594.AddObject
  L8_192594(L8_192594, A0_192586._bg_dwn_l)
  L8_192594 = A0_192586._root
  L8_192594 = L8_192594.AddObject
  local L4_192590 = L8_192594, A0_192586._bg_dwn_r
  L8_192594(L4_192590, A0_192586._bg_dwn_r)
  local L5_192591 = A0_192586._bg_dwn_r
end

L2_192584._init = L3_192585

function L3_192585(A0_192595, A1_192596)
  local L5_192600, L6_192601 = L1_192583.baseclass.set_size, nil
  L6_192601 = A0_192595
  L5_192600(L6_192601, A1_192596)
  L5_192600 = math
  L5_192600 = L5_192600.ceil
  L6_192601 = A0_192595._width
  L6_192601 = L6_192601 / 2
  L5_192600 = L5_192600(L6_192601)
  L6_192601 = A0_192595._bg_up
  L6_192601.Pos = {
    -L5_192600,
    -A0_192595._height
  }
  L6_192601 = A0_192595._bg_up
  L6_192601.Size = {
    A0_192595._width,
    A0_192595._height - 20
  }
  L6_192601 = A0_192595._bg_dwn_l
  L6_192601.Pos = {
    -L5_192600,
    -20
  }
  L6_192601 = A0_192595._bg_dwn_r
  L6_192601.Pos = {0, -20}
  L6_192601 = A0_192595._bg_dwn_l
  L6_192601.Size = {L5_192600, 20}
  L6_192601 = A0_192595._bg_dwn_r
  L6_192601.Size = {
    A0_192595._width - L5_192600,
    20
  }
end

L2_192584.set_size = L3_192585
return L2_192584
