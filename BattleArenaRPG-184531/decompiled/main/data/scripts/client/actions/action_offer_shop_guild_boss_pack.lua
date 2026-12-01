local L0_84422, L2_84424 = require, "utils.common"
L0_84422 = L0_84422(L2_84424)
L2_84424 = L0_84422.class
local L3_84425 = require("client.actions.action_base")
L2_84424 = L2_84424(L3_84425, require("client.actions.action_base"))

function L3_84425(A0_84426)
  local L2_84427 = L1_84423.baseclass._init, A0_84426, "offer_shop_guild_boss_pack"
  L2_84427(A0_84426, "offer_shop_guild_boss_pack")
  local L3_84428 = A0_84426
end

L2_84424._init = L3_84425

function L3_84425(A0_84429)
  local L1_84430 = A0_84429:get()
  local L2_84431 = L1_84430.active
  if L1_84430.active then
    L2_84431 = require
    L2_84431 = L2_84431("window.offers_shop.offers_shop_modal")
    local L3_84432 = L2_84431, "packs_collection"
    L3_84432 = L3_84432("packs_collection")
    L3_84432:show()
    local L4_84433, L5_84434 = L3_84432.show, L3_84432
  end
end

L2_84424.on_click = L3_84425

function L3_84425(A0_84435)
  local L1_84436 = L1_84423.baseclass.get, A0_84435
  local L1_84436, L2_84437 = L1_84436(A0_84435), A0_84435
  L1_84436.need_annonce = true
  return L1_84436
end

L2_84424.get = L3_84425
return L2_84424
