local L0_286882 = require, "utils.common"
local L0_286882, L1_286883 = L0_286882("utils.common"), "utils.common"
L1_286883 = require
local L1_286883, L2_286884 = L1_286883("window.shop.shop_cell_item"), "window.shop.shop_cell_item"
L2_286884 = require
L2_286884 = L2_286884("window.shop.shop_purchase_stone_modal")
local L3_286885 = L0_286882.class, L1_286883
local L3_286885, L4_286886 = L3_286885(L1_286883), L1_286883
L3_286885._layout = "item_cell_multibuy"

function L4_286886(A0_286887, A1_286888, A2_286889)
  local L4_286890 = L3_286885.baseclass._init, A0_286887, A1_286888
  local L5_286891 = A0_286887, A1_286888, A2_286889
  L4_286890(L5_286891, A1_286888, A2_286889)
  local L6_286892 = A1_286888
end

L3_286885._init = L4_286886

function L4_286886(A0_286893)
  return 1
end

L3_286885.get_group = L4_286886

function L4_286886(A0_286894, A1_286895)
  local L2_286896, L3_286897
  L2_286896 = L2_286884
  L3_286897 = A0_286894.item
  local L4_286898, L5_286899 = A1_286895:get_model()
  return L2_286896(L3_286897, L4_286898, L5_286899)
end

L3_286885.create_purchase_window = L4_286886
return L3_286885
