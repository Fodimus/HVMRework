local L0_305389, L9_305398 = require, "utils.common"
L0_305389 = L0_305389(L9_305398)
L9_305398 = require
local L9_305398, L2_305391 = L9_305398("utils.time"), "utils.time"
L2_305391 = require
local L2_305391, L3_305392 = L2_305391("model.constants"), "model.constants"
L3_305392 = require
local L3_305392, L4_305393 = L3_305392("model.defs"), "model.defs"
L4_305393 = require
local L4_305393, L5_305394 = L4_305393("ui.string"), "ui.string"
L5_305394 = require
local L5_305394, L6_305395 = L5_305394("client.utils"), "client.utils"
L6_305395 = require
local L6_305395, L7_305396 = L6_305395("client.context"), "client.context"
L7_305396 = require
local L7_305396, L8_305397 = L7_305396("client.iap"), "client.iap"
L8_305397 = L0_305389.class
local L10_305399 = require("window.vip.vip_cell_donate")
L8_305397 = L8_305397(L10_305399, require("window.vip.vip_cell_donate"))

function L10_305399(A0_305400, A1_305401, A2_305402, A3_305403)
  local L5_305404 = L8_305397.baseclass._init, A0_305400, A1_305401
  local L6_305405 = A0_305400, A1_305401, A2_305402
  L5_305404(L6_305405, A1_305401, A2_305402)
  local L7_305406 = A1_305401
  A0_305400.days_left = A3_305403
  A0_305400.layout = "ui/vip_shop/subscribe_item_cell.layout"
end

L8_305397._init = L10_305399

function L10_305399(A0_305407, A1_305408, A2_305409)
  local L3_305410
  L3_305410 = A1_305408.model
  L3_305410 = L3_305410.donate
  L3_305410 = L3_305410[A0_305407.def.id]
  A0_305407.state, A0_305407.days_left = L3_305410:state(A2_305409)
  A0_305407.gems_all, A0_305407.day_gems, A0_305407.total_days = L3_305410:gems_by_categories(A2_305409)
  A0_305407.gems_all = A0_305407.gems_all + A0_305407.day_gems * A0_305407.total_days
  A0_305407:update_localized_price()
  local L4_305411 = A1_305408.model.quests_daily.get_active_donation_quest, A1_305408.model.quests_daily, A0_305407.def
  L4_305411 = L4_305411(A1_305408.model.quests_daily, A0_305407.def.id)
  if L4_305411 and L4_305411.state == L2_305391.quest_state.complete then
    A0_305407.has_reward = L4_305411.id
  else
    local L5_305412, L6_305413 = A1_305408.quests_processor.get_day_start, A1_305408.quests_processor, A2_305409
    local L5_305412, L7_305414 = L5_305412(L6_305413, A2_305409), A2_305409
    A0_305407.day_start_at = L5_305412
    A0_305407.has_reward = nil
  end
end

L8_305397.update_data = L10_305399

function L10_305399(A0_305415)
  do return L5_305394.get_vip_shop_subscribe_descr(A0_305415.def.id) end
  local L2_305416 = L5_305394.get_vip_shop_subscribe_descr
end

L8_305397.get_description_text = L10_305399

function L10_305399(A0_305417)
  return "gems"
end

L8_305397.get_fireworks = L10_305399

