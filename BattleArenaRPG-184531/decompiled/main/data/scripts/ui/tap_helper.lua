local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()
L2_1 = {}
L2_1.max = 0.5
L2_1.min = 0.1
L2_1.mult = 0.1
L3_1 = {}
L4_1 = {}
L4_1.start = 0
L4_1.add_count = 1
L5_1 = {}
L5_1.start = 2
L5_1.add_count = 5
L6_1 = {}
L6_1.start = 4
L6_1.add_count = 10
L3_1[1] = L4_1
L3_1[2] = L5_1
L3_1[3] = L6_1

function L4_1(A0_2, A1_2, A2_2)
  A0_2.using = false
  A0_2.list_w = A1_2
  A0_2.items = A2_2
end

L1_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = error
  L3_2 = "need override"
  L2_2(L3_2)
end

L1_1.create_list_widget = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.items
  L1_2 = #L1_2
  return L1_2
end

L1_1.getItemsCount = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.items
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L1_1.getItemData = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.create_list_widget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.eventMouseButtonPressed
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_pressed
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.eventMouseButtonReleased
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_released
    L6_3 = A1_2
    L4_3(L5_3, L6_3)
  end
  
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.eventMouseLostFocus
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_lost_focus
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L1_1.createWidget = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.list_w
  L3_2 = L2_2
  L2_2 = L2_2.getIndexByWidget
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L1_1.get_item_idx = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.getItemData
  L5_2 = A0_2
  L4_2 = A0_2.get_item_idx
  L6_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L1_1.get_item = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.get_item_idx
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.getItemData
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_using
  L6_2 = A1_2
  L7_2 = L3_2
  L8_2 = L2_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L1_1.on_mouse_pressed = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.stop_using
  L4_2 = true
  L2_2(L3_2, L4_2)
end

L1_1.on_mouse_released = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.stop_using
  L2_2(L3_2)
end

L1_1.on_lost_focus = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.stop_using
  L1_2(L2_2)
end

L1_1.onBeginScroll = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  A0_2.widget = A1_2
  A0_2.data = A2_2
  A0_2.item_idx = A3_2
  A0_2.time = 0
  A0_2.total_time = 0
  A0_2.using = true
  A0_2.was_use = false
  L4_2 = L2_1.max
  A0_2.time_limit = L4_2
end

L1_1.start_using = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L2_2 = A0_2.was_use
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2._use_item
      L2_2(L3_2)
    end
  end
  A0_2.using = false
  A0_2.total_time = 0
end

L1_1.stop_using = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.using
  if L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 + A1_2
    A0_2.time = L2_2
    L2_2 = A0_2.total_time
    L2_2 = L2_2 + A1_2
    A0_2.total_time = L2_2
    L2_2 = A0_2.time
    L3_2 = A0_2.time_limit
    if L2_2 > L3_2 then
      L2_2 = A0_2.time
      L3_2 = A0_2.time_limit
      L2_2 = L2_2 - L3_2
      A0_2.time = L2_2
      L2_2 = math
      L2_2 = L2_2.max
      L3_2 = A0_2.time_limit
      L4_2 = L2_1.mult
      L3_2 = L3_2 * L4_2
      L4_2 = L2_1.min
      L2_2 = L2_2(L3_2, L4_2)
      A0_2.time_limit = L2_2
      L3_2 = A0_2
      L2_2 = A0_2._use_item
      L5_2 = A0_2
      L4_2 = A0_2.get_step
      L6_2 = A0_2.total_time
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  end
end

L1_1.update = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.data
  if not L2_2 then
    return
  end
  A0_2.was_use = true
  L3_2 = A0_2
  L2_2 = A0_2.use_item
  L4_2 = A0_2.widget
  L5_2 = A0_2.data
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L1_1._use_item = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = error
  L5_2 = "need override"
  L4_2(L5_2)
end

L1_1.use_item = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = L3_1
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

L1_1.get_step = L4_1
return L1_1
