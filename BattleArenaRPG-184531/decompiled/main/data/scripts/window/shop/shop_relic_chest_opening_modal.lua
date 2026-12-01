local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.common"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.chest.chest_opening_modal"
L6_1 = L6_1(L7_1)
L7_1 = L4_1.class
L8_1 = L6_1
L7_1 = L7_1(L8_1)
L7_1.name = "shop_relic_chest_opening"

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.mechanics = "shop_chest"
end

L7_1._init = L8_1

function L8_1(A0_2, A1_2)
end

L7_1.set_currency = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.update_price
  L1_2(L2_2)
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.prepare_gui
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L7_1.prepare_gui = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.data
  L1_2 = L1_2.item
  L3_2 = L1_2
  L2_2 = L1_2.can_afford
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = ""
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = L1_1.colors
  L2_2 = L2_2.insufficient
  ::lbl_12::
  L4_2 = L1_2
  L3_2 = L1_2.get_price
  L3_2 = L3_2(L4_2)
  A0_2.price = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "price_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["chests.for"]
  L5_2 = " "
  L6_2 = L2_2
  L7_2 = L5_1.int_to_string
  L8_2 = A0_2.price
  L7_2 = L7_2(L8_2)
  L8_2 = "#ffffff"
  L9_2 = TRSTR
  L10_2 = "icon_"
  L12_2 = L1_2
  L11_2 = L1_2.get_currency_name
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 .. L11_2
  L9_2 = L9_2[L10_2]
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "chests_available"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["shop.remain_count"]
  L8_2 = L1_2
  L7_2 = L1_2.get_remaining_buy_count
  L7_2 = L7_2(L8_2)
  L5_2.count = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L4_2 = L1_2
  L3_2 = L1_2.is_out_of_stock
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "more"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L3_2
  L4_2.visible = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "more_panel_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L3_2
  L4_2.visible = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chests_available"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L3_2
  L4_2.visible = L5_2
end

L7_1.update_price = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.data
  L1_2 = L1_2.item
  L3_2 = L1_2
  L2_2 = L1_2.get_shop
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.purchase_item
  L4_2 = {}
  L6_2 = L2_2
  L5_2 = L2_2.get_category
  L5_2 = L5_2(L6_2)
  L4_2.category = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.get_id
  L5_2 = L5_2(L6_2)
  L4_2.shop_id = L5_2
  L6_2 = L1_2
  L5_2 = L1_2.get_cell_id
  L5_2 = L5_2(L6_2)
  L4_2.item_id = L5_2
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute_drop
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L7_2 = {}
  L8_2 = L3_2.rewards
  L7_2[1] = L8_2
  return L5_2, L6_2, L7_2
end

L7_1.open_chest = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.relic_coins = "add_gold_label_button"
  L1_2.gems = "add_crystals_label_button"
  A0_2.money_widgets = L1_2
end

L7_1.prepare_money_widgets = L8_1
return L7_1
