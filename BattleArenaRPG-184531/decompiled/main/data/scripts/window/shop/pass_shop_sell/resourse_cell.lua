local L0_286022 = require, "utils.common"
local L0_286022, L1_286023 = L0_286022("utils.common"), "utils.common"
L1_286023 = require
local L1_286023, L2_286024 = L1_286023("window.shop.pass_shop_sell.item_cell"), "window.shop.pass_shop_sell.item_cell"
L2_286024 = require
local L2_286024, L3_286025 = L2_286024("ui.item_cell"), "ui.item_cell"
L3_286025 = require
local L3_286025, L4_286026 = L3_286025("model.constants"), "model.constants"
L4_286026 = require
local L4_286026, L5_286027 = L4_286026("client.utils"), "client.utils"
L5_286027 = require
L5_286027 = L5_286027("ui.string")
local L6_286028 = L0_286022.class, L1_286023
local L6_286028, L7_286029 = L6_286028(L1_286023), L1_286023
L6_286028._layout = "item_cell"

function L7_286029(A0_286030, A1_286031, A2_286032, A3_286033)
  local L6_286035 = L6_286028.baseclass._init, A0_286030, A1_286031, A2_286032
  local L7_286036 = A0_286030, A1_286031, A2_286032, A3_286033
  L6_286035(L7_286036, A1_286031, A2_286032, A3_286033)
  local L8_286037 = A1_286031
  L7_286036 = A2_286032
  L6_286035 = A2_286032.get_type
  L6_286035 = L6_286035(L7_286036)
  A0_286030.reward_type = L6_286035
end

L6_286028._init = L7_286029

function L7_286029(A0_286038, A1_286039)
  local L2_286040 = L6_286028.baseclass.baseclass.fill_layout, A0_286038
  local L3_286041 = A0_286038, A1_286039
  L2_286040(L3_286041, A1_286039)
  L2_286040 = A0_286038.layout
  L3_286041 = A0_286038.item
  A0_286038.disable_buy = nil
  A0_286038:level_disable_check(A1_286039)
  local L4_286042 = L3_286041:is_out_of_stock()
  L4_286042 = not A0_286038.disable_buy and not L4_286042
  local L5_286043 = L2_286040.findWidget, L2_286040, "button"
  L5_286043 = L5_286043(L2_286040, "button")
  L5_286043.enabled = L4_286042
  local L6_286044 = A0_286038.fill_cell_name, A0_286038, L4_286042
  L6_286044(A0_286038, L4_286042)
  L6_286044 = L3_286025.extra_reward_type
  L6_286044 = L6_286044._tostring
  L6_286044 = L6_286044[A0_286038.reward_type]
  local L7_286045 = L2_286040.findWidget, L2_286040, "item_container"
  L7_286045 = L7_286045(L2_286040, "item_container")
  local L8_286046 = L3_286041:get_amount_per_purchase()
  local L13_286051 = L2_286024.resource_cell, L7_286045, {
    resource_name = L6_286044,
    amount = L5_286027.int_to_string(L8_286046),
    disabled = not L4_286042
  }, L5_286027.int_to_string(L8_286046)
  L13_286051(L7_286045, {
    resource_name = L6_286044,
    amount = L5_286027.int_to_string(L8_286046),
    disabled = not L4_286042
  })
  L13_286051 = L7_286045.setUserString
  L13_286051(L7_286045, "create_fireworks", L6_286044)
  L13_286051 = L7_286045.setUserString
  L13_286051(L7_286045, "item_amount", L8_286046)
  L13_286051 = L7_286045.setUserString
  L13_286051(L7_286045, "dnt_destroy", "true")
  L13_286051 = A0_286038.fill_state_lables
  L13_286051(A0_286038, L4_286042)
  L13_286051 = A0_286038.check_remains_count
  L13_286051(A0_286038, L4_286042)
  if L4_286042 then
    L13_286051 = A0_286038.fill_price
    local L10_286048 = A0_286038, L2_286040
    local L11_286049 = L2_286040, L3_286041
    L13_286051(L10_286048, L11_286049, L3_286041)
    local L12_286050 = L3_286041
  end
end

L6_286028.fill_layout = L7_286029

function L7_286029(A0_286052, A1_286053)
  local L2_286054
  L2_286054 = L3_286025.extra_reward_type
  L2_286054 = L2_286054._tostring
  L2_286054 = L2_286054[A0_286052.reward_type]
  if string.find(L2_286054, "elemental_stone") then
    if A0_286052.def and A0_286052.def.quality then
      L2_286054 = L4_286026.get_elemental_stone_name(A0_286052.def.quality)
    else
      local L6_286058 = string.match(L2_286054, "^elemental_stone_([%w_]+)"), tonumber((string.match(L2_286054, "^elemental_stone_([%w_]+)"))), L4_286026.get_elemental_stone_name((tonumber((string.match(L2_286054, "^elemental_stone_([%w_]+)")))))
      L2_286054 = L4_286026.get_elemental_stone_name((tonumber((string.match(L2_286054, "^elemental_stone_([%w_]+)")))))
    end
  end
  L6_286058 = A0_286052.layout
  L6_286058 = L6_286058.findWidget
  local L4_286056 = L6_286058, "name"
  local L6_286058, L5_286057 = L6_286058(L4_286056, "name"), "name"
  L4_286056 = TRSTR
  L4_286056 = L4_286056[L2_286054]
  L6_286058.caption = L4_286056
end

L6_286028.fill_cell_name = L7_286029
return L6_286028
