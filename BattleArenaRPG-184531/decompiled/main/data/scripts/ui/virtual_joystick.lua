local L0_192454, L2_192456, L3_192457 = require, "utils.common", nil
L0_192454 = L0_192454(L2_192456)
L2_192456 = L0_192454.class
L2_192456 = L2_192456()
L3_192457 = Sandbox
L3_192457 = L3_192457.Vector2f
local L4_192458 = 100, L3_192457, 20
local L5_192459 = L3_192457, 20, L4_192458 + 15
local L5_192459, L6_192460 = L5_192459(20, L4_192458 + 15), 20

function L6_192460(A0_192461)
  A0_192461._root = Sandbox.ContainerBlend()
  A0_192461.initial_position = L2_192456()
  A0_192461:calculate_initial_position()
  A0_192461._root.Translate = A0_192461.initial_position
  A0_192461._joystick_base = Sandbox.Container()
  local L1_192462 = application.resources.GetDelayedImage, application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/arrow.nxi"
  L1_192462 = L1_192462(application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/arrow.nxi")
  local L2_192463 = application.resources.GetDelayedImage, application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/joystick.nxi"
  L2_192463 = L2_192463(application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/joystick.nxi")
  local L3_192464 = application.resources.GetDelayedImage, application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/joystick_active.nxi"
  L3_192464 = L3_192464(application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/joystick_active.nxi")
  A0_192461._joystick_base_sprite = L0_192454.new({
    Sandbox.Sprite(),
    Image = L2_192463
  })
  A0_192461._joystick_base:AddObject(A0_192461._joystick_base_sprite)
  A0_192461._joystick_base_active_sprite = L0_192454.new({
    Sandbox.Sprite(),
    Image = L3_192464
  })
  A0_192461._joystick_base:AddObject(A0_192461._joystick_base_active_sprite)
  A0_192461._joystick_width = L2_192463.Width
  A0_192461._pad = Sandbox.Container()
  local L4_192465 = application.resources.GetDelayedImage, application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/handle.nxi"
  L4_192465 = L4_192465(application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/handle.nxi")
  local L5_192466, L6_192467 = application.resources.GetDelayedImage, application.resources, "gamedata/art/depths_chaos/isometric/common/joystick/handle_active.nxi"
  local L5_192466, L7_192468 = L5_192466(L6_192467, "gamedata/art/depths_chaos/isometric/common/joystick/handle_active.nxi"), "gamedata/art/depths_chaos/isometric/common/joystick/handle_active.nxi"
  L6_192467 = L4_192465.Width
  L7_192468 = L0_192454.new
  L7_192468 = L7_192468({
    Sandbox.Sprite(),
    Image = L1_192462,
    Pos = {
      -L1_192462.Width * 0.5,
      -(A0_192461._joystick_width + L1_192462.Height) * 0.5
    }
  })
  A0_192461._arrow_ct = Sandbox.Container()
  A0_192461._arrow_ct:AddObject(L7_192468)
  A0_192461._arrow_tr = A0_192461._arrow_ct:GetTransformModificator()
  A0_192461._arrow_ct.Translate = L2_192456(A0_192461._joystick_width * 0.5, A0_192461._joystick_width * 0.5)
  A0_192461._joystick_base:AddObject(A0_192461._arrow_ct)
  A0_192461._pad_sprite = L0_192454.new({
    Sandbox.Sprite(),
    Image = L4_192465,
    Pos = {
      -L6_192467 * 0.5,
      -L6_192467 * 0.5
    }
  })
  local L13_192474 = L0_192454.new
  L13_192474 = L13_192474({
    Sandbox.Sprite(),
    Image = L5_192466,
    Pos = {
      -L5_192466.Width * 0.5,
      -L5_192466.Width * 0.5
    }
  })
  A0_192461._pad_active_sprite = L13_192474
  L13_192474 = A0_192461._pad
  L13_192474 = L13_192474.AddObject
  L13_192474(L13_192474, A0_192461._pad_sprite)
  L13_192474 = A0_192461._pad
  L13_192474 = L13_192474.AddObject
  L13_192474(L13_192474, A0_192461._pad_active_sprite)
  L13_192474 = L3_192457
  L13_192474 = L13_192474 or A0_192461._joystick_width
  L13_192474 = L13_192474 / A0_192461._joystick_width
  A0_192461.scale = L13_192474
  L13_192474 = A0_192461._joystick_base
  L13_192474 = L13_192474.AddObject
  L13_192474(L13_192474, A0_192461._pad)
  L13_192474 = A0_192461._pad
  L13_192474.Scale = A0_192461._joystick_width / L6_192467 / 2.5
  L13_192474 = A0_192461._pad
  L13_192474 = L13_192474.GetTransformModificator
  L13_192474 = L13_192474(L13_192474)
  A0_192461._pad_tr = L13_192474
  L13_192474 = A0_192461._joystick_base
  L13_192474.Scale = A0_192461.scale
  L13_192474 = A0_192461._root
  L13_192474 = L13_192474.AddObject
  local L9_192470 = L13_192474, A0_192461._joystick_base
  L13_192474(L9_192470, A0_192461._joystick_base)
  L9_192470 = A0_192461
  L13_192474 = A0_192461.set_dir
  local L10_192471 = L2_192456, 0
  local L11_192472 = 0, 0
  local L10_192471, L11_192472, L12_192473 = L10_192471(L11_192472, 0)
  L13_192474(L9_192470, L10_192471, L11_192472, L12_192473, L10_192471(L11_192472, 0))
end

L2_192456._init = L6_192460

function L6_192460(A0_192475, A1_192476)
  local L2_192477
  L2_192477 = A0_192475._joystick_width
  L6_192481 = A1_192476
  local L5_192480, L6_192481, L7_192482, L9_192484 = A1_192476.length, A1_192476, nil, nil
  L5_192480 = L5_192480(L6_192481)
  L6_192481 = A0_192475.scale
  L5_192480 = L5_192480 / L6_192481
  L6_192481 = A1_192476.x
  L7_192482 = A1_192476.y
  L9_192484 = L2_192477 / 2
  if L5_192480 > L9_192484 then
    L6_192481 = L6_192481 / L5_192480 * L9_192484
    L7_192482 = L7_192482 / L5_192480 * L9_192484
  end
  A0_192475._pad_tr.TranslateX = L9_192484 - L6_192481 / A0_192475.scale
  A0_192475._pad_tr.TranslateY = L9_192484 - L7_192482 / A0_192475.scale
  A0_192475._joystick_base_sprite.Visible = A1_192476.x == 0 and A1_192476.y == 0
  A0_192475._pad_sprite.Visible = A1_192476.x == 0 and A1_192476.y == 0
  A0_192475._arrow_ct.Visible = A1_192476.x ~= 0 or A1_192476.y ~= 0
  local L10_192485 = A0_192475._arrow_tr, math.atan2(-L6_192481, L7_192482)
  L10_192485.Angle = math.atan2(-L6_192481, L7_192482)
  L10_192485 = A0_192475._joystick_base_active_sprite
  L10_192485.Visible = A1_192476.x ~= 0 or A1_192476.y ~= 0
  L10_192485 = A0_192475._pad_active_sprite
  L10_192485.Visible = A1_192476.x ~= 0 or A1_192476.y ~= 0
end

L2_192456.set_dir = L6_192460

function L6_192460(A0_192486)
  return A0_192486._root
end

L2_192456.get_root = L6_192460

function L6_192460(A0_192487)
  local L1_192488, L2_192489
  L1_192488 = A0_192487._root
  L2_192489 = A0_192487.initial_position
  L1_192488.Translate = L2_192489
end

L2_192456.move_to_initial_position = L6_192460

function L6_192460(A0_192490, A1_192491)
  local L2_192492
  L2_192492 = A0_192490._root
  local L3_192493 = L2_192456, A1_192491.x
  local L4_192494 = A1_192491.x - L3_192457 / 2, A1_192491.y
  local L6_192496 = A1_192491.y - L3_192457 / 2
  L3_192493 = L3_192493(L4_192494, L6_192496)
  L2_192492.Translate = L3_192493
end

L2_192456.move_to_position = L6_192460

function L6_192460(A0_192497)
  A0_192497.initial_position.x = application.size.rect.x + L4_192458.x
  local L3_192500 = A0_192497.initial_position, application.size.rect.y + application.size.rect.h
  L3_192500.y = application.size.rect.y + application.size.rect.h - L4_192458.y
  L3_192500 = A0_192497.move_to_initial_position
  L3_192500(A0_192497)
  local L2_192499 = A0_192497
end

L2_192456.on_screen_resize = L6_192460

function L6_192460(A0_192501)
  A0_192501:on_screen_resize()
end

L2_192456.calculate_initial_position = L6_192460
return L2_192456
