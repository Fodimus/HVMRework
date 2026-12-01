local L0_84438, L2_84440 = require, "utils.common"
L0_84438 = L0_84438(L2_84440)
L2_84440 = L0_84438.class
local L3_84441 = require("client.actions.action_base")
L2_84440 = L2_84440(L3_84441, require("client.actions.action_base"))

function L3_84441(A0_84442)
  local L2_84443 = L1_84439.baseclass._init, A0_84442, "offer_shop_he_pack"
  L2_84443(A0_84442, "offer_shop_he_pack")
  local L3_84444 = A0_84442
end

L2_84440._init = L3_84441

function L3_84441(A0_84445)
  local L1_84446 = A0_84445:get()
  local L2_84447 = L1_84446.active
  if L1_84446.active then
    L2_84447 = require
    L2_84447 = L2_84447("window.offers_shop.offers_shop_modal")
    local L3_84448 = L2_84447, "packs_collection"
    L3_84448 = L3_84448("packs_collection", "offer_shop_he_pack")
    L3_84448:show()
    local L4_84449, L5_84450 = L3_84448.show, L3_84448
  end
end

L2_84440.on_click = L3_84441

function L3_84441(A0_84451)
  local L3_84454 = L1_84439.baseclass.get
  local L3_84454, L2_84453 = L3_84454(A0_84451), A0_84451
  L2_84453 = L3_84454.presale_reskin
  L2_84453 = L2_84453 or "common"
  if L2_84453 ~= "common" then
  end
  local L4_84455 = "he_attack_" .. L2_84453, "coins_heaps/", "he_attack_" .. L2_84453
  local L5_84456 = "coins_heaps/", "he_attack_" .. L2_84453, ".jpg"
  local L5_84456, L6_84457 = L5_84456 .. ("he_attack_" .. L2_84453) .. ".jpg", "he_attack_" .. L2_84453
  L3_84454.icon = L5_84456
  L3_84454.need_annonce = true
  return L3_84454
end

L2_84440.get = L3_84441
return L2_84440
