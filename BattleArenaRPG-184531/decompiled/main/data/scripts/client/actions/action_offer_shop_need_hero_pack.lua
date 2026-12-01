local L0_84458, L3_84461 = require, "utils.common"
L0_84458 = L0_84458(L3_84461)
L3_84461 = require
local L3_84461, L2_84460 = L3_84461("model.defs"), "model.defs"
L2_84460 = L0_84458.class
local L4_84462 = require("client.actions.action_base")
L2_84460 = L2_84460(L4_84462, require("client.actions.action_base"))

function L4_84462(A0_84463)
  local L2_84464 = L2_84460.baseclass._init, A0_84463, "offer_shop_need_hero_pack"
  L2_84464(A0_84463, "offer_shop_need_hero_pack")
  local L3_84465 = A0_84463
end

L2_84460._init = L4_84462

function L4_84462(A0_84466)
  local L3_84469 = L2_84460.baseclass.get
  local L3_84469, L2_84468 = L3_84469(A0_84466), A0_84466
  L2_84468 = L1_84459.offer_pack_items
  L2_84468 = L2_84468.by_action_name
  L2_84468 = L2_84468[L3_84469.name]
  if L2_84468 and L2_84468[1] and L2_84468[1].rewards[1] then
    local L4_84470 = L2_84468[1].rewards[1].id
  end
  if L4_84470 then
    local L6_84472 = L0_84458.format, {L10_84476}, TRSTR["action." .. L3_84469.name .. ".text"], TRSTR
    local L9_84475 = {L10_84476}, TRSTR["action." .. L3_84469.name .. ".text"], TRSTR, "item.", L4_84470, ".name"
    local L10_84476 = TRSTR["action." .. L3_84469.name .. ".text"], TRSTR, "item." .. L4_84470 .. ".name"
    L9_84475.hero_name = TRSTR["item." .. L4_84470 .. ".name"]
    repeat
      L6_84472 = L6_84472(L9_84475)
      L3_84469.override_text = L6_84472
      do break end -- pseudo-goto
      L6_84472 = TRSTR
      L6_84472 = L6_84472["action.hero_packs.text"]
      L3_84469.override_text = L6_84472
    until true
  end
  L3_84469.need_annonce = true
  return L3_84469
end

L2_84460.get = L4_84462

function L4_84462(A0_84477)
  local L1_84478 = A0_84477:get()
  local L2_84479 = L1_84478.active
  if L1_84478.active then
    L2_84479 = require
    L2_84479 = L2_84479("window.offers_shop.offers_shop_modal")
    local L3_84480 = L2_84479, "need_hero_pack"
    L3_84480 = L3_84480("need_hero_pack")
    L3_84480:show()
    local L4_84481, L5_84482 = L3_84480.show, L3_84480
  end
end

L2_84460.on_click = L4_84462
return L2_84460
