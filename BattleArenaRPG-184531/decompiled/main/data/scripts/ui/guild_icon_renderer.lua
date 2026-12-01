local L0_188507, L3_188510, L4_188511 = require, "utils.common", nil
L0_188507 = L0_188507(L3_188510)
L3_188510 = require
L4_188511 = "ui.guild_cell"
L3_188510 = L3_188510(L4_188511)
L4_188511 = L0_188507.class
L4_188511 = L4_188511()

function L4_188511._init(A0_188522, A1_188523)
  local L2_188524, L3_188525, L4_188526, L5_188527
  L2_188524 = A1_188523.badge
  L3_188525 = A1_188523.size
  L4_188526 = A1_188523.scale
  L5_188527 = {
    L3_188525[1] * L4_188526,
    L3_188525[2] * L4_188526
  }
  local L6_188528 = Sandbox.mygui.RenderManager.getInstancePtr().renderLayout, Sandbox.mygui.RenderManager.getInstancePtr(), L3_188525
  L6_188528 = L6_188528(Sandbox.mygui.RenderManager.getInstancePtr(), L3_188525, A1_188523.layout)
  L3_188510(L6_188528:findWidget("icon"), "bg", L2_188524.bg or "bg_blue")
  L3_188510(L6_188528:findWidget("icon"), "fg", L2_188524.fg)
  L6_188528:render()
  local L7_188529, L8_188530 = L6_188528.image.SetSize, L6_188528.image, L5_188527[1]
  local L9_188531 = L5_188527[1], L5_188527[2]
  L7_188529(L8_188530, L9_188531, L5_188527[2])
  local L10_188532 = L5_188527[2]
  L7_188529 = L6_188528.image
  L8_188530 = {L9_188531, L10_188532}
  L9_188531 = L5_188527[1]
  L9_188531 = L9_188531 * 0.5
  L10_188532 = L5_188527[2]
  L10_188532 = L10_188532 * 0.5
  L7_188529.Hotspot = L8_188530
  A0_188522._icon = L6_188528
  A0_188522._real_size = L5_188527
  A0_188522._badge = L2_188524
end

function L4_188511.discard(A0_188533)
  local L1_188534
  A0_188533._icon = nil
end

function L4_188511.create_sprite(A0_188535)
  local L2_188537, L3_188538, L4_188539 = Sandbox.ColorizedSprite, nil, nil
  L2_188537 = L2_188537()
  L3_188538 = A0_188535._icon
  L3_188538 = L3_188538.image
  L2_188537.Image = L3_188538
  L3_188538 = {
    L4_188539,
    A0_188535._real_size[2] / 2
  }
  L4_188539 = A0_188535._real_size
  L4_188539 = L4_188539[1]
  L4_188539 = L4_188539 / 2
  L2_188537.Pos = L3_188538
  return L2_188537
end

function L4_188511.render(A0_188540)
  if not A0_188540._icon then
    return
  end
  A0_188540._icon:render()
  if A0_188540._real_size then
    local L2_188541 = A0_188540._icon.image.SetSize, A0_188540._icon.image, A0_188540._real_size
    local L3_188542 = A0_188540._icon.image, A0_188540._real_size[1], A0_188540._real_size
    L2_188541(L3_188542, A0_188540._real_size[1], A0_188540._real_size[2])
    local L4_188543 = A0_188540._real_size[1]
  end
end

function L4_188511.is_ready(A0_188544)
  if not A0_188544._icon then
    return true
  end
  local L1_188545 = A0_188544._icon:findWidget("icon").findSkinWidget, A0_188544._icon:findWidget("icon"), "bg"
  L1_188545 = L1_188545(A0_188544._icon:findWidget("icon"), "bg")
  local L2_188546, L3_188547 = A0_188544._icon:findWidget("icon").findSkinWidget, A0_188544._icon:findWidget("icon"), "fg"
  L2_188546 = L2_188546(L3_188547, "fg")
  L3_188547 = true
  if A0_188544._badge.bg and L1_188545:isTypeOf("DelayedMaskImageWidget") and L1_188545:IsBusy() then
    L3_188547 = false
  end
  if A0_188544._badge.fg then
    local L6_188550 = L2_188546:isTypeOf("DelayedMaskImageWidget")
    if L6_188550 then
      L6_188550 = L2_188546.IsBusy
      local L6_188550, L5_188549 = L6_188550(L2_188546), L2_188546
      if L6_188550 then
        L3_188547 = false
      end
    end
  end
  return L3_188547
end

function L4_188511.start(A0_188551, A1_188552)
  local L2_188553, L3_188554, L4_188555 = A1_188552.AddThread, A1_188552, function()
    ::lbl_1::
    L0_188507.pause(0.1)
    if not A0_188551._icon or A0_188551:is_ready() then
      return
    end
    A0_188551:render()
    local L0_188556, L1_188557 = A0_188551.render, A0_188551
    goto lbl_1
  end
  L2_188553(L3_188554, L4_188555)
end

return L4_188511
