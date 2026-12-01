local L0_286559 = require, "utils.common"
local L0_286559, L1_286560 = L0_286559("utils.common"), "utils.common"
L1_286560 = require
local L1_286560, L2_286561 = L1_286560("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_286561 = require
local L2_286561, L3_286562 = L2_286561("model.commands"), "model.commands"
L3_286562 = require
local L3_286562, L4_286563 = L3_286562("client.context"), "client.context"
L4_286563 = require
local L4_286563, L5_286564 = L4_286563("ui.anim.chest"), "ui.anim.chest"
L5_286564 = require
local L5_286564, L6_286565 = L5_286564("window.shop.shop_chest_info_modal"), "window.shop.shop_chest_info_modal"
L6_286565 = {}
L6_286565.default = require("window.shop.shop_chest_opening_modal")
L6_286565.relic = require("window.shop.shop_relic_chest_opening_modal")
local L7_286566 = L0_286559.class, L1_286560
local L7_286566, L8_286567 = L7_286566(L1_286560), L1_286560
L7_286566._layout = "chest_cell"

function L8_286567(A0_286568, A1_286569, A2_286570)
  local L5_286572 = L7_286566.baseclass._init, A0_286568, A1_286569, A2_286570
  L5_286572(A0_286568, A1_286569, A2_286570)
  local L6_286573 = A0_286568
  L6_286573 = A2_286570
  L5_286572 = A2_286570.get_def
  L5_286572 = L5_286572(L6_286573)
  A0_286568.type_def = L5_286572
end

L7_286566._init = L8_286567

function L8_286567(A0_286574)
  return 1
end

L7_286566.get_group = L8_286567

function L8_286567(A0_286575)
  do return L7_286566.baseclass.get_group_priority(A0_286575) end
  local L2_286576 = L7_286566.baseclass.get_group_priority
end

L7_286566.get_group_priority = L8_286567

function L8_286567(A0_286577)
  local L1_286578
  L1_286578 = A0_286577.type_def
  L1_286578 = L1_286578.type
  L1_286578 = L6_286565[L1_286578]
  L1_286578 = L1_286578 or L6_286565.default
  return L1_286578
end

L7_286566.get_chest_opening_modal = L8_286567

function L8_286567(A0_286579, A1_286580)
  local L2_286581 = L7_286566.baseclass.fill_layout, A0_286579
  local L3_286582 = A0_286579, A1_286580
  L2_286581(L3_286582, A1_286580)
  local L4_286583 = A1_286580
  L2_286581 = A0_286579.layout
  L3_286582 = A0_286579.item
  L4_286583 = nil
  local L5_286584 = L3_286582:get_unlock_level()
  if L5_286584 then
    L4_286583 = A1_286580:level_disable_check(L5_286584)
  end
  local L6_286585 = L3_286582:is_out_of_stock()
  if L6_286585 then
    L4_286583 = "sold"
  end
  L6_286585 = not L4_286583
  if not A0_286579.chest then
    A0_286579.chest = L4_286563()
  end
  L2_286581.enabled = L6_286585
  L2_286581:findWidget("price").visible = L6_286585
  L2_286581:findWidget("line_strike").visible = L6_286585
  local L7_286586 = L2_286581.findWidget, L2_286581, "problem_label"
  L7_286586 = L7_286586(L2_286581, "problem_label")
  if L6_286585 then
    L7_286586.visible = false
    A0_286579.chest:play("static", true)
  else
    L7_286586.visible = true
    L7_286586.caption = L0_286559.format({
      TRSTR["shop." .. L4_286583],
      level = L3_286582:get_unlock_level()
    })
    A0_286579.chest:play("disable", true)
  end
  if L3_286582:is_multi_buy() then
    L2_286581:findWidget("reamans_count").visible = L6_286585
    local L13_286592 = L2_286581:findWidget("reamans_count"), L0_286559.format, {
      TRSTR["shop.remain_count"],
      count = L3_286582:get_remaining_buy_count()
    }, TRSTR["shop.remain_count"], L3_286582:get_remaining_buy_count()
    L13_286592.caption = L0_286559.format({
      TRSTR["shop.remain_count"],
      count = L3_286582:get_remaining_buy_count()
    })
    L2_286581:findWidget("button").enabled = L6_286585
  end
  if L6_286585 then
    L13_286592 = A0_286579.fill_price
    local L9_286588 = A0_286579, L2_286581
    local L10_286589 = L2_286581, L3_286582
    L13_286592(L9_286588, L10_286589, L3_286582)
    local L11_286590 = L3_286582
  end
  A0_286579.disable_buy = L4_286583
end

L7_286566.fill_layout = L8_286567

function L8_286567(A0_286593, A1_286594, A2_286595, A3_286596)
  local L4_286597
  L4_286597 = {}
  L4_286597.chest_pos = A0_286593.chest:get_absolute_position()
  L4_286597.scale = A0_286593.chest:get_scale()
  L4_286597.league = L3_286562.instance.model.user.pvp_arena:get_current_league(L3_286562.instance:server_time())
  L4_286597.type = A0_286593.type_def.type
  L4_286597.item = A0_286593.item
  L4_286597.currency = A0_286593.item:get_currency()
  A0_286593.chest:hide()
  local L5_286598 = A0_286593:get_chest_opening_modal(), L4_286597
  L5_286598 = L5_286598(L4_286597, {A1_286594}, A2_286595)
  L5_286598:set_currency(A3_286596)
  local L8_286601 = L5_286598.set_currency
  L8_286601 = L5_286598.show
  L8_286601(L5_286598)
  L8_286601 = L5_286598.wait_close
  L8_286601(L5_286598)
  L8_286601 = A0_286593.chest
  L8_286601 = L8_286601.show
  L8_286601(L8_286601)
  local L7_286600 = L8_286601
end

L7_286566.animate_open = L8_286567

function L8_286567(A0_286602, A1_286603)
  local L2_286604 = A0_286602:check_item_locked()
  if L2_286604 then
    return
  end
  L2_286604 = A0_286602.item
  local L3_286605 = L2_286604:get_shop()
  local L4_286606 = L5_286564, A0_286602.type_def
  L4_286606 = L4_286606(A0_286602.type_def, L2_286604, L3_286605)
  L4_286606:show()
  L4_286606:wait_close()
  local L5_286607, L6_286608 = L4_286606.wait_close, L4_286606
  L5_286607 = false
  L6_286608 = L4_286606.accepted
  if L6_286608 then
    L6_286608 = L3_286562.instance
    L6_286608.checkers_queue:lock()
    local L7_286609 = L6_286608.checkers_queue.lock
    L7_286609 = L2_286561.purchase_item
    L7_286609 = L7_286609({
      item_id = L2_286604:get_cell_id(),
      category = L3_286605:get_category(),
      shop_id = L3_286605:get_id()
    })
    local L8_286610 = L6_286608.execute_drop, L6_286608, L7_286609
    L8_286610 = L8_286610(L6_286608, L7_286609)
    if L8_286610 then
      if L7_286609.rewards then
        A0_286602:get_chest_opening_modal().send_stat(L7_286609, "shop_chest_" .. A0_286602.type_def.type)
      end
      L5_286607 = true
      local L11_286613 = A0_286602.animate_open, A0_286602, L7_286609.rewards, L8_286610
      local L12_286614 = A0_286602, L7_286609.rewards, L8_286610, A1_286603.currency
      L11_286613(L12_286614, L7_286609.rewards, L8_286610, A1_286603.currency)
      local L13_286615 = L7_286609.rewards
    end
    L11_286613 = L6_286608.checkers_queue
    L12_286614 = L11_286613
    L11_286613 = L11_286613.unlock
    L11_286613(L12_286614)
  end
  return L5_286607
end

L7_286566.on_click = L8_286567
return L7_286566
