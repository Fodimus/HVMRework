local L0_84509, L2_84511 = require, "utils.common"
L0_84509 = L0_84509(L2_84511)
L2_84511 = L0_84509.class
local L3_84512 = require("client.actions.action_base")
L2_84511 = L2_84511(L3_84512, require("client.actions.action_base"))

function L3_84512(A0_84513)
  local L2_84514 = L1_84510.baseclass._init, A0_84513, "offer_shop_tourney_pack"
  L2_84514(A0_84513, "offer_shop_tourney_pack")
  local L3_84515 = A0_84513
end

L2_84511._init = L3_84512

function L3_84512(A0_84516)
  local L1_84517 = A0_84516:get()
  local L2_84518 = L1_84517.active
  if L1_84517.active then
    L2_84518 = require
    L2_84518 = L2_84518("window.offers_shop.offers_shop_modal")
    local L3_84519 = L2_84518, "tourney_pack"
    L3_84519 = L3_84519("tourney_pack")
    L3_84519:show()
    local L4_84520, L5_84521 = L3_84519.show, L3_84519
  end
end

L2_84511.on_click = L3_84512
return L2_84511
