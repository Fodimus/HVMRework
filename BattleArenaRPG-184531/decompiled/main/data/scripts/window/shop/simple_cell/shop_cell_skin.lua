local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.simple_cell.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1._layout = "skin_cell"
L6_1 = {}
L6_1["#ff42ff"] = "#532350"
L6_1["#ff861a"] = "#8a4100"
L6_1["#91ff1c"] = "#236000"

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L5_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.fill_layout
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.layout
  L3_2 = A0_2
  L2_2 = A0_2.check_item_locked
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_1.skins
  L4_2 = L4_2.by_id
  L5_2 = A0_2._def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L3_1.skin_type_to_color
  L6_2 = L4_2.type
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.setProperty
  L8_2 = "TextColour"
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L3_1.get_skin_name
  L7_2 = A0_2._def
  L7_2 = L7_2.id
  L6_2 = L6_2(L7_2)
  L3_2.caption = L6_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "button"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.enabled = L2_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "item_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findSkinWidget
  L10_2 = "hero_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_1.get_avatar_image
  L10_2 = L4_2.icon
  L9_2 = L9_2(L10_2)
  L8_2.image = L9_2
  if not L2_2 then
    L8_2 = shaders
    L8_2 = L8_2.grayscaled
    L7_2.shader = L8_2
    L7_2.colour = "#969696"
    L8_2 = L6_1[L5_2]
    if not L8_2 then
      L8_2 = L5_2
    end
    L10_2 = L7_2
    L9_2 = L7_2.findSkinWidget
    L11_2 = "hero_frame"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.colour = L8_2
  else
    L7_2.shader = nil
    L7_2.colour = "#ffffff"
    L9_2 = L7_2
    L8_2 = L7_2.findSkinWidget
    L10_2 = "hero_frame"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#ffffff"
  end
  L9_2 = L7_2
  L8_2 = L7_2.findSkinWidget
  L10_2 = "hero_frame"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L3_1.skin_type_to_color
    L10_2 = L4_2.type
    L9_2 = L9_2(L10_2)
    L8_2.colour = L9_2
  end
  L10_2 = L7_2
  L9_2 = L7_2.setUserString
  L11_2 = "drop_to"
  L12_2 = "heroes"
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "price"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = L2_2
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "line_strike"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = false
  L10_2 = L1_2
  L9_2 = L1_2.findWidget
  L11_2 = "problem_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = not L2_2
  L9_2.visible = L10_2
  if L2_2 then
    L10_2 = A0_2
    L9_2 = A0_2.fill_price
    L11_2 = L1_2
    L9_2(L10_2, L11_2)
  else
    L10_2 = A0_2
    L9_2 = A0_2.set_problem_lb
    L9_2(L10_2)
  end
end

L5_1.fill_layout = L7_1
return L5_1
