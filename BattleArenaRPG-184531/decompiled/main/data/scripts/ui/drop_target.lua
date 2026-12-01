local L0_188374, L4_188378, L5_188379, L6_188380 = require, "utils.common", nil, nil
L0_188374 = L0_188374(L4_188378)
L4_188378 = require
L5_188379 = "utils.animation"
L4_188378 = L4_188378(L5_188379)
L5_188379 = require
L6_188380 = "ui.anim.icon"
L5_188379 = L5_188379(L6_188380)
L6_188380 = L0_188374.class
L6_188380 = L6_188380()

function L6_188380._init(A0_188381, A1_188382)
  A0_188381._drop_count = 0
  if A1_188382:isTypeOf("AnimatedWidget") then
    A0_188381._root = A1_188382
    A0_188381._root_layer = A1_188382:getLayerName()
    A0_188381._root_parent = A1_188382.parent
    A0_188381._move_offset = -A0_188381._root.absoluteTop - A0_188381._root.height
    if A0_188381._root.align.isBottom then
      A0_188381._move_offset = A0_188381._root_parent.height - A0_188381._root.absoluteTop
    end
    local L2_188383 = A1_188382.isUserString, A1_188382, "drop_offset"
    L2_188383 = L2_188383(A1_188382, "drop_offset")
    if L2_188383 then
      L2_188383 = MyGUI
      L2_188383 = L2_188383.IntPoint
      L2_188383 = L2_188383.parse
      local L3_188384, L4_188385 = A1_188382.getUserString, A1_188382, "drop_offset"
      local L3_188384, L4_188385, L5_188386 = L3_188384(L4_188385, "drop_offset")
      L2_188383 = L2_188383(L3_188384, L4_188385, L5_188386)
    end
    A0_188381.offset = L2_188383
  end
end

function L6_188380.findWidget(A0_188387, A1_188388)
  local L3_188389 = A0_188387._root.findWidget, A0_188387._root, A1_188388
  do return L3_188389(A0_188387._root, A1_188388) end
  local L4_188390 = A0_188387._root
end

function L6_188380.get_target_pos(A0_188391)
  local L1_188392, L2_188393, L3_188394, L4_188395
  L1_188392 = {L2_188393, L3_188394}
  L2_188393 = A0_188391._root
  L2_188393 = L2_188393.absoluteLeft
  L3_188394 = A0_188391._root
  L3_188394 = L3_188394.width
  L3_188394 = L3_188394 / 2
  L2_188393 = L2_188393 + L3_188394
  L3_188394 = A0_188391.offset
  if L3_188394 then
    L3_188394 = A0_188391.offset
    L3_188394 = L3_188394.left
    if L3_188394 then
      goto lbl_16
    end
  end
  L3_188394 = 0
  ::lbl_16::
  L2_188393 = L2_188393 + L3_188394
  L3_188394 = A0_188391._root
  L3_188394 = L3_188394.absoluteTop
  L4_188395 = A0_188391._root
  L4_188395 = L4_188395.height
  L4_188395 = L4_188395 / 2
  L3_188394 = L3_188394 + L4_188395
  L4_188395 = A0_188391.offset
  if L4_188395 then
    L4_188395 = A0_188391.offset
    L4_188395 = L4_188395.top
    if L4_188395 then
      goto lbl_31
    end
  end
  L4_188395 = 0
  ::lbl_31::
  L3_188394 = L3_188394 + L4_188395
  return L1_188392
end

