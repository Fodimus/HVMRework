local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._widget = A1_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = {}
  end
  A0_2._config = L3_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2._current
  if L2_2 then
    L2_2 = A0_2._current
    L3_2 = L2_2
    L2_2 = L2_2.Stop
    L2_2(L3_2)
  end
  if A1_2 then
    L2_2 = A0_2._widget
    L2_2.Origin = A1_2
  end
  L2_2 = A0_2._widget
  L2_2.visible = true
  L2_2 = L1_1.build_sequency
  L3_2 = {}
  L4_2 = {}
  L5_2 = A0_2._current
  L4_2.processor = L5_2
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.ControllerElastic
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.ControllerScale
  L10_2 = A0_2._widget
  L10_2 = L10_2.Transform
  L9_2 = L9_2(L10_2)
  L8_2.Begin = 0
  L8_2.End = 1
  L8_2[1] = L9_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2._config
  L7_2 = L7_2.phases
  if not L7_2 then
    L7_2 = 1
  end
  L5_2.Phases = L7_2
  L7_2 = A0_2._config
  L7_2 = L7_2.hard
  if not L7_2 then
    L7_2 = 8
  end
  L5_2.Hard = L7_2
  L5_2[1] = L6_2
  L6_2 = A0_2._config
  L6_2 = L6_2.time
  if not L6_2 then
    L6_2 = 0.3
  end
  L4_2.time = L6_2
  L4_2[1] = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.Start
  L3_2(L4_2)
  L3_2 = A0_2._widget
  L3_2 = L3_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2._current = L2_2
end

L2_1.show = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._current
  if L2_2 then
    L2_2 = A0_2._current
    L3_2 = L2_2
    L2_2 = L2_2.Stop
    L2_2(L3_2)
  end
  if A1_2 then
    L2_2 = A0_2._widget
    L2_2.visible = false
  else
    L2_2 = L1_1.build_sequency
    L3_2 = {}
    L4_2 = A0_2._current
    L3_2.processor = L4_2
    L4_2 = {}
    L5_2 = {}
    L6_2 = Sandbox
    L6_2 = L6_2.ControllerScale
    L7_2 = A0_2._widget
    L7_2 = L7_2.Transform
    L6_2 = L6_2(L7_2)
    L5_2.Begin = 1
    L5_2.End = 0
    L5_2[1] = L6_2
    L6_2 = A0_2._config
    L6_2 = L6_2.hide_time
    if not L6_2 then
      L6_2 = 0.3
    end
    L4_2.time = L6_2
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_hide_complete
      L0_3(L1_3)
    end
    
    L4_2.on_end = L6_2
    L4_2[1] = L5_2
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L4_2 = L2_2
    L3_2 = L2_2.Start
    L3_2(L4_2)
    L3_2 = A0_2._widget
    L3_2 = L3_2.Thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    A0_2._current = L2_2
  end
end

L2_1.hide = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._widget
  L1_2.visible = false
end

L2_1.on_hide_complete = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2._current
  L1_2 = A0_2._current
  L1_2 = not L1_2 or L1_2
  return L1_2
end

L2_1.is_complete = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  while true do
    L2_2 = A0_2
    L1_2 = A0_2.is_complete
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L2_1.wait = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = A0_2.widgets
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L2_1
    L7_2 = L5_2
    L8_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L9_2 = {}
    L10_2 = L5_2.width
    L10_2 = L10_2 / 2
    L11_2 = L5_2.height
    L11_2 = L11_2 / 2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2(L8_2, L9_2)
    L7_2 = coroutine
    L7_2 = L7_2.yield
    L8_2 = A0_2.delay
    L7_2(L8_2)
  end
end

L2_1.show_serie = L3_1
return L2_1
