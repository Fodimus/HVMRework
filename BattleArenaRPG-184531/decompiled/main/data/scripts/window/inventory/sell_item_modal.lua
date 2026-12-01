local L0_264211 = require, "utils.common"
local L0_264211, L1_264212 = L0_264211("utils.common"), "utils.common"
L1_264212 = require
local L1_264212, L2_264213 = L1_264212("ui.modal_base"), "ui.modal_base"
L2_264213 = require
local L2_264213, L3_264214 = L2_264213("client.context"), "client.context"
L3_264214 = require
local L3_264214, L4_264215 = L3_264214("client.utils"), "client.utils"
L4_264215 = require
local L4_264215, L5_264216 = L4_264215("model.constants"), "model.constants"
L5_264216 = require
local L5_264216, L6_264217 = L5_264216("model.commands"), "model.commands"
L6_264217 = require
local L6_264217, L7_264218 = L6_264217("ui.item_cell"), "ui.item_cell"
L7_264218 = require
local L7_264218, L8_264219 = L7_264218("ui.string"), "ui.string"
L8_264219 = require
local L8_264219, L9_264220 = L8_264219("ui.scene_manager"), "ui.scene_manager"
L9_264220 = require
L9_264220 = L9_264220("ui.select_count_tap_helper")
local L10_264221 = L0_264211.class, L1_264212
local L10_264221, L11_264222 = L10_264221(L1_264212), L1_264212
L10_264221.name = "sell_item_modal"
L10_264221.parent_visible = true

function L11_264222(A0_264223, A1_264224)
  L10_264221.baseclass._init(A0_264223)
  A0_264223.layout = "ui/inventory/sell_item_window.layout"
  A0_264223.item_id = A1_264224.id
  A0_264223.item_def = A1_264224
  A0_264223:update_item_amount()
  local L3_264225 = A0_264223.update_item_amount
  A0_264223.sell_count = 1
end

L10_264221._init = L11_264222

function L11_264222(A0_264226)
  L10_264221.baseclass.on_show(A0_264226)
  A0_264226:fill_item()
  A0_264226:fill_captions()
  A0_264226:fill_price()
  A0_264226:update_window()
  local L4_264230 = L9_264220, {
    increase_btn = A0_264226.root:findWidget("increment")
  }, A0_264226.root.findWidget, A0_264226.root, "decrement"
  local L5_264231 = {
    increase_btn = A0_264226.root:findWidget("increment")
  }, A0_264226.root:findWidget("decrement")
  L5_264231.decrease_btn = A0_264226.root:findWidget("decrement")
  L5_264231.max_value = A0_264226.item_amount
  L4_264230 = L4_264230(L5_264231)
  A0_264226.select_count_helper = L4_264230
  L4_264230 = A0_264226.root
  L5_264231 = L4_264230
  L4_264230 = L4_264230.findWidget
  L4_264230 = L4_264230(L5_264231, "slider_count")
  L5_264231 = A0_264226.item_amount
  L5_264231 = L5_264231 + 1
  L4_264230.scrollRange = L5_264231
  L4_264230.scrollPosition = 1
  L5_264231 = L4_264230.eventScrollChangePosition
  local L3_264229 = L4_264230, function(A0_264232, A1_264233)
    if A1_264233 == 0 then
      A1_264233 = 1
    end
    local L2_264234, L3_264235 = A0_264226.select_count_helper.set_external_value, A0_264226.select_count_helper, A1_264233
    L2_264234(L3_264235, A1_264233)
    local L4_264236 = A1_264233
  end
  L5_264231(L3_264229, function(A0_264232, A1_264233)
    if A1_264233 == 0 then
      A1_264233 = 1
    end
    local L2_264234, L3_264235 = A0_264226.select_count_helper.set_external_value, A0_264226.select_count_helper, A1_264233
    L2_264234(L3_264235, A1_264233)
    local L4_264236 = A1_264233
  end)
  L5_264231 = A0_264226
  L3_264229 = A0_264226.select_count_helper
  
  function L3_264229.set_external_value(A0_264237, A1_264238)
    A0_264237.value = A1_264238
    L2_264228.sell_count = A1_264238
    L1_264227.scrollPosition = A1_264238
    L2_264228:update_window()
    local L2_264239, L3_264240 = L2_264228.update_window, L2_264228
  end
