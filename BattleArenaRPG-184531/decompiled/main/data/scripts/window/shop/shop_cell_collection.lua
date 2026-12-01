local L0_286616 = require, "utils.common"
local L0_286616, L1_286617 = L0_286616("utils.common"), "utils.common"
L1_286617 = require
local L1_286617, L2_286618 = L1_286617("window.shop.shop_cell_base"), "window.shop.shop_cell_base"
L2_286618 = require
local L2_286618, L3_286619 = L2_286618("client.context"), "client.context"
L3_286619 = require
local L3_286619, L4_286620 = L3_286619("ui.item_cell"), "ui.item_cell"
L4_286620 = require
L4_286620 = L4_286620("window.shop.shop_purchase_collection_modal")
local L5_286621 = L0_286616.class, L1_286617
local L5_286621, L6_286622 = L5_286621(L1_286617), L1_286617
L5_286621._layout = "collection_cell"

function L6_286622(A0_286623, A1_286624, A2_286625)
  local L5_286627 = L5_286621.baseclass._init, A0_286623, A1_286624, A2_286625
  L5_286627(A0_286623, A1_286624, A2_286625)
  local L6_286628 = A0_286623
  L6_286628 = A2_286625
  L5_286627 = A2_286625.get_def
  L5_286627 = L5_286627(L6_286628)
  A0_286623.def = L5_286627
end

L5_286621._init = L6_286622

function L6_286622(A0_286629)
  do return A0_286629.item:get_id() end
  local L2_286630 = A0_286629.item.get_id
end

L5_286621.get_group_priority = L6_286622

function L6_286622(A0_286631, A1_286632)
  local L2_286633 = L5_286621.baseclass.fill_layout, A0_286631
  local L3_286634 = A0_286631, A1_286632
  L2_286633(L3_286634, A1_286632)
  L2_286633 = A0_286631.layout
  L3_286634 = A0_286631.item
  local L4_286635, L5_286636 = L2_286618.instance:server_time(), L2_286618.instance
  L5_286636 = L2_286618.instance
  L5_286636 = L5_286636.model
  L5_286636 = L5_286636.collection
  local L6_286637, L7_286638 = L2_286618.instance.model.actions.collection.get_info, L2_286618.instance.model.actions.collection, L4_286635
  L6_286637 = L6_286637(L7_286638, L4_286635)
  L6_286637 = L6_286637.current_season
  if L6_286637 then
    L7_286638 = L6_286637.card_reskin
    if L7_286638 then
      goto lbl_28
    end
  end
  L7_286638 = nil
  ::lbl_28::
  local L8_286639 = L5_286636.has_donate_pass, L5_286636, L4_286635
  L8_286639 = L8_286639(L5_286636, L4_286635)
  local L9_286640 = L3_286634:is_out_of_stock()
  L9_286640 = L8_286639 and not L9_286640
  L2_286633:findWidget("collection_name").caption = TRSTR["collection_short." .. L3_286634:get_def().collection_id .. ".name"]
  local L10_286641 = L2_286618.instance.model.collection.get_card_state, L2_286618.instance.model.collection, L2_286618.instance
  L10_286641 = L10_286641(L2_286618.instance.model.collection, L2_286618.instance, A0_286631.item:get_id(), 0)
  local L15_286646 = L3_286619.fill_collection_item, L2_286633:findWidget("item_container"), {
    id = A0_286631.item:get_id(),
    available = L9_286640,
    status = L10_286641,
    reskin = L7_286638
  }, A0_286631.item:get_id()
  L15_286646(L2_286633:findWidget("item_container"), {
    id = A0_286631.item:get_id(),
    available = L9_286640,
    status = L10_286641,
    reskin = L7_286638
  })
  L15_286646 = L2_286633.findWidget
  L15_286646 = L15_286646(L2_286633, "price")
  L15_286646.visible = L9_286640
  L15_286646 = L2_286633.findWidget
  L15_286646 = L15_286646(L2_286633, "line_strike")
  L15_286646.visible = L9_286640
  L15_286646 = L2_286633.findWidget
  L15_286646 = L15_286646(L2_286633, "problem_label")
  L15_286646.visible = not L8_286639
  if L9_286640 then
    L15_286646 = A0_286631.fill_price
    L15_286646(A0_286631, L2_286633, L3_286634)
  end
  L15_286646 = L2_286633.findWidget
  L15_286646 = L15_286646(L2_286633, "button")
  L15_286646.enabled = L9_286640
  L15_286646 = L2_286633.findWidget
  L15_286646 = L15_286646(L2_286633, "item_fade")
  L15_286646.visible = not L8_286639
  local L12_286643, L13_286644 = L15_286646.eventMouseButtonClick, L15_286646, function(A0_286647)
    local L2_286648 = A0_286631.fade_click, A0_286631, A1_286632
    L2_286648(A0_286631, A1_286632)
    local L3_286649 = A0_286631
  end
  L12_286643(L13_286644, function(A0_286647)
    local L2_286648 = A0_286631.fade_click, A0_286631, A1_286632
    L2_286648(A0_286631, A1_286632)
    local L3_286649 = A0_286631
  end)
end

L5_286621.fill_layout = L6_286622

function L6_286622(A0_286650, A1_286651)
  local L2_286652, L3_286653
  L2_286652 = L4_286620
  L3_286653 = A0_286650.item
  local L4_286654, L5_286655 = A1_286651:get_model()
  return L2_286652(L3_286653, L4_286654, L5_286655)
end

L5_286621.create_purchase_window = L6_286622

function L6_286622(A0_286656, A1_286657)
  local L2_286658, L3_286659 = A1_286657.show_poppup, A1_286657, A0_286656.layout
  local L4_286660 = A0_286656.layout, TRSTR
  L2_286658(L3_286659, L4_286660, TRSTR["collection.disable_reason"])
  local L5_286661 = TRSTR["collection.disable_reason"]
end

L5_286621.fade_click = L6_286622

function L6_286622(A0_286662, A1_286663)
  local L2_286664, L3_286665 = L2_286618.instance:server_time(), L2_286618.instance
  L3_286665 = L2_286618.instance
  L3_286665 = L3_286665.model
  L3_286665 = L3_286665.collection
  if L3_286665:has_donate_pass(L2_286664) then
    local L4_286666 = A0_286662.create_purchase_window, A0_286662, A1_286663
    L4_286666 = L4_286666(A0_286662, A1_286663)
    L4_286666:show()
    L4_286666:wait_close()
    local L5_286667, L6_286668 = L4_286666.wait_close, L4_286666
    L5_286667 = L4_286666.purchased
    return L5_286667
  end
end

L5_286621.on_click = L6_286622
return L5_286621
