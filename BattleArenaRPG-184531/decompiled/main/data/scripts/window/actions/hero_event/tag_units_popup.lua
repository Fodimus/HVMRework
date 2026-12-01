local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.battle_pass.reward_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L6_1 = L6_1()
L7_1 = 4
L8_1 = 3

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L5_1
  L6_2 = L3_2
  L5_2 = L3_2.loadLayout
  L7_2 = "ui/actions/hero_event/tag_units_popup.layout"
  L8_2 = ""
  L9_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.root = L4_2
  L4_2 = assert
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A0_2._window = L4_2
end

L6_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L2_1.show
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.show = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = {}
  L3_2 = {}
  L2_2[1] = L3_2
  L3_2 = nil
  L4_2 = 0
  L5_2 = 1
  L6_2 = ipairs
  L7_2 = A1_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L4_2 = L4_2 + 1
    L11_2 = L7_1
    if L4_2 > L11_2 then
      L11_2 = L7_1
      L4_2 = L4_2 - L11_2
      L5_2 = L5_2 + 1
      L11_2 = L8_1
      if L5_2 > L11_2 then
        L3_2 = true
        break
      end
      L11_2 = {}
      L2_2[L5_2] = L11_2
    end
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2[L5_2]
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L2_2
  L7_2 = L3_2
  return L6_2, L7_2
end

L6_1.prepear_units = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
  L2_2 = A1_2.units
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "title"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "description_bottom"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.prepear_units
  L9_2 = L2_2
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2[1]
  L10_2 = #L9_2
  L11_2 = 40
  L12_2 = L10_2 * L11_2
  L13_2 = L10_2 - 1
  L13_2 = 3 * L13_2
  L12_2 = L12_2 + L13_2
  L13_2 = math
  L13_2 = L13_2.max
  L14_2 = 180
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = L12_2
  L16_2 = L6_2.height
  L14_2 = L14_2(L15_2, L16_2)
  L6_2.size = L14_2
  L15_2 = L6_2
  L14_2 = L6_2.destroyAllChilds
  L14_2(L15_2)
  L14_2 = 0
  L15_2 = ipairs
  L16_2 = L7_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L21_2 = L6_2
    L20_2 = L6_2.createWidget
    L22_2 = "Widget"
    L23_2 = "PanelEmpty"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = 0
    L26_2 = L14_2
    L27_2 = L12_2
    L28_2 = L11_2
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = ""
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L21_2 = 0
    L22_2 = {}
    L23_2 = ipairs
    L24_2 = L19_2
    L23_2, L24_2, L25_2 = L23_2(L24_2)
    for L26_2, L27_2 in L23_2, L24_2, L25_2 do
      L29_2 = L20_2
      L28_2 = L20_2.createWidget
      L30_2 = "Widget"
      L31_2 = "nx_mini_hero_cell_with_level"
      L32_2 = MyGUI
      L32_2 = L32_2.IntCoord
      L33_2 = L21_2
      L34_2 = 0
      L35_2 = L11_2
      L36_2 = L11_2
      L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
      L33_2 = MyGUI
      L33_2 = L33_2.Align
      L33_2 = L33_2()
      L34_2 = ""
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
      L29_2 = table
      L29_2 = L29_2.insert
      L30_2 = L22_2
      L31_2 = L28_2
      L29_2(L30_2, L31_2)
      L29_2 = L3_1.fill_layout
      L30_2 = L28_2
      L31_2 = L27_2
      L29_2(L30_2, L31_2)
      L29_2 = L28_2.width
      L29_2 = L21_2 + L29_2
      L21_2 = L29_2 + 3
    end
    L23_2 = L1_1.center_widgets_in_container_h
    L24_2 = L20_2
    L25_2 = L22_2
    L26_2 = 3
    L23_2(L24_2, L25_2, L26_2)
    L23_2 = L14_2 + L11_2
    L14_2 = L23_2 + 3
  end
  L15_2 = 6
  L16_2 = L0_1.format
  L17_2 = {}
  L18_2 = TRSTR
  L18_2 = L18_2["hero_event.tags_popup.title"]
  L19_2 = TRSTR
  L20_2 = "icon_"
  L21_2 = A1_2.tag
  L20_2 = L20_2 .. L21_2
  L19_2 = L19_2[L20_2]
  L17_2.tag = L19_2
  L17_2[1] = L18_2
  L16_2 = L16_2(L17_2)
  L4_2.caption = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntPoint
  L17_2 = 0
  L18_2 = 0
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.position = L16_2
  L16_2 = MyGUI
  L16_2 = L16_2.IntSize
  L17_2 = L13_2
  L18_2 = L4_2.textSize
  L18_2 = L18_2.height
  L16_2 = L16_2(L17_2, L18_2)
  L4_2.size = L16_2
  L16_2 = L4_2.top
  L17_2 = L4_2.height
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + L15_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = L13_2 - L12_2
  L18_2 = L18_2 * 0.5
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L6_2.position = L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = L12_2
  L19_2 = L14_2
  L17_2 = L17_2(L18_2, L19_2)
  L6_2.size = L17_2
  L17_2 = L6_2.height
  L17_2 = L16_2 + L17_2
  L16_2 = L17_2 + L15_2
  if L8_2 then
    L5_2.visible = true
    L17_2 = MyGUI
    L17_2 = L17_2.IntPoint
    L18_2 = 0
    L19_2 = L16_2
    L17_2 = L17_2(L18_2, L19_2)
    L5_2.position = L17_2
    L17_2 = MyGUI
    L17_2 = L17_2.IntSize
    L18_2 = L13_2
    L19_2 = L5_2.textSize
    L19_2 = L19_2.height
    L17_2 = L17_2(L18_2, L19_2)
    L5_2.size = L17_2
    L17_2 = L5_2.height
    L17_2 = L16_2 + L17_2
    L16_2 = L17_2 + L15_2
  else
    L5_2.visible = false
  end
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = 12
  L19_2 = 12
  L17_2 = L17_2(L18_2, L19_2)
  L3_2.position = L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntSize
  L18_2 = L13_2
  L19_2 = L16_2
  L17_2 = L17_2(L18_2, L19_2)
  L3_2.size = L17_2
  L17_2 = A0_2.root
  L17_2 = L17_2.widget
  L18_2 = MyGUI
  L18_2 = L18_2.IntSize
  L19_2 = L3_2.width
  L19_2 = L19_2 + 18
  L20_2 = L16_2 + 18
  L18_2 = L18_2(L19_2, L20_2)
  L17_2.size = L18_2
end

L6_1.update_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L6_1.close = L9_1
return L6_1
