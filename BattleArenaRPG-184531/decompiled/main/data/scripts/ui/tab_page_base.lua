local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2, A1_2, A2_2)
  A0_2.layout = A2_2
  A0_2.window = A1_2
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  if not L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.LayoutManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.loadLayout
    L3_2 = A0_2.layout
    L4_2 = ""
    L5_2 = A0_2.container
    L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = L1_2[1]
    A0_2.root = L1_2
    L1_2 = L1_1.bindEvents
    L2_2 = A0_2.root
    L3_2 = A0_2.__index
    L4_2 = A0_2
    L5_2 = nil
    L6_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L2_2 = A0_2
    L1_2 = A0_2.create_ui_elements
    L1_2(L2_2)
  end
  L1_2 = A0_2.root
  L1_2.visible = true
end

L2_1.on_show = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.create_ui_elements = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.root
    L1_2.visible = false
  end
end

L2_1.on_hide = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.on_show_modal = L3_1

function L3_1(A0_2, A1_2)
end

L2_1.update = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.start_thread
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L2_1.start_thread = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_effects_scene
  return L1_2(L2_2)
end

L2_1.get_effects_scene = L3_1

function L3_1(A0_2)
  local L1_2
end

L2_1.on_show_modal = L3_1
return L2_1
