local L0_296406 = require, "utils.common"
local L0_296406, L1_296407 = L0_296406("utils.common"), "utils.common"
L1_296407 = require
local L1_296407, L2_296408 = L1_296407("window.titans.shop.shop_cell_item"), "window.titans.shop.shop_cell_item"
L2_296408 = require
local L2_296408, L3_296409 = L2_296408("client.utils"), "client.utils"
L3_296409 = require
local L3_296409, L4_296410 = L3_296409("client.context"), "client.context"
L4_296410 = require
local L4_296410, L5_296411 = L4_296410("ui.titan_cell"), "ui.titan_cell"
L5_296411 = require
local L5_296411, L6_296412 = L5_296411("model.defs"), "model.defs"
L6_296412 = require
L6_296412 = L6_296412("model.constants")
local L7_296413 = L0_296406.class, L1_296407
local L7_296413, L8_296414 = L7_296413(L1_296407), L1_296407
L7_296413._layout = "item_cell"

function L8_296414(A0_296415, A1_296416)
  local L2_296417 = L7_296413.baseclass.baseclass.fill_layout, A0_296415
  local L3_296418 = A0_296415, A1_296416
  L2_296417(L3_296418, A1_296416)
  L2_296417 = A0_296415.layout
  L3_296418 = A0_296415.item
  A0_296415.disable_buy = nil
  local L4_296419 = L2_296417.findWidget, L2_296417, "problem_label"
  L4_296419 = L4_296419(L2_296417, "problem_label")
  A0_296415:level_disable_check(A1_296416)
  local L5_296420, L6_296421 = L3_296418:is_out_of_stock(), L3_296418
  L5_296420 = not A0_296415.disable_buy and not L5_296420
  L6_296421 = L2_296408.get_item_name
  L6_296421 = L6_296421(L3_296418:get_id())
  if not L5_296420 then
    L6_296421 = MyGUI.LanguageManager.getOnlyText(L6_296421)
  end
  L2_296417:findWidget("name").caption = L6_296421
  L2_296417.enabled = L5_296420
  local L7_296422, L8_296423 = L5_296420 and A0_296415:is_item_usable(), A0_296415
  L8_296423 = L5_296420 and A1_296416.action
  local L9_296424 = L2_296417.findWidget, L2_296417, "item_container"
  L9_296424 = L9_296424(L2_296417, "item_container")
  local L14_296429 = L4_296410.fill_item_layout, L9_296424, {
    id = L3_296418:get_id(),
    amount = L3_296418:get_amount_per_purchase(),
    notification = L7_296422,
    action_notification = L8_296423
  }, L3_296418:get_amount_per_purchase()
  L14_296429(L9_296424, {
    id = L3_296418:get_id(),
    amount = L3_296418:get_amount_per_purchase(),
    notification = L7_296422,
    action_notification = L8_296423
  }, not L5_296420)
  L14_296429 = L9_296424.setUserString
  L14_296429(L9_296424, "dnt_destroy", "true")
  L14_296429 = L2_296417.findWidget
  L14_296429 = L14_296429(L2_296417, "price")
  L14_296429.visible = L5_296420
  L14_296429 = L2_296417.findWidget
  L14_296429 = L14_296429(L2_296417, "line_strike")
  L14_296429.visible = L5_296420
  L4_296419.visible = false
  L14_296429 = A0_296415.disable_buy
  if L14_296429 then
    L14_296429 = L4_296419.changeWidgetSkin
    L14_296429(L4_296419, "nx_label_h4_ol")
    L14_296429 = L4_296419.setProperty
    L14_296429(L4_296419, "TextColour", "#ffe21d")
    L14_296429 = L4_296419.setProperty
    L14_296429(L4_296419, "TextOutlineColour", "#382c18")
    L14_296429 = L4_296419.setProperty
    L14_296429(L4_296419, "WordWrap", "true")
    L14_296429 = A0_296415.get_disable_text
    L14_296429 = L14_296429(A0_296415)
    L4_296419.visible = true
    L4_296419.caption = L14_296429
  end
  if L5_296420 then
    L14_296429 = A0_296415.fill_price
    L14_296429(A0_296415, L2_296417, L3_296418)
  end
  L14_296429 = A0_296415.layout
  L14_296429 = L14_296429.findWidget
  local L11_296426 = L14_296429, "reamans_count"
  local L14_296429, L12_296427 = L14_296429(L11_296426, "reamans_count"), "reamans_count"
  if L14_296429 then
    L14_296429.visible = L5_296420
  end
end

L7_296413.fill_layout = L8_296414

function L8_296414(A0_296430)
  local L1_296431, L2_296432 = L3_296409.instance.available.is_reward_will_usable, L3_296409.instance.available, {
    id = A0_296430.item:get_id()
  }
  local L5_296435 = {
    id = A0_296430.item:get_id()
  }, A0_296430.item:get_amount_per_purchase()
  L5_296435.amount = A0_296430.item:get_amount_per_purchase()
  L5_296435.titan = true
  return L1_296431(L2_296432, L5_296435)
end

L7_296413.is_item_usable = L8_296414
return L7_296413
