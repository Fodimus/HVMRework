local L0_84496, L2_84498 = require, "utils.common"
L0_84496 = L0_84496(L2_84498)
L2_84498 = L0_84496.class
local L3_84499 = require("client.actions.action_base")
L2_84498 = L2_84498(L3_84499, require("client.actions.action_base"))

function L3_84499(A0_84500)
  local L2_84501 = L1_84497.baseclass._init, A0_84500, "offer_shop_rustore_pack"
  L2_84501(A0_84500, "offer_shop_rustore_pack")
  local L3_84502 = A0_84500
end

L2_84498._init = L3_84499

function L3_84499(A0_84503)
  local L1_84504 = A0_84503:get()
  local L2_84505 = L1_84504.active
  if L1_84504.active then
    L2_84505 = require
    L2_84505 = L2_84505("window.offers_shop.offers_shop_modal")
    local L3_84506 = L2_84505, "packs_collection"
    L3_84506 = L3_84506("packs_collection", "offer_shop_rustore_pack")
    L3_84506:show()
    local L4_84507, L5_84508 = L3_84506.show, L3_84506
  end
end

L2_84498.on_click = L3_84499
return L2_84498
