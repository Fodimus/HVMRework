local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2, A1_2, A2_2)
  A0_2.item = A2_2
  A0_2.slot_idx = A1_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = 100
  return L1_2
end

L4_1.get_group = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = A0_2.slot_idx
  return L1_2
end

L4_1.get_group_priority = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_cell_item
  L4_2 = A0_2.slot_idx
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.item = L2_2
end

L4_1.update_data = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/shop/"
  L6_2 = A0_2._layout
  L7_2 = ".layout"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = ""
  L7_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.layout = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_layout
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L4_1.load_layout = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.fill_layout = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = A0_2.item
  L4_2 = L2_2
  L3_2 = L2_2.get_price
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L2_1.int_to_string
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L7_2 = "#FFFFFF"
  L8_2 = TRSTR
  L9_2 = "icon_"
  L11_2 = L2_2
  L10_2 = L2_2.get_currency_name
  L10_2 = L10_2(L11_2)
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2 .. L8_2
  L8_2 = L6_2
  L9_2 = TRSTR
  L10_2 = "icon_"
  L12_2 = L2_2
  L11_2 = L2_2.get_currency_name
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L6_2 = L8_2 .. L9_2
  L9_2 = L2_2
  L8_2 = L2_2.can_afford
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L9_2 = "#FFFFFF"
    L10_2 = L5_2
    L11_2 = L7_2
    L5_2 = L9_2 .. L10_2 .. L11_2
  else
    L9_2 = L1_1.colors
    L9_2 = L9_2.insufficient_dark
    L10_2 = L5_2
    L11_2 = L7_2
    L5_2 = L9_2 .. L10_2 .. L11_2
  end
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "price"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "line_strike"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "action_notification"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L2_2
  L12_2 = L2_2.get_discount
  L12_2 = L12_2(L13_2)
  if L12_2 and 0 < L12_2 then
    L13_2 = assert
    L14_2 = tonumber
    L16_2 = L9_2
    L15_2 = L9_2.getUserString
    L17_2 = "MaxWidth"
    L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L15_2(L16_2, L17_2)
    L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L14_2 = assert
    L15_2 = tonumber
    L17_2 = L10_2
    L16_2 = L10_2.getUserString
    L18_2 = "LineBorder"
    L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L16_2(L17_2, L18_2)
    L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L15_2 = "  "
    L16_2 = L2_1.int_to_string
    L17_2 = L4_2
    L16_2 = L16_2(L17_2)
    L17_2 = "#969696"
    L18_2 = L16_2
    L19_2 = L15_2
    L20_2 = L5_2
    L5_2 = L17_2 .. L18_2 .. L19_2 .. L20_2
    L17_2 = L16_2
    L18_2 = L15_2
    L19_2 = L6_2
    L6_2 = L17_2 .. L18_2 .. L19_2
    L17_2 = fonts
    L18_2 = L9_2.fontName
    L17_2 = L17_2[L18_2]
    if not L17_2 then
      L17_2 = fonts
      L17_2 = L17_2.default
    end
    L19_2 = L17_2
    L18_2 = L17_2.GetTextWidth
    L20_2 = L16_2
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = math
    L19_2 = L19_2.ceil
    L21_2 = L17_2
    L20_2 = L17_2.GetTextWidth
    L22_2 = L6_2
    L20_2, L21_2, L22_2, L23_2, L24_2 = L20_2(L21_2, L22_2)
    L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2)
    if L13_2 < L19_2 then
      L20_2 = L18_2 * L13_2
      L18_2 = L20_2 / L19_2
      L19_2 = L13_2
    end
    L20_2 = math
    L20_2 = L20_2.ceil
    L21_2 = L18_2
    L20_2 = L20_2(L21_2)
    L18_2 = L20_2
    L20_2 = L9_2.left
    L21_2 = L9_2.width
    L20_2 = L20_2 + L21_2
    L20_2 = L20_2 - L19_2
    L21_2 = L14_2 * 2
    L21_2 = L18_2 + L21_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = L20_2
    L24_2 = L9_2.top
    L22_2 = L22_2(L23_2, L24_2)
    L9_2.position = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = L19_2
    L24_2 = L9_2.height
    L22_2 = L22_2(L23_2, L24_2)
    L9_2.size = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntPoint
    L23_2 = L20_2 - L14_2
    L24_2 = L10_2.top
    L22_2 = L22_2(L23_2, L24_2)
    L10_2.position = L22_2
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = L21_2
    L24_2 = L10_2.height
    L22_2 = L22_2(L23_2, L24_2)
    L10_2.size = L22_2
    L10_2.visible = true
    if L11_2 and L8_2 then
      L11_2.visible = true
    end
  else
    L10_2.visible = false
    if L11_2 then
      L11_2.visible = false
    end
  end
  L9_2.caption = L5_2
end

L4_1.fill_price = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.disable_buy
  if L1_2 then
    L1_2 = A0_2.item
    L2_2 = L1_2
    L1_2 = L1_2.get_unlock_level
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = L3_1.show
      L2_2 = {}
      L3_2 = TRSTR
      L3_2 = L3_2["shop.item_locked"]
      L2_2.caption = L3_2
      L3_2 = L0_1.format
      L4_2 = {}
      L5_2 = TRSTR
      L6_2 = "shop."
      L7_2 = A0_2.disable_buy
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L6_2 = A0_2.item
      L7_2 = L6_2
      L6_2 = L6_2.get_unlock_level
      L6_2 = L6_2(L7_2)
      L4_2.level = L6_2
      L4_2[1] = L5_2
      L3_2 = L3_2(L4_2)
      L2_2.text = L3_2
      L1_2(L2_2)
    end
    L1_2 = true
    return L1_2
  end
end

L4_1.check_item_locked = L5_1
return L4_1
