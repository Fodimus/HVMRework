local L0_84522, L2_84524 = require, "utils.common"
L0_84522 = L0_84522(L2_84524)
L2_84524 = L0_84522.class
local L3_84525 = require("client.actions.action_base")
L2_84524 = L2_84524(L3_84525, require("client.actions.action_base"))

function L3_84525(A0_84526)
  local L2_84527 = L1_84523.baseclass._init, A0_84526, "offer_shop_treasure_pack"
  L2_84527(A0_84526, "offer_shop_treasure_pack")
  local L3_84528 = A0_84526
end

L2_84524._init = L3_84525

function L3_84525(A0_84529)
  local L1_84530 = A0_84529:get()
  local L2_84531 = L1_84530.active
  if L1_84530.active then
    L2_84531 = require
    L2_84531 = L2_84531("window.offers_shop.offers_shop_modal")
    local L3_84532 = L2_84531, "packs_collection"
    L3_84532 = L3_84532("packs_collection", "offer_shop_treasure_pack")
    L3_84532:show()
    local L4_84533, L5_84534 = L3_84532.show, L3_84532
  end
end

L2_84524.on_click = L3_84525
return L2_84524
