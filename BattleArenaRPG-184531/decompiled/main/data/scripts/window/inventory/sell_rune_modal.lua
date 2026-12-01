local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.inventory.sell_item_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rune_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.rune_utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "sell_rune_modal"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A1_2.level
  L2_2 = L2_2(L3_2)
  A0_2.level = L2_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2.def
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/inventory/sell_rune_window.layout"
end

L11_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  A0_2.currency_text = ""
  L1_2 = L6_1
  L2_2 = L1_2
  L1_2 = L1_2.get_spark_id
  L3_2 = A0_2.item_def
  L3_2 = L3_2.quality
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.currency_item = L1_2
  L1_2 = L10_1.calc_spark_refund
  L2_2 = A0_2.level
  L3_2 = A0_2.currency_item
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.one_price = L1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_price_one"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "   "
  L4_2 = L1_2
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "rune_spark"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_rune_icon
  L4_2 = "bottle_"
  L5_2 = A0_2.currency_item
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2(L4_2)
  L2_2.image = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "available"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "x"
  L4_2 = A0_2.item_amount
  L3_2 = L3_2 .. L4_2
  L2_2.caption = L3_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell_rune_spark"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.get_rune_icon
  L4_2 = "bottle_"
  L5_2 = A0_2.currency_item
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2(L4_2)
  L2_2.image = L3_2
end

L11_1.fill_price = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.update_sell_bnt
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2.item_amount
  if L2_2 < 100 then
    L1_2 = " / "
  else
    L1_2 = "/"
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "count"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.sell_count
  L4_2 = L1_2
  L5_2 = A0_2.item_amount
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2.caption = L3_2
end

L11_1.update_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.one_price
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "sell"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "sell_rune_spark"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "sell_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.choose_sell_text
  L5_2 = L5_2(L6_2)
  L6_2 = " "
  L7_2 = L7_1.int_to_string
  L8_2 = A0_2.sell_count
  L8_2 = L1_2 * L8_2
  L7_2 = L7_2(L8_2)
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.caption = L5_2
  L5_2 = L2_2.size
  L5_2 = L5_2.width
  L6_2 = L4_2.textSize
  L6_2 = L6_2.width
  L7_2 = L3_2.size
  L7_2 = L7_2.width
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L5_2 - L6_2
  L9_2 = L9_2 - L7_2
  L9_2 = L9_2 - 2
  L9_2 = L9_2 / 2
  L8_2 = L8_2(L9_2)
  if L8_2 < 0 then
    L8_2 = 0
  end
  L9_2 = L8_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L9_2
  L12_2 = L4_2.position
  L12_2 = L12_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L4_2.position = L10_2
  L10_2 = L9_2 + L6_2
  L9_2 = L10_2 + 2
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L9_2
  L12_2 = L3_2.position
  L12_2 = L12_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L3_2.position = L10_2
end

L11_1.update_sell_bnt = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "item_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.fill_layout
  L3_2 = L1_2
  L4_2 = {}
  L5_2 = A0_2.item_id
  L4_2.id = L5_2
  L5_2 = A0_2.level
  L4_2.level = L5_2
  L2_2(L3_2, L4_2)
end

L11_1.fill_item = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.get_rune_name
  L3_2 = A0_2.item_id
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.relic.spray"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "choose_sell"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["inventory.relic.choose_spray"]
  L1_2.caption = L2_2
end

L11_1.fill_captions = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["inventory.relic.spray_on"]
  return L1_2
end

L11_1.choose_sell_text = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.sell_rune
  L3_2 = {}
  L4_2 = A0_2.item_id
  L3_2.id = L4_2
  L4_2 = A0_2.level
  L3_2.level = L4_2
  L4_2 = A0_2.sell_count
  L3_2.count = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.spent
  L7_2 = {}
  L7_2.currency = "items"
  L8_2 = A0_2.sell_count
  L7_2.amount = L8_2
  L7_2.mechanics = "sell_rune_storage"
  L8_2 = A0_2.item_id
  L7_2.item_id = L8_2
  L7_2.currency_sub_type = "rune"
  L9_2 = L4_2
  L8_2 = L4_2.get_rune_count
  L10_2 = A0_2.item_id
  L11_2 = A0_2.level
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.value = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L3_1.stat_rewards
  L6_2 = L2_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = {}
  L8_2 = "sell_rune_storage"
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = L9_1.drop_rewards_widget
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "sell_rune_spark"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.close
  L7_2 = {}
  L7_2.sound = "purchase_item"
  L5_2(L6_2, L7_2)
end

L11_1.on_sell_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_rune_count
  L4_2 = A0_2.item_id
  L5_2 = A0_2.level
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.item_amount = L2_2
end

L11_1.update_item_amount = L12_1
return L11_1
