local L0_264303 = require, "utils.common"
local L0_264303, L1_264304 = L0_264303("utils.common"), "utils.common"
L1_264304 = require
local L1_264304, L2_264305 = L1_264304("window.inventory.sell_item_modal"), "window.inventory.sell_item_modal"
L2_264305 = require
local L2_264305, L3_264306 = L2_264305("client.context"), "client.context"
L3_264306 = require
local L3_264306, L4_264307 = L3_264306("client.utils"), "client.utils"
L4_264307 = require
local L4_264307, L5_264308 = L4_264307("model.constants"), "model.constants"
L5_264308 = require
local L5_264308, L6_264309 = L5_264308("model.commands"), "model.commands"
L6_264309 = require
local L6_264309, L7_264310 = L6_264309("ui.relic_cell"), "ui.relic_cell"
L7_264310 = require
local L7_264310, L8_264311 = L7_264310("ui.scene_manager"), "ui.scene_manager"
L8_264311 = require
local L8_264311, L9_264312 = L8_264311("model.defs"), "model.defs"
L9_264312 = require
local L9_264312, L10_264313 = L9_264312("ui.string"), "ui.string"
L10_264313 = require
L10_264313 = L10_264313("ui.utils")
local L11_264314 = L0_264303.class, L1_264304
local L11_264314, L12_264315 = L11_264314(L1_264304), L1_264304
L11_264314.name = "sell_relic_modal"
L11_264314.parent_visible = true

function L12_264315(A0_264316, A1_264317)
  A0_264316.tag = assert(A1_264317.tag)
  local L2_264318 = L11_264314.baseclass._init, A0_264316
  local L3_264319 = A0_264316, A1_264317.def
  L2_264318(L3_264319, A1_264317.def)
  local L4_264320 = A1_264317.def
  L2_264318 = A1_264317.is_titans_relic
  A0_264316.is_titans_relic = L2_264318
end

L11_264314._init = L12_264315

function L12_264315(A0_264321, ...)
  local L1_264322, L2_264323, L3_264324
  L1_264322 = L11_264314.baseclass
  L1_264322 = L1_264322.on_show
  L2_264323 = A0_264321
  L3_264324 = ...
  L1_264322(L2_264323, L3_264324)
end

L11_264314.on_show = L12_264315

function L12_264315(A0_264325)
  local L1_264326 = A0_264325.root.findWidget, A0_264325.root, "item_container"
  L1_264326 = L1_264326(A0_264325.root, "item_container")
  L1_264326:changeWidgetSkin("nx_relic_51")
  local L2_264327 = {51, 51}, 51
  L1_264326.size = L2_264327
  L2_264327 = L6_264309.fill_layout
  local L3_264328 = L1_264326, {
    id = A0_264325.item_id,
    tag = A0_264325.tag
  }
  local L4_264329 = {
    id = A0_264325.item_id,
    tag = A0_264325.tag
  }, nil
  local L5_264330 = nil, A0_264325.is_titans_relic
  L2_264327(L3_264328, L4_264329, L5_264330, A0_264325.is_titans_relic)
  local L6_264331 = A0_264325.is_titans_relic
end

L11_264314.fill_item = L12_264315

function L12_264315(A0_264332)
  A0_264332.root:findWidget("name").caption = L3_264306.get_relic_name(A0_264332.item_id)
  A0_264332.root.caption = TRSTR["inventory.relic.spray"]
  local L1_264333, L2_264334 = A0_264332.root.findWidget, A0_264332.root, "choose_sell"
  local L1_264333, L3_264335 = L1_264333(L2_264334, "choose_sell"), "choose_sell"
  L2_264334 = TRSTR
  L2_264334 = L2_264334["inventory.relic.choose_spray"]
  L1_264333.caption = L2_264334
end

L11_264314.fill_captions = L12_264315