end

L10_264221.on_show = L11_264222

function L11_264222(A0_264241)
  local L1_264242, L2_264243 = A0_264241:get_currency(), A0_264241
  L2_264243 = A0_264241.item_def
  L2_264243 = L2_264243.sell_price
  A0_264241.currency_text = TRSTR["icon_" .. L4_264215.currency._tostring[L1_264242]]
  local L6_264247 = A0_264241.root:findWidget("item_price_one"), L7_264218.int_to_string(L2_264243) .. "#ffffff" .. A0_264241.currency_text
  L6_264247.caption = L7_264218.int_to_string(L2_264243) .. "#ffffff" .. A0_264241.currency_text
  L6_264247 = A0_264241.root
  L6_264247 = L6_264247.findWidget
  L6_264247 = L6_264247(L6_264247, "available")
  local L4_264245 = "x", A0_264241.item_amount
  local L4_264245, L5_264246 = L4_264245 .. A0_264241.item_amount, A0_264241.item_amount
  L6_264247.caption = L4_264245
end

L10_264221.fill_price = L11_264222

function L11_264222(A0_264248, ...)
  local L1_264249 = A0_264248.root.findWidget, A0_264248.root, "message_edit"
  L1_264249 = L1_264249(A0_264248.root, "message_edit")
  local L2_264250, L3_264251 = MyGUI.InputManager.getInstancePtr().setKeyFocusWidget, MyGUI.InputManager.getInstancePtr(), L1_264249
  L2_264250(L3_264251, L1_264249)
  local L4_264252 = L1_264249
end

L10_264221.on_count_label_panel_MouseButtonClick = L11_264222

function L11_264222(A0_264253, A1_264254)
  local L2_264255
  L2_264255 = tonumber
  L2_264255 = L2_264255(string.match(A1_264254.caption, "%d+"))
  MyGUI.InputManager.getInstancePtr():resetKeyFocusWidget()
  A1_264254.caption = ""
  if not L2_264255 then
    return
  end
  local L6_264259 = math.max, 1, math.min, A0_264253.item_amount, L2_264255
  local L7_264260 = 1
  L6_264259 = L6_264259(L7_264260, math.min(A0_264253.item_amount, L2_264255))
  L2_264255 = L6_264259
  L6_264259 = A0_264253.select_count_helper
  L7_264260 = L6_264259
  L6_264259 = L6_264259.set_external_value
  L6_264259(L7_264260, L2_264255)
  local L5_264258 = L2_264255
end

L10_264221.on_message_edit_EditAccept = L11_264222

function L11_264222(A0_264261)
  local L1_264262
  L1_264262 = TRSTR
  L1_264262 = L1_264262["inventory.sell_for"]
  return L1_264262
end

L10_264221.choose_sell_text = L11_264222

function L11_264222(A0_264263)
  local L1_264264
  L1_264264 = nil
  if A0_264263.is_full_soul_stone then
    L1_264264 = L4_264215.lab_sell_price
  else
    L1_264264 = A0_264263.item_def.sell_price
  end
  local L2_264265 = A0_264263:choose_sell_text(), " "
  L2_264265 = L2_264265 .. " " .. L7_264218.int_to_string(L1_264264 * A0_264263.sell_count) .. A0_264263.currency_text
  local L3_264266 = A0_264263.root.findWidget, A0_264263.root, "sell"
  L3_264266 = L3_264266(A0_264263.root, "sell")
  L3_264266.caption = L2_264265
  L3_264266 = nil
  if A0_264263.item_amount < 100 then
    L3_264266 = " / "
  else
    L3_264266 = "/"
  end
  local L4_264267 = A0_264263.root.findWidget, A0_264263.root, "count"
  L4_264267 = L4_264267(A0_264263.root, "count")
  local L5_264268 = A0_264263.sell_count, L3_264266
  local L6_264269 = L3_264266, A0_264263.item_amount
  local L5_264268, L7_264270 = L5_264268 .. L6_264269 .. A0_264263.item_amount, A0_264263.item_amount
  L4_264267.caption = L5_264268
end

L10_264221.update_window = L11_264222

