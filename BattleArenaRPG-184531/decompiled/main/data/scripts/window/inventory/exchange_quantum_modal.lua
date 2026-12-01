local L0_263373 = require, "model.defs"
local L0_263373, L1_263374 = L0_263373("model.defs"), "model.defs"
L1_263374 = require
local L1_263374, L2_263375 = L1_263374("utils.common"), "utils.common"
L2_263375 = require
local L2_263375, L3_263376 = L2_263375("ui.modal_base"), "ui.modal_base"
L3_263376 = require
local L3_263376, L4_263377 = L3_263376("client.context"), "client.context"
L4_263377 = require
local L4_263377, L5_263378 = L4_263377("client.utils"), "client.utils"
L5_263378 = require
local L5_263378, L6_263379 = L5_263378("model.commands"), "model.commands"
L6_263379 = require
local L6_263379, L7_263380 = L6_263379("ui.item_cell"), "ui.item_cell"
L7_263380 = require
local L7_263380, L8_263381 = L7_263380("ui.string"), "ui.string"
L8_263381 = require
local L8_263381, L9_263382 = L8_263381("ui.select_count_tap_helper"), "ui.select_count_tap_helper"
L9_263382 = require
L9_263382 = L9_263382("ui.utils")
local L10_263383 = L1_263374.class, L2_263375
local L10_263383, L11_263384 = L10_263383(L2_263375), L2_263375
L10_263383.name = "exchange_quantum_modal"
L10_263383.parent_visible = true

function L11_263384(A0_263385, A1_263386, A2_263387)
  local L3_263388 = L10_263383.baseclass._init, A0_263385
  L3_263388(A0_263385)
  A0_263385.layout = "ui/inventory/exchange_quantum_window.layout"
  L3_263388 = L0_263373.units
  L3_263388 = L3_263388.by_id
  L3_263388 = L3_263388[A2_263387.id]
  A0_263385.stone_id = L3_263388.soul_stone_id
  A0_263385.hero_data = A2_263387
  A0_263385.item_id = A1_263386
  A0_263385.item_def = L0_263373.items.by_id[A1_263386]
  A0_263385:update_item_amount()
  local L4_263389, L5_263390 = A0_263385.update_item_amount, A0_263385
  A0_263385.exchange_count = 1
end

L10_263383._init = L11_263384

function L11_263384(A0_263391)
  L10_263383.baseclass.on_show(A0_263391)
  A0_263391:fill_items()
  A0_263391:fill_caption()
  A0_263391:update_window()
  local L4_263395 = L8_263381, {
    increase_btn = A0_263391.root:findWidget("increment")
  }, A0_263391.root.findWidget, A0_263391.root, "decrement"
  local L5_263396 = {
    increase_btn = A0_263391.root:findWidget("increment")
  }, A0_263391.root:findWidget("decrement")
  L5_263396.decrease_btn = A0_263391.root:findWidget("decrement")
  L5_263396.max_value = A0_263391.item_amount
  L4_263395 = L4_263395(L5_263396)
  A0_263391.select_count_helper = L4_263395
  L4_263395 = A0_263391.root
  L5_263396 = L4_263395
  L4_263395 = L4_263395.findWidget
  L4_263395 = L4_263395(L5_263396, "slider_count")
  L5_263396 = A0_263391.item_amount
  L5_263396 = L5_263396 + 1
  L4_263395.scrollRange = L5_263396
  L4_263395.scrollPosition = 1
  L5_263396 = L4_263395.eventScrollChangePosition
  local L3_263394 = L4_263395, function(A0_263397, A1_263398)
    if A1_263398 == 0 then
      A1_263398 = 1
    end
    local L2_263399, L3_263400 = A0_263391.select_count_helper.set_external_value, A0_263391.select_count_helper, A1_263398
    L2_263399(L3_263400, A1_263398)
    local L4_263401 = A1_263398
  end
  L5_263396(L3_263394, function(A0_263397, A1_263398)
    if A1_263398 == 0 then
      A1_263398 = 1
    end
    local L2_263399, L3_263400 = A0_263391.select_count_helper.set_external_value, A0_263391.select_count_helper, A1_263398
    L2_263399(L3_263400, A1_263398)
    local L4_263401 = A1_263398
  end)
  L5_263396 = A0_263391
  L3_263394 = A0_263391.select_count_helper
  
  function L3_263394.set_external_value(A0_263402, A1_263403)
    A0_263402.value = A1_263403
    L2_263393.exchange_count = A1_263403
    L1_263392.scrollPosition = A1_263403
    L2_263393:update_window()
    local L2_263404, L3_263405 = L2_263393.update_window, L2_263393
  end
