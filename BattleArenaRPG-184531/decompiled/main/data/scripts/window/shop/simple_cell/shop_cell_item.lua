local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L6_1._layout = "item_cell"

function L7_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L4_2 = TRSTR
  L5_2 = "item."
  L6_2 = A0_2._def
  L6_2 = L6_2.id
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2.caption = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "button"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.enabled = L2_2
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "item_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.items
  L5_2 = L5_2.by_id
  L6_2 = A0_2._def
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.fill_layout
  L7_2 = L4_2
  L8_2 = {}
  L8_2.def = L5_2
  L9_2 = false
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L4_2
  L6_2 = L4_2.findSkinWidget
  L8_2 = "type"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findSkinWidget
  L9_2 = "x_value"
  L7_2 = L7_2(L8_2, L9_2)
  if not L2_2 then
    L4_2.item_color = "#969696"
    L8_2 = is_legend_soul_stone
    if L8_2 then
      L8_2 = "#8f7f13"
      if L8_2 then
        goto lbl_53
      end
    end
    L8_2 = "#969696"
    ::lbl_53::
    L4_2.frame_color = L8_2
    if L6_2 then
      L6_2.colour = "#969696"
    end
    L8_2 = is_legend_soul_stone
    if L8_2 then
      L9_2 = L4_2
      L8_2 = L4_2.findSkinWidget
      L10_2 = "legend_stone_frame"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
      L9_2 = L4_2
      L8_2 = L4_2.findSkinWidget
      L10_2 = "stone_frame"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
    end
    if not L7_2 then
      goto lbl_118
    end
    L8_2 = is_legend_soul_stone
    if L8_2 then
      L8_2 = "#8f7f13"
      if L8_2 then
        goto lbl_77
      end
    end
    L8_2 = "#969696"
    ::lbl_77::
    L9_2 = L8_2
    L10_2 = "x"
    L11_2 = A0_2._def
    L11_2 = L11_2.amount
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2.caption = L9_2
  else
    L4_2.item_color = "#ffffff"
    L8_2 = L5_1.quality_to_color
    L9_2 = L5_2.quality
    L8_2 = L8_2(L9_2)
    L4_2.frame_color = L8_2
    if L6_2 then
      L6_2.colour = "#ffffff"
    end
    L8_2 = is_legend_soul_stone
    if L8_2 then
      L9_2 = L4_2
      L8_2 = L4_2.findSkinWidget
      L10_2 = "legend_stone_frame"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = true
      L9_2 = L4_2
      L8_2 = L4_2.findSkinWidget
      L10_2 = "stone_frame"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.visible = false
    end
    if L7_2 then
      L8_2 = is_legend_soul_stone
      if L8_2 then
        L8_2 = legend_hero_color
        if L8_2 then
          goto lbl_112
        end
      end
      L8_2 = "#ffffff"
      ::lbl_112::
      L9_2 = L8_2
      L10_2 = "x"
      L11_2 = A0_2._def
      L11_2 = L11_2.amount
      L9_2 = L9_2 .. L10_2 .. L11_2
      L7_2.caption = L9_2
    end
  end
  ::lbl_118::
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "price"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = L2_2
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "line_strike"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "problem_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = not L2_2
  L8_2.visible = L9_2
  if L2_2 then
    L9_2 = A0_2
    L8_2 = A0_2.fill_price
    L10_2 = L1_2
    L8_2(L9_2, L10_2)
  else
    L9_2 = A0_2
    L8_2 = A0_2.set_problem_lb
    L8_2(L9_2)
  end
end

L6_1.fill_layout = L7_1
return L6_1