function L6_188380._animate_pop_up(A0_188396, A1_188397, A2_188398)
  local L3_188399
  L3_188399 = A0_188396._root
  if L3_188399 then
    L3_188399 = A0_188396._root
    L3_188399 = L3_188399.Transform
    if L3_188399 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L3_188399 = A0_188396._root
  L3_188399 = L3_188399.Transform
  if not A0_188396._pop_up_ctr then
    local L4_188400 = Sandbox.ControllerTranslate, L3_188399
    local L4_188400, L5_188401 = L4_188400(L3_188399), L3_188399
  end
  L5_188401 = {L9_188405, L11_188407}
  L5_188401.processor = A0_188396._pop_up_anim
  local L9_188405 = {
    {
      L4_188400,
      Begin = L3_188399.Translate,
      End = Sandbox.Vector2f(0, A1_188397)
    },
    time = 0.1,
    on_end = A2_188398
  }, {L12_188408}, {
    L4_188400,
    Begin = Sandbox.Vector2f(0, A1_188397)
  }, L4_188400, Sandbox
  local L11_188407 = {L12_188408}, {
    L4_188400,
    Begin = Sandbox.Vector2f(0, A1_188397)
  }, L4_188400, Sandbox.Vector2f, 0, 0
  local L12_188408 = {
    L4_188400,
    Begin = Sandbox.Vector2f(0, A1_188397)
  }, L4_188400, Sandbox.Vector2f(0, 0)
  L12_188408.End = Sandbox.Vector2f(0, 0)
  L11_188407.time = 0.2
  L9_188405 = L1_188375.build_sequency
  L11_188407 = L5_188401
  L9_188405 = L9_188405(L11_188407)
  A0_188396._pop_up_anim = L9_188405
  A0_188396._pop_up_ctr = L4_188400
  L9_188405 = A0_188396._root
  L9_188405 = L9_188405.Thread
  L11_188407 = L9_188405
  L9_188405 = L9_188405.AddThread
  L12_188408 = A0_188396._pop_up_anim
  L9_188405(L11_188407, L12_188408)
  L9_188405 = A0_188396._pop_up_anim
  L11_188407 = L9_188405
  L9_188405 = L9_188405.Start
  L9_188405(L11_188407)
end

function L6_188380._make_copy(A0_188409, A1_188410)
  A0_188409._onscreen_position = A0_188409._root.absolutePosition
  A0_188409._onparent_position = A0_188409._root.position
  if not A0_188409._copy_widget then
    A0_188409._offsets = A0_188409._root:isUserString("drop_extra_space") and MyGUI.IntRect.parse(A0_188409._root:getUserString("drop_extra_space"))
    local L2_188411 = MyGUI.IntCoord, A0_188409._onscreen_position
    L2_188411 = L2_188411(A0_188409._onscreen_position.left - (A0_188409._offsets and A0_188409._offsets.left or 0), A0_188409._onscreen_position.top - (A0_188409._offsets and A0_188409._offsets.left or 0), A0_188409._root.width + (A0_188409._offsets and A0_188409._offsets.left + A0_188409._offsets.right or 0), A0_188409._root.height + (A0_188409._offsets and A0_188409._offsets.top + A0_188409._offsets.bottom or 0))
    local L3_188412, L4_188413 = MyGUI.Gui.getInstancePtr().createWidget, MyGUI.Gui.getInstancePtr(), "CopyWidget"
    local L5_188414 = "CopyWidget", "nx_common_copy"
    local L6_188415 = "nx_common_copy", L2_188411
    local L7_188416 = L2_188411, MyGUI
    local L8_188417 = MyGUI.Align(), A1_188410
    local L9_188418 = A1_188410, ""
    local L3_188412, L10_188419 = L3_188412(L4_188413, L5_188414, L6_188415, L7_188416, L8_188417, L9_188418, ""), ""
    A0_188409._copy_widget = L3_188412
    L3_188412 = A0_188409._copy_widget
    L3_188412.needMouse = false
    L3_188412 = A0_188409._copy_widget
    L4_188413 = A0_188409._root
    L3_188412.copy = L4_188413
  end
  L2_188411 = A0_188409._offsets
  if L2_188411 then
    L2_188411 = A0_188409._onscreen_position
    L3_188412 = A0_188409._onscreen_position
    L3_188412 = L3_188412.left
    L4_188413 = A0_188409._offsets
    L4_188413 = L4_188413.left
    L3_188412 = L3_188412 - L4_188413
    L2_188411.left = L3_188412
    L2_188411 = A0_188409._onscreen_position
    L3_188412 = A0_188409._onscreen_position
    L3_188412 = L3_188412.top
    L4_188413 = A0_188409._offsets
    L4_188413 = L4_188413.top
    L3_188412 = L3_188412 - L4_188413
    L2_188411.top = L3_188412
  end