function L10_305399(A0_305418)
  A0_305418:fill_common_info()
  local L1_305419 = A0_305418.root.findWidget, A0_305418.root, "subscribe_days_left"
  L1_305419 = L1_305419(A0_305418.root, "subscribe_days_left")
  local L2_305420 = A0_305418.root.findWidget, A0_305418.root, "subscribe_descr_tb"
  L2_305420 = L2_305420(A0_305418.root, "subscribe_descr_tb")
  local L3_305421 = A0_305418.root.findWidget, A0_305418.root, "get_reward_btn"
  L3_305421 = L3_305421(A0_305418.root, "get_reward_btn")
  local L4_305422 = A0_305418.root.findWidget, A0_305418.root, "day_gems"
  L4_305422 = L4_305422(A0_305418.root, "day_gems")
  local L5_305423 = A0_305418.root.findWidget, A0_305418.root, "next_gems_progress"
  L5_305423 = L5_305423(A0_305418.root, "next_gems_progress")
  local L6_305424 = A0_305418.root.findWidget, A0_305418.root, "best_buy_icon"
  L6_305424 = L6_305424(A0_305418.root, "best_buy_icon")
  local L7_305425, L8_305426 = A0_305418.root.findWidget, A0_305418.root, "hit_caption"
  L7_305425 = L7_305425(L8_305426, "hit_caption")
  L8_305426 = A0_305418.total_days
  if L6_305424 and L7_305425 then
    if L8_305426 == 30 then
      L6_305424.position = MyGUI.IntPoint(-15, -13)
      L7_305425.position = MyGUI.IntPoint(16, -16)
    else
      L6_305424.position = MyGUI.IntPoint(36, -13)
      L7_305425.position = MyGUI.IntPoint(66, -16)
    end
  end
  local L9_305427 = A0_305418.root.findWidget, A0_305418.root, "card_icon"
  L9_305427 = L9_305427(A0_305418.root, "card_icon")
  if L9_305427 then
    L9_305427.image = application.resources:GetDelayedImage("gamedata/art/purchase_icons/" .. A0_305418.def.icon .. ".nxi")
  end
  L2_305420.caption = A0_305418:get_description_text()
  A0_305418.root:findWidget("notification").visible = A0_305418.has_reward
  if A0_305418.state == L2_305391.donate_state.active then
    L1_305419.caption = L0_305389.format({
      TRSTR["vip_shop.days_until_end"],
      days = A0_305418.days_left
    })
    L1_305419.visible = true
  else
    L1_305419.visible = false
  end
  if A0_305418.has_reward or A0_305418.state == L2_305391.donate_state.active then
    A0_305418.root:findWidget("gems_all_tb").visible = false
    A0_305418.root:findWidget("vip_points_tb").visible = false
    L2_305420.visible = false
    L4_305422.visible = true
    L4_305422.caption = L4_305393.int_to_string(A0_305418.day_gems) .. A0_305418:get_resource_icon()
    L4_305422:setUserString("item_amount", A0_305418.day_gems)
    local L13_305431, L14_305432 = L4_305422.setUserString, L4_305422
    L13_305431(L14_305432, "create_fireworks", A0_305418:get_fireworks())
    L13_305431 = A0_305418.has_reward
    if L13_305431 then
      L3_305421.visible = true
      L5_305423.visible = false
    else
      repeat
        L5_305423.visible = false
        L3_305421.visible = false
        L14_305432 = A0_305418
        L13_305431 = A0_305418.update_progress
        L13_305431(L14_305432)
        do break end -- pseudo-goto
        L13_305431 = A0_305418.root
        L14_305432 = L13_305431
        L13_305431 = L13_305431.findWidget
        L13_305431 = L13_305431(L14_305432, "gems_all_tb")
        L13_305431.visible = true
        L13_305431 = A0_305418.root
        L14_305432 = L13_305431
        L13_305431 = L13_305431.findWidget
        L13_305431 = L13_305431(L14_305432, "vip_points_tb")
        L13_305431.visible = true
        L2_305420.visible = true
        L3_305421.visible = false
        L4_305422.visible = false
        L5_305423.visible = false
      until true
    end
  end
  L13_305431 = A0_305418.root
  L14_305432 = L13_305431
  L13_305431 = L13_305431.findWidget
  L13_305431 = L13_305431(L14_305432, "upgrade_btn")
  if L13_305431 then
    L14_305432 = A0_305418.upgrade_available
    L14_305432 = L14_305432(A0_305418)
    if L14_305432 then
      L13_305431.visible = true
      L14_305432 = L13_305431.eventMouseButtonClick
      local L12_305430 = L13_305431, function()
        A0_305418:on_upgrade_click()
        local L1_305433 = A0_305418.on_upgrade_click
      end
      repeat
        L14_305432(L12_305430, function()
          A0_305418:on_upgrade_click()
          local L1_305433 = A0_305418.on_upgrade_click
        end)
        do break end -- pseudo-goto
        L13_305431.visible = false
      until true
    end
  end
