local L0_288419 = require, "utils.common"
local L0_288419, L1_288420 = L0_288419("utils.common"), "utils.common"
L1_288420 = require
local L1_288420, L2_288421 = L1_288420("client.utils"), "client.utils"
L2_288421 = require
local L2_288421, L3_288422 = L2_288421("model.constants"), "model.constants"
L3_288422 = require
local L3_288422, L4_288423 = L3_288422("ui.string"), "ui.string"
L4_288423 = require
local L4_288423, L5_288424 = L4_288423("ui.actions"), "ui.actions"
L5_288424 = require
L5_288424 = L5_288424("window.shop.shop_chest_info_modal")
local L6_288425 = L0_288419.class, L5_288424
local L6_288425, L7_288426 = L6_288425(L5_288424), L5_288424
L6_288425.name = "shop_chest_info_modal"

function L7_288426(A0_288427, A1_288428, A2_288429, A3_288430)
  A0_288427.def = assert(A1_288428)
  local L4_288431 = L6_288425.baseclass._init, A0_288427
  local L5_288432 = A0_288427, A1_288428
  local L6_288433 = A1_288428, A2_288429
  L4_288431(L5_288432, L6_288433, A2_288429)
  local L7_288434 = A2_288429
  A0_288427.shop_model = A3_288430
end

L6_288425._init = L7_288426

function L7_288426(A0_288435)
  local L4_288439 = A0_288435.root.findWidget
  L4_288439 = L4_288439(A0_288435.root, "lost_time")
  local L2_288437, L3_288438 = A0_288435.shop_model:get_coins(), A0_288435.shop_model
  L3_288438 = A0_288435.price
  if L2_288437 < L3_288438 then
    L3_288438 = L1_288420.colors
    L3_288438 = L3_288438.insufficient
    if L3_288438 then
      goto lbl_16
    end
  end
  L3_288438 = ""
  ::lbl_16::
  local L6_288441 = L0_288419.format, {
    TRSTR["chest_info.simple.purchase_format"],
    cost = L3_288438 .. L3_288422.int_to_string(A0_288435.price)
  }, TRSTR["chest_info.simple.purchase_format"], L3_288438
  local L11_288446 = {
    TRSTR["chest_info.simple.purchase_format"],
    cost = L3_288438 .. L3_288422.int_to_string(A0_288435.price)
  }, TRSTR["chest_info.simple.purchase_format"], "#ffffff", TRSTR, "icon_", L2_288421.currency._tostring[A0_288435.currency]
  L11_288446.resource = "#ffffff" .. TRSTR["icon_" .. L2_288421.currency._tostring[A0_288435.currency]]
  L6_288441 = L6_288441(L11_288446)
  L4_288439.caption = L6_288441
end

L6_288425.setup_window = L7_288426

function L7_288426(A0_288447)
  local L1_288448, L2_288449, L3_288450
  L1_288448 = A0_288447.price
  L2_288449 = A0_288447.currency
  L3_288450 = L2_288421.currency
  L3_288450 = L3_288450._tostring
  L3_288450 = L3_288450[L2_288449]
  local L4_288451 = A0_288447.shop_model:get_coins()
  if L1_288448 > L4_288451 then
    L4_288423["need_more_" .. L3_288450]({cost = L1_288448})
    return
  end
  A0_288447.purchased = true
  A0_288447:close()
  local L5_288452, L6_288453 = A0_288447.close, A0_288447
end

L6_288425.on_accept_MouseButtonClick = L7_288426
return L6_288425