function L11_264222(A0_264271, A1_264272)
  local L2_264273 = L5_264216.sell_item, {
    item_id = A0_264271.item_id,
    count = A0_264271.sell_count
  }
  local L2_264273, L3_264274 = L2_264273({
    item_id = A0_264271.item_id,
    count = A0_264271.sell_count
  }), {
    item_id = A0_264271.item_id,
    count = A0_264271.sell_count
  }
  L3_264274 = L8_264219.current_scene
  local L4_264275 = L2_264213.instance.execute_drop, L2_264213.instance, L2_264273
  L4_264275 = L4_264275(L2_264213.instance, L2_264273)
  if not L4_264275 then
    return
  end
  L3_264214.spent_items_stat({
    {
      id = A0_264271.item_id,
      amount = A0_264271.sell_count
    }
  }, {
    "sell_item_storage"
  })
  application.stat:receive({
    currency = L4_264215.currency._tostring[L2_264273.sell_currency],
    amount = L2_264273.currency_received,
    mechanics = {
      "sell_item_storage",
      item = A0_264271.item_id
    },
    value = L2_264213.instance.model.user.resources[L4_264215.currency._tostring[L2_264273.sell_currency]]
  })
  local L5_264276, L6_264277 = A0_264271.root.findWidget, A0_264271.root, "sell"
  local L5_264276, L7_264278 = L5_264276(L6_264277, "sell"), "sell"
  L6_264277 = L5_264276.absolutePosition
  L7_264278 = {
    L6_264277.left + L5_264276.width * 0.5,
    L6_264277.top + L5_264276.height * 0.5
  }
  local L12_264283 = L3_264274.drop_resource, L3_264274, {
    start_pos = L7_264278,
    locker = L4_264275:get_locker("gold"),
    count = L2_264273.currency_received
  }, L4_264275.get_locker, L4_264275, "gold"
  local L13_264284 = L3_264274, {
    start_pos = L7_264278,
    locker = L4_264275:get_locker("gold"),
    count = L2_264273.currency_received
  }, L4_264275:get_locker("gold")
  L12_264283(L13_264284, {
    start_pos = L7_264278,
    locker = L4_264275:get_locker("gold"),
    count = L2_264273.currency_received
  })
  L13_264284 = A0_264271
  L12_264283 = A0_264271.close
  L12_264283(L13_264284, {
    sound = "purchase_item"
  })
  local L10_264281 = {
    sound = "purchase_item"
  }
end

L10_264221.on_sell_MouseButtonClick = L11_264222

function L11_264222(A0_264285, A1_264286)
  L10_264221.baseclass.update(A0_264285, A1_264286)
  local L3_264287 = A0_264285.select_count_helper.update, A0_264285.select_count_helper, A1_264286
  L3_264287(A0_264285.select_count_helper, A1_264286)
  local L4_264288 = A0_264285.select_count_helper
end

L10_264221.update = L11_264222

function L11_264222(A0_264289)
  local L4_264292 = L6_264217.fill_layout, A0_264289.root:findWidget("item_container")
  L4_264292(A0_264289.root:findWidget("item_container"), A0_264289.item_id)
  local L3_264291 = A0_264289.root:findWidget("item_container")
end

L10_264221.fill_item = L11_264222

function L11_264222(A0_264293)
  local L1_264294, L2_264295 = A0_264293.root.findWidget, A0_264293.root, "name"
  L1_264294 = L1_264294(L2_264295, "name")
  L2_264295 = L3_264214.get_item_name
  local L2_264295, L3_264296 = L2_264295(A0_264293.item_id), A0_264293.item_id
  L1_264294.caption = L2_264295
end

L10_264221.fill_captions = L11_264222

function L11_264222(A0_264297)
  local L1_264298
  L1_264298 = L4_264215.currency
  L1_264298 = L1_264298.gold
  return L1_264298
end

L10_264221.get_currency = L11_264222

function L11_264222(A0_264299)
  local L2_264300, L3_264301 = L2_264213.instance.model.inventory, L2_264213.instance.model.inventory.get_items_count, L2_264213.instance.model.inventory, A0_264299.item_id
  local L3_264301, L4_264302 = L3_264301(L2_264213.instance.model.inventory, A0_264299.item_id), L2_264213.instance.model.inventory
  A0_264299.item_amount = L3_264301
end

L10_264221.update_item_amount = L11_264222
return L10_264221
