local L0_272862, L4_272866 = require, "utils.common"
L0_272862 = L0_272862(L4_272866)
L4_272866 = require
local L4_272866, L2_272864 = L4_272866("client.context"), "client.context"
L2_272864 = require
local L2_272864, L3_272865 = L2_272864("model.constants"), "model.constants"
L3_272865 = L0_272862.class
local L5_272867 = require("window.offers_shop.content_ressourse_fund")
L3_272865 = L3_272865(L5_272867, require("window.offers_shop.content_ressourse_fund"))
L3_272865.name = "mana_fund"

function L5_272867(A0_272868, A1_272869, A2_272870)
  local L5_272873 = L3_272865.baseclass._init, A0_272868, A1_272869, A2_272870
  L5_272873(A0_272868, A1_272869, A2_272870)
  local L6_272874 = A0_272868
  A0_272868._fund_type = "mana"
  L5_272873 = L1_272863.instance
  L5_272873 = L5_272873.model
  L5_272873 = L5_272873.offer_shop
  L5_272873 = L5_272873.get_fund_reward_type
  L6_272874 = A0_272868._fund_type
  L5_272873 = L5_272873(L6_272874)
  A0_272868._rt = L5_272873
  L5_272873 = L2_272864.extra_reward_type
  L5_272873 = L5_272873._tostring
  L6_272874 = A0_272868._rt
  L5_272873 = L5_272873[L6_272874]
  A0_272868._string_rt = L5_272873
end

L3_272865._init = L5_272867

function L5_272867(A0_272875)
  return "ui/offers_shop/mana_fund_cell.layout"
end

L3_272865.get_element_layout = L5_272867

function L5_272867(A0_272876)
  return "ui/offers_shop/mana_fund_reward_cell.layout"
end

L3_272865.get_level_element_layout = L5_272867

function L5_272867(A0_272877, A1_272878)
  local L2_272879
  L2_272879 = A0_272877._data
  L2_272879 = L2_272879.offer_def
  L2_272879 = L2_272879.id
  local L3_272880, L4_272881 = A0_272877._window.on_ressourse_fund_reward_get, A0_272877._window, L2_272879
  local L5_272882 = L2_272879, A1_272878
  local L6_272883 = A1_272878, A0_272877.available_reward_level
  local L7_272884 = A0_272877.available_reward_level, A0_272877._fund_type
  L3_272880(L4_272881, L5_272882, L6_272883, L7_272884, A0_272877._fund_type)
  local L8_272885 = A0_272877._fund_type
end

L3_272865.react_to_window = L5_272867
return L3_272865