end

L8_305397.fill_layout = L10_305399

function L10_305399(A0_305434)
  local L1_305435
  L1_305435 = L6_305395.instance
  local L2_305436 = L1_305435:server_time()
  local L3_305437, L4_305438 = A0_305434.root.findWidget, A0_305434.root, "next_gems_progress"
  local L3_305437, L5_305439 = L3_305437(L4_305438, "next_gems_progress"), "next_gems_progress"
  L4_305438 = A0_305434.day_start_at
  if L4_305438 then
    L4_305438 = A0_305434.day_start_at
    L4_305438 = L4_305438 + 86400
    L5_305439 = A0_305434.day_start_at
    if L2_305436 > L5_305439 and L2_305436 < L4_305438 then
      L3_305437.visible = true
      L5_305439 = A0_305434.day_start_at
      L5_305439 = L2_305436 - L5_305439
      L5_305439 = 86400 - L5_305439
      local L6_305440 = L3_305437.findWidget, L3_305437, "progress"
      L6_305440 = L6_305440(L3_305437, "progress")
      L6_305440.progressRange = 86400
      L6_305440.progressPosition = L5_305439
      local L7_305441, L8_305442 = L6_305440.findWidget, L6_305440, "progress_label"
      L7_305441 = L7_305441(L8_305442, "progress_label")
      L8_305442 = L1_305390.timediff_to_hms_string
      local L8_305442, L9_305443 = L8_305442(L4_305438 - L2_305436), L4_305438 - L2_305436
      repeat
        L7_305441.caption = L8_305442
        do break end -- pseudo-goto
        L3_305437.visible = false
        do break end -- pseudo-goto
        L3_305437.visible = false
      until true
    end
  end
end

L8_305397.update_progress = L10_305399

function L10_305399(A0_305444, ...)
  if A0_305444._upgraded then
    return true
  end
  if A0_305444.state == L2_305391.donate_state.active and not A0_305444.has_reward then
    A0_305444:update_progress()
    local L1_305445, L2_305446 = A0_305444.update_progress, A0_305444
  end
  L1_305445 = L8_305397.baseclass
  L1_305445 = L1_305445.update
  L2_305446 = A0_305444
  return L1_305445(L2_305446, ...)
end

L8_305397.update = L10_305399