end

function L6_188380.start_drop(A0_188420, A1_188421)
  log.debug("resource anim info", "drop_target:start_drop")
  if A0_188420._root then
    A0_188420._drop_count = A0_188420._drop_count + 1
    if A0_188420._drop_count == 1 then
      local L2_188422 = A1_188421:get_effect_layer()
      A0_188420:_make_copy(L2_188422)
      A0_188420._copy_widget:detachFromWidget(L2_188422)
      A0_188420._copy_widget:upLayerItem()
      A0_188420._copy_widget.position = A0_188420._onscreen_position
      A0_188420._copy_widget.visible = true
      A0_188420._copy_widget.alpha = 0
      A1_188421:up_effect_scene()
      local L3_188423 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
      L3_188423 = L3_188423(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
      L3_188423.alpha = 1
      L3_188423.coef = 1 / L4_188378
      local L4_188424 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_188420._copy_widget
      L4_188424(MyGUI.ControllerManager.getInstancePtr(), A0_188420._copy_widget, L3_188423)
      L4_188424 = L2_188376.animate_widget
      local L5_188425 = A0_188420._root, nil
      local L6_188426 = nil, 1.1
      L4_188424(L5_188425, L6_188426, 1.1)
      local L7_188427 = 1.1
    end
  end
end

function L6_188380.move(A0_188428, A1_188429, A2_188430)
  local L3_188431 = MyGUI.IntPoint, A1_188429
  local L4_188432 = A1_188429, A2_188430
  local L3_188431, L5_188433 = L3_188431(L4_188432, A2_188430), A2_188430
  L4_188432 = A0_188428._root
  L4_188432.position = L3_188431
  L4_188432 = A0_188428._root
  L4_188432 = L4_188432.absolutePosition
  A0_188428._onscreen_position = L4_188432
  L4_188432 = A0_188428._root
  L4_188432 = L4_188432.position
  A0_188428._onparent_position = L4_188432
  L4_188432 = A0_188428._copy_widget
  if L4_188432 then
    L4_188432 = A0_188428._copy_widget
    L5_188433 = A0_188428._onscreen_position
    L4_188432.position = L5_188433
  end
end

function L6_188380.drop_complete(A0_188434)
  local L1_188435
  L1_188435 = A0_188434._drop_count
  L1_188435 = not L1_188435
  return L1_188435
end

function L6_188380.end_drop(A0_188436)
  log.debug("resource anim info", "drop_target:end_drop")
  if A0_188436._root then
    A0_188436._drop_count = A0_188436._drop_count - 1
    if A0_188436._drop_count == 0 then
      local L1_188437 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
      L1_188437 = L1_188437(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
      L1_188437.alpha = 0
      L1_188437.coef = 1 / L5_188379
      L1_188437:eventPostAction(function(A0_188442, A1_188443)
        local L2_188444
        L2_188444 = A0_188436._copy_widget
        L2_188444.visible = false
      end)
      MyGUI.ControllerManager.getInstancePtr():addItem(A0_188436._copy_widget, L1_188437)
      local L2_188438 = A0_188436._root.isUserString, A0_188436._root, "EndDropSound"
      L2_188438 = L2_188438(A0_188436._root, "EndDropSound")
      if L2_188438 then
        L2_188438 = ui_event_sound
        local L3_188439, L4_188440 = A0_188436._root.getUserString, A0_188436._root, "EndDropSound"
        local L3_188439, L4_188440, L5_188441 = L3_188439(L4_188440, "EndDropSound")
        L2_188438(L3_188439, L4_188440, L5_188441)
      end
    end
  end
end

return L6_188380
