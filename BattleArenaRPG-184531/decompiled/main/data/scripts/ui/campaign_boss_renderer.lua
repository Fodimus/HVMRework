local L0_188315, L3_188318 = require, "utils.common"
L0_188315 = L0_188315(L3_188318)
L3_188318 = require
L3_188318 = L3_188318("ui.utils")
local L2_188317 = L0_188315.class()

function L2_188317._init(A0_188319, A1_188320)
  local L2_188321, L3_188322, L4_188323, L5_188324
  L2_188321 = A1_188320.size
  L3_188322 = A1_188320.scale
  L4_188323 = {
    L5_188324,
    L2_188321[2] * L3_188322
  }
  L5_188324 = L2_188321[1]
  L5_188324 = L5_188324 * L3_188322
  L5_188324 = A1_188320.boss_data
  local L6_188325, L7_188326 = Sandbox.mygui.RenderManager.getInstancePtr().renderLayout, Sandbox.mygui.RenderManager.getInstancePtr(), L2_188321
  L6_188325 = L6_188325(L7_188326, L2_188321, A1_188320.layout)
  if not L5_188324 then
    return
  end
  L7_188326 = L1_188316.get_avatar_image
  L7_188326 = L7_188326(L5_188324.icon)
  if not L7_188326 then
    return
  end
  L6_188325:findWidget("icon").image = L7_188326
  L6_188325:findWidget("progress").progressPosition = L5_188324.progress
  L6_188325:findWidget("progress_label").caption = L5_188324.progress .. "%"
  L6_188325:render()
  local L8_188327, L9_188328 = L6_188325.image.SetSize, L6_188325.image, L4_188323[1]
  local L10_188329 = L4_188323[1], L4_188323[2]
  L8_188327(L9_188328, L10_188329, L4_188323[2])
  local L11_188330 = L4_188323[2]
  L8_188327 = L6_188325.image
  L9_188328 = {L10_188329, L11_188330}
  L10_188329 = L2_188321[1]
  L10_188329 = L10_188329 * 0.5
  L11_188330 = L2_188321[2]
  L11_188330 = L11_188330 * 0.5
  L8_188327.Hotspot = L9_188328
  A0_188319._icon = L6_188325
  A0_188319._real_size = L4_188323
end

function L2_188317.discard(A0_188331)
  local L1_188332
  A0_188331._icon = nil
end

function L2_188317.attach_sprite(A0_188333, A1_188334)
  A1_188334.Image = A0_188333._icon.image
  return A1_188334
end

function L2_188317.render(A0_188335)
  if not A0_188335._icon then
    return
  end
  A0_188335._icon:render()
  if A0_188335._real_size then
    local L2_188336 = A0_188335._icon.image.SetSize, A0_188335._icon.image, A0_188335._real_size
    local L3_188337 = A0_188335._icon.image, A0_188335._real_size[1], A0_188335._real_size
    L2_188336(L3_188337, A0_188335._real_size[1], A0_188335._real_size[2])
    local L4_188338 = A0_188335._real_size[1]
  end
end

function L2_188317.is_ready(A0_188339)
  if not A0_188339._icon then
    return true
  end
  local L1_188340 = A0_188339._icon.findWidget, A0_188339._icon, "icon"
  L1_188340 = L1_188340(A0_188339._icon, "icon")
  local L4_188343 = L1_188340:isTypeOf("DelayedMaskImageWidget")
  if L4_188343 then
    L4_188343 = L1_188340.IsBusy
    local L4_188343, L3_188342 = L4_188343(L1_188340), L1_188340
    L4_188343 = not L4_188343
    return L4_188343
  end
  L4_188343 = true
  return L4_188343
end

function L2_188317.start(A0_188344, A1_188345)
  local L2_188346, L3_188347, L4_188348 = A1_188345.AddThread, A1_188345, function()
    ::lbl_1::
    L0_188315.pause(0.1)
    if not A0_188344._icon or A0_188344:is_ready() then
      return
    end
    A0_188344:render()
    local L0_188349, L1_188350 = A0_188344.render, A0_188344
    goto lbl_1
  end
  L2_188346(L3_188347, L4_188348)
end

return L2_188317
