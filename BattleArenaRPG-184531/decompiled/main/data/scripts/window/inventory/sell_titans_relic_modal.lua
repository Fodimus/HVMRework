local L0_264460 = require, "utils.common"
local L0_264460, L1_264461 = L0_264460("utils.common"), "utils.common"
L1_264461 = require
local L1_264461, L2_264462 = L1_264461("window.inventory.sell_relic_modal"), "window.inventory.sell_relic_modal"
L2_264462 = require
local L2_264462, L3_264463 = L2_264462("client.context"), "client.context"
L3_264463 = require
local L3_264463, L4_264464 = L3_264463("client.utils"), "client.utils"
L4_264464 = require
local L4_264464, L5_264465 = L4_264464("model.constants"), "model.constants"
L5_264465 = require
local L5_264465, L6_264466 = L5_264465("model.commands"), "model.commands"
L6_264466 = require
L6_264466 = L6_264466("ui.scene_manager")
local L7_264467 = L0_264460.class, L1_264461
local L7_264467, L8_264468 = L7_264467(L1_264461), L1_264461
L7_264467.name = "sell_titans_relic_modal"
L7_264467.parent_visible = true

function L8_264468(A0_264469)
  A0_264469.root:findWidget("name").caption = L3_264463.get_titans_relic_name(A0_264469.item_id)
  A0_264469.root.caption = TRSTR["inventory.relic.spray"]
  local L1_264470, L2_264471 = A0_264469.root.findWidget, A0_264469.root, "choose_sell"
  local L1_264470, L3_264472 = L1_264470(L2_264471, "choose_sell"), "choose_sell"
  L2_264471 = TRSTR
  L2_264471 = L2_264471["inventory.relic.choose_spray"]
  L1_264470.caption = L2_264471
end

L7_264467.fill_captions = L8_264468

function L8_264468(A0_264473)
  L7_264467.baseclass.baseclass.fill_price(A0_264473)
  local L2_264474 = L7_264467.baseclass.baseclass.fill_price
end

L7_264467.fill_price = L8_264468

function L8_264468(A0_264475)
  L7_264467.baseclass.baseclass.update_window(A0_264475)
  local L2_264476 = L7_264467.baseclass.baseclass.update_window
end

L7_264467.update_window = L8_264468

function L8_264468(A0_264477, A1_264478)
  local L2_264479 = L5_264465.sell_relic, {
    relic_id = A0_264477.item_id,
    relic_tag = A0_264477.tag,
    count = A0_264477.sell_count,
    is_titan = true
  }
  local L2_264479, L3_264480 = L2_264479({
    relic_id = A0_264477.item_id,
    relic_tag = A0_264477.tag,
    count = A0_264477.sell_count,
    is_titan = true
  }), {
    relic_id = A0_264477.item_id,
    relic_tag = A0_264477.tag,
    count = A0_264477.sell_count,
    is_titan = true
  }
  L3_264480 = L6_264466.current_scene
  local L4_264481 = L2_264462.instance.execute_drop, L2_264462.instance, L2_264479
  L4_264481 = L4_264481(L2_264462.instance, L2_264479)
  if not L4_264481 then
    return
  end
  L3_264463.spent_titans_relic_stat({
    id = A0_264477.item_id,
    amount = A0_264477.sell_count,
    value = L2_264462.instance.model.inventory:get_titans_relic_count(A0_264477.item_id, A0_264477.tag)
  }, {
    "sell_titans_relic_storage"
  })
  application.stat:receive({
    currency = L4_264464.currency._tostring[L2_264479.sell_currency],
    amount = L2_264479.currency_received,
    mechanics = {
      "sell_titans_relic_storage",
      item_id = A0_264477.item_id
    },
    value = L2_264462.instance.model.user.resources[L4_264464.currency._tostring[L2_264479.sell_currency]]
  })
  local L5_264482, L6_264483 = A0_264477.root.findWidget, A0_264477.root, "sell"
  local L5_264482, L7_264484 = L5_264482(L6_264483, "sell"), "sell"
  L6_264483 = L5_264482.absolutePosition
  L7_264484 = {
    L6_264483.left + L5_264482.width * 0.5,
    L6_264483.top + L5_264482.height * 0.5
  }
  local L12_264489 = L3_264480.drop_resource, L3_264480, {
    start_pos = L7_264484,
    locker = L4_264481:get_locker("titans_coins"),
    count = L2_264479.currency_received
  }, L4_264481.get_locker, L4_264481, "titans_coins"
  local L13_264490 = L3_264480, {
    start_pos = L7_264484,
    locker = L4_264481:get_locker("titans_coins"),
    count = L2_264479.currency_received
  }, L4_264481:get_locker("titans_coins")
  L12_264489(L13_264490, {
    start_pos = L7_264484,
    locker = L4_264481:get_locker("titans_coins"),
    count = L2_264479.currency_received
  })
  L13_264490 = A0_264477
  L12_264489 = A0_264477.close
  L12_264489(L13_264490, {
    sound = "purchase_item"
  })
  local L10_264487 = {
    sound = "purchase_item"
  }
end

L7_264467.on_sell_MouseButtonClick = L8_264468

function L8_264468(A0_264491)
  local L1_264492
  L1_264492 = L4_264464.currency
  L1_264492 = L1_264492.titans_coins
  return L1_264492
end

L7_264467.get_currency = L8_264468

function L8_264468(A0_264493)
  local L1_264494, L2_264495, L3_264496, L4_264497
  L1_264494 = L2_264462.instance
  L1_264494 = L1_264494.model
  L1_264494 = L1_264494.inventory
  L3_264496 = L1_264494
  L2_264495 = L1_264494.get_titans_relic_count
  L4_264497 = A0_264493.item_id
  local L6_264498 = assert(A0_264493.tag)
  L2_264495 = L2_264495(L3_264496, L4_264497, L6_264498, assert(A0_264493.tag))
  A0_264493.item_amount = L2_264495
end

L7_264467.update_item_amount = L8_264468
return L7_264467
