local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.start = 0
L2_1.add_count = 1
L3_1 = {}
L3_1.start = 2
L3_1.add_count = 5
L4_1 = {}
L4_1.start = 4
L4_1.add_count = 10
L1_1[1] = L2_1
L1_1[2] = L3_1
L1_1[3] = L4_1
L2_1 = 0.1
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.value
  if not L2_2 then
    L2_2 = 1
  end
  A0_2.value = L2_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = A1_2.increase_btn
  L3_2.btn = L4_2
  L4_2 = A1_2.max_value
  L3_2.target_value = L4_2
  L3_2.multiplyier = 1
  L4_2 = {}
  L5_2 = A1_2.decrease_btn
  L4_2.btn = L5_2
  L5_2 = A1_2.min_value
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.target_value = L5_2
  L4_2.multiplyier = -1
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.directions = L2_2
  L2_2 = A1_2.max_btn
  if L2_2 then
    L2_2 = A1_2.max_btn
    L3_2 = L2_2
    L2_2 = L2_2.eventMouseButtonClick
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.set_max
      L0_3(L1_3)
    end
    
    L2_2(L3_2, L4_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.directions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.btn
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonPressed
    
    function L9_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.on_mouse_pressed
      L6_3 = L6_2
      L4_3(L5_3, L6_3)
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = L6_2.btn
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonReleased
    
    function L9_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.on_mouse_released
      L6_3 = L6_2
      L4_3(L5_3, L6_3)
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = L6_2.btn
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseLostFocus
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_lost_focus
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L7_2(L8_2, L9_2)
  end
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_using
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_mouse_pressed = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.stop_using
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.on_mouse_released = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.stop_using
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L3_1.on_lost_focus = L4_1

function L4_1(A0_2, A1_2)
  A1_2.using = true
  A1_2.time = 0
  A1_2.period_time = 0
  A1_2.used_ones = false
end

L3_1.start_using = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A1_2.using = false
  if A2_2 then
    L3_2 = A1_2.used_ones
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.set_value
      L5_2 = A1_2
      L6_2 = 1
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L3_1.stop_using = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = ipairs
  L3_2 = A0_2.directions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.using
    if L7_2 then
      L7_2 = L6_2.time
      L7_2 = L7_2 + A1_2
      L6_2.time = L7_2
      L7_2 = L6_2.period_time
      L7_2 = L7_2 + A1_2
      L6_2.period_time = L7_2
      L7_2 = L6_2.period_time
      L8_2 = L2_1
      if L7_2 > L8_2 then
        L7_2 = L6_2.period_time
        L8_2 = L2_1
        L7_2 = L7_2 - L8_2
        L6_2.period_time = L7_2
        L8_2 = A0_2
        L7_2 = A0_2.set_value
        L9_2 = L6_2
        L11_2 = A0_2
        L10_2 = A0_2.get_step
        L12_2 = L6_2.time
        L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      end
    end
  end
end

L3_1.update = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = A1_2.target_value
  L5_2 = A1_2.multiplyier
  L4_2 = L4_2 * L5_2
  L5_2 = A0_2.value
  L6_2 = A1_2.multiplyier
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 + A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.multiplyier
  L4_2 = L3_2 * L4_2
  A0_2.value = L4_2
  A1_2.used_ones = true
  L5_2 = A0_2
  L4_2 = A0_2.set_external_value
  L6_2 = A0_2.value
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.value
  L5_2 = A1_2.target_value
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.stop_using
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L3_1.set_value = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.directions
  L1_2 = L1_2[1]
  L1_2 = L1_2.target_value
  A0_2.value = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.set_external_value
  L3_2 = A0_2.value
  L1_2(L2_2, L3_2)
end

L3_1.set_max = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = L1_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.start
    if A1_2 < L8_2 then
      break
    end
    L2_2 = L7_2.add_count
  end
  return L2_2
end

L3_1.get_step = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.value
  if L2_2 then
    L2_2 = A1_2.value
    A0_2.value = L2_2
  end
  L2_2 = A1_2.max_value
  if L2_2 then
    L2_2 = A0_2.directions
    L2_2 = L2_2[1]
    L3_2 = A1_2.max_value
    L2_2.target_value = L3_2
  end
  L2_2 = A1_2.min_value
  if L2_2 then
    L2_2 = A0_2.directions
    L2_2 = L2_2[2]
    L3_2 = A1_2.min_value
    L2_2.target_value = L3_2
  end
end

L3_1.update_data = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.set_external_value = L4_1
return L3_1
