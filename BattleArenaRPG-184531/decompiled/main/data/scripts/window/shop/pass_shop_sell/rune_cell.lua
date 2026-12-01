local L0_286097 = require, "utils.common"
local L0_286097, L1_286098 = L0_286097("utils.common"), "utils.common"
L1_286098 = require
local L1_286098, L2_286099 = L1_286098("window.shop.pass_shop_sell.item_cell"), "window.shop.pass_shop_sell.item_cell"
L2_286099 = require
local L2_286099, L3_286100 = L2_286099("ui.rune_cell"), "ui.rune_cell"
L3_286100 = require
L3_286100 = L3_286100("client.utils")
local L4_286101 = L0_286097.class, L1_286098
local L4_286101, L5_286102 = L4_286101(L1_286098), L1_286098
L4_286101._layout = "rune_cell"

function L5_286102(A0_286103, A1_286104, A2_286105, A3_286106)
  local L5_286107 = L4_286101.baseclass._init, A0_286103, A1_286104
  local L6_286108 = A0_286103, A1_286104, A2_286105
  local L7_286109 = A1_286104, A2_286105, A3_286106
  L5_286107(L6_286108, L7_286109, A2_286105, A3_286106)
  local L8_286110 = A2_286105
end

L4_286101._init = L5_286102

function L5_286102(A0_286111, A1_286112)
  local L2_286113 = L4_286101.baseclass.baseclass.fill_layout, A0_286111
  local L3_286114 = A0_286111, A1_286112
  L2_286113(L3_286114, A1_286112)
  L2_286113 = A0_286111.layout
  L3_286114 = A0_286111.item
  A0_286111.disable_buy = nil
  A0_286111:level_disable_check(A1_286112)
  local L4_286115 = L3_286114:is_out_of_stock()
  L4_286115 = not A0_286111.disable_buy and not L4_286115
  local L5_286116 = L2_286113.findWidget, L2_286113, "button"
  L5_286116 = L5_286116(L2_286113, "button")
  L5_286116.enabled = L4_286115
  A0_286111:fill_cell_name(L4_286115)
  local L6_286117 = L2_286113.findWidget, L2_286113, "item_container"
  L6_286117 = L6_286117(L2_286113, "item_container")
  if A0_286111.def then
    local L11_286122 = L2_286099.fill_layout, L6_286117, {
      id = A0_286111.def.id,
      amount = L3_286114:get_amount_per_purchase(),
      always_show_amount = true
    }, L3_286114:get_amount_per_purchase()
    L11_286122(L6_286117, {
      id = A0_286111.def.id,
      amount = L3_286114:get_amount_per_purchase(),
      always_show_amount = true
    }, {
      disabled = not L4_286115
    })
  end
  L11_286122 = L6_286117.setUserString
  L11_286122(L6_286117, "dnt_destroy", "true")
  L11_286122 = A0_286111.fill_state_lables
  L11_286122(A0_286111, L4_286115)
  L11_286122 = A0_286111.check_remains_count
  L11_286122(A0_286111, L4_286115)
  if L4_286115 then
    L11_286122 = A0_286111.fill_price
    local L8_286119 = A0_286111, L2_286113
    local L9_286120 = L2_286113, L3_286114
    L11_286122(L8_286119, L9_286120, L3_286114)
    local L10_286121 = L3_286114
  end
end

L4_286101.fill_layout = L5_286102

function L5_286102(A0_286123, A1_286124)
  if A0_286123.def then
    local L2_286125, L3_286126 = A0_286123.layout.findWidget, A0_286123.layout, "name"
    L2_286125 = L2_286125(L3_286126, "name")
    L3_286126 = L3_286100.get_rune_name
    local L3_286126, L4_286127 = L3_286126(A0_286123.def.id), A0_286123.def.id
    L2_286125.caption = L3_286126
  end
end

L4_286101.fill_cell_name = L5_286102
return L4_286101
