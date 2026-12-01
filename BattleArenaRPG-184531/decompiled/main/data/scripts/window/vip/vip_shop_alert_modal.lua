local L0_306259 = require, "model.defs"
local L0_306259, L1_306260 = L0_306259("model.defs"), "model.defs"
L1_306260 = require
local L1_306260, L2_306261 = L1_306260("utils.common"), "utils.common"
L2_306261 = require
local L2_306261, L3_306262 = L2_306261("ui.modal_base"), "ui.modal_base"
L3_306262 = require
local L3_306262, L4_306263 = L3_306262("ui.scene_manager"), "ui.scene_manager"
L4_306263 = require
local L4_306263, L5_306264 = L4_306263("ui.rewards_fill"), "ui.rewards_fill"
L5_306264 = require
local L5_306264, L6_306265 = L5_306264("ui.utils"), "ui.utils"
L6_306265 = require
L6_306265 = L6_306265("client.iap")
local L7_306266 = L1_306260.class, L2_306261
local L7_306266, L8_306267 = L7_306266(L2_306261), L2_306261
L7_306266.parent_visible = true
L7_306266.name = "vip_shop_confirm"

function L8_306267(A0_306268, A1_306269)
  L7_306266.baseclass._init(A0_306268)
  local L3_306270 = L7_306266.baseclass._init
  A0_306268.layout = "ui/vip_shop/confirmation_alert.layout"
  A0_306268.data = A1_306269
end

L7_306266._init = L8_306267

function L8_306267(A0_306271)
  L7_306266.baseclass.on_show(A0_306271)
  A0_306271.root:findWidget("name").caption = A0_306271.data.element_name
  A0_306271.root:findWidget("element_icon").image = application.resources:GetDelayedImage("gamedata/art/purchase_icons/" .. A0_306271.data.icon .. ".nxi")
  local L3_306274 = A0_306271.root:findWidget("descr"), A0_306271.data.element_decription, [[


#0fe7ff]], L1_306260.format
  local L6_306277 = A0_306271.data.element_decription, [[


#0fe7ff]], L1_306260.format, {
    TRSTR["vip_shop.base_gems_format"],
    points = A0_306271.data.vip_points
  }, TRSTR["vip_shop.base_gems_format"], A0_306271.data
  local L7_306278 = [[


#0fe7ff]]
  L6_306277 = L6_306277 .. L7_306278 .. L1_306260.format({
    TRSTR["vip_shop.base_gems_format"],
    points = A0_306271.data.vip_points
  })
  L3_306274.caption = L6_306277
  L6_306277 = A0_306271
  L3_306274 = A0_306271.update_price
  L3_306274(L6_306277)
end

L7_306266.on_show = L8_306267

function L8_306267(A0_306279)
  local L2_306280, L3_306281 = L5_306264.absolute_center, A0_306279.root.findWidget, A0_306279.root, "element_icon"
  local L3_306281, L4_306282 = L3_306281(A0_306279.root, "element_icon")
  return L2_306280(L3_306281, L4_306282, L3_306281(A0_306279.root, "element_icon"))
end

L7_306266.get_drop_pos = L8_306267

function L8_306267(A0_306283, ...)
  L7_306266.baseclass.update(A0_306283, ...)
  A0_306283:update_price()
  local L1_306284, L2_306285 = A0_306283.update_price, A0_306283
end

L7_306266.update = L8_306267

function L8_306267(A0_306286, ...)
  local L1_306287
  L1_306287 = A0_306286.data
  local L2_306288 = L6_306265.get_localized_price, L6_306265, L1_306287.def
  L2_306288 = L2_306288(L6_306265, L1_306287.def)
  local L3_306289 = A0_306286.root.findWidget, A0_306286.root, "price"
  L3_306289 = L3_306289(A0_306286.root, "price")
  local L4_306290 = TRSTR["vip_shop.price"], "#0fe7ff"
  local L5_306291 = "#0fe7ff", L2_306288
  local L4_306290, L6_306292 = L4_306290 .. L5_306291 .. L2_306288, L2_306288
  L3_306289.caption = L4_306290
end

L7_306266.update_price = L8_306267

function L8_306267(A0_306293, ...)
  A0_306293:close()
end

L7_306266.on_no_MouseButtonClick = L8_306267

function L8_306267(A0_306294, ...)
  A0_306294.accepted = true
  A0_306294:close()
  local L1_306295, L2_306296 = A0_306294.close, A0_306294
end

L7_306266.on_ok_MouseButtonClick = L8_306267

function L8_306267(A0_306297)
  A0_306297:close()
end

L7_306266.on_window_cancel_pressed = L8_306267
return L7_306266
