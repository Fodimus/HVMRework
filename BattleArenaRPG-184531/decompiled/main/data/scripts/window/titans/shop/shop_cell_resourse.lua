local L0_296370 = require, "utils.common"
local L0_296370, L1_296371 = L0_296370("utils.common"), "utils.common"
L1_296371 = require
local L1_296371, L2_296372 = L1_296371("window.titans.shop.shop_cell_item"), "window.titans.shop.shop_cell_item"
L2_296372 = require
local L2_296372, L3_296373 = L2_296372("ui.item_cell"), "ui.item_cell"
L3_296373 = require
local L3_296373, L4_296374 = L3_296373("model.constants"), "model.constants"
L4_296374 = require
local L4_296374, L5_296375 = L4_296374("ui.string"), "ui.string"
L5_296375 = require
local L5_296375, L6_296376 = L5_296375("client.utils"), "client.utils"
L6_296376 = require
L6_296376 = L6_296376("window.titans.shop.shop_purchase_titans_modal")
local L7_296377 = L0_296370.class, L1_296371
local L7_296377, L8_296378 = L7_296377(L1_296371), L1_296371
L7_296377._layout = "item_cell"

function L8_296378(A0_296379, A1_296380, A2_296381, A3_296382)
  local L6_296384 = L7_296377.baseclass._init, A0_296379, A1_296380, A2_296381
  local L7_296385 = A0_296379, A1_296380, A2_296381, A3_296382
  L6_296384(L7_296385, A1_296380, A2_296381, A3_296382)
  local L8_296386 = A1_296380
  L7_296385 = A2_296381
  L6_296384 = A2_296381.get_type
  L6_296384 = L6_296384(L7_296385)
  A0_296379.reward_type = L6_296384
end

L7_296377._init = L8_296378

function L8_296378(A0_296387, A1_296388)
  local L2_296389 = L7_296377.baseclass.baseclass.fill_layout, A0_296387
  local L3_296390 = A0_296387, A1_296388
  L2_296389(L3_296390, A1_296388)
  L2_296389 = A0_296387.layout
  L3_296390 = A0_296387.item
  A0_296387.disable_buy = nil
  local L4_296391 = L2_296389.findWidget, L2_296389, "problem_label"
  L4_296391 = L4_296391(L2_296389, "problem_label")
  A0_296387:level_disable_check(A1_296388)
  local L5_296392, L6_296393 = L3_296390:is_out_of_stock(), L3_296390
  L5_296392 = not A0_296387.disable_buy and not L5_296392
  L6_296393 = L3_296373.extra_reward_type
  L6_296393 = L6_296393._tostring
  L6_296393 = L6_296393[A0_296387.reward_type]
  L2_296389.enabled = L5_296392
  A0_296387.res_name = L6_296393
  local L7_296394 = L2_296389.findWidget, L2_296389, "item_container"
  L7_296394 = L7_296394(L2_296389, "item_container")
  local L8_296395 = L3_296390:get_amount_per_purchase()
  local L13_296400 = L2_296372.resource_cell, L7_296394, {
    resource_name = L6_296393,
    amount = L4_296374.int_to_string(L8_296395),
    disabled = not L5_296392
  }, L4_296374.int_to_string(L8_296395)
  L13_296400(L7_296394, {
    resource_name = L6_296393,
    amount = L4_296374.int_to_string(L8_296395),
    disabled = not L5_296392
  })
  L13_296400 = L7_296394.setUserString
  L13_296400(L7_296394, "create_fireworks", L6_296393)
  L13_296400 = L7_296394.setUserString
  L13_296400(L7_296394, "item_amount", L8_296395)
  L13_296400 = L7_296394.setUserString
  L13_296400(L7_296394, "dnt_destroy", "true")
  L13_296400 = L2_296389.findWidget
  L13_296400 = L13_296400(L2_296389, "price")
  L13_296400.visible = L5_296392
  L13_296400 = L2_296389.findWidget
  L13_296400 = L13_296400(L2_296389, "line_strike")
  L13_296400.visible = L5_296392
  L4_296391.visible = false
  L13_296400 = string
  L13_296400 = L13_296400.find
  L13_296400 = L13_296400(L6_296393, "elemental_stone")
  if L13_296400 then
    L13_296400 = A0_296387.def
    if L13_296400 then
      L13_296400 = A0_296387.def
      L13_296400 = L13_296400.quality
      if L13_296400 then
        L13_296400 = A0_296387.def
        L13_296400 = L13_296400.quality
        L6_296393 = L5_296375.get_elemental_stone_name(L13_296400)
    end
    else
      L13_296400 = string
      L13_296400 = L13_296400.match
      L13_296400 = L13_296400(L6_296393, "^elemental_stone_([%w_]+)")
      L6_296393 = L5_296375.get_elemental_stone_name((tonumber(L13_296400)))
    end
  end
  L13_296400 = L2_296389.findWidget
  L13_296400 = L13_296400(L2_296389, "name")
  L13_296400.caption = TRSTR[L6_296393]
  L13_296400 = A0_296387.disable_buy
  if L13_296400 then
    L13_296400 = L4_296391.changeWidgetSkin
    L13_296400(L4_296391, "nx_label_h4_ol")
    L13_296400 = L4_296391.setProperty
    L13_296400(L4_296391, "TextColour", "#ffe21d")
    L13_296400 = L4_296391.setProperty
    L13_296400(L4_296391, "TextOutlineColour", "#382c18")
    L13_296400 = L4_296391.setProperty
    L13_296400(L4_296391, "WordWrap", "true")
    L13_296400 = A0_296387.get_disable_text
    L13_296400 = L13_296400(A0_296387)
    L4_296391.visible = true
    L4_296391.caption = L13_296400
  end
  if L5_296392 then
    L13_296400 = A0_296387.fill_price
    L13_296400(A0_296387, L2_296389, L3_296390)
  end
  L13_296400 = A0_296387.layout
  L13_296400 = L13_296400.findWidget
  local L10_296397 = L13_296400, "reamans_count"
  local L13_296400, L11_296398 = L13_296400(L10_296397, "reamans_count"), "reamans_count"
  if L13_296400 then
    L13_296400.visible = L5_296392
  end
end

L7_296377.fill_layout = L8_296378

function L8_296378(A0_296401, A1_296402)
  local L3_296403 = L6_296376
  local L4_296404 = A0_296401.item, A1_296402:get_model(), A0_296401.res_name
  do return L3_296403(L4_296404, A1_296402:get_model(), A0_296401.res_name) end
  local L5_296405 = A1_296402:get_model()
end

L7_296377.create_purchase_window = L8_296378
return L7_296377