end

L10_263383.on_show = L11_263384

function L11_263384(A0_263406, ...)
  local L1_263407 = A0_263406.root.findWidget, A0_263406.root, "message_edit"
  L1_263407 = L1_263407(A0_263406.root, "message_edit")
  local L2_263408, L3_263409 = MyGUI.InputManager.getInstancePtr().setKeyFocusWidget, MyGUI.InputManager.getInstancePtr(), L1_263407
  L2_263408(L3_263409, L1_263407)
  local L4_263410 = L1_263407
end

L10_263383.on_count_label_panel_MouseButtonClick = L11_263384

function L11_263384(A0_263411, A1_263412)
  local L2_263413
  L2_263413 = tonumber
  L2_263413 = L2_263413(string.match(A1_263412.caption, "%d+"))
  MyGUI.InputManager.getInstancePtr():resetKeyFocusWidget()
  A1_263412.caption = ""
  if not L2_263413 then
    return
  end
  local L6_263417 = math.max, 1, math.min, A0_263411.item_amount, L2_263413
  local L7_263418 = 1
  L6_263417 = L6_263417(L7_263418, math.min(A0_263411.item_amount, L2_263413))
  L2_263413 = L6_263417
  L6_263417 = A0_263411.select_count_helper
  L7_263418 = L6_263417
  L6_263417 = L6_263417.set_external_value
  L6_263417(L7_263418, L2_263413)
  local L5_263416 = L2_263413
end

L10_263383.on_message_edit_EditAccept = L11_263384

function L11_263384(A0_263419)
  local L1_263420
  L1_263420 = nil
  if A0_263419.item_amount < 100 then
    L1_263420 = " / "
  else
    L1_263420 = "/"
  end
  local L4_263423 = A0_263419.root:findWidget("count"), A0_263419.exchange_count, L1_263420, A0_263419.item_amount
  local L5_263424 = A0_263419.exchange_count .. L1_263420 .. A0_263419.item_amount
  L4_263423.caption = L5_263424
  L5_263424 = A0_263419
  L4_263423 = A0_263419.update_items_counter
  L4_263423(L5_263424)
end

L10_263383.update_window = L11_263384

function L11_263384(A0_263425, A1_263426)
  local L2_263427 = L5_263378.exchange_quantum, {
    hero_id = A0_263425.hero_data.id,
    item_id = A0_263425.item_id,
    item_amount = A0_263425.exchange_count
  }
  L2_263427 = L2_263427({
    hero_id = A0_263425.hero_data.id,
    item_id = A0_263425.item_id,
    item_amount = A0_263425.exchange_count
  })
  local L3_263428 = L3_263376.instance.execute_drop, L3_263376.instance, L2_263427
  L3_263428 = L3_263428(L3_263376.instance, L2_263427)
  if not L3_263428 then
    return
  end
  L4_263377.spent_items_stat({
    {
      id = A0_263425.item_id,
      amount = A0_263425.exchange_count
    }
  }, {
    "exchange_item"
  })
  L4_263377.stat_rewards(L2_263427.rewards, "exchange_item")
  local L7_263432 = L9_263382.drop_rewards_widget, A0_263425.root:findWidget("stone_container")
  L7_263432(A0_263425.root:findWidget("stone_container"), L3_263428)
  A0_263425.accepted = true
  L7_263432 = A0_263425.close
  local L5_263430 = A0_263425, {
    sound = "purchase_item"
  }
  L7_263432(L5_263430, {
    sound = "purchase_item"
  })
  local L6_263431 = {
    sound = "purchase_item"
  }
end

L10_263383.on_exchange_MouseButtonClick = L11_263384

function L11_263384(A0_263433, A1_263434)
  L10_263383.baseclass.update(A0_263433, A1_263434)
  local L3_263435 = A0_263433.select_count_helper.update, A0_263433.select_count_helper, A1_263434
  L3_263435(A0_263433.select_count_helper, A1_263434)
  local L4_263436 = A0_263433.select_count_helper
end

L10_263383.update = L11_263384