function L12_264315(A0_264336)
  local L3_264339, L4_264340 = L11_264314.baseclass.fill_price, nil
  L4_264340 = A0_264336
  L3_264339(L4_264340)
  A0_264336.core_def = nil
  L3_264339 = A0_264336.item_def
  L3_264339 = L3_264339.quality
  L3_264339 = L3_264339 or 1
  L4_264340 = L8_264311.relics_destroy
  L4_264340 = L4_264340.by_id
  L4_264340 = L4_264340[L3_264339]
  if L4_264340 then
    local L5_264341 = A0_264336.item_def.sell_price, L4_264340.item_def, A0_264336.root.findWidget, A0_264336.root, "item_price_one"
    local L6_264342 = L4_264340.item_def, A0_264336.root:findWidget("item_price_one"), L9_264312.int_to_string(L5_264341), "#ffffff"
    local L7_264343 = A0_264336.root:findWidget("item_price_one"), L9_264312.int_to_string(L5_264341), "#ffffff", A0_264336.currency_text
    local L8_264344 = L9_264312.int_to_string(L5_264341), "#ffffff", A0_264336.currency_text, " "
    local L13_264349 = "#ffffff", A0_264336.currency_text, " ", L4_264340.amount, TRSTR, "icon_relic_core_" .. L6_264342.quality
    L8_264344 = L8_264344 .. L13_264349 .. A0_264336.currency_text .. " " .. L4_264340.amount .. TRSTR["icon_relic_core_" .. L6_264342.quality]
    L7_264343.caption = L8_264344
    L13_264349 = {}
    L13_264349.quality = L3_264339
    L13_264349.amount = L4_264340.amount
    local L10_264346 = TRSTR, "icon_relic_core_" .. L6_264342.quality
    L10_264346 = L10_264346["icon_relic_core_" .. L6_264342.quality]
    L13_264349.icon = L10_264346
    A0_264336.core_def = L13_264349
  end
end

L11_264314.fill_price = L12_264315

function L12_264315(A0_264350)
  local L1_264351 = L11_264314.baseclass.update_window, A0_264350
  L1_264351(A0_264350)
  L1_264351 = A0_264350.core_def
  if L1_264351 then
    L1_264351 = A0_264350.item_def
    L1_264351 = L1_264351.sell_price
    local L2_264352 = A0_264350:choose_sell_text(), " "
    L2_264352 = L2_264352 .. " " .. L9_264312.int_to_string(L1_264351 * A0_264350.sell_count) .. A0_264350.currency_text
    local L7_264357 = L2_264352, " ", L9_264312.int_to_string, A0_264350.core_def.amount * A0_264350.sell_count
    L2_264352 = L7_264357 .. " " .. L9_264312.int_to_string(A0_264350.core_def.amount * A0_264350.sell_count) .. A0_264350.core_def.icon
    L7_264357 = A0_264350.root
    L7_264357 = L7_264357.findWidget
    local L4_264354 = L7_264357, "sell"
    local L7_264357, L5_264355 = L7_264357(L4_264354, "sell"), "sell"
    L7_264357.caption = L2_264352
  end
end

L11_264314.update_window = L12_264315

function L12_264315(A0_264358)
  local L1_264359
  L1_264359 = TRSTR
  L1_264359 = L1_264359["inventory.relic.spray_on"]
  return L1_264359
end

L11_264314.choose_sell_text = L12_264315

