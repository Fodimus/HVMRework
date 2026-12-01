local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "ui.message_box"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = L0_1
L2_1 = L2_1(L3_1)

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.show
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2._widget
  L3_2 = A0_2.thread
  if not L3_2 then
    L3_2 = application
    L3_2 = L3_2.thread
  end
  L4_2 = true
  L5_2 = A0_2.lock_time
  if not L5_2 then
    L5_2 = 10
  end
  L6_2 = 0
  L7_2 = A0_2.lock_buttons
  if not L7_2 then
    L7_2 = {}
    L8_2 = "ok"
    L7_2[1] = L8_2
  end
  L8_2 = pairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L2_2
    L13_2 = L2_2.findWidget
    L15_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.needMouse = false
    L14_2 = L1_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L17_2 = A0_2[L12_2]
    L17_2 = L17_2.text_timer
    L16_2 = L16_2[L17_2]
    L17_2 = math
    L17_2 = L17_2.ceil
    L18_2 = L5_2
    L17_2 = L17_2(L18_2)
    L15_2.time = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L13_2.caption = L14_2
  end
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = L4_2
    if L2_3 then
      L2_3 = L6_2
      L2_3 = L2_3 + A1_3
      L6_2 = L2_3
      L2_3 = L6_2
      if L2_3 < 0.5 then
        return
      end
      L2_3 = L5_2
      L3_3 = L6_2
      L2_3 = L2_3 - L3_3
      L5_2 = L2_3
      L2_3 = 0
      L6_2 = L2_3
      L2_3 = L5_2
      if L2_3 <= 0 then
        L2_3 = pairs
        L3_3 = L7_2
        L2_3, L3_3, L4_3 = L2_3(L3_3)
        for L5_3, L6_3 in L2_3, L3_3, L4_3 do
          L7_3 = L2_2
          L8_3 = L7_3
          L7_3 = L7_3.findWidget
          L9_3 = L6_3
          L7_3 = L7_3(L8_3, L9_3)
          L8_3 = TRSTR
          L9_3 = A0_2[L6_3]
          L9_3 = L9_3.text
          L8_3 = L8_3[L9_3]
          L7_3.caption = L8_3
          L7_3.needMouse = true
        end
        L2_3 = false
        L4_2 = L2_3
      else
        L2_3 = pairs
        L3_3 = L7_2
        L2_3, L3_3, L4_3 = L2_3(L3_3)
        for L5_3, L6_3 in L2_3, L3_3, L4_3 do
          L7_3 = L2_2
          L8_3 = L7_3
          L7_3 = L7_3.findWidget
          L9_3 = L6_3
          L7_3 = L7_3(L8_3, L9_3)
          L8_3 = L1_1.format
          L9_3 = {}
          L10_3 = TRSTR
          L11_3 = A0_2[L6_3]
          L11_3 = L11_3.text_timer
          L10_3 = L10_3[L11_3]
          L11_3 = math
          L11_3 = L11_3.ceil
          L12_3 = L5_2
          L11_3 = L11_3(L12_3)
          L9_3.time = L11_3
          L9_3[1] = L10_3
          L8_3 = L8_3(L9_3)
          L7_3.caption = L8_3
        end
      end
    end
  end
  
  L1_2.update = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.AddThread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = 0
    while true do
      L1_3 = L1_2.closed
      if L1_3 then
        break
      end
      L1_3 = L4_2
      if not L1_3 then
        break
      end
      L1_3 = L1_2
      L2_3 = L1_3
      L1_3 = L1_3.update
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L1_3 = L1_3()
      L0_3 = L1_3
    end
  end
  
  L8_2(L9_2, L10_2)
  return L1_2
end

L2_1.show = L3_1
return L2_1
