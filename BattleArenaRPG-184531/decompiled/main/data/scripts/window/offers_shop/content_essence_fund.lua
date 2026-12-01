local L0_272710, L4_272714 = require, "utils.common"
L0_272710 = L0_272710(L4_272714)
L4_272714 = require
local L4_272714, L2_272712 = L4_272714("client.context"), "client.context"
L2_272712 = require
local L2_272712, L3_272713 = L2_272712("model.constants"), "model.constants"
L3_272713 = L0_272710.class
local L5_272715 = require("window.offers_shop.content_ressourse_fund")
L3_272713 = L3_272713(L5_272715, require("window.offers_shop.content_ressourse_fund"))
L3_272713.name = "essence_fund"

function L5_272715(A0_272716, A1_272717, A2_272718)
  local L5_272721 = L3_272713.baseclass._init, A0_272716, A1_272717, A2_272718
  L5_272721(A0_272716, A1_272717, A2_272718)
  local L6_272722 = A0_272716
  A0_272716._fund_type = "essence"
  L5_272721 = L1_272711.instance
  L5_272721 = L5_272721.model
  L5_272721 = L5_272721.offer_shop
  L5_272721 = L5_272721.get_fund_reward_type
  L6_272722 = A0_272716._fund_type
  L5_272721 = L5_272721(L6_272722)
  A0_272716._rt = L5_272721
  L5_272721 = L2_272712.extra_reward_type
  L5_272721 = L5_272721._tostring
  L6_272722 = A0_272716._rt
  L5_272721 = L5_272721[L6_272722]
  A0_272716._string_rt = L5_272721
end

L3_272713._init = L5_272715

function L5_272715(A0_272723)
  return "ui/offers_shop/essence_fund_cell.layout"
end

L3_272713.get_element_layout = L5_272715

function L5_272715(A0_272724)
  return "ui/offers_shop/essence_fund_reward_cell.layout"
end

L3_272713.get_level_element_layout = L5_272715

function L5_272715(A0_272725, A1_272726)
  local L2_272727
  L2_272727 = A0_272725._data
  L2_272727 = L2_272727.offer_def
  L2_272727 = L2_272727.id
  local L3_272728, L4_272729 = A0_272725._window.on_ressourse_fund_reward_get, A0_272725._window, L2_272727
  local L5_272730 = L2_272727, A1_272726
  local L6_272731 = A1_272726, A0_272725.available_reward_level
  local L7_272732 = A0_272725.available_reward_level, A0_272725._fund_type
  L3_272728(L4_272729, L5_272730, L6_272731, L7_272732, A0_272725._fund_type)
  local L8_272733 = A0_272725._fund_type
end

L3_272713.react_to_window = L5_272715
return L3_272713
