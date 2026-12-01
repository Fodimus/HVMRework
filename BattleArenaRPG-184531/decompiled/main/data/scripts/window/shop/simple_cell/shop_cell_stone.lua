local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.simple_cell.shop_cell_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L6_1._layout = "soul_cell"

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_with_stone
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L4_1.is_premium
    L3_2 = L1_2.id
    L2_2 = L2_2(L3_2)
  end
  return L2_2
end

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L6_1.baseclass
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
  L4_2 = L7_1
  L5_2 = A0_2._def
  L5_2 = L5_2.id
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.get_legend_hero_color
  L5_2 = L5_2()
  L6_2 = L5_2 or L6_2
  if not L4_2 or not L5_2 then
    L6_2 = "#ffffff"
  end
  L8_2 = L3_2
  L7_2 = L3_2.setProperty
  L9_2 = "TextColour"
  L10_2 = L6_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = TRSTR
  L8_2 = "item."
  L9_2 = A0_2._def
  L9_2 = L9_2.id
  L10_2 = ".name"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L3_2.caption = L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "button"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.enabled = L2_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "item_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_1.items
  L8_2 = L8_2.by_id
  L9_2 = A0_2._def
  L9_2 = L9_2.id
  L8_2 = L8_2[L9_2]
  L9_2 = L2_1.fill_layout
  L10_2 = L7_2
  L11_2 = {}
  L11_2.def = L8_2
  L12_2 = false
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L7_2
  L9_2 = L7_2.findSkinWidget
  L11_2 = "type"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L7_2
  L10_2 = L7_2.findSkinWidget
  L12_2 = "x_value"
  L10_2 = L10_2(L11_2, L12_2)
  if not L2_2 then
    L7_2.item_color = "#969696"
    if L4_2 then
      L11_2 = "#8f7f13"
      if L11_2 then
        goto lbl_67
      end
    end
    L11_2 = "#969696"
    ::lbl_67::
    L7_2.frame_color = L11_2
    if L9_2 then
      L9_2.colour = "#969696"
    end
    if L4_2 then
      L12_2 = L7_2
      L11_2 = L7_2.findSkinWidget
      L13_2 = "legend_stone_frame"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = false
      L12_2 = L7_2
      L11_2 = L7_2.findSkinWidget
      L13_2 = "stone_frame"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = true
    end
    if not L10_2 then
      goto lbl_127
    end
    if L4_2 then
      L11_2 = "#8f7f13"
      if L11_2 then
        goto lbl_89
      end
    end
    L11_2 = "#969696"
    ::lbl_89::
    L12_2 = L11_2
    L13_2 = "x"
    L14_2 = A0_2._def
    L14_2 = L14_2.amount
    L12_2 = L12_2 .. L13_2 .. L14_2
    L10_2.caption = L12_2
  else
    L7_2.item_color = "#ffffff"
    L11_2 = L5_1.quality_to_color
    L12_2 = L8_2.quality
    L11_2 = L11_2(L12_2)
    L7_2.frame_color = L11_2
    if L9_2 then
      L9_2.colour = "#ffffff"
    end
    if L4_2 then
      L12_2 = L7_2
      L11_2 = L7_2.findSkinWidget
      L13_2 = "legend_stone_frame"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = true
      L12_2 = L7_2
      L11_2 = L7_2.findSkinWidget
      L13_2 = "stone_frame"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = false
    end
    if L10_2 then
      L11_2 = L5_2 or L11_2
      if not L4_2 or not L5_2 then
        L11_2 = "#ffffff"
      end
      L12_2 = L11_2
      L13_2 = "x"
      L14_2 = A0_2._def
      L14_2 = L14_2.amount
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.caption = L12_2
    end
  end
  ::lbl_127::
  L12_2 = L1_2
  L11_2 = L1_2.findWidget
  L13_2 = "price"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.visible = L2_2
  L12_2 = L1_2
  L11_2 = L1_2.findWidget
  L13_2 = "line_strike"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.visible = false
  L12_2 = L1_2
  L11_2 = L1_2.findWidget
  L13_2 = "problem_label"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = not L2_2
  L11_2.visible = L12_2
  if L2_2 then
    L12_2 = A0_2
    L11_2 = A0_2.fill_price
    L13_2 = L1_2
    L11_2(L12_2, L13_2)
  else
    L12_2 = A0_2
    L11_2 = A0_2.set_problem_lb
    L11_2(L12_2)
  end
end

L6_1.fill_layout = L8_1
return L6_1
