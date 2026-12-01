local L0_285844 = require, "utils.common"
local L0_285844, L1_285845 = L0_285844("utils.common"), "utils.common"
L1_285845 = require
local L1_285845, L2_285846 = L1_285845("window.shop.pass_shop_sell.item_cell"), "window.shop.pass_shop_sell.item_cell"
L2_285846 = require
local L2_285846, L3_285847 = L2_285846("ui.item_cell"), "ui.item_cell"
L3_285847 = require
local L3_285847, L4_285848 = L3_285847("model.constants"), "model.constants"
L4_285848 = require
local L4_285848, L5_285849 = L4_285848("client.utils"), "client.utils"
L5_285849 = require
L5_285849 = L5_285849("ui.string")
local L6_285850 = L0_285844.class, L1_285845
local L6_285850, L7_285851 = L6_285850(L1_285845), L1_285845
L6_285850._layout = "item_cell"

function L7_285851(A0_285852, A1_285853, A2_285854, A3_285855)
  local L5_285856 = L6_285850.baseclass._init, A0_285852, A1_285853
  local L6_285857 = A0_285852, A1_285853, A2_285854
  local L7_285858 = A1_285853, A2_285854, A3_285855
  L5_285856(L6_285857, L7_285858, A2_285854, A3_285855)
  local L8_285859 = A2_285854
  A0_285852.reward_type = "common_soul_stone_rnd"
end

L6_285850._init = L7_285851

function L7_285851(A0_285860, A1_285861)
  local L2_285862 = L6_285850.baseclass.baseclass.fill_layout, A0_285860
  local L3_285863 = A0_285860, A1_285861
  L2_285862(L3_285863, A1_285861)
  L2_285862 = A0_285860.layout
  L3_285863 = A0_285860.item
  A0_285860.disable_buy = nil
  A0_285860:level_disable_check(A1_285861)
  local L4_285864 = L3_285863:is_out_of_stock()
  L4_285864 = not A0_285860.disable_buy and not L4_285864
  local L5_285865 = L2_285862.findWidget, L2_285862, "button"
  L5_285865 = L5_285865(L2_285862, "button")
  L5_285865.enabled = L4_285864
  A0_285860:fill_cell_name(L4_285864)
  local L6_285866 = L2_285862.findWidget, L2_285862, "item_container"
  L6_285866 = L6_285866(L2_285862, "item_container")
  local L7_285867 = L3_285863:get_amount_per_purchase()
  local L12_285872 = L2_285846.resource_cell, L6_285866, {
    resource_name = "common_soul_stone_rnd",
    disabled = not L4_285864,
    amount = L5_285849.int_to_string(L7_285867)
  }, L5_285849.int_to_string(L7_285867)
  L12_285872(L6_285866, {
    resource_name = "common_soul_stone_rnd",
    disabled = not L4_285864,
    amount = L5_285849.int_to_string(L7_285867)
  })
  L12_285872 = L6_285866.setUserString
  L12_285872(L6_285866, "dnt_destroy", "true")
  L12_285872 = L6_285866.setUserString
  L12_285872(L6_285866, "drop_to", "items")
  L12_285872 = A0_285860.fill_state_lables
  L12_285872(A0_285860, L4_285864)
  L12_285872 = A0_285860.check_remains_count
  L12_285872(A0_285860, L4_285864)
  if L4_285864 then
    L12_285872 = A0_285860.fill_price
    local L9_285869 = A0_285860, L2_285862
    local L10_285870 = L2_285862, L3_285863
    L12_285872(L9_285869, L10_285870, L3_285863)
    local L11_285871 = L3_285863
  end
end

L6_285850.fill_layout = L7_285851

function L7_285851(A0_285873, A1_285874)
  local L2_285875, L3_285876 = A0_285873.layout.findWidget, A0_285873.layout, "name"
  local L2_285875, L4_285877 = L2_285875(L3_285876, "name"), "name"
  L3_285876 = TRSTR
  L4_285877 = A0_285873.reward_type
  L3_285876 = L3_285876[L4_285877]
  L2_285875.caption = L3_285876
end

L6_285850.fill_cell_name = L7_285851
return L6_285850
