local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.inventory.sell_rune_modal"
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
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.rune_utils"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "titans_sell_rune_modal"
L10_1.parent_visible = true

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  A0_2.currency_text = ""
  L1_2 = L6_1
  L2_2 = L1_2
  L1_2 = L1_2.get_titans_rune_spark_id
  L3_2 = A0_2.item_def
  L3_2 = L3_2.quality
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.currency_item = L1_2
  L1_2 = L9_1.calc_spark_refund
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
  L5_2 = "titans_runes"
  L3_2 = L3_2(L4_2, L5_2)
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
  L5_2 = "titans_runes"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
end

L10_1.fill_price = L11_1

function L11_1(A0_2)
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

L10_1.fill_item = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.get_titans_rune_name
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

L10_1.fill_captions = L11_1

function L11_1(A0_2, A1_2)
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
  L7_2.mechanics = "titans_sell_rune_storage"
  L8_2 = A0_2.item_id
  L7_2.item_id = L8_2
  L7_2.currency_sub_type = "titans_rune"
  L9_2 = L4_2
  L8_2 = L4_2.get_titans_rune_count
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
  L8_2 = "titans_sell_rune_storage"
  L7_2[1] = L8_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "sell_rune_spark"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.setUserString
  L7_2 = "drop_to"
  L8_2 = "titans_items"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L8_1.drop_rewards_widget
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

L10_1.on_sell_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L3_2 = L1_2
  L2_2 = L1_2.get_titans_rune_count
  L4_2 = A0_2.item_id
  L5_2 = A0_2.level
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.item_amount = L2_2
end

L10_1.update_item_amount = L11_1
return L10_1
