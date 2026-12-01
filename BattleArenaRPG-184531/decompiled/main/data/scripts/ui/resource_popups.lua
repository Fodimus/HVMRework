local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.resource_drop_label"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.resource_label"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L5_1 = 100
L6_1 = 120

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2._container = A2_2
  L3_2 = {}
  A0_2._labels = L3_2
  A0_2._scene = A1_2
  L3_2 = A0_2._container
  L3_2 = L3_2.Thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3 = L2_3()
      L0_3(L1_3, L2_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L4_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.loadLayout
  L3_2 = "ui/common/resources.layout"
  L4_2 = ""
  L5_2 = A0_2.gui
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L1_2[1]
  L2_2 = {}
  L3_2 = A0_2.gui
  L3_2 = L3_2.width
  L4_2 = L1_2.height
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L1_2.needMouse = false
  L3_2 = L1_2
  L2_2 = L1_2.getChildCount
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.getChildAt
    L9_2 = L6_2 - 1
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  end
  L3_2 = L4_1
  L4_2 = A0_2
  L5_2 = L1_2
  return L3_2(L4_2, L5_2)
end

L4_1.create = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.find_label
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.create_label
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2 = L4_2
  end
  return L3_2
end

L4_1.get_label = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._labels
  L2_2 = L2_2[A1_2]
  return L2_2
end

L4_1.find_label = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._container
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_resource_label_"
  L5_2 = A1_2
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = log
    L3_2 = L3_2.error
    L4_2 = "[resources]"
    L5_2 = "not found drop target for "
    L6_2 = A1_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = nil
    return L3_2
  end
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.setUserString
  L5_2 = "resource"
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L1_1
  L4_2 = L2_2
  L5_2 = A0_2._scene
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2._root
  L4_2 = L4_2.Color
  L4_2.Alpha = 0
  if A1_2 == "energy" then
    L4_2 = L3_1.configure_energy_label
    L5_2 = L3_2
    L4_2(L5_2)
  elseif A1_2 == "exp" then
    L4_2 = L3_1.configure_exp_label
    L5_2 = L3_2
    L7_2 = L3_2
    L6_2 = L3_2.findWidget
    L8_2 = "exp_progress"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = A0_2._labels
  L4_2[A1_2] = L3_2
  return L3_2
end

L4_1.create_label = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.resource
  L3_2 = assert
  L5_2 = A0_2
  L4_2 = A0_2.get_label
  L6_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_label
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = L3_2
    L4_2 = L3_2.drop_items
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L4_1.drop_resource = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2._labels
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.discard
    L6_2(L7_2)
  end
end

L4_1.discard = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L4_2 = A0_2
  L3_2 = A0_2.get_label
  L5_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_label
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L3_2 = L2_2.animate_spent
    L3_2(L4_2)
  end
end

L4_1.animate_spent = L7_1

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2._root
  L2_2 = L2_2.visible
  if not L2_2 then
    L2_2 = A1_2._root
    L2_2.visible = true
    L2_2 = A1_2._root
    L2_2 = L2_2.Color
    L2_2.Alpha = 0
  end
end

L4_1.show_label = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2._labels
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2._root
    L7_2 = L7_2.visible
    if L7_2 then
      L7_2 = L6_2._root
      L7_2 = L7_2.Color
      L7_2 = L7_2.Alpha
      L9_2 = L6_2
      L8_2 = L6_2.drop_complete
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L7_2 = L7_2 - A1_2
        if L7_2 < 0 then
          L8_2 = L6_2._root
          L8_2 = L8_2.Color
          L8_2.Alpha = 0
          L8_2 = L6_2._root
          L8_2.visible = false
          return
        end
      else
        L8_2 = A1_2 * 4
        L7_2 = L7_2 + L8_2
        if 1 < L7_2 then
          L7_2 = 1
        end
      end
      L8_2 = L6_2._root
      L8_2 = L8_2.Color
      L8_2.Alpha = L7_2
    end
  end
end

L4_1.update = L7_1
return L4_1
