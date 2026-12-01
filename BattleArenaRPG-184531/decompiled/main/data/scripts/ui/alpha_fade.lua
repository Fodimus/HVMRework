local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.widget = A1_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = 1
  end
  A0_2.alpha = L3_2
  A0_2.speed = 1
  A1_2.alpha = 0
  A1_2.visible = false
  A0_2.visible = false
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.widget
  L2_2.visible = true
  if not A1_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.ControllerManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.createItem
    L4_2 = "ControllerFadeAlpha"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2.alpha
    L2_2.alpha = L3_2
    L3_2 = A0_2.speed
    L2_2.coef = L3_2
    L4_2 = L2_2
    L3_2 = L2_2.eventPostAction
    
    function L5_2(A0_3, A1_3)
      A0_2.visible = true
    end
    
    L3_2(L4_2, L5_2)
    L3_2 = MyGUI
    L3_2 = L3_2.ControllerManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.addItem
    L5_2 = A0_2.widget
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  else
    A0_2.visible = true
    L2_2 = A0_2.widget
    L3_2 = A0_2.alpha
    L2_2.alpha = L3_2
  end
end

L1_1.show = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = MyGUI
  L1_2 = L1_2.ControllerManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.createItem
  L3_2 = "ControllerFadeAlpha"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.alpha = 0
  L2_2 = A0_2.speed
  L1_2.coef = L2_2
  A0_2.visible = false
  L3_2 = L1_2
  L2_2 = L1_2.eventPostAction
  
  function L4_2(A0_3, A1_3)
    A0_3.visible = false
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = MyGUI
  L2_2 = L2_2.ControllerManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.addItem
  L4_2 = A0_2.widget
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L1_1.hide = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide
    L2_2(L3_2)
  end
end

L1_1.set_visible = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.visible
  L2_2 = A0_2.widget
  L2_2 = L2_2.visible
  L1_2 = L1_2 == L2_2
  return L1_2
end

L1_1.completed = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = 1
  L5_2 = windget
  L6_2 = L5_2
  L5_2 = L5_2.getChildCount
  L5_2 = L5_2(L6_2)
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.getChildAt
    L10_2 = L7_2 - 1
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = child
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L8_2.visible = false
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    function L6_2(A0_3, A1_3)
      local L2_3, L3_3
      
      L2_3 = A0_3.top
      L3_3 = A1_3.top
      L2_3 = L2_3 < L3_3
      return L2_3
    end
  end
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L1_1
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2
    L9_2 = L9_2.show
    L9_2(L10_2)
    L9_2 = L0_1.pause
    L10_2 = A2_2
    L9_2(L10_2)
  end
end

L1_1.show_widget_childs = L2_1
return L1_1
