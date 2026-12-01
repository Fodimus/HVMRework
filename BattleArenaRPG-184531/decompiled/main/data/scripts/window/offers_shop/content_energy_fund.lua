local L0_272644, L4_272648 = require, "utils.common"
L0_272644 = L0_272644(L4_272648)
L4_272648 = require
local L4_272648, L2_272646 = L4_272648("client.context"), "client.context"
L2_272646 = require
local L2_272646, L3_272647 = L2_272646("model.constants"), "model.constants"
L3_272647 = L0_272644.class
local L5_272649 = require("window.offers_shop.content_ressourse_fund")
L3_272647 = L3_272647(L5_272649, require("window.offers_shop.content_ressourse_fund"))
L3_272647.name = "energy_fund"

function L5_272649(A0_272650, A1_272651, A2_272652)
  local L5_272655 = L3_272647.baseclass._init, A0_272650, A1_272651, A2_272652
  L5_272655(A0_272650, A1_272651, A2_272652)
  local L6_272656 = A0_272650
  A0_272650._fund_type = "energy"
  L5_272655 = L1_272645.instance
  L5_272655 = L5_272655.model
  L5_272655 = L5_272655.offer_shop
  L5_272655 = L5_272655.get_fund_reward_type
  L6_272656 = A0_272650._fund_type
  L5_272655 = L5_272655(L6_272656)
  A0_272650._rt = L5_272655
  L5_272655 = L2_272646.extra_reward_type
  L5_272655 = L5_272655._tostring
  L6_272656 = A0_272650._rt
  L5_272655 = L5_272655[L6_272656]
  A0_272650._string_rt = L5_272655
end

L3_272647._init = L5_272649

function L5_272649(A0_272657)
  return "ui/offers_shop/energy_fund_cell.layout"
end

L3_272647.get_element_layout = L5_272649

function L5_272649(A0_272658)
  return "ui/offers_shop/energy_fund_reward_cell.layout"
end

L3_272647.get_level_element_layout = L5_272649

function L5_272649(A0_272659, A1_272660)
  local L2_272661
  L2_272661 = A0_272659._data
  L2_272661 = L2_272661.offer_def
  L2_272661 = L2_272661.id
  local L3_272662, L4_272663 = A0_272659._window.on_energy_fund_reward_get, A0_272659._window, L2_272661
  local L5_272664 = L2_272661, A1_272660
  local L6_272665 = A1_272660, A0_272659.available_reward_level
  L3_272662(L4_272663, L5_272664, L6_272665, A0_272659.available_reward_level)
  local L7_272666 = A0_272659.available_reward_level
end

L3_272647.react_to_window = L5_272649
return L3_272647
