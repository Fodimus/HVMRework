local L0_84483, L2_84485 = require, "utils.common"
L0_84483 = L0_84483(L2_84485)
L2_84485 = L0_84483.class
local L3_84486 = require("client.actions.action_base")
L2_84485 = L2_84485(L3_84486, require("client.actions.action_base"))

function L3_84486(A0_84487)
  local L2_84488 = L1_84484.baseclass._init, A0_84487, "offer_shop_red_envelope"
  L2_84488(A0_84487, "offer_shop_red_envelope")
  local L3_84489 = A0_84487
end

L2_84485._init = L3_84486

function L3_84486(A0_84490)
  local L1_84491 = A0_84490:get()
  local L2_84492 = L1_84491.active
  if L1_84491.active then
    L2_84492 = require
    L2_84492 = L2_84492("window.offers_shop.offers_shop_modal")
    local L3_84493 = L2_84492, "red_envelope"
    L3_84493 = L3_84493("red_envelope")
    L3_84493:show()
    local L4_84494, L5_84495 = L3_84493.show, L3_84493
  end
end

L2_84485.on_click = L3_84486
return L2_84485
