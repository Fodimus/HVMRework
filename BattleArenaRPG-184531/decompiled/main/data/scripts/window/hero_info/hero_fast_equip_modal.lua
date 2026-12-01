local L0_260230 = require, "utils.common"
local L0_260230, L1_260231 = L0_260230("utils.common"), "utils.common"
L1_260231 = require
L1_260231 = L1_260231("window.hero_info.hero_fast_upgrade_modal")
local L2_260232 = L0_260230.class, L1_260231
local L2_260232, L3_260233 = L2_260232(L1_260231), L1_260231
L2_260232.name = "fast_equip"

function L3_260233(A0_260234, A1_260235, A2_260236)
  local L4_260237 = L2_260232.baseclass._init, A0_260234, A1_260235
  local L5_260238 = A0_260234, A1_260235, nil
  L4_260237(L5_260238, A1_260235, nil)
  local L6_260239 = A1_260235
  A0_260234.gold_price = A2_260236
end

L2_260232._init = L3_260233

function L3_260233(A0_260240)
  local L1_260241 = L2_260232.baseclass.on_show, A0_260240
  L1_260241(A0_260240)
  L1_260241 = TRSTR
  L1_260241 = L1_260241["fast_equip.equip_info"]
  if A0_260240.gold_price and A0_260240.gold_price > 0 then
    local L1_260241, L5_260245 = L1_260241 .. " #ffffff" .. A0_260240.gold_price .. TRSTR.icon_gold, L1_260241
  end
  L5_260245 = A0_260240.root
  L5_260245 = L5_260245.findWidget
  L5_260245 = L5_260245(L5_260245, "item_info_cost")
  L5_260245.caption = L1_260241
  L5_260245 = A0_260240.root
  L5_260245 = L5_260245.findWidget
  L5_260245 = L5_260245(L5_260245, "item_info")
  L5_260245.caption = TRSTR["fast_equip.text"]
  L5_260245 = A0_260240.root
  L5_260245.caption = TRSTR["fast_equip.title"]
  L5_260245 = A0_260240.root
  L5_260245 = L5_260245.findWidget
  local L3_260243 = L5_260245, "ok"
  local L5_260245, L4_260244 = L5_260245(L3_260243, "ok"), "ok"
  L3_260243 = TRSTR
  L3_260243 = L3_260243.EQUIP
  L5_260245.caption = L3_260243
end

L2_260232.on_show = L3_260233
return L2_260232
