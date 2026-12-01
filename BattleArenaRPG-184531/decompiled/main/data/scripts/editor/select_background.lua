local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.name = "select_background"
L3_1.layout = "editor/select_background.layout"

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.backgrounds = L1_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = L2_1.battles
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ipairs
    L8_2 = L6_2.waves
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.bg
      L13_2 = L1_2[L12_2]
      if not L13_2 then
        L13_2 = {}
        L14_2 = L6_2.id
        L13_2.stage = L14_2
        L13_2.bg = L12_2
        L1_2[L12_2] = L13_2
      end
    end
  end
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.backgrounds
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L3_1._init = L4_1

function L4_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.accepted = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L3_1.on_back_MouseButtonClick = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.accepted = false
  L1_2 = {}
  A0_2.w_data = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "choose"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.delegate = A0_2
end

L3_1.on_show = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.backgrounds
  L1_2 = #L1_2
  return L1_2
end

L3_1.getItemsCount = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.backgrounds
  L3_2 = A1_2 + 1
  L2_2 = L2_2[L3_2]
  return L2_2
end

L3_1.getItemData = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "SceneObjectWidget"
  L5_2 = "ng_common_object"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 0
  L8_2 = 0
  L9_2 = A1_2.width
  L10_2 = A1_2.height
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2()
  L8_2 = "scene"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2.inheritsPick = true
  return L2_2
end

L3_1.createWidget = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = {}
  w_data = L2_2
  L2_2 = w_data
  L2_2.bg = A0_2
  L2_2 = w_data
  L3_2 = Sandbox
  L3_2 = L3_2.Background
  L3_2 = L3_2()
  L2_2.obj = L3_2
  L2_2 = w_data
  L2_2 = L2_2.obj
  L3_2 = L2_2
  L2_2 = L2_2.Load
  L4_2 = application
  L4_2 = L4_2.background_file
  L5_2 = "gamedata/art/backgrounds/"
  L6_2 = A0_2.bg
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = w_data
  L2_2 = L2_2.obj
  L2_2.Fullscreen = false
  L2_2 = w_data
  L3_2 = Sandbox
  L3_2 = L3_2.Container
  L3_2 = L3_2()
  L2_2.scene = L3_2
  L2_2 = w_data
  L2_2 = L2_2.scene
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = w_data
  L4_2 = L4_2.obj
  L2_2(L3_2, L4_2)
  L2_2 = w_data
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A2_2.scene
  if not L4_2 then
    L5_2 = L4_1
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
    A2_2.scene = L4_2
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.scene
  L5_2.object = L6_2
  L5_2 = L4_2.scene
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.width
  L7_2 = L4_2.obj
  L7_2 = L7_2.Width
  L6_2 = L6_2 / L7_2
  L5_2.Scale = L6_2
end

L3_1.updateWidget = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A1_2.bg
  A0_2.background = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L3_1.onItemClick = L5_1
return L3_1
