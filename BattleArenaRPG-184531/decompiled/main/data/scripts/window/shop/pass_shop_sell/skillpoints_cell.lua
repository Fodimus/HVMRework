local L0_286128 = require, "utils.common"
local L0_286128, L1_286129 = L0_286128("utils.common"), "utils.common"
L1_286129 = require
local L1_286129, L2_286130 = L1_286129("window.shop.pass_shop_sell.item_cell"), "window.shop.pass_shop_sell.item_cell"
L2_286130 = require
local L2_286130, L3_286131 = L2_286130("ui.item_cell"), "ui.item_cell"
L3_286131 = require
local L3_286131, L4_286132 = L3_286131("model.constants"), "model.constants"
L4_286132 = require
local L4_286132, L5_286133 = L4_286132("client.utils"), "client.utils"
L5_286133 = require
L5_286133 = L5_286133("ui.string")
local L6_286134 = L0_286128.class, L1_286129
local L6_286134, L7_286135 = L6_286134(L1_286129), L1_286129
L6_286134._layout = "item_cell"

function L7_286135(A0_286136, A1_286137, A2_286138, A3_286139)
  local L5_286140 = L6_286134.baseclass._init, A0_286136, A1_286137
  local L6_286141 = A0_286136, A1_286137, A2_286138
  local L7_286142 = A1_286137, A2_286138, A3_286139
  L5_286140(L6_286141, L7_286142, A2_286138, A3_286139)
  local L8_286143 = A2_286138
  A0_286136.reward_type = "skillpoints"
end

L6_286134._init = L7_286135

function L7_286135(A0_286144, A1_286145)
  local L2_286146 = L6_286134.baseclass.baseclass.fill_layout, A0_286144
  local L3_286147 = A0_286144, A1_286145
  L2_286146(L3_286147, A1_286145)
  L2_286146 = A0_286144.layout
  L3_286147 = A0_286144.item
  A0_286144.disable_buy = nil
  A0_286144:level_disable_check(A1_286145)
  local L4_286148 = L3_286147:is_out_of_stock()
  L4_286148 = not A0_286144.disable_buy and not L4_286148
  local L5_286149 = L2_286146.findWidget, L2_286146, "button"
  L5_286149 = L5_286149(L2_286146, "button")
  L5_286149.enabled = L4_286148
  A0_286144:fill_cell_name(L4_286148)
  local L6_286150 = L2_286146.findWidget, L2_286146, "item_container"
  L6_286150 = L6_286150(L2_286146, "item_container")
  local L7_286151 = L3_286147:get_amount_per_purchase()
  local L12_286156 = L2_286130.resource_cell, L6_286150, {
    resource_name = A0_286144.reward_type,
    amount = L5_286133.int_to_string(L7_286151),
    disabled = not L4_286148
  }, L5_286133.int_to_string(L7_286151)
  L12_286156(L6_286150, {
    resource_name = A0_286144.reward_type,
    amount = L5_286133.int_to_string(L7_286151),
    disabled = not L4_286148
  })
  L12_286156 = L6_286150.setUserString
  L12_286156(L6_286150, "drop_to", "heroes")
  L12_286156 = L6_286150.setUserString
  L12_286156(L6_286150, "dnt_destroy", "true")
  L12_286156 = A0_286144.fill_state_lables
  L12_286156(A0_286144, L4_286148)
  L12_286156 = A0_286144.check_remains_count
  L12_286156(A0_286144, L4_286148)
  if L4_286148 then
    L12_286156 = A0_286144.fill_price
    local L9_286153 = A0_286144, L2_286146
    local L10_286154 = L2_286146, L3_286147
    L12_286156(L9_286153, L10_286154, L3_286147)
    local L11_286155 = L3_286147
  end
end

L6_286134.fill_layout = L7_286135

function L7_286135(A0_286157, A1_286158)
  local L2_286159, L3_286160 = A0_286157.layout.findWidget, A0_286157.layout, "name"
  local L2_286159, L4_286161 = L2_286159(L3_286160, "name"), "name"
  L3_286160 = TRSTR
  L4_286161 = A0_286157.reward_type
  L3_286160 = L3_286160[L4_286161]
  L2_286159.caption = L3_286160
end

L6_286134.fill_cell_name = L7_286135
return L6_286134