function L11_263384(A0_263437)
  L6_263379.fill_layout(A0_263437.root:findWidget("item_container"), {
    id = A0_263437.item_id,
    amount = A0_263437.exchange_count,
    always_show_amount = true
  })
  L6_263379.fill_layout(A0_263437.root:findWidget("stone_container"), {
    id = A0_263437.stone_id,
    amount = A0_263437.exchange_count,
    always_show_amount = true
  })
  local L1_263438 = A0_263437.root.findWidget, A0_263437.root, "progress_bar"
  L1_263438 = L1_263438(A0_263437.root, "progress_bar")
  L1_263438.progressRange = A0_263437.hero_data.need_stones and A0_263437.hero_data.need_stones or 1
  L1_263438.progressPosition = A0_263437.hero_data.need_stones and math.min(A0_263437.hero_data.amount, A0_263437.hero_data.need_stones) or 1
  if A0_263437.hero_data.need_stones then
    local L6_263443 = L1_263438:findWidget("progress_bar_label"), L7_263380.int_to_string(A0_263437.hero_data.amount), "/", L7_263380.int_to_string(A0_263437.hero_data.need_stones)
    if L7_263380.int_to_string(A0_263437.hero_data.amount) .. "/" .. L7_263380.int_to_string(A0_263437.hero_data.need_stones) then
      goto lbl_80
    end
  end
  ::lbl_80::
  L6_263443.caption = "MAX (+" .. L7_263380.int_to_string(A0_263437.hero_data.amount) .. ")"
  L6_263443 = A0_263437.root
  L6_263443 = L6_263443.findWidget
  local L3_263440 = L6_263443, "progress_icon"
  local L6_263443, L4_263441 = L6_263443(L3_263440, "progress_icon"), "progress_icon"
  L3_263440 = images
  L3_263440 = L3_263440.icons
  L3_263440 = L3_263440.loot
  L4_263441 = L9_263382.get_sphere_image
  local L4_263441, L5_263442 = L4_263441(A0_263437.hero_data.id), A0_263437.hero_data.id
  L3_263440 = L3_263440[L4_263441]
  L6_263443.image = L3_263440
end

L10_263383.fill_items = L11_263384

function L11_263384(A0_263444)
  local L1_263445, L2_263446 = A0_263444.root.findWidget, A0_263444.root, "exchange_hero_name"
  L1_263445 = L1_263445(L2_263446, "exchange_hero_name")
  L2_263446 = L1_263374.format
  local L4_263448 = {L8_263452}, TRSTR["common_soul.exchange_quantum.hero_name"], "#0fe7ff"
  local L8_263452 = TRSTR["common_soul.exchange_quantum.hero_name"], "#0fe7ff", TRSTR, "item.", A0_263444.stone_id, ".name"
  local L9_263453 = "#0fe7ff", TRSTR, "item." .. A0_263444.stone_id .. ".name"
  L9_263453 = L9_263453 .. TRSTR["item." .. A0_263444.stone_id .. ".name"] .. "#ffffff"
  L4_263448.name = L9_263453
  L2_263446 = L2_263446(L4_263448)
  L1_263445.caption = L2_263446
end

L10_263383.fill_caption = L11_263384

function L11_263384(A0_263454)
  local L2_263455, L3_263456 = L3_263376.instance.model.inventory, L3_263376.instance.model.inventory.get_items_count, L3_263376.instance.model.inventory, A0_263454.item_id
  local L3_263456, L4_263457 = L3_263456(L3_263376.instance.model.inventory, A0_263454.item_id), L3_263376.instance.model.inventory
  A0_263454.item_amount = L3_263456
end

L10_263383.update_item_amount = L11_263384

function L11_263384(A0_263458)
  A0_263458.root:findWidget("item_container"):findSkinWidget("x_value").caption = "x" .. A0_263458.exchange_count
  local L1_263459 = A0_263458.root:findWidget("stone_container").findSkinWidget, A0_263458.root:findWidget("stone_container"), "x_value"
  L1_263459 = L1_263459(A0_263458.root:findWidget("stone_container"), "x_value")
  local L2_263460 = "x", A0_263458.exchange_count
  local L2_263460, L3_263461 = L2_263460 .. A0_263458.exchange_count, A0_263458.exchange_count
  L1_263459.caption = L2_263460
end

L10_263383.update_items_counter = L11_263384
return L10_263383
