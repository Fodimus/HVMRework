local L0_192550, L3_192553 = require, "utils.common"
L0_192550 = L0_192550(L3_192553)
L3_192553 = require
local L3_192553, L2_192552 = L3_192553("ui.widgets.label"), "ui.widgets.label"
L2_192552 = L0_192550.class
local L4_192554 = require("ui.widgets.widget")
L2_192552 = L2_192552(L4_192554, require("ui.widgets.widget"))

function L4_192554(A0_192555, A1_192556)
  A0_192555._bg_up = L0_192550.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.scenes.ui.hint_bottom_up
  })
  A0_192555._bg_dwn_l = L0_192550.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.scenes.ui.hint_bottom_dwn_l
  })
  A0_192555._bg_dwn_r = L0_192550.new({
    Sandbox.ColorizedSpriteBox(),
    Image = images.scenes.ui.hint_bottom_dwn_r
  })
  local L5_192560 = L1_192551, {
    pos = {0, 0}
  }, {1, 1}, 1, 1
  local L6_192561 = {
    pos = {0, 0}
  }
  L6_192561.size = {1, 1}
  L6_192561.font = A1_192556.font
  L6_192561.text = A1_192556.text
  L5_192560 = L5_192560(L6_192561)
  A0_192555._lbl = L5_192560
  L5_192560 = L2_192552.baseclass
  L5_192560 = L5_192560._init
  L6_192561 = A0_192555
  L5_192560(L6_192561, A1_192556)
  L5_192560 = A0_192555._root
  L6_192561 = L5_192560
  L5_192560 = L5_192560.AddObject
  L5_192560(L6_192561, A0_192555._bg_up)
  L5_192560 = A0_192555._root
  L6_192561 = L5_192560
  L5_192560 = L5_192560.AddObject
  L5_192560(L6_192561, A0_192555._bg_dwn_l)
  L5_192560 = A0_192555._root
  L6_192561 = L5_192560
  L5_192560 = L5_192560.AddObject
  L5_192560(L6_192561, A0_192555._bg_dwn_r)
  L6_192561 = A0_192555
  L5_192560 = A0_192555.add_widget
  L5_192560(L6_192561, A0_192555._lbl)
  local L4_192559 = A0_192555._lbl
end

L2_192552._init = L4_192554

function L4_192554(A0_192562, A1_192563)
  L2_192552.baseclass.set_size(A0_192562, A1_192563)
  local L2_192564 = math.ceil, A0_192562._width
  L2_192564 = L2_192564(A0_192562._width / 2)
  A0_192562._bg_up.Pos = {
    -L2_192564,
    -A0_192562._height
  }
  A0_192562._bg_up.Size = {
    A0_192562._width,
    A0_192562._height - 12
  }
  A0_192562._bg_dwn_l.Pos = {
    -L2_192564,
    -12
  }
  A0_192562._bg_dwn_r.Pos = {0, -12}
  A0_192562._bg_dwn_l.Size = {L2_192564, 12}
  A0_192562._bg_dwn_r.Size = {
    A0_192562._width - L2_192564,
    12
  }
  A0_192562._lbl:set_pos({
    -L2_192564 + 10,
    -A0_192562._height + 8
  })
  local L3_192565, L4_192566 = A0_192562._lbl.set_size, A0_192562._lbl, {
    L6_192568,
    A0_192562._height - 8 - 12
  }
  local L5_192567 = {
    L6_192568,
    A0_192562._height - 8 - 12
  }, A0_192562._width
  local L6_192568 = A0_192562._width - 20, A0_192562._height
  local L7_192569 = A0_192562._height - 8 - 12
  L3_192565(L4_192566, L5_192567)
end

L2_192552.set_size = L4_192554

function L4_192554(A0_192570, A1_192571)
  A0_192570._lbl:set_text(A1_192571)
  local L2_192572 = A0_192570._lbl:get_text_size()
  L2_192572 = L2_192572.w
  L2_192572 = L2_192572 + 20
  if L2_192572 > A0_192570._width then
    local L3_192573, L4_192574 = A0_192570.set_size, A0_192570, {
      L6_192576,
      A0_192570._height
    }
    local L5_192575 = {
      L6_192576,
      A0_192570._height
    }, math
    local L6_192576 = math.floor(L2_192572), A0_192570._height
    local L7_192577 = A0_192570._height
    L3_192573(L4_192574, L5_192575)
  end
end

L2_192552.set_text = L4_192554

function L4_192554(A0_192578, A1_192579)
  local L2_192580, L3_192581
  L2_192580 = A1_192579.x
  L3_192581 = A0_192578._width
  L3_192581 = -L3_192581
  L3_192581 = L3_192581 / 2
  if L2_192580 < L3_192581 then
    L2_192580 = false
    return L2_192580
  end
  L2_192580 = A1_192579.x
  L3_192581 = A0_192578._width
  L3_192581 = L3_192581 / 2
  if L2_192580 > L3_192581 then
    L2_192580 = false
    return L2_192580
  end
  L2_192580 = A1_192579.y
  L3_192581 = A0_192578._height
  L3_192581 = -L3_192581
  if L2_192580 < L3_192581 then
    L2_192580 = false
    return L2_192580
  end
  L2_192580 = A1_192579.y
  if -8 < L2_192580 then
    L2_192580 = false
    return L2_192580
  end
  L2_192580 = true
  return L2_192580
end

L2_192552.check_over = L4_192554
return L2_192552
