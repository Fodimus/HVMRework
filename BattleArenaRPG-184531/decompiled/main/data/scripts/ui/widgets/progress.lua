local L0_192602, L2_192604 = require, "utils.common"
L0_192602 = L0_192602(L2_192604)
L2_192604 = L0_192602.class
local L3_192605 = require("ui.widgets.widget")
L2_192604 = L2_192604(L3_192605, require("ui.widgets.widget"))

function L3_192605(A0_192606, A1_192607)
  A0_192606._bg = L0_192602.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.progress_bg,
    Size = {
      A0_192606._width,
      A0_192606._height
    }
  })
  A0_192606._fg = L0_192602.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.progress_fg_mask,
    Size = {
      0,
      A0_192606._height
    }
  })
  local L5_192611 = L0_192602.new, {
    L7_192613,
    Image = images.progress_fg_overlay
  }, Sandbox.ColorizedSpriteBox(), {
    0,
    A0_192606._height
  }, 0
  local L6_192612 = {
    L7_192613,
    Image = images.progress_fg_overlay
  }, Sandbox.ColorizedSpriteBox(), {
    0,
    A0_192606._height
  }, 0, A0_192606._height
  local L7_192613 = Sandbox.ColorizedSpriteBox()
  L6_192612.Size = {
    0,
    A0_192606._height
  }
  L5_192611 = L5_192611(L6_192612)
  A0_192606._hl = L5_192611
  A0_192606._progress = 0
  L5_192611 = L1_192603.baseclass
  L5_192611 = L5_192611._init
  L6_192612 = A0_192606
  L7_192613 = A1_192607
  L5_192611(L6_192612, L7_192613)
  L5_192611 = A0_192606._root
  L6_192612 = L5_192611
  L5_192611 = L5_192611.AddObject
  L7_192613 = A0_192606._bg
  L5_192611(L6_192612, L7_192613)
  L5_192611 = A0_192606._root
  L6_192612 = L5_192611
  L5_192611 = L5_192611.AddObject
  L7_192613 = A0_192606._fg
  L5_192611(L6_192612, L7_192613)
  L5_192611 = A0_192606._root
  L6_192612 = L5_192611
  L5_192611 = L5_192611.AddObject
  L7_192613 = A0_192606._hl
  L5_192611(L6_192612, L7_192613)
  L5_192611 = A1_192607.color
  if L5_192611 then
    L6_192612 = A0_192606
    L5_192611 = A0_192606.set_color
    L7_192613 = A1_192607.color
    L5_192611(L6_192612, L7_192613)
  end
end

L2_192604._init = L3_192605

function L3_192605(A0_192614, A1_192615)
  local L2_192616
  L2_192616 = A0_192614._root
  L2_192616.Translate = A1_192615
end

L2_192604.set_pos = L3_192605

function L3_192605(A0_192617, A1_192618)
  L1_192603.baseclass.set_size(A0_192617, A1_192618)
  local L5_192622 = A0_192617._bg
  L5_192622.Size = {
    A0_192617._width,
    A0_192617._height
  }
  L5_192622 = A0_192617.set_progress
  local L3_192620 = A0_192617, A0_192617._progress
  L5_192622(L3_192620, A0_192617._progress)
  local L4_192621 = A0_192617._progress
end

L2_192604.set_size = L3_192605

function L3_192605(A0_192623, A1_192624)
  local L2_192625, L3_192626, L4_192627, L5_192628, L6_192629
  A0_192623._progress = A1_192624
  L2_192625 = A0_192623._width
  L2_192625 = L2_192625 * A1_192624
  L3_192626 = A0_192623._fg
  L4_192627 = {L5_192628, L6_192629}
  L5_192628 = L2_192625
  L6_192629 = A0_192623._height
  L3_192626.Size = L4_192627
  L3_192626 = A0_192623._hl
  L4_192627 = {L5_192628, L6_192629}
  L5_192628 = L2_192625
  L6_192629 = A0_192623._height
  L3_192626.Size = L4_192627
end

L2_192604.set_progress = L3_192605

function L3_192605(A0_192630, A1_192631)
  local L2_192632
  L2_192632 = A0_192630._fg
  L2_192632.Color = A1_192631
end

L2_192604.set_color = L3_192605
return L2_192604
