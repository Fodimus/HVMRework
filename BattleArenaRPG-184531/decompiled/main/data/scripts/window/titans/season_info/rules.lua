local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rewards_fill"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1.name = "titans_rules"

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/titans/rules_window.layout"
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L6_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.width
  L3_2 = 0
  L4_2 = L2_2 - 12
  L5_2 = 6
  L6_2 = 4
  L7_2 = L3_1.get_legend_hero_color
  L7_2 = L7_2()
  L8_2 = L6_1.create_text_widget
  L9_2 = L1_2
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L4_2
  L13_2 = "nx_label_h2"
  L14_2 = L7_2
  L15_2 = TRSTR
  L15_2 = L15_2["titans_pve.rules.title_titans"]
  L14_2 = L14_2 .. L15_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L8_2.height
  L9_2 = L5_2 + L9_2
  L5_2 = L9_2 + L6_2
  L9_2 = L6_1.create_text_widget
  L10_2 = L1_2
  L11_2 = L3_2
  L12_2 = L5_2
  L13_2 = L4_2
  L14_2 = "nx_label_h4_ol"
  L15_2 = TRSTR
  L15_2 = L15_2["titans_pve.rules.descr_titans_1"]
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L9_2.height
  L10_2 = L5_2 + L10_2
  L5_2 = L10_2 + 4
  L10_2 = L2_1.create_image_widget
  L11_2 = L1_2
  L12_2 = {}
  L12_2.w = 201
  L12_2.h = 86
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = application
  L11_2 = L11_2.resources
  L12_2 = L11_2
  L11_2 = L11_2.GetDelayedImage
  L13_2 = "gamedata/art/titans/rules_elements.nxi"
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.image = L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntPoint
  L12_2 = 133
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.position = L11_2
  L12_2 = A0_2
  L11_2 = A0_2.create_elements_widgets
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  L11_2 = L10_2.height
  L5_2 = L5_2 + L11_2
  L11_2 = L6_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = TRSTR
  L17_2 = L17_2["titans_pve.rules.descr_titans_2"]
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = L11_2
  L11_2 = L9_2.height
  L11_2 = L5_2 + L11_2
  L5_2 = L11_2 + L6_2
  L11_2 = L6_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h2"
  L17_2 = L7_2
  L18_2 = TRSTR
  L18_2 = L18_2["titans_pve.rules.title_pve"]
  L17_2 = L17_2 .. L18_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L8_2 = L11_2
  L11_2 = L8_2.height
  L11_2 = L5_2 + L11_2
  L5_2 = L11_2 + L6_2
  L11_2 = L6_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = TRSTR
  L17_2 = L17_2["titans_pve.rules.descr_pve"]
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = L11_2
  L11_2 = L9_2.height
  L11_2 = L5_2 + L11_2
  L5_2 = L11_2 + L6_2
  L11_2 = L6_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h2"
  L17_2 = L7_2
  L18_2 = TRSTR
  L18_2 = L18_2["titans_pve.rules.title_battle"]
  L17_2 = L17_2 .. L18_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L8_2 = L11_2
  L11_2 = L8_2.height
  L11_2 = L5_2 + L11_2
  L5_2 = L11_2 + L6_2
  L11_2 = L6_1.create_text_widget
  L12_2 = L1_2
  L13_2 = L3_2
  L14_2 = L5_2
  L15_2 = L4_2
  L16_2 = "nx_label_h4_ol"
  L17_2 = TRSTR
  L17_2 = L17_2["titans_pve.rules.descr_battle"]
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L9_2 = L11_2
  L11_2 = L9_2.height
  L11_2 = L5_2 + L11_2
  L5_2 = L11_2 + L6_2
  L5_2 = L5_2 + 6
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L1_2.canvasSize
  L12_2 = L12_2.width
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L1_2.canvasSize = L11_2
end

L6_1.fill_data = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L7_2 = A0_2
  L6_2 = A0_2.createWidget
  L8_2 = "TextWidget"
  L9_2 = A4_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A3_2
  L14_2 = 10
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2()
  L12_2 = ""
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = L6_2
  L7_2 = L6_2.setProperty
  L9_2 = "WordWrap"
  L10_2 = "true"
  L7_2(L8_2, L9_2, L10_2)
  L6_2.caption = A5_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L6_2.width
  L9_2 = L6_2.textSize
  L9_2 = L9_2.height
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  return L6_2
end

L6_1.create_text_widget = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  A1_2.inheritsPick = true
  L2_2 = {}
  L3_2 = {}
  L4_2 = 38
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = 0
  L6_2 = 53
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = 76
  L7_2 = 53
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = 168
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = 168
  L9_2 = 53
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L3_2 = {}
  L4_2 = "time"
  L5_2 = "void"
  L6_2 = "destiny"
  L7_2 = "sun"
  L8_2 = "shadow"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A1_2
    L9_2 = A1_2.createWidget
    L11_2 = "Widget"
    L12_2 = "PanelEmpty"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = L8_2[1]
    L15_2 = L8_2[2]
    L16_2 = 32
    L17_2 = 32
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L9_2.inheritsPick = false
    L10_2 = L4_1.setup_button_click
    L11_2 = L9_2
    
    function L12_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = L9_2
      L4_3 = TRSTR
      L5_3 = "titan.element."
      L6_3 = L7_2
      L6_3 = L3_2[L6_3]
      L5_3 = L5_3 .. L6_3
      L4_3 = L4_3[L5_3]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L10_2(L11_2, L12_2)
  end
end

L6_1.create_elements_widgets = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L6_1.show_popup = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1.on_close = L7_1
return L6_1
