local L0_1, L1_1
L0_1 = {}

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2._animate_scroll_thread
  if L3_2 then
    L3_2 = A0_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.RemoveThread
    L5_2 = A0_2._animate_scroll_thread
    L3_2(L4_2, L5_2)
  end
  L3_2 = A2_2.max_start_speed
  if not L3_2 then
    L3_2 = 8000
  end
  L4_2 = A2_2.max_time
  L5_2 = L4_2 / 2
  L6_2 = A2_2.item
  L7_2 = A2_2.index
  if not L7_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.id
  end
  L8_2 = A2_2.offset
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = A2_2.speed_up
  if not L9_2 then
    L9_2 = 1
  end
  L10_2 = A1_2.itemSize
  L11_2 = 0
  L12_2 = Sandbox
  L12_2 = L12_2.LuaThread
  
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = L7_2
    L0_3 = L0_3 - 2
    if L0_3 < 0 then
      L0_3 = 0
    end
    L1_3 = A1_2
    L2_3 = L1_3
    L1_3 = L1_3.getPageScroll
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L8_2
    L1_3 = L1_3 - L2_3
    L2_3 = A1_2
    L3_3 = L2_3
    L2_3 = L2_3.getWidgetByIndex
    L4_3 = L7_2
    L4_3 = L4_3 - 1
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = math
    L3_3 = L3_3.abs
    L4_3 = A1_2.scroll
    L4_3 = L1_3 - L4_3
    L3_3 = L3_3(L4_3)
    L4_3 = L3_3
    L5_3 = math
    L5_3 = L5_3.min
    L6_3 = L5_2
    L6_3 = L4_3 / L6_3
    L7_3 = L3_2
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = math
    L6_3 = L6_3.ceil
    L7_3 = L5_2
    L7_3 = L5_3 * L7_3
    L7_3 = L4_3 - L7_3
    L8_3 = L5_2
    L9_3 = L5_2
    L8_3 = L8_3 * L9_3
    L7_3 = L7_3 / L8_3
    L6_3 = L6_3(L7_3)
    L7_3 = L3_3
    L8_3 = L9_2
    L8_3 = L6_3 * L8_3
    L9_3 = A2_2.deviation
    if not L9_3 then
      L9_3 = L10_2
      L9_3 = L9_3 * 0.5
    end
    while not L2_3 or L7_3 > L9_3 do
      L10_3 = coroutine
      L10_3 = L10_3.yield
      L10_3 = L10_3()
      L11_3 = L11_2
      L11_3 = L11_3 + L10_3
      L11_2 = L11_3
      L11_3 = L0_1.calc_new_scroll
      L12_3 = A1_2
      L13_3 = L1_3
      L14_3 = L10_3
      L15_3 = L5_3
      L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3)
      A1_2.scroll = L11_3
      L11_3 = math
      L11_3 = L11_3.abs
      L12_3 = A1_2.scroll
      L12_3 = L1_3 - L12_3
      L11_3 = L11_3(L12_3)
      L7_3 = L11_3
      L11_3 = L11_2
      L12_3 = L5_2
      if L11_3 >= L12_3 then
        L11_3 = math
        L11_3 = L11_3.floor
        L12_3 = L5_3 * L5_3
        L13_3 = 2 * L7_3
        L12_3 = L12_3 / L13_3
        L11_3 = L11_3(L12_3)
        L8_3 = -L11_3
      end
      L11_3 = L8_3 * L10_3
      L5_3 = L5_3 + L11_3
      L11_3 = A1_2
      L12_3 = L11_3
      L11_3 = L11_3.getWidgetByIndex
      L13_3 = L7_2
      L13_3 = L13_3 - 1
      L11_3 = L11_3(L12_3, L13_3)
      L2_3 = L11_3
      if L2_3 then
        L11_3 = A0_2.on_end_scroll
        if L11_3 then
          L11_3 = A0_2
          L12_3 = L11_3
          L11_3 = L11_3.on_end_scroll
          L13_3 = A1_2
          L14_3 = -L1_3
          L11_3(L12_3, L13_3, L14_3)
        end
      end
    end
    A0_2._animate_scroll_thread = nil
  end
  
  L12_2 = L12_2(L13_2)
  A0_2._animate_scroll_thread = L12_2
end

L0_1.animate_scroll_item = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = nil
  L5_2 = A0_2.scroll
  L6_2 = A0_2.scroll
  if A1_2 < L6_2 then
    L6_2 = A0_2.scroll
    L7_2 = math
    L7_2 = L7_2.max
    L8_2 = A2_2 * A3_2
    L9_2 = 1
    L7_2 = L7_2(L8_2, L9_2)
    L5_2 = L6_2 - L7_2
  else
    L6_2 = A0_2.scroll
    if A1_2 > L6_2 then
      L6_2 = A0_2.scroll
      L7_2 = math
      L7_2 = L7_2.max
      L8_2 = A2_2 * A3_2
      L9_2 = 1
      L7_2 = L7_2(L8_2, L9_2)
      L5_2 = L6_2 + L7_2
    end
  end
  L6_2 = A0_2.scroll
  L6_2 = A1_2 - L6_2
  L7_2 = A1_2 - L5_2
  L6_2 = L6_2 * L7_2
  if 0 <= L6_2 then
    L4_2 = L5_2
  else
    L4_2 = A1_2
  end
  return L4_2
end

L0_1.calc_new_scroll = L1_1
return L0_1
