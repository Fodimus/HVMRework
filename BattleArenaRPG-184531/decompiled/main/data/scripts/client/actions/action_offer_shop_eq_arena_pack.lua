local L0_84406, L2_84408 = require, "utils.common"
L0_84406 = L0_84406(L2_84408)
L2_84408 = L0_84406.class
local L3_84409 = require("client.actions.action_base")
L2_84408 = L2_84408(L3_84409, require("client.actions.action_base"))

function L3_84409(A0_84410)
  local L2_84411 = L1_84407.baseclass._init, A0_84410, "offer_shop_eq_arena_pack"
  L2_84411(A0_84410, "offer_shop_eq_arena_pack")
  local L3_84412 = A0_84410
end

L2_84408._init = L3_84409

function L3_84409(A0_84413)
  local L1_84414 = A0_84413:get()
  local L2_84415 = L1_84414.active
  if L1_84414.active then
    L2_84415 = require
    L2_84415 = L2_84415("window.offers_shop.offers_shop_modal")
    local L3_84416 = L2_84415, "packs_collection"
    L3_84416 = L3_84416("packs_collection", "offer_shop_eq_arena_pack")
    L3_84416:show()
    local L4_84417, L5_84418 = L3_84416.show, L3_84416
  end
end

L2_84408.on_click = L3_84409

function L3_84409(A0_84419)
  local L1_84420 = L1_84407.baseclass.get, A0_84419
  local L1_84420, L2_84421 = L1_84420(A0_84419), A0_84419
  L1_84420.need_annonce = true
  return L1_84420
end

L2_84408.get = L3_84409
return L2_84408
