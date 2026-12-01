local L0_76637, L2_76639, L3_76640 = require, "utils.common", nil
L0_76637 = L0_76637(L2_76639)
L2_76639 = L0_76637.class
L2_76639 = L2_76639()
L3_76640 = Sandbox
L3_76640 = L3_76640.Vector2f

function L2_76639._init(A0_76641, A1_76642, A2_76643, A3_76644)
  A0_76641._container = A1_76642
  A0_76641._width = A2_76643
  A0_76641._height = A3_76644
  A0_76641._tr = A1_76642:GetTransformModificator()
  local L6_76647 = Sandbox.Vector2f(0, 0)
  A0_76641._current_pos = L6_76647
  A0_76641._current_zoom = 1
  L6_76647 = A0_76641.setup_background_scale
  L6_76647(A0_76641)
  local L5_76646 = A0_76641
end

function L2_76639.apply(A0_76648)
  local L1_76649, L2_76650, L3_76651
  L1_76649 = A0_76648._tr
  L2_76650 = A0_76648._current_zoom
  L3_76651 = A0_76648._screen_scale
  L2_76650 = L2_76650 * L3_76651
  L1_76649.Scale = L2_76650
  L1_76649 = application
  L1_76649 = L1_76649.size
  L1_76649 = L1_76649.width
  L2_76650 = application
  L2_76650 = L2_76650.size
  L2_76650 = L2_76650.height
  L3_76651 = A0_76648._tr
  L3_76651 = L3_76651.ScaleX
  local L4_76652 = L2_76639, A0_76648._current_pos
  local L5_76653 = -(A0_76648._current_pos.x * L3_76651 - L1_76649 / 2)
  local L7_76655 = A0_76648._current_pos.y * L3_76651 - L2_76650 / 2
  L7_76655 = -L7_76655
  L4_76652 = L4_76652(L5_76653, L7_76655)
  L5_76653 = L4_76652.x
  if 0 < L5_76653 then
    L4_76652.x = 0
  else
    L5_76653 = L4_76652.x
    L7_76655 = A0_76648._width
    L7_76655 = L7_76655 * L3_76651
    L7_76655 = L7_76655 - L1_76649
    L7_76655 = -L7_76655
    if L5_76653 < L7_76655 then
      L5_76653 = A0_76648._width
      L5_76653 = L5_76653 * L3_76651
      L5_76653 = L5_76653 - L1_76649
      L5_76653 = -L5_76653
      L4_76652.x = L5_76653
    end
  end
  L5_76653 = L4_76652.y
  if 0 < L5_76653 then
    L4_76652.y = 0
  else
    L5_76653 = L4_76652.y
    L7_76655 = A0_76648._height
    L7_76655 = L7_76655 * L3_76651
    L7_76655 = L7_76655 - L2_76650
    L7_76655 = -L7_76655
    if L5_76653 < L7_76655 then
      L5_76653 = A0_76648._height
      L5_76653 = L5_76653 * L3_76651
      L5_76653 = L5_76653 - L2_76650
      L5_76653 = -L5_76653
      L4_76652.y = L5_76653
    end
  end
  L5_76653 = A0_76648._tr
  L5_76653.Translate = L4_76652
end

function L2_76639.get_screen_scale(A0_76656)
  return A0_76656._screen_scale
end

function L2_76639.setup_background_scale(A0_76657, ...)
  local L1_76658, L2_76659, L3_76660
  L1_76658 = A0_76657._height
  L2_76659 = application
  L2_76659 = L2_76659.size
  L2_76659 = L2_76659.height
  if L2_76659 then
    L3_76660 = L2_76659 / L1_76658
    A0_76657._tr.Scale = L3_76660
    A0_76657._screen_scale = L3_76660
    A0_76657:apply()
    local L4_76661, L5_76662 = A0_76657.apply, A0_76657
  end
end

