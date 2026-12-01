local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.parent_visible = true
L2_1.name = "rules_modal"

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L2_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/rules/window.layout"
  A0_2.title = A1_2
  A0_2.text = A2_2
  A0_2.params = A3_2
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.size
  L5_2 = L4_2.height
  L5_2 = L5_2 + A2_2
  L4_2.height = L5_2
  L3_2.size = L4_2
end

L2_1.update_widget_size = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "_Main"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.title
  L1_2.caption = L2_2
  L1_2 = A0_2.params
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.set_paragraph
    L1_2(L2_2)
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_text"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "text_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = A0_2.rules_info_text
  if L4_2 then
    L4_2 = pairs
    L5_2 = A0_2.rules_info_text
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L2_2.caption = L8_2
      L9_2 = L2_2.textSize
      L10_2 = L9_2.height
      if L3_2 < L10_2 then
        L3_2 = L9_2.height
      end
    end
  end
  L4_2 = A0_2.text
  L2_2.caption = L4_2
  L4_2 = L3_2 or L4_2
  if not (0 < L3_2) or not L3_2 then
    L4_2 = L2_2.textSize
    L4_2 = L4_2.height
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L2_2.width
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.size = L5_2
  L5_2 = L1_2.canvasSize
  L6_2 = L5_2.height
  L6_2 = L4_2 - L6_2
  L5_2.height = L4_2
  L1_2.canvasSize = L5_2
  if L6_2 < 0 then
    L7_2 = {}
    L8_2 = "scroll_text"
    L9_2 = "back"
    L10_2 = "_Main"
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L14_2 = A0_2
      L13_2 = A0_2.update_widget_size
      L15_2 = L12_2
      L16_2 = L6_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.center_root
  L7_2(L8_2)
end

L2_1.on_show = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.params
  if L1_2 then
    L1_2 = A0_2.params
    L1_2 = L1_2.paragraph
    if L1_2 then
      L1_2 = A0_2.params
      L1_2 = L1_2.paragraph
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "scroll_text"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "text_info"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.caption = ""
      L4_2 = 0
      L5_2 = 1
      L6_2 = L1_2.c
      L7_2 = 1
      for L8_2 = L5_2, L6_2, L7_2 do
        L10_2 = L3_2
        L9_2 = L3_2.createWidget
        L11_2 = "TextWidget"
        L12_2 = "nx_label_h2"
        L13_2 = MyGUI
        L13_2 = L13_2.IntCoord
        L14_2 = 0
        L15_2 = L4_2
        L16_2 = L3_2.width
        L17_2 = 10
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L14_2 = MyGUI
        L14_2 = L14_2.Align
        L14_2 = L14_2()
        L15_2 = ""
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
        L10_2 = TRSTR
        L11_2 = L1_2.key
        L12_2 = "title_"
        L13_2 = L8_2
        L11_2 = L11_2 .. L12_2 .. L13_2
        L10_2 = L10_2[L11_2]
        L9_2.caption = L10_2
        L10_2 = L9_2.textSize
        L10_2 = L10_2.height
        L11_2 = MyGUI
        L11_2 = L11_2.IntSize
        L12_2 = L9_2.width
        L13_2 = L10_2
        L11_2 = L11_2(L12_2, L13_2)
        L9_2.size = L11_2
        L11_2 = L4_2 + L10_2
        L4_2 = L11_2 + 2
        L12_2 = L3_2
        L11_2 = L3_2.createWidget
        L13_2 = "TextWidget"
        L14_2 = "nx_label_text10"
        L15_2 = MyGUI
        L15_2 = L15_2.IntCoord
        L16_2 = 0
        L17_2 = L4_2
        L18_2 = L3_2.width
        L19_2 = 10
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
        L16_2 = MyGUI
        L16_2 = L16_2.Align
        L16_2 = L16_2()
        L17_2 = ""
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L12_2 = TRSTR
        L13_2 = L1_2.key
        L14_2 = "descr_"
        L15_2 = L8_2
        L13_2 = L13_2 .. L14_2 .. L15_2
        L12_2 = L12_2[L13_2]
        L11_2.caption = L12_2
        L12_2 = L11_2.textSize
        L10_2 = L12_2.height
        L12_2 = MyGUI
        L12_2 = L12_2.IntSize
        L13_2 = L11_2.width
        L14_2 = L10_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.size = L12_2
        L12_2 = L4_2 + L10_2
        L4_2 = L12_2 + 6
      end
      L5_2 = MyGUI
      L5_2 = L5_2.IntSize
      L6_2 = L3_2.width
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L3_2.size = L5_2
      L5_2 = L2_2.canvasSize
      L6_2 = L5_2.height
      L6_2 = L4_2 - L6_2
      L5_2.height = L4_2
      L2_2.canvasSize = L5_2
      if L6_2 < 0 then
        L7_2 = {}
        L8_2 = "scroll_text"
        L9_2 = "back"
        L10_2 = "_Main"
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L7_2[3] = L10_2
        L8_2 = ipairs
        L9_2 = L7_2
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L14_2 = A0_2
          L13_2 = A0_2.update_widget_size
          L15_2 = L12_2
          L16_2 = L6_2
          L13_2(L14_2, L15_2, L16_2)
        end
      end
    end
  end
end

L2_1.set_paragraph = L3_1
return L2_1
