local L0_84386, L2_84388 = require, "utils.common"
L0_84386 = L0_84386(L2_84388)
L2_84388 = L0_84386.class
local L3_84389 = require("client.actions.action_base")
L2_84388 = L2_84388(L3_84389, require("client.actions.action_base"))

function L3_84389(A0_84390)
  local L2_84391 = L1_84387.baseclass._init, A0_84390, "offer_shop_dc_pack"
  L2_84391(A0_84390, "offer_shop_dc_pack")
  local L3_84392 = A0_84390
end

L2_84388._init = L3_84389

function L3_84389(A0_84393)
  local L1_84394 = A0_84393:get()
  local L2_84395 = L1_84394.active
  if L1_84394.active then
    L2_84395 = require
    L2_84395 = L2_84395("window.offers_shop.offers_shop_modal")
    local L3_84396 = L2_84395, "packs_collection"
    L3_84396 = L3_84396("packs_collection", "offer_shop_dc_pack")
    L3_84396:show()
    local L4_84397, L5_84398 = L3_84396.show, L3_84396
  end
end

L2_84388.on_click = L3_84389

function L3_84389(A0_84399)
  local L3_84402 = L1_84387.baseclass.get
  local L3_84402, L2_84401 = L3_84402(A0_84399), A0_84399
  L2_84401 = L3_84402.reskin
  L2_84401 = L2_84401 or "common"
  if L2_84401 ~= "common" then
  end
  local L4_84403 = "depths_chaos_attack_" .. L2_84401, "coins_heaps/", "depths_chaos_attack_" .. L2_84401
  local L5_84404 = "coins_heaps/", "depths_chaos_attack_" .. L2_84401, ".jpg"
  local L5_84404, L6_84405 = L5_84404 .. ("depths_chaos_attack_" .. L2_84401) .. ".jpg", "depths_chaos_attack_" .. L2_84401
  L3_84402.icon = L5_84404
  L3_84402.need_annonce = true
  return L3_84402
end

L2_84388.get = L3_84389
return L2_84388