function L2_76639.update(A0_76663, A1_76664)
  if A0_76663._target_time then
    A0_76663._current_time = A0_76663._current_time + A1_76664
    if A0_76663._current_time / A0_76663._target_time > 1 then
      A0_76663._target_time = nil
    end
    A0_76663._current_pos = A0_76663._target_pos * 1 + A0_76663._start_pos * (1 - 1)
    if A0_76663._target then
      A0_76663._target_pos = A0_76663._target:get_pos()
    end
  elseif A0_76663._target then
    A0_76663._current_pos = A0_76663._target:get_pos()
  end
  if A0_76663._zoom_target_time then
    A0_76663._zoom_current_time = A0_76663._zoom_current_time + A1_76664
    if 1 < A0_76663._zoom_current_time / A0_76663._zoom_target_time then
      A0_76663._zoom_target_time = nil
    end
    local L5_76668 = 1, A0_76663._target_zoom * 1, A0_76663._start_zoom * (1 - 1)
    A0_76663._current_zoom = A0_76663._target_zoom * 1 + A0_76663._start_zoom * (1 - 1)
  end
  L5_76668 = A0_76663.apply
  L5_76668(A0_76663)
  local L3_76666 = A0_76663
end

function L2_76639.move(A0_76669, A1_76670, A2_76671)
  local L3_76672
  L3_76672 = nil
  if type(A1_76670) == "number" then
    L3_76672 = L2_76639(A1_76670, A0_76669._current_pos.y)
  elseif type(A1_76670) == "table" then
    local L4_76673 = L2_76639, A1_76670[1]
    local L5_76674 = A1_76670[1], A1_76670[2]
    local L4_76673, L6_76675 = L4_76673(L5_76674, A1_76670[2]), A1_76670[2]
    repeat
      L3_76672 = L4_76673
      do break end -- pseudo-goto
      L3_76672 = A1_76670
    until true
  end
  A0_76669._target = nil
  A0_76669._target_time = A2_76671
  A0_76669._current_time = 0
  L4_76673 = A0_76669._current_pos
  A0_76669._start_pos = L4_76673
  A0_76669._target_pos = L3_76672
end

function L2_76639.zoom(A0_76676, A1_76677, A2_76678)
  local L3_76679
  A0_76676._target_zoom = A1_76677
  L3_76679 = A0_76676._current_zoom
  A0_76676._start_zoom = L3_76679
  A0_76676._zoom_current_time = 0
  A0_76676._zoom_target_time = A2_76678
end

function L2_76639.wait(A0_76680)
  ::lbl_1::
  if A0_76680._target_time or A0_76680._zoom_target_time then
    coroutine.yield()
    local L1_76681 = coroutine.yield
    goto lbl_1
  end
end

function L2_76639.set_target(A0_76682, A1_76683, A2_76684)
  A0_76682._target = A1_76683
  if A2_76684 then
    local L3_76685 = A1_76683:get_pos()
    local L4_76686, L5_76687 = A0_76682.move, A0_76682, L3_76685
    local L6_76688 = L3_76685, A2_76684
    L4_76686(L5_76687, L6_76688, A2_76684)
    local L7_76689 = A2_76684
    A0_76682._target = A1_76683
  end
end

function L2_76639.reset_target(A0_76690)
  local L1_76691
  A0_76690._target = nil
end

function L2_76639.get_pos_x(A0_76692)
  local L1_76693, L2_76694
  L1_76693 = A0_76692._tr
  L1_76693 = L1_76693.Translate
  L1_76693 = L1_76693.x
  L1_76693 = -L1_76693
  L2_76694 = A0_76692._tr
  L2_76694 = L2_76694.ScaleX
  L1_76693 = L1_76693 / L2_76694
  return L1_76693
end

function L2_76639.get_screen_w(A0_76695)
  local L1_76696, L2_76697
  L1_76696 = application
  L1_76696 = L1_76696.size
  L1_76696 = L1_76696.width
  L2_76697 = A0_76695._screen_scale
  L1_76696 = L1_76696 / L2_76697
  return L1_76696
end

function L2_76639.get_background_w(A0_76698)
  return A0_76698._width
end

return L2_76639
