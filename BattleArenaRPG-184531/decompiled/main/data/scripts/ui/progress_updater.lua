local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.anim.icon"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.anim.money_get"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  A0_2.root = A1_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "full_progress"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.progress_widget = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "progress_label"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.lable_widget = L4_2
  A0_2.max = 0
  A0_2.current = 0
  A0_2._parent = A2_2
  A0_2.speed = 1
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "road_progress"
  L4_2 = L4_2(L5_2, L6_2)
  if A3_2 then
    L6_2 = L4_2
    L5_2 = L4_2.setUserString
    L7_2 = "icon"
    L8_2 = "icons.currency."
    L9_2 = A3_2
    L8_2 = L8_2 .. L9_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = L1_1
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  A0_2.target_widget = L5_2
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  A0_2.speed = A1_2
end

L3_1.update_speed = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.current = A2_2
  A0_2.max = A1_2
  A0_2.from = A3_2
  L5_2 = A0_2
  L4_2 = A0_2.update_visual
  L4_2(L5_2)
end

L3_1.set_start_data = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  A0_2.value = A2_2
  L4_2 = A0_2.max
  if A1_2 ~= L4_2 then
    A0_2.next_max = A1_2
  end
  A0_2.from = A3_2
end

L3_1.set_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.current = A1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_visual
  L2_2(L3_2)
end

L3_1.set = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.progress_widget
  L2_2 = A0_2.max
  L3_2 = A0_2.from
  if not L3_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 - L3_2
  L1_2.progressRange = L2_2
  L1_2 = A0_2.progress_widget
  L2_2 = A0_2.current
  L3_2 = A0_2.from
  if not L3_2 then
    L3_2 = 0
  end
  L2_2 = L2_2 - L3_2
  L1_2.progressPosition = L2_2
  L1_2 = A0_2.lable_widget
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2.current
  L2_2 = L2_2(L3_2)
  L3_2 = " / "
  L4_2 = A0_2.max
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2.caption = L2_2
end

L3_1.update_visual = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.value
  A0_2.current = L1_2
  L1_2 = A0_2.next_max
  if not L1_2 then
    L1_2 = A0_2.max
  end
  A0_2.max = L1_2
  A0_2.value = nil
  A0_2.next_max = nil
  L2_2 = A0_2
  L1_2 = A0_2.update_visual
  L1_2(L2_2)
end

L3_1.force = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.value
  if not L2_2 then
    return
  end
  L2_2 = A0_2.current
  L3_2 = A0_2.value
  if L2_2 > L3_2 then
    L2_2 = A0_2.current
    L3_2 = A0_2.speed
    L3_2 = A1_2 * L3_2
    L2_2 = L2_2 - L3_2
    A0_2.current = L2_2
    L2_2 = A0_2.current
    L3_2 = A0_2.value
    if L2_2 < L3_2 then
      L2_2 = A0_2.value
      A0_2.current = L2_2
      A0_2.value = nil
    end
    L3_2 = A0_2
    L2_2 = A0_2.set
    L4_2 = A0_2.current
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.current
    L3_2 = A0_2.value
    if L2_2 < L3_2 then
      L2_2 = A0_2.current
      L3_2 = A0_2.speed
      L3_2 = A1_2 * L3_2
      L2_2 = L2_2 + L3_2
      A0_2.current = L2_2
      L2_2 = A0_2.current
      L3_2 = A0_2.value
      if L2_2 > L3_2 then
        L2_2 = A0_2.value
        A0_2.current = L2_2
        A0_2.value = nil
      end
      L3_2 = A0_2
      L2_2 = A0_2.set
      L4_2 = A0_2.current
      L2_2(L3_2, L4_2)
    end
  end
end

L3_1.update = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = {}
  L5_2 = 0.8
  L6_2 = 0.8
  L7_2 = 0.7
  L8_2 = 0.7
  L9_2 = 0.6
  L10_2 = 0.6
  L11_2 = 0.5
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L5_2 = 0.8
  L6_2 = 1
  L7_2 = A1_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L0_1.new
    L11_2 = {}
    L12_2 = Sandbox
    L12_2 = L12_2.Sprite
    L12_2 = L12_2()
    L11_2.Image = A3_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = L9_2 == 1
    L12_2 = L2_1.play
    L13_2 = {}
    L14_2 = A0_2._parent
    L13_2.modal = L14_2
    L13_2.object = L10_2
    L14_2 = L4_2[L9_2]
    if not L14_2 then
      L14_2 = #L4_2
      L14_2 = L4_2[L14_2]
    end
    L13_2.start_scale = L14_2
    L13_2.end_scale = 1
    L13_2.start_pos = A2_2
    L14_2 = A0_2.target_widget
    L13_2.to_icon = L14_2
    L13_2.time = L5_2
    L13_2.hide_time = 0.05
    
    function L14_2()
      local L0_3, L1_3
      L0_3 = A0_2.target_widget
      L1_3 = L0_3
      L0_3 = L0_3.animate
      L0_3(L1_3)
      L0_3 = L11_2
      if L0_3 then
        L0_3 = A0_2._parent
        L1_3 = L0_3
        L0_3 = L0_3.on_end_drop_animation
        L0_3(L1_3)
      end
    end
    
    L13_2.on_end = L14_2
    L12_2(L13_2)
    L5_2 = L5_2 + 0.1
  end
end

L3_1.show_drop = L4_1
return L3_1
