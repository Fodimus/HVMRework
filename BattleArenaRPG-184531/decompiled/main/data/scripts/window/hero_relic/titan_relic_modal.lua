local L0_262352 = require, "utils.common"
local L0_262352, L1_262353 = L0_262352("utils.common"), "utils.common"
L1_262353 = require
local L1_262353, L2_262354 = L1_262353("client.utils"), "client.utils"
L2_262354 = require
local L2_262354, L3_262355 = L2_262354("client.context"), "client.context"
L3_262355 = require
local L3_262355, L4_262356 = L3_262355("model.commands"), "model.commands"
L4_262356 = require
local L4_262356, L5_262357 = L4_262356("model.defs"), "model.defs"
L5_262357 = require
local L5_262357, L6_262358 = L5_262357("ui.relic_cell"), "ui.relic_cell"
L6_262358 = require
local L6_262358, L7_262359 = L6_262358("ui.utils"), "ui.utils"
L7_262359 = require
local L7_262359, L8_262360 = L7_262359("window.hero_relic.hero_relic_modal"), "window.hero_relic.hero_relic_modal"
L8_262360 = require
L8_262360 = L8_262360("ui.notification_popup")
local L9_262361 = L0_262352.class, L7_262359
local L9_262361, L10_262362 = L9_262361(L7_262359), L7_262359
L9_262361.parent_visible = true
L9_262361.name = "titan_relic_item"

function L10_262362(A0_262363)
  local L1_262364 = L9_262361.baseclass.baseclass.on_show, A0_262363
  L1_262364(A0_262363)
  L1_262364 = A0_262363.root
  A0_262363.base_window_position = L1_262364.position
  A0_262363.base_window_size = L1_262364.size
  local L4_262367 = L8_262360, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout"
  local L5_262368 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", ""
  local L6_262369 = MyGUI.LayoutManager.getInstancePtr(), "ui/common/notification_popup.layout", "", L1_262364
  local L5_262368, L7_262370 = L5_262368(L6_262369, "ui/common/notification_popup.layout", "", L1_262364), "ui/common/notification_popup.layout"
  L5_262368 = L5_262368[1]
  L4_262367 = L4_262367(L5_262368)
  A0_262363.err_msg_popup = L4_262367
  L5_262368 = A0_262363
  L4_262367 = A0_262363.update_window
  L4_262367(L5_262368)
end

L9_262361.on_show = L10_262362

function L10_262362(A0_262371, A1_262372)
  local L2_262373
  L2_262373 = L2_262354.instance
  L2_262373 = L2_262373.model
  L2_262373 = L2_262373.inventory
  L2_262373 = L2_262373.titans_relics
  L2_262373 = L2_262373[A1_262372]
  L2_262373 = L2_262373 or 0
  return L2_262373
end

L9_262361.get_equip_count = L10_262362

function L10_262362(A0_262374)
  local L1_262375, L2_262376
  L1_262375 = A0_262374.relic_id
  L2_262376 = L4_262356.titans_relics
  L2_262376 = L2_262376.by_id
  L2_262376 = L2_262376[L1_262375]
  L5_262357.fill_layout(A0_262374.root:findWidget("item_container"), {
    id = L1_262375,
    tag = A0_262374.tag
  }, nil, true)
  local L3_262377, L4_262378 = A0_262374.get_equip_count, A0_262374, L1_262375
  L3_262377 = L3_262377(L4_262378, L1_262375)
  L4_262378 = L1_262353.get_titans_relic_name
  L4_262378 = L4_262378(L1_262375)
  A0_262374.root:findWidget("item_label").caption = L4_262378
  A0_262374.root:findWidget("item_tag").caption = L1_262353.get_titans_relic_usage(A0_262374.tag)
  local L5_262379 = L2_262354.instance.model.titans[A0_262374.hero_id]:dump()
  local L6_262380 = A0_262374.root.findWidget, A0_262374.root, "item_desc_label"
  L6_262380 = L6_262380(A0_262374.root, "item_desc_label")
  local L7_262381 = L1_262353.get_titans_relic_descr(L1_262375, L5_262379), [[


]]
  local L8_262382 = [[


]], "#0fe7ff"
  local L9_262383 = "#0fe7ff", L1_262353.get_titans_relic_effect_descr
  local L11_262385 = L1_262353.get_titans_relic_effect_descr(L1_262375)
  L7_262381 = L7_262381 .. L8_262382 .. L9_262383 .. L11_262385
  L6_262380.caption = L7_262381
end

L9_262361.fill_item_info = L10_262362

function L10_262362(A0_262386)
  local L1_262387
  L1_262387 = L2_262354.instance
  local L2_262388 = L3_262355.use_relic
  L2_262388 = L2_262388({
    hero_id = A0_262386.hero_id,
    relic_id = nil,
    slot_id = 0
  })
  if L1_262387:execute(L2_262388) then
    A0_262386.root:findWidget("item_container"):setUserString("drop_to", "titans_items")
    L6_262358.drop_rewards_widget(A0_262386.root:findWidget("item_container"))
    local L5_262391 = {
      "unequip_titan",
      k1 = A0_262386.hero_id
    }, application.stat.receive, application.stat, {
      currency = "titans_items",
      amount = 1,
      mechanics = L5_262391
    }
    local L8_262394 = application.stat.receive, application.stat, {
      currency = "titans_items",
      amount = 1,
      mechanics = L5_262391
    }, L1_262387.model.inventory.get_relic_count, L1_262387.model.inventory, A0_262386.relic_id
    local L9_262395 = application.stat, {
      currency = "titans_items",
      amount = 1,
      mechanics = L5_262391
    }, L1_262387.model.inventory.get_relic_count, L1_262387.model.inventory, A0_262386.relic_id, A0_262386.tag
    local L10_262396 = {
      currency = "titans_items",
      amount = 1,
      mechanics = L5_262391
    }, L1_262387.model.inventory:get_relic_count(A0_262386.relic_id, A0_262386.tag)
    L10_262396.value = L1_262387.model.inventory:get_relic_count(A0_262386.relic_id, A0_262386.tag)
    L10_262396.item_id = A0_262386.relic_id
    L10_262396.currency_sub_type = "titans_relic"
    L8_262394(L9_262395, L10_262396)
  end
  L8_262394 = A0_262386
  L5_262391 = A0_262386.close
  L5_262391(L8_262394)
end

L9_262361.unequip_item = L10_262362
return L9_262361
