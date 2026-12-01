local L0_192525, L2_192527 = require, "utils.common"
L0_192525 = L0_192525(L2_192527)
L2_192527 = L0_192525.class
local L3_192528 = require("ui.widgets.widget")
L2_192527 = L2_192527(L3_192528, require("ui.widgets.widget"))
L3_192528 = {}
L3_192528.center = Sandbox.FontAlign.ALIGN_CENTER

function L2_192527._init(A0_192529, A1_192530)
  local L2_192531
  L2_192531 = A1_192530.font
  if L2_192531 then
    L2_192531 = A1_192530.font
    L2_192531 = L2_192531.Height
    if L2_192531 then
      goto lbl_9
    end
  end
  L2_192531 = 0
  ::lbl_9::
  A0_192529._font_height = L2_192531
  A0_192529._font_baseline = A1_192530.font and A1_192530.font.Baseline or 0
  local L7_192536 = L0_192525.new, {
    Sandbox.TextBox(),
    Font = A1_192530.font,
    Align = L2_192527[A1_192530.align or "center"]
  }, Sandbox.TextBox(), {
    0,
    -L2_192531 / 2
  }, 0, -L2_192531
  local L8_192537 = {
    Sandbox.TextBox(),
    Font = A1_192530.font,
    Align = L2_192527[A1_192530.align or "center"]
  }
  L8_192537.Pos = {
    0,
    -L2_192531 / 2
  }
  L8_192537.Text = A1_192530.text
  L7_192536 = L7_192536(L8_192537)
  A0_192529._lbl = L7_192536
  L7_192536 = L1_192526.baseclass
  L7_192536 = L7_192536._init
  L8_192537 = A0_192529
  L7_192536(L8_192537, A1_192530)
  L7_192536 = A0_192529._root
  L8_192537 = L7_192536
  L7_192536 = L7_192536.AddObject
  L7_192536(L8_192537, A0_192529._lbl)
  L7_192536 = A1_192530.color
  if L7_192536 then
    L8_192537 = A0_192529
    L7_192536 = A0_192529.set_color
    L7_192536(L8_192537, A1_192530.color)
    local L5_192534 = A1_192530.color
  end
end

function L2_192527.set_size(A0_192538, A1_192539)
  local L5_192543, L6_192544 = L1_192526.baseclass.set_size, nil
  L6_192544 = A0_192538
  L5_192543(L6_192544, A1_192539)
  local L4_192542 = A1_192539
  L5_192543 = A0_192538._lbl
  L5_192543 = L5_192543.Align
  L6_192544 = Sandbox
  L6_192544 = L6_192544.FontAlign
  L6_192544 = L6_192544.ALIGN_CENTER
  if L5_192543 == L6_192544 then
    L5_192543 = A0_192538._lbl
    L6_192544 = {
      L4_192542,
      A0_192538._height / 2 - A0_192538._font_height / 2
    }
    L4_192542 = A0_192538._width
    L4_192542 = L4_192542 / 2
    L5_192543.Pos = L6_192544
  end
end

function L2_192527.get_text_size(A0_192545)
  local L1_192546
  L1_192546 = A0_192545._lbl
  L1_192546 = L1_192546.Size
  return L1_192546
end

function L2_192527.set_text(A0_192547, A1_192548)
  local L2_192549
  L2_192549 = A0_192547._lbl
  L2_192549.Text = A1_192548
end

return L2_192527