function L12_264315(A0_264360, A1_264361)
  local L2_264362 = L5_264308.sell_relic, {
    relic_id = A0_264360.item_id,
    relic_tag = A0_264360.tag,
    count = A0_264360.sell_count
  }
  local L2_264362, L3_264363 = L2_264362({
    relic_id = A0_264360.item_id,
    relic_tag = A0_264360.tag,
    count = A0_264360.sell_count
  }), {
    relic_id = A0_264360.item_id,
    relic_tag = A0_264360.tag,
    count = A0_264360.sell_count
  }
  L3_264363 = L7_264310.current_scene
  local L4_264364 = L2_264305.instance.execute_drop, L2_264305.instance, L2_264362
  L4_264364 = L4_264364(L2_264305.instance, L2_264362)
  if not L4_264364 then
    return
  end
  L3_264306.spent_relic_stat({
    id = A0_264360.item_id,
    amount = A0_264360.sell_count,
    value = L2_264305.instance.model.inventory:get_relic_count(A0_264360.item_id, A0_264360.tag)
  }, {
    "sell_relic_storage"
  })
  application.stat:receive({
    currency = L4_264307.currency._tostring[L2_264362.sell_currency],
    amount = L2_264362.currency_received,
    mechanics = {
      "sell_relic_storage",
      item_id = A0_264360.item_id
    },
    value = L2_264305.instance.model.user.resources[L4_264307.currency._tostring[L2_264362.sell_currency]]
  })
  L3_264306.stat_rewards(L2_264362.rewards or {}, {
    "sell_relic_storage"
  }, {})
  local L5_264365, L6_264366 = A0_264360.root.findWidget, A0_264360.root, "sell"
  local L5_264365, L7_264367 = L5_264365(L6_264366, "sell"), "sell"
  L6_264366 = L5_264365.absolutePosition
  L7_264367 = {
    L6_264366.left + L5_264365.width * 0.5,
    L6_264366.top + L5_264365.height * 0.5
  }
  L3_264363:drop_resource({
    start_pos = L7_264367,
    locker = L4_264364:get_locker("relic_coins"),
    count = L2_264362.currency_received
  })
  if A0_264360.core_def then
    MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/image_over_cell.layout", "", L5_264365)[1].size = MyGUI.IntSize(20, 20)
    MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/image_over_cell.layout", "", L5_264365)[1].position = MyGUI.IntPoint((L5_264365.width - 20) * 0.5, 4)
    local L14_264374 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/image_over_cell.layout", "", L5_264365)[1], A0_264360.core_def.quality, MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/image_over_cell.layout", "", L5_264365)[1]:findWidget("icon"), application.resources.GetDelayedImage, application.resources, "gamedata/art/common/hero_relic/core_", A0_264360.core_def.quality, ".nxi"
    local L15_264375 = A0_264360.core_def.quality, MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/image_over_cell.layout", "", L5_264365)[1]:findWidget("icon"), application.resources.GetDelayedImage, application.resources, "gamedata/art/common/hero_relic/core_" .. A0_264360.core_def.quality .. ".nxi"
    MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/image_over_cell.layout", "", L5_264365)[1]:findWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/common/hero_relic/core_" .. A0_264360.core_def.quality .. ".nxi")
    L10_264313.drop_widget(L14_264374, A0_264360)
  end
  L15_264375 = A0_264360
  L14_264374 = A0_264360.close
  L14_264374(L15_264375, {
    sound = "purchase_item"
  })
  local L10_264370 = {
    sound = "purchase_item"
  }
end

L11_264314.on_sell_MouseButtonClick = L12_264315

function L12_264315(A0_264376)
  local L1_264377
  L1_264377 = L4_264307.currency
  L1_264377 = L1_264377.relic_coins
  return L1_264377
end

L11_264314.get_currency = L12_264315

function L12_264315(A0_264378)
  local L1_264379, L2_264380, L3_264381, L4_264382
  L1_264379 = L2_264305.instance
  L1_264379 = L1_264379.model
  L1_264379 = L1_264379.inventory
  L3_264381 = L1_264379
  L2_264380 = L1_264379.get_relic_count
  L4_264382 = A0_264378.item_id
  local L6_264383 = assert(A0_264378.tag)
  L2_264380 = L2_264380(L3_264381, L4_264382, L6_264383, assert(A0_264378.tag))
  A0_264378.item_amount = L2_264380
end

L11_264314.update_item_amount = L12_264315
return L11_264314
