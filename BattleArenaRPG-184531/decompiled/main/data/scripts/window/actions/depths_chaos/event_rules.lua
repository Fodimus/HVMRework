local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.actions.depths_chaos.rules"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L2_1.name = "depths_chaos_event_rules"
L2_1.parent_visible = true

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/depths_chaos/event_rules.layout"
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_area"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 6
  L3_2 = L1_1.get_legend_hero_color
  L3_2 = L3_2()
  L4_2 = ipairs
  L5_2 = {}
  L6_2 = "souls"
  L7_2 = "attacks"
  L8_2 = "rewards"
  L9_2 = "guild"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.create_text_widget
    L10_2 = L1_2
    L11_2 = 0
    L12_2 = L2_2
    L13_2 = L1_2.width
    L13_2 = L13_2 - 12
    L14_2 = "nx_label_h2"
    L15_2 = L3_2
    L16_2 = TRSTR
    L17_2 = "depths_chaos_event.rules."
    L18_2 = L8_2
    L19_2 = ".title"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L16_2 = L16_2[L17_2]
    L15_2 = L15_2 .. L16_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L10_2 = L9_2.height
    L10_2 = L2_2 + L10_2
    L2_2 = L10_2 + 4
    L10_2 = A0_2.create_text_widget
    L11_2 = L1_2
    L12_2 = 0
    L13_2 = L2_2
    L14_2 = L1_2.width
    L14_2 = L14_2 - 12
    L15_2 = "nx_label_h4_ol"
    L16_2 = TRSTR
    L17_2 = "depths_chaos_event.rules."
    L18_2 = L8_2
    L19_2 = ".text"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L16_2 = L16_2[L17_2]
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = L10_2.height
    L11_2 = L2_2 + L11_2
    L2_2 = L11_2 + 12
  end
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L1_2.width
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.canvasSize = L4_2
end

L2_1.fill_data = L3_1
return L2_1