function L10_305399(A0_305447, A1_305448, A2_305449)
  if A0_305447.has_reward then
    local L6_305453 = A1_305448.take_quest, A1_305448, A0_305447.has_reward, A0_305447.root:findWidget("drop_container"), A0_305447.root
    L6_305453(A1_305448, A0_305447.has_reward, A0_305447.root:findWidget("drop_container"), A0_305447.root:findWidget("card_icon"), A0_305447.def.id)
    return
  end
  L6_305453 = A0_305447.state
  if L6_305453 == L2_305391.donate_state.active then
    L6_305453 = A0_305447.days_left
    if L6_305453 > L2_305391.crystal_card_resubscribe_days then
      L6_305453 = A0_305447.def
      L6_305453 = L6_305453.subscription
      if L6_305453 then
        L6_305453 = A1_305448.show_card_popup
        L6_305453(A1_305448, A0_305447.root, L0_305389.format({
          TRSTR["vip_shop.subscription_info_format"],
          card_name = TRSTR["purchase." .. A0_305447.def.id .. ".name"]
        }))
      else
        L6_305453 = A1_305448.show_card_popup
        local L8_305455 = A1_305448, A0_305447.root, L0_305389.format, {
          TRSTR["vip_shop.card_renew_format"],
          card_name = TRSTR["purchase." .. A0_305447.def.id .. ".name"]
        }, TRSTR["vip_shop.card_renew_format"], TRSTR
        local L11_305458 = A0_305447.root, L0_305389.format, {
          TRSTR["vip_shop.card_renew_format"],
          card_name = TRSTR["purchase." .. A0_305447.def.id .. ".name"]
        }, TRSTR["vip_shop.card_renew_format"], TRSTR, "purchase.", A0_305447.def.id, ".name"
        local L12_305459 = L0_305389.format, {
          TRSTR["vip_shop.card_renew_format"],
          card_name = TRSTR["purchase." .. A0_305447.def.id .. ".name"]
        }, TRSTR["vip_shop.card_renew_format"], TRSTR, "purchase." .. A0_305447.def.id .. ".name"
        L12_305459 = L12_305459({
          TRSTR["vip_shop.card_renew_format"],
          card_name = TRSTR["purchase." .. A0_305447.def.id .. ".name"]
        })
        L6_305453(L8_305455, L11_305458, L12_305459, L12_305459({
          TRSTR["vip_shop.card_renew_format"],
          card_name = TRSTR["purchase." .. A0_305447.def.id .. ".name"]
        }))
      end
      return
    end
  end
  if not A2_305449 then
    L6_305453 = L8_305397.baseclass
    L6_305453 = L6_305453.on_mouse_clicked
    L8_305455 = A0_305447
    L11_305458 = A1_305448
    L6_305453(L8_305455, L11_305458)
  end
end

L8_305397.on_mouse_clicked = L10_305399

function L10_305399(A0_305460)
  local L1_305461
  L1_305461 = A0_305460.def
  L1_305461 = L1_305461.subscription
  if L1_305461 then
    L1_305461 = A0_305460.def
    L1_305461 = L1_305461.price
    return L1_305461
  else
    L1_305461 = A0_305460.def
    L1_305461 = L1_305461.length
    if not L1_305461 then
      L1_305461 = A0_305460.def
      L1_305461 = L1_305461.price
    end
    return L1_305461
  end
end

L8_305397.get_sort_order = L10_305399

function L10_305399(A0_305462)
  if not L3_305392.settings.advanced_subscriptions_enabled then
    return false
  end
  local L1_305463, L2_305464 = A0_305462:get_upgrade_def(), A0_305462
  if not L1_305463 then
    L2_305464 = false
    return L2_305464
  end
  L2_305464 = L1_305463.disabled
  if L2_305464 then
    L2_305464 = false
    return L2_305464
  end
  L2_305464 = A0_305462.has_reward
  if L2_305464 then
    L2_305464 = false
    return L2_305464
  end
  L2_305464 = A0_305462.state
  if L2_305464 ~= L2_305391.donate_state.active then
    L2_305464 = false
    return L2_305464
  end
  L2_305464 = A0_305462.days_left
  L2_305464 = L2_305464 <= L1_305463.upgrade_days
  return L2_305464
end

L8_305397.upgrade_available = L10_305399

function L10_305399(A0_305465)
  local L1_305466, L2_305467
  L1_305466 = L3_305392.subscription_upgrade
  L1_305466 = L1_305466.by_base_id
  L2_305467 = A0_305465.def
  L2_305467 = L2_305467.id
  L1_305466 = L1_305466[L2_305467]
  return L1_305466
end

L8_305397.get_upgrade_def = L10_305399

function L10_305399(A0_305468)
  local L1_305469 = require, "window.vip.advanced_subscription_modal"
  L1_305469 = L1_305469("window.vip.advanced_subscription_modal")
  local L2_305470 = L1_305469
  L2_305470 = L2_305470(A0_305468:get_upgrade_def(), A0_305468)
  L2_305470:show()
  local L3_305471, L4_305472 = L2_305470.show, L2_305470
end

L8_305397.on_upgrade_click = L10_305399

function L10_305399(A0_305473)
  local L1_305474
  A0_305473._upgraded = true
end

L8_305397.upgrade = L10_305399
return L8_305397
