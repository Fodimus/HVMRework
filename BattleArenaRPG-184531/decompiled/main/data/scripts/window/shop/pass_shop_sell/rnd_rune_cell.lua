local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.shop.pass_shop_sell.item_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.rune_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1._layout = "rune_cell"

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.layout
  L3_2 = A0_2.item
  A0_2.disable_buy = nil
  L5_2 = A0_2
  L4_2 = A0_2.level_disable_check
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.disable_buy
  L5_2 = L3_2
  L4_2 = L3_2.is_out_of_stock
  L4_2 = L4_2(L5_2)
  L4_2 = not L4_2 and L4_2
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.enabled = L4_2
  L7_2 = A0_2
  L6_2 = A0_2.fill_cell_name
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
  L7_2 = L2_2
  L6_2 = L2_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.item
  L8_2 = L7_2
  L7_2 = L7_2.get_def
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L7_2.drop_type
    L9_2 = L4_1.drop_type
    L9_2 = L9_2.titans_rune_rnd
    L8_2 = L8_2 == L9_2
    L9_2 = L2_1.fill_rnd_rune
    L10_2 = L2_2
    L11_2 = {}
    L12_2 = L7_2.quality
    L11_2.quality = L12_2
    L12_2 = L7_2.count
    L11_2.amount = L12_2
    L12_2 = {}
    L13_2 = not L4_2
    L12_2.disabled = L13_2
    if L8_2 then
      L13_2 = "titans_runes"
      if L13_2 then
        goto lbl_60
      end
    end
    L13_2 = nil
    ::lbl_60::
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L9_2 = L6_2
  L8_2 = L6_2.setUserString
  L10_2 = "dnt_destroy"
  L11_2 = "true"
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.fill_state_lables
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.check_remains_count
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  if L4_2 then
    L9_2 = A0_2
    L8_2 = A0_2.fill_price
    L10_2 = L2_2
    L11_2 = L3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L5_1.fill_layout = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.item
  L3_2 = L2_2
  L2_2 = L2_2.get_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.quality
    L4_2 = L3_1.quality_to_name
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if A1_2 then
      L5_2 = L3_1.quality_to_color
      L6_2 = L3_2
      L5_2 = L5_2(L6_2)
      L6_2 = L4_2
      L7_2 = "#ffffff"
      L4_2 = L5_2 .. L6_2 .. L7_2
    end
    L5_2 = A0_2.layout
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "name"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["rnd_rune.quality"]
    L7_2.quality = L4_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  else
    L3_2 = A0_2.layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "name"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.caption = ""
  end
end

L5_1.fill_cell_name = L6_1
return L5_1
